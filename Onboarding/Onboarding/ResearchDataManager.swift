import Foundation
import SwiftUI

class ResearchDataManager: ObservableObject {
    static let shared = ResearchDataManager()
    
    // セッション情報
    @Published var sessionStartTime: Date = Date()
    @Published var sessionEndTime: Date?
    @Published var sessionId: String = ""
    @Published var userId: String = ""
    @Published var experimentGroup: String = "グループA"
    
    // 画面滞在時間
    @Published var screenStartTimes: [String: Date] = [:]
    @Published var screenDurations: [String: TimeInterval] = [:]
    
    // 入力内容
    @Published var selectedTextSet: String = ""
    @Published var selectedLanguage: String = ""
    @Published var selectedLevel: String = ""
    @Published var selectedPurposes: [String] = []
    @Published var nickname: String = ""
    @Published var passwordLength: Int = 0
    
    // エラー情報
    @Published var nicknameErrorCount: Int = 0
    @Published var emailErrorCount: Int = 0
    @Published var emailConfirmErrorCount: Int = 0
    @Published var passwordErrorCount: Int = 0
    @Published var passwordConfirmErrorCount: Int = 0
    @Published var passwordVisibilityToggleCount: Int = 0
    
    // デバイス情報
    @Published var deviceInfo: DeviceInfo = DeviceInfo()
    
    private init() {
        setupSession()
    }
    
    func setupSession() {
        sessionStartTime = Date()
        sessionEndTime = nil
        sessionId = "session_\(formatDate(sessionStartTime))"
        userId = "user_\(formatDate(sessionStartTime))_001"
        experimentGroup = ["グループA", "グループB", "グループC"].randomElement() ?? "グループA"
        
        // データをリセット
        screenStartTimes.removeAll()
        screenDurations.removeAll()
        selectedTextSet = ""
        selectedLanguage = ""
        selectedLevel = ""
        selectedPurposes.removeAll()
        nickname = ""
        passwordLength = 0
        nicknameErrorCount = 0
        emailErrorCount = 0
        emailConfirmErrorCount = 0
        passwordErrorCount = 0
        passwordConfirmErrorCount = 0
        passwordVisibilityToggleCount = 0
    }
    
    // 画面開始時間を記録
    func startScreen(_ screenName: String) {
        screenStartTimes[screenName] = Date()
    }
    
    // 画面終了時間を記録
    func endScreen(_ screenName: String) {
        guard let startTime = screenStartTimes[screenName] else { return }
        let duration = Date().timeIntervalSince(startTime)
        screenDurations[screenName] = duration
    }
    
    // セッション終了
    func endSession() {
        sessionEndTime = Date()
    }
    
    // 総所要時間を取得
    var totalDuration: TimeInterval {
        guard let endTime = sessionEndTime else {
            return Date().timeIntervalSince(sessionStartTime)
        }
        return endTime.timeIntervalSince(sessionStartTime)
    }
    
    // フォーマットされた時間文字列を取得
    func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        if minutes > 0 {
            return "\(minutes)分\(seconds)秒"
        } else {
            return "\(seconds)秒"
        }
    }
    
    // フォーマットされた時間文字列（秒のみ）を取得
    func formatDurationSeconds(_ duration: TimeInterval) -> String {
        return String(format: "%.1f秒", duration)
    }
    
    // 日付フォーマット
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd_HHmmss"
        return formatter.string(from: date)
    }
    
    // 表示用日付フォーマット
    func formatDisplayDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return formatter.string(from: date)
    }
}

struct DeviceInfo {
    let deviceName: String = UIDevice.current.model
    let osVersion: String = UIDevice.current.systemVersion
    let screenResolution: String = "\(Int(UIScreen.main.bounds.width)) x \(Int(UIScreen.main.bounds.height))"
    let appVersion: String = "1.0.0"
} 