import SwiftUI

struct HomeView: View {
    let onTripleTap: () -> Void
    @State private var showResearchData = false
    
    var body: some View {
        VStack {
            Text("ホーム画面")
                .font(.largeTitle)
                .padding()
            
            Button("研究データを確認") {
                showResearchData = true
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
        .onTapGesture(count: 3) {
            onTripleTap()
        }
        .sheet(isPresented: $showResearchData) {
            ResearchDataView()
        }
    }
}

struct ResearchDataView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var researchData = ResearchDataManager.shared
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // セッション情報
                    DataSection(title: "セッション情報") {
                        DataRow(label: "開始時刻", value: researchData.formatDisplayDate(researchData.sessionStartTime))
                        DataRow(label: "終了時刻", value: researchData.sessionEndTime != nil ? researchData.formatDisplayDate(researchData.sessionEndTime!) : "進行中")
                        DataRow(label: "総所要時間", value: researchData.formatDuration(researchData.totalDuration))
                    }
                    
                    // 各画面の滞在時間
                    DataSection(title: "画面滞在時間") {
                        DataRow(label: "文言選択", value: researchData.screenDurations["文言選択"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["文言選択"]!) : "計測中")
                        DataRow(label: "イントロ画面1", value: researchData.screenDurations["イントロ画面1"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["イントロ画面1"]!) : "計測中")
                        DataRow(label: "イントロ画面2", value: researchData.screenDurations["イントロ画面2"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["イントロ画面2"]!) : "計測中")
                        DataRow(label: "イントロ画面3", value: researchData.screenDurations["イントロ画面3"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["イントロ画面3"]!) : "計測中")
                        DataRow(label: "言語選択", value: researchData.screenDurations["言語選択"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["言語選択"]!) : "計測中")
                        DataRow(label: "言語レベル", value: researchData.screenDurations["言語レベル"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["言語レベル"]!) : "計測中")
                        DataRow(label: "学習目的", value: researchData.screenDurations["学習目的"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["学習目的"]!) : "計測中")
                        DataRow(label: "ニックネーム入力", value: researchData.screenDurations["ニックネーム入力"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["ニックネーム入力"]!) : "計測中")
                        DataRow(label: "メールアドレス入力", value: researchData.screenDurations["メールアドレス入力"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["メールアドレス入力"]!) : "計測中")
                        DataRow(label: "パスワード入力", value: researchData.screenDurations["パスワード入力"] != nil ? researchData.formatDurationSeconds(researchData.screenDurations["パスワード入力"]!) : "計測中")
                    }
                    
                    // 入力内容
                    DataSection(title: "入力内容") {
                        DataRow(label: "選択文言セット", value: researchData.selectedTextSet.isEmpty ? "未選択" : researchData.selectedTextSet)
                        DataRow(label: "選択言語", value: researchData.selectedLanguage.isEmpty ? "未選択" : researchData.selectedLanguage)
                        DataRow(label: "言語レベル", value: researchData.selectedLevel.isEmpty ? "未選択" : researchData.selectedLevel)
                        DataRow(label: "学習目的", value: researchData.selectedPurposes.isEmpty ? "未選択" : researchData.selectedPurposes.joined(separator: ", "))
                        DataRow(label: "ニックネーム", value: researchData.nickname.isEmpty ? "未入力" : researchData.nickname)
                        DataRow(label: "パスワード文字数", value: researchData.passwordLength > 0 ? "\(researchData.passwordLength)文字" : "未入力")
                    }
                    
                    // エラー情報
                    DataSection(title: "エラー情報") {
                        DataRow(label: "ニックネームエラー", value: "\(researchData.nicknameErrorCount)回")
                        DataRow(label: "メールアドレスエラー", value: "\(researchData.emailErrorCount)回")
                        DataRow(label: "メールアドレス確認エラー", value: "\(researchData.emailConfirmErrorCount)回")
                        DataRow(label: "パスワードエラー", value: "\(researchData.passwordErrorCount)回")
                        DataRow(label: "パスワード確認エラー", value: "\(researchData.passwordConfirmErrorCount)回")
                        DataRow(label: "パスワード表示切り替え", value: "\(researchData.passwordVisibilityToggleCount)回")
                    }
                    
                    // デバイス情報
                    DataSection(title: "デバイス情報") {
                        DataRow(label: "デバイス", value: researchData.deviceInfo.deviceName)
                        DataRow(label: "OS バージョン", value: "iOS \(researchData.deviceInfo.osVersion)")
                        DataRow(label: "画面解像度", value: researchData.deviceInfo.screenResolution)
                        DataRow(label: "アプリバージョン", value: researchData.deviceInfo.appVersion)
                    }
                    
                    // メタデータ
                    DataSection(title: "メタデータ") {
                        DataRow(label: "セッションID", value: researchData.sessionId)
                        DataRow(label: "ユーザーID", value: researchData.userId)
                        DataRow(label: "実験条件", value: researchData.experimentGroup)
                        DataRow(label: "データ収集日時", value: researchData.sessionEndTime != nil ? researchData.formatDisplayDate(researchData.sessionEndTime!) : researchData.formatDisplayDate(Date()))
                    }
                }
                .padding()
            }
            .navigationTitle("研究データ")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("閉じる") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct DataSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            VStack(spacing: 8) {
                content
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(8)
        }
    }
}

struct DataRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .frame(width: 120, alignment: .leading)
            
            Text(value)
                .font(.subheadline)
                .foregroundColor(.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
} 

#Preview {
    HomeView(onTripleTap: {})
}
