import SwiftUI

struct NicknameView: View {
    @Binding var nickname: String
    @Binding var showError: Bool
    @State private var errorMessage = ""
    @StateObject private var researchData = ResearchDataManager.shared
    @EnvironmentObject var textManager: TextManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            let nicknameTexts = textManager.getText(for: .nickname)
            Text(nicknameTexts.title ?? "")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 16)
                .padding(.horizontal, 16)
            
            Text(nicknameTexts.subtitle ?? "")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(hex: "#0E0E0E"))
                .padding(.top, 16)
                .padding(.horizontal, 16)
            
            RoundedField(placeholder: "ニックネーム", text: $nickname, showError: showError)
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .onChange(of: nickname) { _, _ in
                    // ニックネームが変更されるたびに検証を実行する（エラーフィードバックなし）
                    _ = validateNicknameWithoutHaptic()
                }
            
            if showError {
                // 赤いバナー形式のエラー表示
                HStack {
                    Text(errorMessage)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    Spacer()
                }
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.red)
                )
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }
            
            Spacer(minLength: 0)
        }
        .onAppear {
            // 初期エラーメッセージを設定
            let nicknameTexts = textManager.getText(for: .nickname)
            errorMessage = nicknameTexts.errorMessages.first ?? "ニックネームを入力してください"
        }
    }
    
    func validateNickname() -> Bool {
        let trimmedNickname = nickname.trimmingCharacters(in: .whitespacesAndNewlines)
        let nicknameTexts = textManager.getText(for: .nickname)
        
        if trimmedNickname.isEmpty {
            errorMessage = nicknameTexts.errorMessages.first ?? "ニックネームを入力してください"
            showError = true
            HapticManager.shared.error()
            return false
        }
        
        if trimmedNickname.count < 2 {
            errorMessage = nicknameTexts.errorMessages.count > 1 ? nicknameTexts.errorMessages[1] : "2文字以上で入力してください"
            showError = true
            HapticManager.shared.error()
            return false
        }
        
        if trimmedNickname.count > 20 {
            let nicknameTexts = textManager.getText(for: .nickname)
            errorMessage = nicknameTexts.nicknameLengthErrorMessage ?? "20文字以下で入力してください"
            showError = true
            HapticManager.shared.error()
            return false
        }
        
        showError = false
        HapticManager.shared.success()
        return true
    }
    
    func validateNicknameWithoutHaptic() -> Bool {
        let trimmedNickname = nickname.trimmingCharacters(in: .whitespacesAndNewlines)
        let nicknameTexts = textManager.getText(for: .nickname)
        
        if trimmedNickname.isEmpty {
            errorMessage = nicknameTexts.errorMessages.first ?? "ニックネームを入力してください"
            showError = true
            return false
        }
        
        if trimmedNickname.count < 2 {
            errorMessage = nicknameTexts.errorMessages.count > 1 ? nicknameTexts.errorMessages[1] : "2文字以上で入力してください"
            showError = true
            return false
        }
        
        if trimmedNickname.count > 20 {
            let nicknameTexts = textManager.getText(for: .nickname)
            errorMessage = nicknameTexts.nicknameLengthErrorMessage ?? "20文字以下で入力してください"
            showError = true
            return false
        }
        
        showError = false
        return true
    }
}

struct EmailView: View {
    @Binding var email: String
    @Binding var showEmailError: Bool
    @Binding var validationCallback: (() -> Bool)?
    @State private var confirmEmail: String = ""
    @State private var showConfirmEmailError = false
    @State private var emailErrorMessage = ""
    @State private var confirmEmailErrorMessage = ""
    @StateObject private var researchData = ResearchDataManager.shared
    @EnvironmentObject var textManager: TextManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            let emailTexts = textManager.getText(for: .email)
            Text(emailTexts.title ?? "")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 16)
                .padding(.horizontal, 16)
            
            Text(emailTexts.subtitle ?? "")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(hex: "#0E0E0E"))
                .padding(.top, 16)
                .padding(.horizontal, 16)
            
            RoundedField(placeholder: "メールアドレス", text: $email, showError: showEmailError)
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .onChange(of: email) { _, _ in
                    // メールアドレスが変更されるたびに検証を実行する（エラーフィードバックなし）
                    _ = validateEmailWithoutHaptic()
                }
            
            if showEmailError {
                // 赤いバナー形式のエラー表示
                HStack {
                    Text(emailErrorMessage)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    Spacer()
                }
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.red)
                )
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }
            
            Text(emailTexts.confirmTitle ?? "メールアドレスを入力してください(再入力)")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(hex: "#0E0E0E"))
                .padding(.top, 20)
                .padding(.horizontal, 16)
            
            RoundedField(placeholder: "メールアドレス(再入力)", text: $confirmEmail, showError: showConfirmEmailError)
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .onChange(of: confirmEmail) { _, _ in
                    // 確認メールアドレスが変更されるたびに検証を実行する（エラーフィードバックなし）
                    _ = validateConfirmEmailWithoutHaptic()
                }
            
            if showConfirmEmailError {
                // 赤いバナー形式のエラー表示
                HStack {
                    Text(confirmEmailErrorMessage)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    Spacer()
                }
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.red)
                )
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }
            
            Spacer(minLength: 0)
        }
        .onAppear {
            // 画面開始時間を記録
            researchData.startScreen("email")
            // 初期エラーメッセージを設定
            let emailTexts = textManager.getText(for: .email)
            emailErrorMessage = emailTexts.errorMessages.first ?? "メールアドレスを入力してください"
            confirmEmailErrorMessage = emailTexts.emailConfirmErrorMessage ?? "メールアドレスを再入力してください"
            // バリデーションコールバックを設定
            validationCallback = validateAll
        }
        .onDisappear {
            // 画面終了時間を記録
            researchData.endScreen("email")
        }
    }
    
    func validateEmail() -> Bool {
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let emailTexts = textManager.getText(for: .email)
        
        if trimmedEmail.isEmpty {
            emailErrorMessage = emailTexts.errorMessages.first ?? "メールアドレスを入力してください"
            showEmailError = true
            HapticManager.shared.error()
            return false
        }
        
        // メールアドレスの形式チェック
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        
        if !emailPredicate.evaluate(with: trimmedEmail) {
            emailErrorMessage = emailTexts.errorMessages.count > 1 ? emailTexts.errorMessages[1] : "正しいメールアドレスの形式で入力してください"
            showEmailError = true
            HapticManager.shared.error()
            return false
        }
        
        showEmailError = false
        HapticManager.shared.success()
        return true
    }
    
    func validateEmailWithoutHaptic() -> Bool {
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let emailTexts = textManager.getText(for: .email)
        
        if trimmedEmail.isEmpty {
            emailErrorMessage = emailTexts.errorMessages.first ?? "メールアドレスを入力してください"
            showEmailError = true
            return false
        }
        
        // メールアドレスの形式チェック
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        
        if !emailPredicate.evaluate(with: trimmedEmail) {
            emailErrorMessage = emailTexts.errorMessages.count > 1 ? emailTexts.errorMessages[1] : "正しいメールアドレスの形式で入力してください"
            showEmailError = true
            return false
        }
        
        showEmailError = false
        return true
    }
    
    func validateConfirmEmail() -> Bool {
        let trimmedConfirmEmail = confirmEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        let emailTexts = textManager.getText(for: .email)
        
        if trimmedConfirmEmail.isEmpty {
            let emailTexts = textManager.getText(for: .email)
            confirmEmailErrorMessage = emailTexts.emailConfirmErrorMessage ?? "メールアドレスを再入力してください"
            showConfirmEmailError = true
            HapticManager.shared.error()
            return false
        }
        
        if email != confirmEmail {
            confirmEmailErrorMessage = emailTexts.errorMessages.count > 2 ? emailTexts.errorMessages[2] : "メールアドレスが一致しません"
            showConfirmEmailError = true
            HapticManager.shared.error()
            return false
        }
        
        showConfirmEmailError = false
        HapticManager.shared.success()
        return true
    }
    
    func validateConfirmEmailWithoutHaptic() -> Bool {
        let trimmedConfirmEmail = confirmEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        let emailTexts = textManager.getText(for: .email)
        
        if trimmedConfirmEmail.isEmpty {
            let emailTexts = textManager.getText(for: .email)
            confirmEmailErrorMessage = emailTexts.emailConfirmErrorMessage ?? "メールアドレスを再入力してください"
            showConfirmEmailError = true
            return false
        }
        
        if email != confirmEmail {
            confirmEmailErrorMessage = emailTexts.errorMessages.count > 2 ? emailTexts.errorMessages[2] : "メールアドレスが一致しません"
            showConfirmEmailError = true
            return false
        }
        
        showConfirmEmailError = false
        return true
    }
    
    func validateAll() -> Bool {
        let emailValid = validateEmail()
        let confirmValid = validateConfirmEmail()
        return emailValid && confirmValid
    }
}

struct PasswordView: View {
    @Binding var password: String
    @Binding var showPasswordError: Bool
    @Binding var validationCallback: (() -> Bool)?
    @State private var confirm: String = ""
    @State private var showConfirmError = false
    @State private var passwordErrorMessage = ""
    @State private var confirmErrorMessage = ""
    @State private var isPasswordVisible = false
    @State private var isConfirmPasswordVisible = false
    @StateObject private var researchData = ResearchDataManager.shared
    @EnvironmentObject var textManager: TextManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            let passwordTexts = textManager.getText(for: .password)
            Text(passwordTexts.title ?? "")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 16)
                .padding(.horizontal, 16)
            
            Text(passwordTexts.subtitle ?? "")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(hex: "#0E0E0E"))
                .padding(.top, 16)
                .padding(.horizontal, 16)
            
            SecureRoundedFieldWithEye(
                placeholder: "パスワード", 
                text: $password, 
                showError: showPasswordError,
                isVisible: $isPasswordVisible
            )
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .onChange(of: password) { _, _ in
                // パスワードが変更されるたびに検証を実行する（エラーフィードバックなし）
                _ = validatePasswordWithoutHaptic()
            }
            
            if showPasswordError {
                // 赤いバナー形式のエラー表示
                HStack {
                    Text(passwordErrorMessage)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    Spacer()
                }
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.red)
                )
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }
            
            Text(passwordTexts.description ?? "")
                .font(.system(size: 11))
                .foregroundColor(.black)
                .padding(.horizontal, 16)
                .padding(.top, 12)
            
            Text(passwordTexts.confirmTitle ?? "パスワードを入力してください(再入力)")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color(hex: "#0E0E0E"))
                .padding(.top, 20)
                .padding(.horizontal, 16)
            
            SecureRoundedFieldWithEye(
                placeholder: "パスワード(再入力)", 
                text: $confirm, 
                showError: showConfirmError,
                isVisible: $isConfirmPasswordVisible
            )
            .padding(.horizontal, 16)
            .padding(.top, 8)
                            .onChange(of: confirm) { _, _ in
                    // 確認パスワードが変更されるたびに検証を実行する（エラーフィードバックなし）
                    let isValid = validateConfirmPasswordWithoutHaptic()
                    if !isValid {
                        researchData.passwordConfirmErrorCount += 1
                    }
                }
            
            if showConfirmError {
                // 赤いバナー形式のエラー表示
                HStack {
                    Text(confirmErrorMessage)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    Spacer()
                }
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.red)
                )
                .padding(.horizontal, 16)
                .padding(.top, 8)
            }
            
            Spacer(minLength: 0)
        }
        .onAppear {
            // 初期エラーメッセージを設定
            let passwordTexts = textManager.getText(for: .password)
            passwordErrorMessage = passwordTexts.errorMessages.first ?? "パスワードを入力してください"
            confirmErrorMessage = passwordTexts.confirmErrorMessage ?? "パスワードを再入力してください"
            // バリデーションコールバックを設定
            validationCallback = validateAll
        }
    }
    
    func validatePassword() -> Bool {
        let passwordTexts = textManager.getText(for: .password)
        // パスワードの基本バリデーション
        if password.isEmpty {
            passwordErrorMessage = passwordTexts.errorMessages.first ?? "パスワードを入力してください"
            showPasswordError = true
            HapticManager.shared.error()
            return false
        }
        
        if password.count < 8 {
            passwordErrorMessage = passwordTexts.lengthErrorMessage ?? "8文字以上で入力してください"
            showPasswordError = true
            HapticManager.shared.error()
            return false
        }
        
        // 文字種のチェック
        let hasUppercase = password.range(of: "[A-Z]", options: .regularExpression) != nil
        let hasLowercase = password.range(of: "[a-z]", options: .regularExpression) != nil
        let hasNumber = password.range(of: "[0-9]", options: .regularExpression) != nil
        let hasSymbol = password.range(of: "[!@#$%^&*()_+\\-=\\[\\]{};':\"\\\\|,.<>\\/?]", options: .regularExpression) != nil
        
        if !hasUppercase || !hasLowercase || !hasNumber || !hasSymbol {
            passwordErrorMessage = passwordTexts.errorMessages.count > 1 ? passwordTexts.errorMessages[1] : "英大文字・英小文字・数字・記号を各1字以上含めてください"
            showPasswordError = true
            HapticManager.shared.error()
            return false
        }
        
        showPasswordError = false
        HapticManager.shared.success()
        return true
    }
    
    func validatePasswordWithoutHaptic() -> Bool {
        let passwordTexts = textManager.getText(for: .password)
        // パスワードの基本バリデーション
        if password.isEmpty {
            passwordErrorMessage = passwordTexts.errorMessages.first ?? "パスワードを入力してください"
            showPasswordError = true
            return false
        }
        
        if password.count < 8 {
            passwordErrorMessage = passwordTexts.lengthErrorMessage ?? "8文字以上で入力してください"
            showPasswordError = true
            return false
        }
        
        // 文字種のチェック
        let hasUppercase = password.range(of: "[A-Z]", options: .regularExpression) != nil
        let hasLowercase = password.range(of: "[a-z]", options: .regularExpression) != nil
        let hasNumber = password.range(of: "[0-9]", options: .regularExpression) != nil
        let hasSymbol = password.range(of: "[!@#$%^&*()_+\\-=\\[\\]{};':\"\\\\|,.<>\\/?]", options: .regularExpression) != nil
        
        if !hasUppercase || !hasLowercase || !hasNumber || !hasSymbol {
            passwordErrorMessage = passwordTexts.errorMessages.count > 1 ? passwordTexts.errorMessages[1] : "英大文字・英小文字・数字・記号を各1字以上含めてください"
            showPasswordError = true
            return false
        }
        
        showPasswordError = false
        return true
    }
    
    func validateConfirmPassword() -> Bool {
        if confirm.isEmpty {
            let passwordTexts = textManager.getText(for: .password)
            confirmErrorMessage = passwordTexts.confirmErrorMessage ?? "パスワードを再入力してください"
            showConfirmError = true
            HapticManager.shared.error()
            return false
        }
        
        if password != confirm {
            let passwordTexts = textManager.getText(for: .password)
            confirmErrorMessage = passwordTexts.mismatchErrorMessage ?? "パスワードが一致しません"
            showConfirmError = true
            HapticManager.shared.error()
            return false
        }
        
        showConfirmError = false
        HapticManager.shared.success()
        return true
    }
    
    func validateConfirmPasswordWithoutHaptic() -> Bool {
        if confirm.isEmpty {
            let passwordTexts = textManager.getText(for: .password)
            confirmErrorMessage = passwordTexts.confirmErrorMessage ?? "パスワードを再入力してください"
            showConfirmError = true
            return false
        }
        
        if password != confirm {
            let passwordTexts = textManager.getText(for: .password)
            confirmErrorMessage = passwordTexts.mismatchErrorMessage ?? "パスワードが一致しません"
            showConfirmError = true
            return false
        }
        
        showConfirmError = false
        return true
    }
    
    func validateAll() -> Bool {
        let passwordValid = validatePassword()
        let confirmValid = validateConfirmPassword()
        return passwordValid && confirmValid
    }
}

struct SecureRoundedFieldWithEye: View {
    var placeholder: String
    @Binding var text: String
    var showError: Bool = false
    @Binding var isVisible: Bool
    @StateObject private var researchData = ResearchDataManager.shared
    
    var body: some View {
        ZStack(alignment: .leading) {
            Color(hex: "#F7F7F7")
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(Color(hex: "#AFAFAF"))
                    .font(.system(size: 18))
                    .padding(.leading, 12)
            }
            
            HStack {
                if isVisible {
                    TextField("", text: $text)
                        .foregroundColor(.black)
                        .font(.system(size: 18))
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled(true)
                } else {
                    SecureField("", text: $text)
                        .foregroundColor(.black)
                        .font(.system(size: 18))
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled(true)
                }
                
                Spacer()
                
                Image(systemName: isVisible ? "eye.slash.fill" : "eye.fill")
                    .foregroundColor(Color.gray)
                    .font(.system(size: 16))
                    .padding(.trailing, 12)
                    .onTapGesture {
                        HapticManager.shared.lightImpact()
                        isVisible.toggle()
                        researchData.passwordVisibilityToggleCount += 1
                    }
            }
            .padding(.horizontal, 12)
        }
        .frame(height: 59)
        .overlay(
            RoundedRectangle(cornerRadius: 6.86)
                .stroke(showError ? Color.red : Color(.systemGray4), lineWidth: showError ? 2 : 1.372)
        )
        .clipShape(RoundedRectangle(cornerRadius: 6.86, style: .continuous))
    }
}

struct RoundedField: View {
    var placeholder: String
    @Binding var text: String
    var showError: Bool = false
    
    var body: some View {
        ZStack(alignment: .leading) {
            Color(hex: "#F7F7F7")
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(Color(hex: "#AFAFAF"))
                    .font(.system(size: 18))
                    .padding(.leading, 12)
            }
            TextField("", text: $text)
                .foregroundColor(.black)
                .font(.system(size: 18))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .padding(.horizontal, 12)
        }
        .frame(height: 59)
        .overlay(
            RoundedRectangle(cornerRadius: 6.86)
                .stroke(showError ? Color.red : Color(.systemGray4), lineWidth: showError ? 2 : 1.372)
        )
        .clipShape(RoundedRectangle(cornerRadius: 6.86, style: .continuous))
    }
}

struct SecureRoundedField: View {
    var placeholder: String
    @Binding var text: String
    var showError: Bool = false
    
    var body: some View {
        ZStack(alignment: .leading) {
            Color(hex: "#F7F7F7")
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(Color(hex: "#AFAFAF"))
                    .font(.system(size: 18))
                    .padding(.leading, 12)
            }
            SecureField("", text: $text)
                .foregroundColor(.black)
                .font(.system(size: 18))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .padding(.horizontal, 12)
        }
        .frame(height: 59)
        .overlay(
            RoundedRectangle(cornerRadius: 6.86)
                .stroke(showError ? Color.red : Color(.systemGray4), lineWidth: showError ? 2 : 1.372)
        )
        .clipShape(RoundedRectangle(cornerRadius: 6.86, style: .continuous))
    }
} 
