import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let appIconChannel = FlutterMethodChannel(name: "app_icon_channel",
                                              binaryMessenger: controller.binaryMessenger)
    
    appIconChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      if call.method == "changeIcon" {
        guard let args = call.arguments as? [String: Any],
              let alias = args["alias"] as? String else {
          result(FlutterError(code: "INVALID_ARGUMENT", message: "Alias is null or invalid", details: nil))
          return
        }
        
        self.changeAppIcon(alias: alias) { success, error in
          if success {
            result(nil)
          } else {
            result(FlutterError(code: "CHANGE_ICON_FAILED", 
                              message: error ?? "Failed to change icon", 
                              details: nil))
          }
        }
      } else {
        result(FlutterMethodNotImplemented)
      }
    })
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
  
  private func changeAppIcon(alias: String, completion: @escaping (Bool, String?) -> Void) {
    print("🔍 iOS changeAppIcon called with alias: \(alias)")
    
    guard UIApplication.shared.supportsAlternateIcons else {
      print("❌ Device does not support alternate icons")
      completion(false, "Alternate icons not supported")
      return
    }
    
    print("✅ Device supports alternate icons")
    
    // Sử dụng alias trực tiếp, trừ IconDefault thì để nil
    let iconName = (alias == "IconDefault") ? nil : alias
    print("🎯 Setting icon to: \(iconName ?? "default")")
    
    UIApplication.shared.setAlternateIconName(iconName) { error in
      DispatchQueue.main.async {
        if let error = error {
          print("❌ Error changing icon: \(error.localizedDescription)")
          completion(false, error.localizedDescription)
        } else {
          print("✅ Successfully changed icon to: \(iconName ?? "default")")
          completion(true, nil)
        }
      }
    }
  }
}
