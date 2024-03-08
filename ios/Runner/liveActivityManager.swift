//
//  liveActivityManager.swift
//  Runner
//
//  Created by Viswajith K A on 22/09/23.
//


import ActivityKit
import Flutter
import Foundation

@available(iOS 16.1, *)
class LiveActivityManager {

    private var stopwatchActivity: Activity<StopwatchDIWidgetAttributes>? = nil

    private var isSupportedOSVersion: Bool {
        let requiredVersion = OperatingSystemVersion(majorVersion: 16, minorVersion: 1, patchVersion: 0)
        return ProcessInfo.processInfo.isOperatingSystemAtLeast(requiredVersion)
    }

    func startLiveActivity(data: [String: Any]?, result: FlutterResult) {
        guard isSupportedOSVersion else {
            result(FlutterError(code: "417", message: "Unsupported iOS version", details: nil))
            return
        }
        
        let attributes = StopwatchDIWidgetAttributes()
        
        if let info = data as? [String: Any] {


            let state = StopwatchDIWidgetAttributes.ContentState(
                elapsedTime: info["elapsedSeconds"] as? Int ?? 0,
                workoutName: info["workout_name"] as? String  ?? "",
                activityName: info["activity_name"] as? String  ?? "",
                time: info["time"] as? String  ?? "",
                sets: info["sets"] as? String  ?? "",
                reps: info["reps"] as? String  ?? "",
                type: info["type"] as? String  ?? ""
            )
            stopwatchActivity = try? Activity<StopwatchDIWidgetAttributes>.request(
                attributes: attributes, contentState: state, pushType: nil)
                           

        } else {
            result(FlutterError(code: "418", message: "Live activity didn't invoke", details: nil))
        }
    }

    func updateLiveActivity(data: [String: Any]?, result: FlutterResult) {
        guard isSupportedOSVersion else {
            result(FlutterError(code: "417", message: "Unsupported iOS version", details: nil))
            return
        }

        if let info = data as? [String: Any] {
            let updatedState = StopwatchDIWidgetAttributes.ContentState(
                elapsedTime: info["elapsedSeconds"] as? Int ?? 0,
                workoutName: info["workout_name"] as? String  ?? "",
                activityName: info["activity_name"] as? String  ?? "",
                time: info["time"] as? String  ?? "",
                sets: info["sets"] as? String  ?? "",
                reps: info["reps"] as? String  ?? "",
                type: info["type"] as? String  ?? ""
            
            )

            Task {
                await stopwatchActivity?.update(using: updatedState)
            }
        } else {
            result(FlutterError(code: "418", message: "Live activity didn't update", details: nil))
        }
    }

    func stopLiveActivity(result: FlutterResult) {
        guard isSupportedOSVersion else {
            result(FlutterError(code: "417", message: "Unsupported iOS version", details: nil))
            return
        }

        do {
            Task {
                await stopwatchActivity?.end(using: nil, dismissalPolicy: .immediate)
            }
        } catch {
            result(FlutterError(code: "418", message: error.localizedDescription, details: nil))
        }
    }
}

