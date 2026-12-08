"""Local server for the Unit 15 phone harness (spike only, never merged).

Serves manifest.json, data/<clip>.wav and the Nemotron model files, and
stores each POSTed result as data/results/<name>.json. Binds to the address
given (127.0.0.1 for Android through `adb reverse`; the Mac's LAN address
for the iPhone). Serves only those paths.

Usage: python3 -I serve.py <bind-address> <port> <nemotron-model-dir>
"""
import http.server
import pathlib
import re
import sys

HERE = pathlib.Path(__file__).resolve().parent
bind, port, nemo = sys.argv[1], int(sys.argv[2]), pathlib.Path(sys.argv[3])
RESULTS = HERE / "data" / "results"
RESULTS.mkdir(parents=True, exist_ok=True)
NEMO_FILES = {"encoder.int8.onnx", "decoder.int8.onnx", "joiner.int8.onnx", "tokens.txt"}


class Handler(http.server.BaseHTTPRequestHandler):
    def _file(self):
        p = self.path
        if p == "/manifest.json":
            return HERE / "manifest.json"
        m = re.fullmatch(r"/data/([a-z0-9-]+\.wav)", p)
        if m:
            return HERE / "data" / m.group(1)
        m = re.fullmatch(r"/nemotron/([a-z0-9.]+)", p)
        if m and m.group(1) in NEMO_FILES:
            return nemo / m.group(1)
        return None

    def do_GET(self):
        f = self._file()
        if not f or not f.is_file():
            self.send_error(404)
            return
        self.send_response(200)
        self.send_header("Content-Length", str(f.stat().st_size))
        self.end_headers()
        with f.open("rb") as fh:
            while chunk := fh.read(1 << 20):
                self.wfile.write(chunk)

    def do_POST(self):
        m = re.fullmatch(r"/results/([a-z0-9-]+\.json)", self.path)
        if not m:
            self.send_error(404)
            return
        if self.headers.get("Transfer-Encoding", "").lower() == "chunked":
            body = b""
            while True:  # Dart's HttpClient sends chunked bodies
                size = int(self.rfile.readline().strip().split(b";")[0], 16)
                if size == 0:
                    self.rfile.readline()
                    break
                body += self.rfile.read(size)
                self.rfile.readline()
        else:
            body = self.rfile.read(int(self.headers["Content-Length"]))
        (RESULTS / m.group(1)).write_bytes(body)
        print(f"result stored: {m.group(1)} ({len(body)} bytes)", flush=True)
        self.send_response(204)
        self.end_headers()

    def log_message(self, fmt, *args):
        print(f"{self.address_string()} {fmt % args}", flush=True)


http.server.ThreadingHTTPServer((bind, port), Handler).serve_forever()
