import UIKit
import Flutter


@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {

    private var liveActivityManager: AnyObject?

    override init() {
        super.init()
        if #available(iOS 16.1, *) {
            liveActivityManager = LiveActivityManager() as AnyObject
        }
    }

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {

         if #available(iOS 10.0, *) {
  UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
  }
   GeneratedPluginRegistrant.register(with: self)
 
        let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
        let diChannel = FlutterMethodChannel(name: "DI", binaryMessenger: controller.binaryMessenger)

        diChannel.setMethodCallHandler { [weak self] call, result in
    guard let self = self else {
        result(FlutterError(
            code: "UNAVAILABLE",
            message: "iOS API is unavailable",
            details: nil
        ))
        return
    }

    switch call.method {
    case "startLiveActivity", "updateLiveActivity", "stopLiveActivity":
        if #available(iOS 16.1, *) {
            guard let liveActivityManager = self.liveActivityManager as? LiveActivityManager else {
                result(FlutterError(
                    code: "INVALID_MANAGER",
                    message: "LiveActivityManager is not available or invalid",
                    details: nil
                ))
                return
            }
            
            // Switch again for specific functionality
            switch call.method {
            case "startLiveActivity":
                liveActivityManager.startLiveActivity(
                    data: call.arguments as? Dictionary<String,Any>,
                    result: result)
                
            case "updateLiveActivity":
                liveActivityManager.updateLiveActivity(
                    data: call.arguments as? Dictionary<String,Any>,
                    result: result)
                
            case "stopLiveActivity":
                liveActivityManager.stopLiveActivity(result: result)
                
            default:
                // Shouldn't actually reach here since it's handled by the outer switch
                result(FlutterMethodNotImplemented)
            }
        } else {
            result(FlutterError(
                code: "UNSUPPORTED_VERSION",
                message: "LiveActivityManager is not supported on this iOS version",
                details: nil
            ))
        }

    default:
        result(FlutterMethodNotImplemented)
    }


}

         
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
