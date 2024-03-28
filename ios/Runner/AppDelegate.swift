import UIKit
import Flutter
import Foundation

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
    var dataToSend: String?
    @objc var dataHandler: ((String) -> Void)?
    
    // Setup data handler to receive data and use a FlutterResult callback
    func setupDataHandler(result: @escaping FlutterResult, vc: UIViewController) {
        dataHandler = { data in
            print("Received data in AppDelegate: \(data)")
            self.dataToSend = data
            result("\(data)")
            vc.dismiss(animated: true)
        }
    }
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // Notification center delegate setup for iOS 10 and above
        if #available(iOS 10.0, *) {
            UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
        }
        
        // Setup Flutter method channel and handle incoming method calls
        if let controller = window?.rootViewController as? FlutterViewController {
            let channel = FlutterMethodChannel(name: "flutter/dopamine", binaryMessenger: controller.binaryMessenger)
            channel.setMethodCallHandler { [weak self] call, result in
                // Handle 'start' and 'refresh' method calls
                if call.method == "weight_scan_start" || call.method == "refresh" {
                    self?.processMethodCall(call: call, result: result)
                } else {
                    result(FlutterMethodNotImplemented)
                }
            }
        }
        
        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    // Common method to process 'start' and 'refresh' method calls
    private func processMethodCall(call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard let args = call.arguments as? [String: Any],
              let age = args["age"] as? Int,
              let heightCm = args["height"] as? Int,
              let gender = args["gender"] as? Int,
              let vc = UIStoryboard(name: "sdk", bundle: nil).instantiateViewController(withIdentifier: "sdk") as? UIViewController else {
            result(FlutterError(code: "BAD_ARGS",
                                message: "Wrong arguments passed for method \(call.method)",
                                details: "Expected 'age', 'height', and 'gender'."))
            return
        }
        
        self.setupDataHandler(result: result, vc: vc)
        self.presentViewController(vc, gender: gender, age: age, heightCm: heightCm)
    }
    
    // Present a view controller with appropriate settings
    private func presentViewController(_ vc: UIViewController, gender: Int, age: Int, heightCm: Int) {
        // Check if the view controller is of type BroadcastScaleViewController
        if let viewController = vc as? BroadcastScaleViewController {
            // Pass the received arguments
            viewController.receiveDataWithgender(Int32(gender), age: Int32(age), heightCm: Int32(heightCm))
            viewController.scanBle()
        }
        
        // Present the view controller
    }
}

// Ensure you have a BroadcastScaleViewController defined somewhere in your project
// that can handle the `receiveDataWithgender(_:age:heightCm:)` and `scanBle()` methods.
