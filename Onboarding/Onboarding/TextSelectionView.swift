import SwiftUI

struct TextSelectionView: View {
    @StateObject private var textManager = TextManager.shared
    let onNext: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            // タイトル
            Text("文言バージョンを選択してください")
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 60)
                .padding(.horizontal, 24)
            
            // 説明テキスト
            Text("各ボタンを押すとアプリ内の文言が切り替わります")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(Color(hex: "#666666"))
                .padding(.top, 16)
                .padding(.horizontal, 24)
            
            Spacer()
            
            // ボタンエリア
            VStack(spacing: 20) {
                ForEach(TextManager.TextSet.allCases, id: \.self) { textSet in
                    Button(action: {
                        HapticManager.shared.mediumImpact()
                        textManager.setTextSet(textSet)
                    }) {
                        TextSetButton(
                            title: textSet.displayName,
                            isSelected: textManager.currentTextSet == textSet,
                            previewText: getPreviewText(for: textSet)
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 24)
            
            Spacer()
            
            // 次へボタン
            Button(action: {
                HapticManager.shared.heavyImpact()
                onNext()
            }) {
                Text("選択完了")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(Color(hex: "#207BCA"))
                    .cornerRadius(12)
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.horizontal, 24)
            .padding(.bottom, 40)
        }
        .background(Color.white)
        .environmentObject(textManager)
    }
    
    private func getPreviewText(for textSet: TextManager.TextSet) -> String {
        // プレビュー用に直接文言を取得
        switch textSet {
        case .t1:
            return "ネイティブの発音を/練習できる/英会話アプリです"
        case .t2:
            return "ネイティブ発音を/サクッと練習できる/英会話アプリ"
        case .t3:
            return "ネイティブ発音の練習。/英会話アプリ。"
        case .t4:
            return "ネイティブの発音を/練習していただける/英会話アプリです。"
        }
    }
}

struct TextSetButton: View {
    let title: String
    let isSelected: Bool
    let previewText: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                // タイトル
                Text(title)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(isSelected ? .white : .black)
                
                Spacer()
            }
            
            // プレビューテキスト
            Text(previewText)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(isSelected ? Color.white.opacity(0.9) : Color(hex: "#666666"))
                .multilineTextAlignment(.leading)
                .lineLimit(2)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isSelected ? Color(hex: "#207BCA") : Color(hex: "#F7F7F7"))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.clear : Color(hex: "#E0E0E0"), lineWidth: 1)
        )
        .scaleEffect(isSelected ? 1.02 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

#Preview {
    TextSelectionView {
        // プレビュー用の空のクロージャ
    }
} 