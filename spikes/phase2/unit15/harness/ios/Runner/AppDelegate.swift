import Flutter
import UIKit
import os

// Spike harness only: device facts, thermal state, available memory and
// keep-screen-on.
@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    guard let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "SpikeDevice") else { return }
    let channel = FlutterMethodChannel(name: "spike/device", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "info":
        var sys = utsname()
        uname(&sys)
        let machine = withUnsafeBytes(of: &sys.machine) { raw in
          String(decoding: raw.prefix(while: { $0 != 0 }), as: UTF8.self)
        }
        result([
          "platform": "ios",
          "model": machine,
          "os": "iOS \(UIDevice.current.systemVersion)",
          "total_mem_mb": Int(ProcessInfo.processInfo.physicalMemory / (1 << 20)),
          "cores": ProcessInfo.processInfo.activeProcessorCount,
        ])
      case "thermal":
        let names = ["nominal", "fair", "serious", "critical"]
        result(names[ProcessInfo.processInfo.thermalState.rawValue])
      case "availMem":
        result(Int(os_proc_available_memory() / (1 << 20)))
      case "keepAwake":
        UIApplication.shared.isIdleTimerDisabled = (call.arguments as? Bool) ?? false
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
