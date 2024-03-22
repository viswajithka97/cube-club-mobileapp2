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
            // vc.dismiss(animated: true)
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
                guard call.method == "start" else {
                    result(FlutterMethodNotImplemented)
                    return
                }

                 // Extract age, height, and gender from the method call arguments
            guard let args = call.arguments as? [String: Any],
                  let age = args["age"] as? Int,
                  let heightCm = args["height"] as? Int,
                  let gender = args["gender"] as? Int,
                  let vc = UIStoryboard(name: "sdk", bundle: nil).instantiateViewController(withIdentifier: "sdk") as? BroadcastScaleViewController else {
                result(FlutterError(code: "BAD_ARGS",
                                    message: "Wrong arguments passed for method \(call.method)",
                                    details: "Expected 'age', 'height', and 'gender'."))
                return
            }
                
                // Attempt to instantiate the view controller from the 'sdk' storyboard
                guard let vc = UIStoryboard(name: "sdk", bundle: nil).instantiateViewController(withIdentifier: "sdk") as? UIViewController else {
                    print("Could not instantiate view controller with identifier 'sdk' from storyboard 'sdk'")
                    result(FlutterError(code: "UNAVAILABLE",
                                        message: "Unable to find the view controller",
                                        details: nil))
                    return
                }
                
                self?.setupDataHandler(result: result, vc: vc)
// This is where you're likely encountering the "missing argument labels" error
self?.presentViewController(vc, gender: gender, age: age, heightCm: heightCm)
            }
        }
        
        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    // Present a view controller with appropriate settings
    private func presentViewController(_ vc: UIViewController, gender: Int, age: Int, heightCm: Int) {
    // If the view controller is of type BroadcastScaleViewController, handle it specially
    if let viewController = vc as? BroadcastScaleViewController {
        // Pass the received arguments
    viewController.receiveDataWithgender(Int32(gender), age: Int32(age), heightCm: Int32(heightCm))
        viewController.scanBle()
    }
    
    // Present the view controller
}

}
