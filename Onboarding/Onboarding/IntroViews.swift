import SwiftUI

struct IntroView1: View {
    let onNext: () -> Void
    @State private var showHint = false
    @State private var hintOpacity: Double = 0.0
    @EnvironmentObject var textManager: TextManager
    
    private func showHintAnimation() {
        withAnimation(.easeInOut(duration: 0.5)) {
            showHint = true
        }
        // 透明度アニメーション（繰り返し）
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                hintOpacity = 1.0
            }
        }
    }
    
    var body: some View {
        ZStack {
            // 背景画像
            Image("BackgroundImage1")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
                                .overlay(
                    // テキストオーバーレイ
                    VStack {
                        // テキストブロック全体を左寄せにする
                        HStack {
                            VStack(alignment: .leading, spacing: 8) {
                                let titleText = textManager.getText(for: .introView1).title ?? ""
                                let lines = titleText.components(separatedBy: "/").filter { !$0.isEmpty }
                                ForEach(lines, id: \.self) { line in
                                    Text(line)
                                }
                            }
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(Color(hex: "#0D1C32"))
                            
                            // 右側にスペーサーを配置してテキストを左に寄せる
                            Spacer()
                        }
                        .padding(.horizontal, 24) // 左右の余白
                        .padding(.top, 150)        // 上部の余白

                        // 下側にスペーサーを配置してテキストを上に寄せる
                        Spacer()
                    }
                )
                .overlay(alignment: .bottom) {
                    // ヒントアニメーション
                    if showHint {
                        VStack {
                            ZStack {
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 350, height: 350)
                                
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 200, height: 200)
                                
                                Text("長押しで次へ進む")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.white)
                            }
                            .opacity(hintOpacity)
                            .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: hintOpacity)
                            .offset(y: 92)
                        }
                        .padding(.horizontal, 32)
                    }
                }
        }
        .ignoresSafeArea()
        // 長押しジェスチャーの設定：0.6秒間の長押しで次の画面に遷移
        .onLongPressGesture(minimumDuration: 0.5) {
            HapticManager.shared.heavyImpact()
            onNext()
        }
        .onTapGesture {
            HapticManager.shared.lightImpact()
            showHintAnimation()
        }
        .onAppear {
            // 3秒後にヒントを表示
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                showHintAnimation()
            }
        }
    }
}

struct IntroView2: View {
    let onNext: () -> Void
    @State private var showHint = false
    @State private var hintOpacity: Double = 0.0
    @EnvironmentObject var textManager: TextManager
    
    private func showHintAnimation() {
        withAnimation(.easeInOut(duration: 0.5)) {
            showHint = true
        }
        // 透明度アニメーション（繰り返し）
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                hintOpacity = 1.0
            }
        }
    }
    
    var body: some View {
        ZStack {
            // 背景画像
            Image("BackgroundImage2")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
                .overlay(
                    // テキストオーバーレイ
                    VStack {
                        // テキストブロック全体を左寄せにする
                        HStack {
                            VStack(alignment: .leading, spacing: 8) {
                                let titleText = textManager.getText(for: .introView2).title ?? ""
                                let lines = titleText.components(separatedBy: "/").filter { !$0.isEmpty }
                                ForEach(lines, id: \.self) { line in
                                    Text(line)
                                }
                            }
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(Color(hex: "#0D1C32"))
                            
                            // 右側にスペーサーを配置してテキストを左に寄せる
                            Spacer()
                        }
                        .padding(.horizontal, 24) // 左右の余白
                        .padding(.top, 150)        // 上部の余白

                        // 下側にスペーサーを配置してテキストを上に寄せる
                        Spacer()
                    }
                )
                .overlay(alignment: .bottom) {
                    // ヒントアニメーション
                    if showHint {
                        VStack {
                            ZStack {
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 350, height: 350)
                                
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 200, height: 200)
                                
                                Text("長押しで次へ進む")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.white)
                            }
                            .opacity(hintOpacity)
                            .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: hintOpacity)
                            .offset(y: 92)
                        }
                        .padding(.horizontal, 32)
                    }
                }
        }
        .ignoresSafeArea()
        .onLongPressGesture(minimumDuration: 0.5) {
            HapticManager.shared.heavyImpact()
            onNext()
        }
        .onTapGesture {
            HapticManager.shared.lightImpact()
            showHintAnimation()
        }
        .onAppear {
            // 3秒後にヒントを表示
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                showHintAnimation()
            }
        }
    }
}

struct IntroView3: View {
    let onNext: () -> Void
    @State private var showHint = false
    @State private var hintOpacity: Double = 0.0
    @EnvironmentObject var textManager: TextManager
    
    private func showHintAnimation() {
        withAnimation(.easeInOut(duration: 0.5)) {
            showHint = true
        }
        // 透明度アニメーション（繰り返し）
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                hintOpacity = 1.0
            }
        }
    }
    
    var body: some View {
        ZStack {
            // 背景画像
            Image("BackgroundImage3")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipped()
                .overlay(
                    // テキストオーバーレイ
                    VStack {
                        // テキストブロック全体を左寄せにする
                        HStack {
                            VStack(alignment: .leading, spacing: 8) {
                                let titleText = textManager.getText(for: .introView3).title ?? ""
                                let lines = titleText.components(separatedBy: "/").filter { !$0.isEmpty }
                                ForEach(lines, id: \.self) { line in
                                    Text(line)
                                }
                            }
                            .font(.system(size: 36, weight: .heavy))
                            .foregroundColor(Color(hex: "#0D1C32"))
                            
                            // 右側にスペーサーを配置してテキストを左に寄せる
                            Spacer()
                        }
                        .padding(.horizontal, 24) // 左右の余白
                        .padding(.top, 150)        // 上部の余白

                        // 下側にスペーサーを配置してテキストを上に寄せる
                        Spacer()
                    }
                )
                .overlay(alignment: .bottom) {
                    // ヒントアニメーション
                    if showHint {
                        VStack {
                            ZStack {
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 350, height: 350)
                                
                                Circle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 200, height: 200)
                                
                                Text("長押しで次へ進む")
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.white)
                            }
                            .opacity(hintOpacity)
                            .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: hintOpacity)
                            .offset(y: 92)
                        }
                        .padding(.horizontal, 32)
                    }
                }
        }
        .ignoresSafeArea()
        .onLongPressGesture(minimumDuration: 0.5) {
            HapticManager.shared.heavyImpact()
            onNext()
        }
        .onTapGesture {
            HapticManager.shared.lightImpact()
            showHintAnimation()
        }
        .onAppear {
            // 3秒後にヒントを表示
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                showHintAnimation()
            }
        }
    }
}

#Preview{
    IntroView1 {
        // プレビュー用の空のクロージャ
    }
}
