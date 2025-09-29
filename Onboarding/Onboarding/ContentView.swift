//
//  ContentView.swift
//  Onboarding
//
//  Created by 原田伶治 on 2025/08/20.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        OnboardingFlowView()
    }
}

struct OnboardingFlowView: View {
    @StateObject private var researchData = ResearchDataManager.shared
    @StateObject private var textManager = TextManager.shared
    @State private var step: Step = .textSelection
    @State private var selectedLanguage: LanguageOption? = nil
    @State private var level: LanguageLevel? = nil
    @State private var purposes: Set<Purpose> = []
    @State private var nickname: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    
    // バリデーション用の状態
    @State private var showNicknameError = false
    @State private var showEmailError = false
    @State private var showPasswordError = false
    
    // バリデーション コールバック
    @State private var emailValidationCallback: (() -> Bool)?
    @State private var passwordValidationCallback: (() -> Bool)?
    
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch step {
                case .textSelection:
                    TextSelectionView(onNext: {
                        researchData.selectedTextSet = textManager.currentTextSet.rawValue
                        researchData.endScreen("文言選択")
                        step = .intro1
                    })
                    .environmentObject(textManager)
                case .intro1:
                    IntroView1(onNext: {
                        researchData.endScreen("イントロ画面1")
                        step = .intro2
                    })
                    .environmentObject(textManager)
                case .intro2:
                    IntroView2(onNext: {
                        researchData.endScreen("イントロ画面2")
                        step = .intro3
                    })
                    .environmentObject(textManager)
                case .intro3:
                    IntroView3(onNext: {
                        researchData.endScreen("イントロ画面3")
                        step = .languageSelection
                    })
                    .environmentObject(textManager)
                case .languageSelection:
                    LanguageSelectionView(selected: $selectedLanguage)
                        .environmentObject(textManager)
                case .languageLevel:
                    LanguageLevelView(selected: $level)
                        .environmentObject(textManager)
                case .learningPurpose:
                    LearningPurposeView(selected: $purposes)
                        .environmentObject(textManager)
                case .nickname:
                    NicknameView(nickname: $nickname, showError: $showNicknameError)
                        .environmentObject(textManager)
                case .email:
                    EmailView(
                        email: $email, 
                        showEmailError: $showEmailError,
                        validationCallback: $emailValidationCallback
                    )
                        .environmentObject(textManager)
                case .password:
                    PasswordView(
                        password: $password, 
                        showPasswordError: $showPasswordError,
                        validationCallback: $passwordValidationCallback
                    )
                        .environmentObject(textManager)
                case .home:
                    HomeView(onTripleTap: {
                        resetFlow()
                    })
                }
            }
            .animation(.easeInOut, value: step)
            .onChange(of: step) { _, newStep in
                // 新しい画面が表示される時に時間計測を開始
                startScreenTimer(for: newStep)
            }
            
            if showsPrimaryButton {
                PrimaryButton(title: step == .password ? "アカウント作成へ進む" : "次へ") {
                    goNext()
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
        }
        .background(Color.white)
        .ignoresSafeArea(edges: .bottom)
    }
    
    private var showsPrimaryButton: Bool {
        switch step {
        case .languageSelection, .languageLevel, .learningPurpose, .nickname, .email, .password:
            return true
        default:
            return false
        }
    }
    
    private func goNext() {
        switch step {
        case .textSelection:
            step = .intro1
        case .intro1:
            step = .intro2
        case .intro2:
            step = .intro3
        case .intro3:
            step = .languageSelection
        case .languageSelection:
            if selectedLanguage != nil {
                // 言語選択データを記録
                researchData.selectedLanguage = selectedLanguage?.name ?? ""
                researchData.endScreen("言語選択")
                step = .languageLevel
            }
        case .languageLevel:
            if level != nil {
                // 言語レベルデータを記録
                researchData.selectedLevel = level?.title ?? ""
                researchData.endScreen("言語レベル")
                step = .learningPurpose
            }
        case .learningPurpose:
            if !purposes.isEmpty {
                // 学習目的データを記録
                researchData.selectedPurposes = purposes.map { $0.title }
                researchData.endScreen("学習目的")
                step = .nickname
            }
        case .nickname:
            // ニックネームのバリデーション
            if validateNickname() {
                // ニックネームデータを記録
                researchData.nickname = nickname
                researchData.endScreen("ニックネーム入力")
                step = .email
            } else {
                showNicknameError = true
                researchData.nicknameErrorCount += 1
            }
        case .email:
            // メールアドレスのバリデーション
            if emailValidationCallback?() ?? false {
                // メールアドレスデータを記録
                researchData.endScreen("メールアドレス入力")
                step = .password
            } else {
                researchData.emailErrorCount += 1
            }
        case .password:
            // パスワードのバリデーション
            if passwordValidationCallback?() ?? false {
                // パスワードデータを記録
                researchData.passwordLength = password.count
                researchData.endScreen("パスワード入力")
                researchData.endSession()
                step = .home
            } else {
                researchData.passwordErrorCount += 1
            }
        case .home:
            break
        }
    }
    
    private func validateNickname() -> Bool {
        let trimmedNickname = nickname.trimmingCharacters(in: .whitespacesAndNewlines)
        return !trimmedNickname.isEmpty && trimmedNickname.count >= 2 && trimmedNickname.count <= 20
    }
    
    private func validatePassword() -> Bool {
        // パスワードの基本バリデーション
        if password.isEmpty {
            return false
        }
        
        if password.count < 8 {
            return false
        }
        
        // 文字種のチェック
        let hasUppercase = password.range(of: "[A-Z]", options: .regularExpression) != nil
        let hasLowercase = password.range(of: "[a-z]", options: .regularExpression) != nil
        let hasNumber = password.range(of: "[0-9]", options: .regularExpression) != nil
        let hasSymbol = password.range(of: "[!@#$%^&*()_+\\-=\\[\\]{};':\"\\\\|,.<>\\/?]", options: .regularExpression) != nil
        
        return hasUppercase && hasLowercase && hasNumber && hasSymbol
    }
    
    private func validateEmail() -> Bool {
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if trimmedEmail.isEmpty {
            return false
        }
        
        // メールアドレスの形式チェック
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        
        return emailPredicate.evaluate(with: trimmedEmail)
    }
    
    
    private func resetFlow() {
        selectedLanguage = nil
        level = nil
        purposes.removeAll()
        nickname = ""
        email = ""
        password = ""
        showNicknameError = false
        showEmailError = false
        showPasswordError = false
        step = .textSelection
        
        // 新しいセッションを開始
        researchData.setupSession()
    }
    
    private func startScreenTimer(for step: Step) {
        switch step {
        case .textSelection:
            researchData.startScreen("文言選択")
        case .intro1:
            researchData.startScreen("イントロ画面1")
        case .intro2:
            researchData.startScreen("イントロ画面2")
        case .intro3:
            researchData.startScreen("イントロ画面3")
        case .languageSelection:
            researchData.startScreen("言語選択")
        case .languageLevel:
            researchData.startScreen("言語レベル")
        case .learningPurpose:
            researchData.startScreen("学習目的")
        case .nickname:
            researchData.startScreen("ニックネーム入力")
        case .email:
            researchData.startScreen("メールアドレス入力")
        case .password:
            researchData.startScreen("パスワード入力")
        case .home:
            break
        }
    }
}

enum Step {
    case textSelection
    case intro1
    case intro2
    case intro3
    case languageSelection
    case languageLevel
    case learningPurpose
    case nickname
    case email
    case password
    case home
}

#Preview {
    ContentView()
}
