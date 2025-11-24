// Add this method to AppDelegate.swift before the final closing brace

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
      
      // Create activity view controller (share sheet)
      let activityController = UIActivityViewController(
        activityItems: [fileURL],
        applicationActivities: nil
      )
      
      // Configure for iPad
      if let popover = activityController.popoverPresentationController {
        popover.sourceView = controller.view
        popover.sourceRect = CGRect(
          x: controller.view.bounds.midX,
          y: controller.view.bounds.midY,
          width: 0,
          height: 0
        )
        popover.permittedArrowDirections = []
      }
      
      // Present share sheet
      controller.present(activityController, animated: true) {
        print("✅ iOS: Share sheet presented for file: \(fileName)")
      }
      
      // Handle completion
      activityController.completionWithItemsHandler = { (activityType, completed, returnedItems, error) in
        if let error = error {
          result(FlutterError(code: "SHARE_FAILED", message: error.localizedDescription, details: nil))
        } else if completed {
          result("success")
        } else {
          result("cancelled")
        }
      }
    }
  }

// Also add this case to the switch statement:
case "showFileShareSheet":
  self.showFileShareSheet(call: call, result: result)