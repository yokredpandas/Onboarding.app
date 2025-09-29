import SwiftUI

class TextManager: ObservableObject {
    static let shared = TextManager()
    @Published var currentTextSet: TextSet = .t1
    
    private init() {}
    
    enum TextSet: String, CaseIterable {
        case t1 = "T1"
        case t2 = "T2"
        case t3 = "T3"
        case t4 = "T4"
        
        var displayName: String {
            return self.rawValue
        }
    }
    
    func getText(for screen: Screen) -> ScreenTexts {
        switch currentTextSet {
        case .t1:
            return getT1Texts(for: screen)
        case .t2:
            return getT2Texts(for: screen)
        case .t3:
            return getT3Texts(for: screen)
        case .t4:
            return getT4Texts(for: screen)
        }
    }
    
    func setTextSet(_ textSet: TextSet) {
        currentTextSet = textSet
    }
}

enum Screen {
    case introView1
    case introView2
    case introView3
    case languageSelection
    case languageLevel
    case learningPurpose
    case nickname
    case email
    case password
}

struct ScreenTexts {
    let title: String?
    let subtitle: String?
    let description: String?
    let errorMessages: [String]
    let confirmTitle: String?
    let lengthErrorMessage: String?
    let confirmErrorMessage: String?
    let mismatchErrorMessage: String?
    let nicknameLengthErrorMessage: String?
    let emailConfirmErrorMessage: String?
    
    init(title: String? = nil, subtitle: String? = nil, description: String? = nil, errorMessages: [String] = [], confirmTitle: String? = nil, lengthErrorMessage: String? = nil, confirmErrorMessage: String? = nil, mismatchErrorMessage: String? = nil, nicknameLengthErrorMessage: String? = nil, emailConfirmErrorMessage: String? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.description = description
        self.errorMessages = errorMessages
        self.confirmTitle = confirmTitle
        self.lengthErrorMessage = lengthErrorMessage
        self.confirmErrorMessage = confirmErrorMessage
        self.mismatchErrorMessage = mismatchErrorMessage
        self.nicknameLengthErrorMessage = nicknameLengthErrorMessage
        self.emailConfirmErrorMessage = emailConfirmErrorMessage
    }
}

// MARK: - T1 Texts (Original)
extension TextManager {
    private func getT1Texts(for screen: Screen) -> ScreenTexts {
        switch screen {
        case .introView1:
            return ScreenTexts(title: "ネイティブの発音を/練習できる/英会話アプリです")
        case .introView2:
            return ScreenTexts(title: "ネイティブ話者と/AIの両立で気軽に/会話できます")
        case .introView3:
            return ScreenTexts(title: "1日3分から/スキマ時間で続きます")
        case .languageSelection:
            return ScreenTexts(title: "どのような言語を学びたいですか？")
        case .languageLevel:
            return ScreenTexts(title: "あなたの言語レベルを教えてください")
        case .learningPurpose:
            return ScreenTexts(title: "学習の目的を教えてください")
        case .nickname:
            return ScreenTexts(
                title: "新規アカウントの作成",
                subtitle: "ニックネームを入力してください",
                errorMessages: ["ニックネームを入力してください", "2文字以上で入力してください"],
                nicknameLengthErrorMessage: "20文字以下で入力してください"
            )
        case .email:
            return ScreenTexts(
                title: "新規アカウントの作成",
                subtitle: "メールアドレスを入力してください",
                errorMessages: ["メールアドレスを入力してください", "正しいメールアドレスの形式で入力してください", "メールアドレスが一致しません"],
                confirmTitle: "メールアドレスを入力してください(再入力)",
                emailConfirmErrorMessage: "メールアドレスを再入力してください"
            )
        case .password:
            return ScreenTexts(
                title: "新規アカウントの作成",
                subtitle: "パスワードを入力してください",
                description: "8文字以上、英大文字・英小文字・数字・記号を各1字以上含め、半角で入力してください。",
                errorMessages: [
                    "パスワードを入力してください",
                    "英大文字・英小文字・数字・記号を各1字以上含めてください",
                    "パスワードが一致しません"
                ],
                confirmTitle: "パスワードを入力してください(再入力)",
                lengthErrorMessage: "8文字以上で入力してください",
                confirmErrorMessage: "パスワードを再入力してください",
                mismatchErrorMessage: "パスワードが一致しません"
            )
        }
    }
}

// MARK: - T2 Texts (Alternative Version 1)
extension TextManager {
    private func getT2Texts(for screen: Screen) -> ScreenTexts {
        switch screen {
        case .introView1:
            return ScreenTexts(title: "ネイティブ発音を/サクッと練習できる/英会話アプリ")
        case .introView2:
            return ScreenTexts(title: "ネイティブ＆AIで、/いつでも気軽に/おしゃべり")
        case .introView3:
            return ScreenTexts(title: "1日3分から。/スキマ時間で/コツコツ続けよう")
        case .languageSelection:
            return ScreenTexts(title: "どの言語から始める？")
        case .languageLevel:
            return ScreenTexts(title: "いまの言語レベルを教えてね")
        case .learningPurpose:
            return ScreenTexts(title: "どんな目的で学びたい？")
        case .nickname:
            return ScreenTexts(
                title: "アカウントを作ろう",
                subtitle: "ニックネームを入力してね",
                errorMessages: ["ニックネームを入れてね", "2文字以上にしよう"],
                nicknameLengthErrorMessage: "20文字以下にしてね"
            )
        case .email:
            return ScreenTexts(
                title: "アカウントを作ろう",
                subtitle: "メールアドレスを入力してね",
                errorMessages: ["メールアドレスを入れてね", "正しい形式で入力しよう", "メールアドレスが一致していないみたい"],
                confirmTitle: "メールアドレスを入力してね(再入力)",
                emailConfirmErrorMessage: "メールアドレスを再入力してね"
            )
        case .password:
            return ScreenTexts(
                title: "アカウントを作ろう",
                subtitle: "パスワードを入力してね。",
                description: "8文字以上で、英大文字・英小文字・数字・記号を各1字以上。半角でOK",
                errorMessages: [
                    "パスワードを入力してね",
                    "英大文字・英小文字・数字・記号を各1字以上入れよう",
                    "パスワードが一致していないみたい"
                ],
                confirmTitle: "パスワードを入力してね(再入力)",
                lengthErrorMessage: "8文字以上で入力してね",
                confirmErrorMessage: "パスワードを再入力してね",
                mismatchErrorMessage: "パスワードが一致していないみたい"
            )
        }
    }
}

// MARK: - T3 Texts (Alternative Version 2)
extension TextManager {
    private func getT3Texts(for screen: Screen) -> ScreenTexts {
        switch screen {
        case .introView1:
            return ScreenTexts(title: "ネイティブ発音の練習。/英会話アプリ。")
        case .introView2:
            return ScreenTexts(title: "ネイティブ×AI。/気軽な会話。")
        case .introView3:
            return ScreenTexts(title: "1日3分。/スキマ時間で継続。")
        case .languageSelection:
            return ScreenTexts(title: "学習言語を選択。")
        case .languageLevel:
            return ScreenTexts(title: "言語レベルを選択。")
        case .learningPurpose:
            return ScreenTexts(title: "学習目的を選択。")
        case .nickname:
            return ScreenTexts(
                title: "新規アカウント作成",
                subtitle: "ニックネームを入力",
                errorMessages: ["ニックネーム未入力", "2文字以上"],
                nicknameLengthErrorMessage: "20文字以下"
            )
        case .email:
            return ScreenTexts(
                title: "新規アカウント作成",
                subtitle: "メールアドレスを入力",
                errorMessages: ["メールアドレス未入力", "形式エラー", "メールアドレス不一致"],
                confirmTitle: "メールアドレスを入力(再入力)",
                emailConfirmErrorMessage: "メールアドレス再入力"
            )
        case .password:
            return ScreenTexts(
                title: "新規アカウント作成",
                subtitle: "パスワードを入力",
                description: "半角8文字以上。英大文字・英小文字・数字・記号 各1字。",
                errorMessages: [
                    "パスワード未入力",
                    "要件未満（英大文字/英小文字/数字/記号 各1字）",
                    "パスワード不一致"
                ],
                confirmTitle: "パスワードを入力(再入力)",
                lengthErrorMessage: "8文字以上",
                confirmErrorMessage: "パスワード再入力",
                mismatchErrorMessage: "パスワード不一致"
            )
        }
    }
}

// MARK: - T4 Texts (Alternative Version 3)
extension TextManager {
    private func getT4Texts(for screen: Screen) -> ScreenTexts {
        switch screen {
        case .introView1:
            return ScreenTexts(title: "ネイティブの発音を/練習していただける/英会話アプリです。")
        case .introView2:
            return ScreenTexts(title: "ネイティブ話者とAIを併用し、/気軽に会話を/お試しいただけます。")
        case .introView3:
            return ScreenTexts(title: "1日3分から/スキマ時間でも/ご継続いただけます。")
        case .languageSelection:
            return ScreenTexts(title: "学習をご希望の言語をお選びください。")
        case .languageLevel:
            return ScreenTexts(title: "お客様の言語レベルをお聞かせください。")
        case .learningPurpose:
            return ScreenTexts(title: "学習の目的をお選びください。")
        case .nickname:
            return ScreenTexts(
                title: "新規アカウントの作成",
                subtitle: "ニックネームをご入力ください。",
                errorMessages: ["ニックネームをご入力ください", "2文字以上でご入力ください"],
                nicknameLengthErrorMessage: "20文字以下でご入力ください"
            )
        case .email:
            return ScreenTexts(
                title: "新規アカウントの作成",
                subtitle: "メールアドレスをご入力ください。",
                errorMessages: ["メールアドレスをご入力ください", "正しいメールアドレスの形式でご入力ください", "メールアドレスが一致していません"],
                confirmTitle: "メールアドレスをご入力ください(再入力)",
                emailConfirmErrorMessage: "メールアドレスを再度ご入力ください"
            )
        case .password:
            return ScreenTexts(
                title: "新規アカウントの作成",
                subtitle: "パスワードをご入力ください。",
                description: "8文字以上で、英大文字・英小文字・数字・記号を各1字以上含め、半角でご入力ください。",
                errorMessages: [
                    "パスワードをご入力ください。",
                    "英大文字・英小文字・数字・記号を各1文字以上ご使用ください。",
                    "パスワードが一致しておりません。"
                ],
                confirmTitle: "パスワードをご入力ください(再入力)",
                lengthErrorMessage: "8文字以上でご入力ください",
                confirmErrorMessage: "パスワードを再度ご入力ください",
                mismatchErrorMessage: "パスワードが一致しておりません"
            )
        }
    }
} 
