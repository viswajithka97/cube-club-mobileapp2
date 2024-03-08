//
//  StopwatchDIWidgetLiveActivity.swift
//  StopwatchDIWidget
//
//  Created by Viswajith K A on 22/09/23.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct StopwatchDIWidgetAttributes: ActivityAttributes {
    public typealias stopwatchStatus = ContentState
    
    public struct ContentState: Codable, Hashable {
        var elapsedTime: Int
        var workoutName: String
        var activityName: String
        var time: String?
        var sets: String?
        var reps: String?
        var type: String?

    }
}

struct StopwatchDIWidgetLiveActivity: Widget {
    
    func getTimeString(_ seconds: Int) -> String {
        let hours = seconds / 3600
        let minutes = (seconds % 3600) / 60
        let seconds = (seconds % 3600) % 60
        
        return hours == 0 ?
                String(format: "%02d:%02d", minutes, seconds)
                : String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
    
    var body: some WidgetConfiguration {
             if #available(iOS 16.1, *) {
            
     return   ActivityConfiguration(for: StopwatchDIWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
          VStack(alignment: .leading, spacing: 5) {
    HStack {
        Image("dopamine_logo_activity")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)

       Text(activityNameIsEmpty ? "Dopamine" : context.state.activityName)
            .font(.system(size: 14, weight: .semibold))
            .foregroundColor(Color(hex: 0x6A7079))

    }

    HStack {
        Text(activityNameIsEmpty ? context.state.workoutName : context.state.activityName)
            .font(.system(size: 20, weight: .semibold))
            .foregroundColor(.white)
        Spacer()
        VStack(alignment: .trailing) {
            Text("Time")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.white)
            Text(getTimeString(context.state.elapsedTime))
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(Color(hex: 0xF4C430))
        }
    }

    if shouldDisplaySetsAndReps {
        HStack(spacing: 4) {
            if context.state.type == "Time", let unwrappedTime = context.state.time, !unwrappedTime.isEmpty {
                CustomText(content: unwrappedTime)
            } else {
                if let unwrappedReps = context.state.reps, !unwrappedReps.isEmpty {
                    CustomText(content: "\(unwrappedReps) Reps")
                }
                if let unwrappedSets = context.state.sets, !unwrappedSets.isEmpty {
                    CustomText(content: "\(unwrappedSets) Sets")
                }
            }
        }
    }
}
.padding(.horizontal, 16)
.padding(.vertical, 16)
.background(Color.black)
.cornerRadius(4)

var activityNameIsEmpty: Bool {
    let isEmpty = context.state.activityName.isEmpty
    print("Workout Name is Empty: \(isEmpty)")
    return isEmpty
}

var shouldDisplaySetsAndReps: Bool {
    let setsZero = (context.state.sets ?? "") == "0"
    let repsZero = (context.state.reps ?? "") == "0"
    return !(setsZero && repsZero)
}
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.center) {
                    VStack(alignment: .center) {
                        Text(context.state.activityName)
                        Spacer().frame(height: 24)
                        HStack {
                            Text("Time ")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.white)
                            Spacer()
                            Image(systemName: "timer")
                            Spacer().frame(width: 10)
                            Text(getTimeString(context.state.elapsedTime))
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundColor(.yellow)
                        }.padding(.horizontal)
                    }
                }
            } compactLeading: {
                Image(systemName: "timer").padding(.leading, 4)
            } compactTrailing: {
                Text(getTimeString(context.state.elapsedTime)).foregroundColor(.yellow)
                    .padding(.trailing, 4)
            } minimal: {
                Image(systemName: "timer")
                    .foregroundColor(.yellow)
                    .padding(.all, 4)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }}else{
               return StaticConfiguration(kind: "unsupportedVersion", provider: Provider()) { _ in
            Text("Unsupported iOS version")
        }
        }
    }
}

extension Color {
    init(hex: Int, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 08) & 0xff) / 255,
            blue: Double((hex >> 00) & 0xff) / 255,
            opacity: alpha
        )
    }
}

struct CustomText: View {
    var content: String
    
    var body: some View {
        Text(content)
            .font(.system(size: 14, weight: .semibold))
            .foregroundColor(Color(hex: 0x6A7079))
    }
}



struct Provider: TimelineProvider {
    typealias Entry = SimpleEntry
    
    func placeholder(in context: Context) -> SimpleEntry {
        // Placeholder entry with dummy data
        SimpleEntry(date: Date())
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date())
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        let entry = SimpleEntry(date: Date())
        let timeline = Timeline(entries: [entry], policy: .never)
        completion(timeline)
    }

    struct SimpleEntry: TimelineEntry {
        let date: Date
    }
}



