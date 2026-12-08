package app.zipcaptions.spike.stt_bakeoff

import android.app.ActivityManager
import android.content.Context
import android.os.Build
import android.os.PowerManager
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Spike harness only: device facts, thermal state and keep-screen-on.
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "spike/device").setMethodCallHandler { call, result ->
            when (call.method) {
                "info" -> {
                    val am = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
                    val mem = ActivityManager.MemoryInfo().also { am.getMemoryInfo(it) }
                    result.success(mapOf(
                        "platform" to "android",
                        "model" to "${Build.MANUFACTURER} ${Build.MODEL}",
                        "soc" to (if (Build.VERSION.SDK_INT >= 31) Build.SOC_MODEL else ""),
                        "os" to "Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})",
                        "total_mem_mb" to mem.totalMem / (1 shl 20),
                        "cores" to Runtime.getRuntime().availableProcessors(),
                    ))
                }
                "thermal" -> {
                    val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
                    result.success(if (Build.VERSION.SDK_INT >= 29) pm.currentThermalStatus.toString() else "n/a")
                }
                "availMem" -> {
                    val am = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
                    val mem = ActivityManager.MemoryInfo().also { am.getMemoryInfo(it) }
                    result.success((mem.availMem / (1 shl 20)).toInt())
                }
                "keepAwake" -> {
                    if (call.arguments == true) window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    else window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }
}
