//
//  LiveActivityWidget.swift
//  LiveActivityWidget
//

import ActivityKit
import WidgetKit
import SwiftUI

// MARK: - Activity Attributes

struct LiveActivitiesAppAttributes: ActivityAttributes, Identifiable {

    public typealias LiveDeliveryData = ContentState

    public struct ContentState: Codable, Hashable {
    }

    var id = UUID()
}

extension LiveActivitiesAppAttributes {
    func prefixedKey(_ key: String) -> String {
        return "\(id)_\(key)"
    }
}

// MARK: - App Group

let sharedDefault = UserDefaults(
    suiteName: "group.com.abinesh.livescore"
)!

// MARK: - Helper Functions

func formatOvers(_ overs: Double) -> String {
    if overs == Double(Int(overs)) {
        return "\(Int(overs))"
    } else {
        return String(format: "%.1f", overs)
    }
}

func getBallBgColor(_ ball: String) -> Color {
    if ball == "W" {
        return Color(red: 59/255, green: 130/255, blue: 246/255) // Blue for Wicket (matching screenshot)
    }
    if ball == "6" {
        return Color(red: 139/255, green: 92/255, blue: 246/255) // Purple for Six
    }
    if ball == "4" {
        return Color.white // White for Four (matching screenshot)
    }
    return Color.gray.opacity(0.3) // Grey for Dots/Singles (matching screenshot)
}

func getBallTextColor(_ ball: String) -> Color {
    if ball == "4" {
        return Color.black // Black text on white background
    }
    return Color.white
}

// MARK: - Main Score Subview

struct MainScoreView: View {
    let matchName: String
    let statusMessage: String
    
    let indiaRuns: Int
    let indiaWickets: Int
    let indiaOvers: Double
    let indiaLogoPath: String
    
    let australiaRuns: Int
    let australiaWickets: Int
    let australiaOvers: Double
    let australiaLogoPath: String
    
    let centerLogoPath: String
    let battingTeam: String
    let recentBalls: String
    
    let bowlerName: String
    let bowlerOvers: Double
    let bowlerRuns: Int
    let bowlerWickets: Int
    
    let batter1Name: String
    let batter1Runs: Int
    let batter1Balls: Int
    let batter1IsStriker: Bool
    
    let batter2Name: String
    let batter2Runs: Int
    let batter2Balls: Int
    let batter2IsStriker: Bool
    
    var body: some View {
        let isAustraliaBatting = battingTeam.uppercased() == "AUS"
        
        return VStack(alignment: .leading, spacing: 4) {
            // Row 1: Header (ICC T20 World Cup + Disney+ Hotstar)
            HStack {
                Text(matchName.isEmpty ? "ICC T20 World Cup" : matchName)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.gray.opacity(0.8))
                Spacer()
                if !centerLogoPath.isEmpty,
                   let uiImage = UIImage(contentsOfFile: centerLogoPath) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100, height: 14)
                }
            }.padding(.bottom, 4)
            
            // Row 2: Scoreboard
            HStack(alignment: .center) {
                // Left Team: IND
                HStack(alignment: .center, spacing: 8) {
                    if !indiaLogoPath.isEmpty, let uiImage = UIImage(contentsOfFile: indiaLogoPath) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 32, height: 32)
                    }
                    VStack(alignment: .leading, spacing: 1) {
                        Text("\(indiaRuns)-\(indiaWickets)")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(.white)
                        Text("Over \(formatOvers(indiaOvers))")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.gray)
                        Text("IND")
                            .font(.system(size: 9, weight: .black))
                            .foregroundColor(.gray)
                    }
                }
                
                Spacer()
                

                Text("LIVE")
                    .font(.system(size: 10, weight: .black))
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.blue)
                    .cornerRadius(6)
                
                Spacer()
                

                HStack(alignment: .center, spacing: 8) {
                    VStack(alignment: .trailing, spacing: 1) {
                        Text("\(australiaRuns)-\(australiaWickets)")
                            .font(.system(size: 24, weight: .black))
                            .foregroundColor(.white)
                        HStack(spacing: 2) {
                            if isAustraliaBatting {
                                Image(systemName: "p.circle.fill")
                                    .font(.system(size: 10))
                                    .foregroundColor(.white)
                            }
                            Text("Over \(formatOvers(australiaOvers))")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        Text("AUS")
                            .font(.system(size: 9, weight: .black))
                            .foregroundColor(.gray)
                    }
                    if !australiaLogoPath.isEmpty, let uiImage = UIImage(contentsOfFile: australiaLogoPath) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 32, height: 32)
                    }
                }
            }
            .padding(.vertical, 2)
            
            Divider()
                .background(Color.gray.opacity(0.3))
            
            // Row 3: Stats
            HStack(alignment: .top) {
                // Bowler & Recent Balls
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 4) {
                        Text(bowlerName.isEmpty ? "J Bumrah" : bowlerName)
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                        Text(String(format: "%@-%d-%d", formatOvers(bowlerOvers), bowlerRuns, bowlerWickets))
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.gray)
                    }
                    
                    HStack(spacing: 4) {
                        ForEach(recentBalls.components(separatedBy: ","), id: \.self) { ball in
                            if !ball.isEmpty {
                                Text(ball)
                                    .font(.system(size: 8, weight: .black))
                                    .foregroundColor(getBallTextColor(ball))
                                    .frame(width: 18, height: 18)
                                    .background(getBallBgColor(ball))
                                    .clipShape(Circle())
                            }
                        }
                    }
                }
                
                Spacer()
                
                // Batsmen
                VStack(alignment: .trailing, spacing: 4) {
                    if !batter1Name.isEmpty {
                        HStack {
                            HStack(spacing: 2) {
                                if batter1IsStriker {
                                    Text("🏏")
                                        .font(.system(size: 8))
                                }
                                Text(batter1Name)
                                    .font(.system(size: 12, weight: batter1IsStriker ? .bold : .regular))
                                    .foregroundColor(.white)
                            }
                            Spacer()
                            Text("\(batter1Runs) \(batter1Balls)")
                                .font(.system(size: 12, weight: batter1IsStriker ? .bold : .semibold))
                                .foregroundColor(.white)
                        }
                        .frame(width: 140)
                    }
                    
                    if !batter2Name.isEmpty {
                        HStack {
                            HStack(spacing: 2) {
                                if batter2IsStriker {
                                    Text("🏏")
                                        .font(.system(size: 8))
                                }
                                Text(batter2Name)
                                    .font(.system(size: 12, weight: batter2IsStriker ? .bold : .regular))
                                    .foregroundColor(.white)
                            }
                            Spacer()
                            Text("\(batter2Runs) \(batter2Balls)")
                                .font(.system(size: 12, weight: batter2IsStriker ? .bold : .semibold))
                                .foregroundColor(.white)
                        }
                        .frame(width: 140)
                    }
                }
            }.padding(.top, 8)
        }
    }
}

// MARK: - Live Activity Widget Configuration

struct LiveActivityWidget: Widget {

    var body: some WidgetConfiguration {

        ActivityConfiguration(
            for: LiveActivitiesAppAttributes.self
        ) { context in

            // MARK: Lock Screen / Notification Center

            LockScreenView(
                context: context
            )
            .activityBackgroundTint(Color.black.opacity(0.9))
            .activitySystemActionForegroundColor(Color.white)

        } dynamicIsland: { context in

            let matchName = getString(context, key: "matchName")
            let statusMessage = getString(context, key: "statusMessage")
            
            let indiaRuns = getInt(context, key: "indiaRuns")
            let indiaWickets = getInt(context, key: "indiaWickets")
            let indiaOvers = getDouble(context, key: "indiaOvers")
            let indiaLogoPath = getString(context, key: "indiaLogo")
            
            let australiaRuns = getInt(context, key: "australiaRuns")
            let australiaWickets = getInt(context, key: "australiaWickets")
            let australiaOvers = getDouble(context, key: "australiaOvers")
            let australiaLogoPath = getString(context, key: "australiaLogo")
            let australiaDynamicLogoPath = getString(context, key: "australiaDynamicLogo")
            
            let centerLogoPath = getString(context, key: "centerLogo")
            let battingTeam = getString(context, key: "battingTeam")
            let recentBalls = getString(context, key: "recentBalls")
            
            let bowlerName = getString(context, key: "bowlerName")
            let bowlerOvers = getDouble(context, key: "bowlerOvers")
            let bowlerRuns = getInt(context, key: "bowlerRuns")
            let bowlerWickets = getInt(context, key: "bowlerWickets")
            
            let batter1Name = getString(context, key: "batter1Name")
            let batter1Runs = getInt(context, key: "batter1Runs")
            let batter1Balls = getInt(context, key: "batter1Balls")
            let batter1IsStriker = getBool(context, key: "batter1IsStriker")
            
            let batter2Name = getString(context, key: "batter2Name")
            let batter2Runs = getInt(context, key: "batter2Runs")
            let batter2Balls = getInt(context, key: "batter2Balls")
            let batter2IsStriker = getBool(context, key: "batter2IsStriker")

            let isAustraliaBatting = battingTeam.uppercased() == "AUS"
            let compactScore = isAustraliaBatting ? "\(australiaRuns)/\(australiaWickets)" : "\(indiaRuns)/\(indiaWickets)"
            let compactTeam = isAustraliaBatting ? "AUS" : "IND"
            let activeLogoPath = isAustraliaBatting
                ? australiaDynamicLogoPath
                : indiaLogoPath

            return DynamicIsland {

 DynamicIslandExpandedRegion(.center) {

        VStack(spacing: 4) {

            // Match name
            HStack {
                Text(
                    matchName.isEmpty
                    ? "ICC T20 World Cup"
                    : matchName
                )
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(.gray)

                Spacer()

                if !centerLogoPath.isEmpty,
                   let uiImage = UIImage(
                       contentsOfFile: centerLogoPath
                   ) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100, height: 14)
                }
            }.padding(.bottom, 4)

            // Score row
            HStack {

                // INDIA
                HStack(spacing: 6) {

                    if !indiaLogoPath.isEmpty,
                       let uiImage = UIImage(
                           contentsOfFile: indiaLogoPath
                       ) {

                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 28, height: 28)
                    }

                    VStack(
                        alignment: .leading,
                        spacing: 0
                    ) {
                        Text("\(indiaRuns)-\(indiaWickets)")
                            .font(
                                .system(
                                    size: 22,
                                    weight: .black
                                )
                            )
                            .foregroundColor(.white)

                        Text(
                            "Over \(formatOvers(indiaOvers))"
                        )
                        .font(.system(size: 10))
                        .foregroundColor(.gray)

                        Text("IND")
                            .font(
                                .system(
                                    size: 8,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.gray)
                    }
                }

                Spacer()

                // LIVE
                Text("LIVE")
                    .font(
                        .system(
                            size: 10,
                            weight: .black
                        )
                    )
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.blue)
                    .cornerRadius(6)

                Spacer()

                // AUSTRALIA
                HStack(spacing: 6) {

                    VStack(
                        alignment: .trailing,
                        spacing: 0
                    ) {
                        Text(
                            "\(australiaRuns)-\(australiaWickets)"
                        )
                        .font(
                            .system(
                                size: 22,
                                weight: .black
                            )
                        )
                        .foregroundColor(.white)

                        Text(
                            "Over \(formatOvers(australiaOvers))"
                        )
                        .font(.system(size: 10))
                        .foregroundColor(.gray)

                        Text("AUS")
                            .font(
                                .system(
                                    size: 8,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.gray)
                    }

                    if !australiaLogoPath.isEmpty,
                       let uiImage = UIImage(
                           contentsOfFile: australiaLogoPath
                       ) {

                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 28, height: 28)
                    }
                }
            }
        }
         .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .top
            )
            .padding(.horizontal, 8)
            .offset(y: -10)
    }

            } compactLeading: {
                // MARK: Compact Leading
               if !activeLogoPath.isEmpty,
                  let uiImage = UIImage(contentsOfFile: activeLogoPath) {

                   Image(uiImage: uiImage)
                       .resizable()
                       .interpolation(.high)
                       .scaledToFit()
                       .frame(width: 24, height: 24)
               } else {
                    Text(compactTeam)
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundColor(isAustraliaBatting ? .yellow : .blue)
                }
            } compactTrailing: {
                // MARK: Compact Trailing
                Text(compactScore)
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            } minimal: {
                // MARK: Minimal
                Text("🏏")
                    .font(.caption)
            }
        }
    }
}

// MARK: - Lock Screen View

struct LockScreenView: View {
    let context: ActivityViewContext<LiveActivitiesAppAttributes>

    var body: some View {
        let matchName = getString(context, key: "matchName")
        let statusMessage = getString(context, key: "statusMessage")
        
        let indiaRuns = getInt(context, key: "indiaRuns")
        let indiaWickets = getInt(context, key: "indiaWickets")
        let indiaOvers = getDouble(context, key: "indiaOvers")
        let indiaLogoPath = getString(context, key: "indiaLogo")
        
        let australiaRuns = getInt(context, key: "australiaRuns")
        let australiaWickets = getInt(context, key: "australiaWickets")
        let australiaOvers = getDouble(context, key: "australiaOvers")
        let australiaLogoPath = getString(context, key: "australiaLogo")
        
        let centerLogoPath = getString(context, key: "centerLogo")
        let battingTeam = getString(context, key: "battingTeam")
        let recentBalls = getString(context, key: "recentBalls")
        
        let bowlerName = getString(context, key: "bowlerName")
        let bowlerOvers = getDouble(context, key: "bowlerOvers")
        let bowlerRuns = getInt(context, key: "bowlerRuns")
        let bowlerWickets = getInt(context, key: "bowlerWickets")
        
        let batter1Name = getString(context, key: "batter1Name")
        let batter1Runs = getInt(context, key: "batter1Runs")
        let batter1Balls = getInt(context, key: "batter1Balls")
        let batter1IsStriker = getBool(context, key: "batter1IsStriker")
        
        let batter2Name = getString(context, key: "batter2Name")
        let batter2Runs = getInt(context, key: "batter2Runs")
        let batter2Balls = getInt(context, key: "batter2Balls")
        let batter2IsStriker = getBool(context, key: "batter2IsStriker")

        return MainScoreView(
            matchName: matchName,
            statusMessage: statusMessage,
            indiaRuns: indiaRuns,
            indiaWickets: indiaWickets,
            indiaOvers: indiaOvers,
            indiaLogoPath: indiaLogoPath,
            australiaRuns: australiaRuns,
            australiaWickets: australiaWickets,
            australiaOvers: australiaOvers,
            australiaLogoPath: australiaLogoPath,
            centerLogoPath: centerLogoPath,
            battingTeam: battingTeam,
            recentBalls: recentBalls,
            bowlerName: bowlerName,
            bowlerOvers: bowlerOvers,
            bowlerRuns: bowlerRuns,
            bowlerWickets: bowlerWickets,
            batter1Name: batter1Name,
            batter1Runs: batter1Runs,
            batter1Balls: batter1Balls,
            batter1IsStriker: batter1IsStriker,
            batter2Name: batter2Name,
            batter2Runs: batter2Runs,
            batter2Balls: batter2Balls,
            batter2IsStriker: batter2IsStriker
        )
        .padding()
    }
}

// MARK: - Context Key Getters

func getString(
    _ context: ActivityViewContext<LiveActivitiesAppAttributes>,
    key: String
) -> String {
    sharedDefault.synchronize()
    let fullKey = context.attributes.prefixedKey(key)
    if let str = sharedDefault.string(forKey: fullKey) {
        return str
    }
    if let obj = sharedDefault.object(forKey: fullKey) {
        return "\(obj)"
    }
    return ""
}

func getInt(
    _ context: ActivityViewContext<LiveActivitiesAppAttributes>,
    key: String
) -> Int {
    sharedDefault.synchronize()
    let fullKey = context.attributes.prefixedKey(key)
    if let num = sharedDefault.object(forKey: fullKey) as? NSNumber {
        return num.intValue
    }
    if let str = sharedDefault.string(forKey: fullKey), let val = Int(str) {
        return val
    }
    return sharedDefault.integer(forKey: fullKey)
}

func getDouble(
    _ context: ActivityViewContext<LiveActivitiesAppAttributes>,
    key: String
) -> Double {
    sharedDefault.synchronize()
    let fullKey = context.attributes.prefixedKey(key)
    if let num = sharedDefault.object(forKey: fullKey) as? NSNumber {
        return num.doubleValue
    }
    if let str = sharedDefault.string(forKey: fullKey), let val = Double(str) {
        return val
    }
    return sharedDefault.double(forKey: fullKey)
}

func getBool(
    _ context: ActivityViewContext<LiveActivitiesAppAttributes>,
    key: String
) -> Bool {
    sharedDefault.synchronize()
    let fullKey = context.attributes.prefixedKey(key)
    return sharedDefault.bool(forKey: fullKey)
}

func getString(
    _ context: LiveActivitiesAppAttributes.ContentState,
    key: String
) -> String {
    return ""
}

func getInt(
    _ context: LiveActivitiesAppAttributes.ContentState,
    key: String
) -> Int {
    return 0
}

func getDouble(
    _ context: LiveActivitiesAppAttributes.ContentState,
    key: String
) -> Double {
    return 0.0
}

func getBool(
    _ context: LiveActivitiesAppAttributes.ContentState,
    key: String
) -> Bool {
    return false
}

// MARK: - Preview

#Preview(
    "Live Activity",
    as: .content,
    using: LiveActivitiesAppAttributes()
) {

    LiveActivityWidget()

} contentStates: {

    LiveActivitiesAppAttributes.ContentState()
}
