import Flutter
import UIKit
import Photos

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    
    // Setup App Icon Channel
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
      } else if call.method == "getCurrentIcon" {
        let current = UIApplication.shared.supportsAlternateIcons
          ? (UIApplication.shared.alternateIconName ?? "IconDefault")
          : "IconDefault"
        print("✅ iOS current icon alias -> \(current)")
        result(current)
      } else {
        result(FlutterMethodNotImplemented)
      }
    })
    
    // Setup iOS Download Channel
    let downloadChannel = FlutterMethodChannel(name: "ios_download_channel",
                                               binaryMessenger: controller.binaryMessenger)
    downloadChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      switch call.method {
      case "saveImageToPhotos":
        self.saveImageToPhotos(call: call, result: result)
      case "registerFileWithSystem":
        self.registerFileWithSystem(call: call, result: result)
      case "shareFile":
        self.shareFile(call: call, result: result)
      case "showFileShareSheet":
        self.showFileShareSheet(call: call, result: result)
      case "showImageDownloadOptions":
        self.showImageDownloadOptions(call: call, result: result)
      case "checkPhotosPermission":
        self.checkPhotosPermission(result: result)
      case "requestPhotosPermission":
        self.requestPhotosPermission(result: result)
      default:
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
  
  // MARK: - iOS Download Methods
  
  private func saveImageToPhotos(call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let args = call.arguments as? [String: Any],
          let imageData = args["imageData"] as? FlutterStandardTypedData,
          let fileName = args["fileName"] as? String else {
      result(FlutterError(code: "INVALID_ARGUMENT", message: "Invalid arguments", details: nil))
      return
    }
    
    let image = UIImage(data: imageData.data)
    guard let image = image else {
      result(FlutterError(code: "INVALID_IMAGE", message: "Cannot create image from data", details: nil))
      return
    }
    
    PHPhotoLibrary.shared().performChanges({
      PHAssetChangeRequest.creationRequestForAsset(from: image)
    }) { success, error in
      DispatchQueue.main.async {
        if success {
          print("✅ iOS: Image saved to Photos Library: \(fileName)")
          result(true)
        } else {
          print("❌ iOS: Failed to save image: \(error?.localizedDescription ?? "Unknown error")")
          result(FlutterError(code: "SAVE_FAILED", message: error?.localizedDescription ?? "Failed to save image", details: nil))
        }
      }
    }
  }
  
  private func registerFileWithSystem(call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let args = call.arguments as? [String: Any],
          let filePath = args["filePath"] as? String,
          let fileName = args["fileName"] as? String else {
      result(FlutterError(code: "INVALID_ARGUMENT", message: "Invalid arguments", details: nil))
      return
    }
    
    // Check if file exists
    if FileManager.default.fileExists(atPath: filePath) {
      print("✅ iOS: File registered with system: \(fileName)")
      result(true)
    } else {
      print("❌ iOS: File does not exist: \(filePath)")
      result(FlutterError(code: "FILE_NOT_FOUND", message: "File not found", details: nil))
    }
  }
  
  private func shareFile(call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let args = call.arguments as? [String: Any],
          let filePath = args["filePath"] as? String else {
      result(FlutterError(code: "INVALID_ARGUMENT", message: "Invalid arguments", details: nil))
      return
    }
    
    let fileURL = URL(fileURLWithPath: filePath)
    
    DispatchQueue.main.async {
      let activityViewController = UIActivityViewController(activityItems: [fileURL], applicationActivities: nil)
      
      if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
         let window = windowScene.windows.first,
         let rootViewController = window.rootViewController {
        
        // For iPad
        if let popover = activityViewController.popoverPresentationController {
          popover.sourceView = rootViewController.view
          popover.sourceRect = CGRect(x: rootViewController.view.bounds.midX, y: rootViewController.view.bounds.midY, width: 0, height: 0)
          popover.permittedArrowDirections = []
        }
        
        rootViewController.present(activityViewController, animated: true) {
          result(true)
        }
      } else {
        result(FlutterError(code: "NO_CONTROLLER", message: "Cannot find root view controller", details: nil))
      }
    }
  }
  
  private func checkPhotosPermission(result: @escaping FlutterResult) {
    let status = PHPhotoLibrary.authorizationStatus()
    result(status == .authorized)
  }
  
  private func requestPhotosPermission(result: @escaping FlutterResult) {
    PHPhotoLibrary.requestAuthorization { status in
      DispatchQueue.main.async {
        result(status == .authorized)
      }
    }
  }
  
  // MARK: - iOS File Share and Download Options
  
  private func showFileShareSheet(call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let args = call.arguments as? [String: Any],
          let filePath = args["filePath"] as? String,
          let fileName = args["fileName"] as? String else {
      result(FlutterError(code: "INVALID_ARGUMENT", message: "Invalid arguments", details: nil))
      return
    }
    
    DispatchQueue.main.async {
      guard let controller = self.window?.rootViewController else {
        result(FlutterError(code: "NO_CONTROLLER", message: "No view controller available", details: nil))
        return
      }
      
      let fileURL = URL(fileURLWithPath: filePath)
      
      // Check if file exists
      guard FileManager.default.fileExists(atPath: filePath) else {
        result(FlutterError(code: "FILE_NOT_FOUND", message: "File not found", details: nil))
        return
      }
      
      // Use UIDocumentPickerViewController to let user choose where to save (fallback for < iOS 14)
      let documentPicker = self.makeDocumentPicker(forExporting: fileURL)
      documentPicker.delegate = self
      documentPicker.modalPresentationStyle = .formSheet
      
      // Store result callback for delegate
      self.pendingDocumentPickerResult = result
      
      controller.present(documentPicker, animated: true) {
        print("✅ iOS: Document picker presented for file: \(fileName)")
      }
    }
  }
  
  private func showImageDownloadOptions(call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard let args = call.arguments as? [String: Any],
          let filePath = args["filePath"] as? String,
          let fileName = args["fileName"] as? String else {
      result(FlutterError(code: "INVALID_ARGUMENT", message: "Invalid arguments", details: nil))
      return
    }
    
    DispatchQueue.main.async {
      guard let controller = self.window?.rootViewController else {
        result(FlutterError(code: "NO_CONTROLLER", message: "No view controller available", details: nil))
        return
      }
      
      let alertController = UIAlertController(
        title: "Save Image",
        message: "Choose where to save the image",
        preferredStyle: .actionSheet
      )
      
      // Save to Photos option
      alertController.addAction(UIAlertAction(title: "Save to Photos", style: .default) { _ in
        // Check Photos permission first
        let status = PHPhotoLibrary.authorizationStatus()
        if status == .authorized {
          self.saveImageFileToPhotos(filePath: filePath, result: result)
        } else if status == .notDetermined {
          PHPhotoLibrary.requestAuthorization { newStatus in
            DispatchQueue.main.async {
              if newStatus == .authorized {
                self.saveImageFileToPhotos(filePath: filePath, result: result)
              } else {
                result(FlutterError(code: "PHOTOS_DENIED", message: "Photos permission denied", details: nil))
              }
            }
          }
        } else {
          result(FlutterError(code: "PHOTOS_DENIED", message: "Photos permission denied", details: nil))
        }
      })
      
      // Save to Files option
      alertController.addAction(UIAlertAction(title: "Save to Files", style: .default) { _ in
        self.saveImageToFiles(filePath: filePath, fileName: fileName, result: result)
      })
      
      // Cancel option
      alertController.addAction(UIAlertAction(title: "Cancel", style: .cancel) { _ in
        result("cancelled")
      })
      
      // For iPad - set source for popover
      if let popover = alertController.popoverPresentationController {
        popover.sourceView = controller.view
        popover.sourceRect = CGRect(x: controller.view.bounds.midX, y: controller.view.bounds.midY, width: 0, height: 0)
      }
      
      controller.present(alertController, animated: true)
    }
  }
  
  private func saveImageFileToPhotos(filePath: String, result: @escaping FlutterResult) {
    guard let image = UIImage(contentsOfFile: filePath) else {
      result(FlutterError(code: "INVALID_IMAGE", message: "Could not load image from file", details: nil))
      return
    }
    
    PHPhotoLibrary.shared().performChanges({
      PHAssetChangeRequest.creationRequestForAsset(from: image)
    }) { success, error in
      DispatchQueue.main.async {
        if success {
          print("✅ iOS: Image saved to Photos Library from file")
          result("success")
        } else {
          print("❌ iOS: Failed to save image: \(error?.localizedDescription ?? "Unknown error")")
          result(FlutterError(code: "SAVE_FAILED", message: error?.localizedDescription ?? "Failed to save image", details: nil))
        }
      }
    }
  }
  
  private func saveImageToFiles(filePath: String, fileName: String, result: @escaping FlutterResult) {
    DispatchQueue.main.async {
      guard let controller = self.window?.rootViewController else {
        result(FlutterError(code: "NO_CONTROLLER", message: "No view controller available", details: nil))
        return
      }
      
      let sourceURL = URL(fileURLWithPath: filePath)
      
      // Use UIDocumentPickerViewController to let user choose where to save (fallback for < iOS 14)
      let documentPicker = self.makeDocumentPicker(forExporting: sourceURL)
      documentPicker.delegate = self
      documentPicker.modalPresentationStyle = .formSheet
      
      // Store result callback for delegate
      self.pendingDocumentPickerResult = result
      
      controller.present(documentPicker, animated: true)
    }
  }
  
  // Store pending result for document picker
  private var pendingDocumentPickerResult: FlutterResult?

  // Helper to create a document picker compatible with iOS < 14
  private func makeDocumentPicker(forExporting url: URL) -> UIDocumentPickerViewController {
    if #available(iOS 14.0, *) {
      return UIDocumentPickerViewController(forExporting: [url], asCopy: true)
    } else {
      // Legacy initializer for iOS 11-13
      return UIDocumentPickerViewController(url: url, in: .exportToService)
    }
  }
}

// MARK: - UIDocumentPickerDelegate
extension AppDelegate: UIDocumentPickerDelegate {
  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    print("✅ iOS: File saved to: \(urls.first?.path ?? "unknown")")
    pendingDocumentPickerResult?("success")
    pendingDocumentPickerResult = nil
  }
  
  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    print("⚠️ iOS: Document picker cancelled")
    pendingDocumentPickerResult?("cancelled")
    pendingDocumentPickerResult = nil
  }
}
