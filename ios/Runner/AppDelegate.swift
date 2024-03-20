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
                guard call.method == "start" else {
                    result(FlutterMethodNotImplemented)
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
                self?.presentViewController(vc)
            }
        }
        
        GeneratedPluginRegistrant.register(with: self)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    // Present a view controller with appropriate settings
    private func presentViewController(_ vc: UIViewController) {
//        vc.modalPresentationStyle = .popover 
        // Consider adjusting for different devices or presentations
        
        // Special handling if the view controller is of type BroadcastScaleViewController
        if let viewController = vc as? BroadcastScaleViewController {
           viewController.receiveDataWithgender(1, age: 18, heightCm: 170)
           viewController.scanBle()
            
            
        }
        
        // Present the view controller
//        self.window?.rootViewController?.present(vc, animated: true, completion: nil)
    }
}
