// Add this to your AppDelegate.swift

// First, add this case to the switch statement in ios_download_channel:
case "showImageDownloadOptions":
  self.showImageDownloadOptions(call: call, result: result)

// Then add these methods before the final closing brace of the AppDelegate class:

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
  
  UIImageWriteToSavedPhotosAlbum(image, self, #selector(image(_:didFinishSavingWithError:contextInfo:)), UnsafeMutableRawPointer(Unmanaged.passRetained(FlutterResultWrapper(result)).toOpaque()))
}

@objc private func image(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeRawPointer) {
  let wrapper = Unmanaged<FlutterResultWrapper>.fromOpaque(contextInfo).takeRetainedValue()
  DispatchQueue.main.async {
    if let error = error {
      wrapper.result(FlutterError(code: "SAVE_FAILED", message: error.localizedDescription, details: nil))
    } else {
      wrapper.result("success")
    }
  }
}

private func saveImageToFiles(filePath: String, fileName: String, result: @escaping FlutterResult) {
  do {
    let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    let destinationURL = documentsPath.appendingPathComponent(fileName)
    
    // Copy file to Documents directory
    if FileManager.default.fileExists(atPath: destinationURL.path) {
      try FileManager.default.removeItem(at: destinationURL)
    }
    try FileManager.default.copyItem(atPath: filePath, to: destinationURL)
    
    result("success")
  } catch {
    result(FlutterError(code: "SAVE_FAILED", message: error.localizedDescription, details: nil))
  }
}

// Add this helper class after the AppDelegate class:
class FlutterResultWrapper {
  let result: FlutterResult
  
  init(_ result: @escaping FlutterResult) {
    self.result = result
  }
}