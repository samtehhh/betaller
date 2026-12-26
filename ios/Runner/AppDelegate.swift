import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Lets a notification show while the app is open, and hands taps on
    // it to the Flutter side.
    UNUserNotificationCenter.current().delegate = self
    GeneratedPluginRegistrant.register(with: self)
    // A workout keeps the screen on; a dark screen would pause its timer.
    if let registrar = self.registrar(forPlugin: "BeTallerUyanik") {
      FlutterMethodChannel(
        name: "betaller/uyanik", binaryMessenger: registrar.messenger()
      ).setMethodCallHandler { call, result in
        UIApplication.shared.isIdleTimerDisabled = (call.arguments as? Bool) ?? false
        result(nil)
      }
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
