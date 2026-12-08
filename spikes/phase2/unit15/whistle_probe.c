// Unit 15 spike probe (throwaway): load Whistle through libcactus.a, then
// transcribe one clip in batch mode and in streaming mode, fed in chunks at
// real-time pace boundaries (not slept). Prints timings and writes the text
// to files next to the clip. Usage: whistle_probe <model.cact> <clip.wav> <lang> <chunk_ms>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include "cactus.h"

static double now_ms(void) {
  struct timespec t;
  clock_gettime(CLOCK_MONOTONIC, &t);
  return t.tv_sec * 1000.0 + t.tv_nsec / 1e6;
}

static unsigned char *read_file(const char *path, size_t *n) {
  FILE *f = fopen(path, "rb");
  if (!f) return NULL;
  fseek(f, 0, SEEK_END);
  *n = (size_t)ftell(f);
  fseek(f, 0, SEEK_SET);
  unsigned char *b = malloc(*n);
  if (fread(b, 1, *n, f) != *n) { fclose(f); free(b); return NULL; }
  fclose(f);
  return b;
}

// Finds the PCM16 mono 16 kHz "data" chunk of a RIFF/WAVE file.
static float *read_wav(const char *path, int *samples) {
  size_t n;
  unsigned char *b = read_file(path, &n);
  if (!b || n < 12 || memcmp(b, "RIFF", 4) || memcmp(b + 8, "WAVE", 4)) return NULL;
  size_t p = 12;
  while (p + 8 <= n) {
    uint32_t len = b[p + 4] | b[p + 5] << 8 | b[p + 6] << 16 | (uint32_t)b[p + 7] << 24;
    if (!memcmp(b + p, "fmt ", 4)) {
      int ch = b[p + 10] | b[p + 11] << 8;
      int rate = b[p + 12] | b[p + 13] << 8 | b[p + 14] << 16 | b[p + 15] << 24;
      int bits = b[p + 22] | b[p + 23] << 8;
      if (ch != 1 || rate != 16000 || bits != 16) { fprintf(stderr, "need 16 kHz mono PCM16\n"); return NULL; }
    } else if (!memcmp(b + p, "data", 4)) {
      *samples = (int)(len / 2);
      float *pcm = malloc(sizeof(float) * *samples);
      for (int i = 0; i < *samples; i++) pcm[i] = (int16_t)(b[p + 8 + 2 * i] | b[p + 9 + 2 * i] << 8) / 32768.0f;
      free(b);
      return pcm;
    }
    p += 8 + len + (len & 1);
  }
  return NULL;
}

int main(int argc, char **argv) {
  if (argc < 5) { fprintf(stderr, "usage: %s model.cact clip.wav lang chunk_ms\n", argv[0]); return 64; }
  const char *lang = argv[3];
  int chunk = 16 * atoi(argv[4]);
  size_t mn;
  unsigned char *model = read_file(argv[1], &mn);
  int samples;
  float *pcm = read_wav(argv[2], &samples);
  if (!model || !pcm) { fprintf(stderr, "cannot read inputs\n"); return 2; }

  double t0 = now_ms();
  int rc = cactus_load(model, mn);
  printf("load rc=%d ms=%.1f models=%d\n", rc, now_ms() - t0, cactus_models());
  if (rc < 0) { printf("error: %s\n", cactus_last_error()); return 1; }

  static char out[65536];
  char path[4096];
  printf("audio_s=%.2f\n", samples / 16000.0);

  FILE *f;
  if (samples <= 16000 * 60) {  // batch mode only for short clips
    t0 = now_ms();
    rc = cactus_transcribe(pcm, samples, lang, NULL, 0, out, sizeof out);
    double batch = now_ms() - t0;
    printf("batch rc=%d ms=%.1f rtf=%.3f\n", rc, batch, batch / (samples / 16.0));
    snprintf(path, sizeof path, "%s.batch.txt", argv[2]);
    f = fopen(path, "w"); fputs(out, f); fclose(f);
  }

  // Streaming: one call per chunk, as live audio would arrive.
  cactus_reset();
  double first_text = -1, worst = 0, total = 0;
  int calls = 0;
  snprintf(path, sizeof path, "%s.calls.jsonl", argv[2]);
  FILE *calls_f = fopen(path, "w");
  for (int off = 0; off < samples; off += chunk) {
    int len = samples - off < chunk ? samples - off : chunk;
    t0 = now_ms();
    rc = cactus_stream_transcribe_process(pcm + off, len, lang, NULL, out, sizeof out);
    double ms = now_ms() - t0;
    total += ms; calls++;
    if (ms > worst) worst = ms;
    if (rc < 0) { printf("stream rc=%d error: %s\n", rc, cactus_last_error()); return 1; }
    if (first_text < 0 && strstr(out, "\"") && strlen(out) > 2) first_text = (off + len) / 16.0;
    fprintf(calls_f, "{\"audio_ms\":%d,\"call_ms\":%.1f,\"out\":%s}\n", (off + len) / 16, ms, out);
  }
  fclose(calls_f);
  t0 = now_ms();
  rc = cactus_stream_transcribe_stop(out, sizeof out);
  printf("stream chunk_ms=%d calls=%d mean_call_ms=%.1f worst_call_ms=%.1f stop_ms=%.1f first_output_at_audio_ms=%.0f rc=%d\n",
         chunk / 16, calls, total / calls, worst, now_ms() - t0, first_text, rc);
  snprintf(path, sizeof path, "%s.stream.txt", argv[2]);
  f = fopen(path, "w"); fputs(out, f); fclose(f);
  return 0;
}
