import SwiftUI

struct LanguageLevelView: View {
    @Binding var selected: LanguageLevel?
    @EnvironmentObject var textManager: TextManager
    
    private let rows: [LanguageLevel] = [
        .zero, .phraseOnly, .easyChat, .dailyOK, .workStudy, .nuance
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(textManager.getText(for: .languageLevel).title ?? "")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 24)
                .padding(.horizontal, 16)
            
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(rows, id: \.self) { level in
                        Button(action: {
                            HapticManager.shared.mediumImpact()
                            // 選択されたボタンを再度押した場合は選択解除
                            if selected == level {
                                selected = nil
                            } else {
                                selected = level
                            }
                        }) {
                            LanguageLevelTile(level: level, isSelected: selected == level)
                        }
                        .buttonStyle(ChunkyButton(isSelected: selected == level))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 96) // ボタン領域
            }
        }
    }
}

struct LanguageLevelTile: View {
    let level: LanguageLevel
    let isSelected: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            // SF Symbolsアイコン - 選択状態に応じて変化
            Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 20))
                .foregroundColor(isSelected ? Color(hex: "#207BCA") : Color.gray)
                .frame(width: 24, height: 24)
            
            Text(level.title)
                .font(.system(size: 16))
                .foregroundColor(.black)
            Spacer()
        }
        .padding(.horizontal, 16)
        .frame(height: 47)
        .frame(maxWidth: .infinity)
    }
}

enum LanguageLevel: Hashable {
    case zero, phraseOnly, easyChat, dailyOK, workStudy, nuance
    
    var title: String {
        switch self {
        case .zero: return "ゼロから始めたい"
        case .phraseOnly: return "決まり文句はわかる"
        case .easyChat: return "簡単なやり取りはできる"
        case .dailyOK: return "日常会話はほぼ困らない"
        case .workStudy: return "仕事や学業でも使える"
        case .nuance: return "細かなニュアンスまで伝え合える"
        }
    }
    
    var iconName: String {
        switch self {
        case .zero: return "checkmark.circle.fill"
        case .phraseOnly: return "circle"
        case .easyChat: return "circle"
        case .dailyOK: return "circle"
        case .workStudy: return "circle"
        case .nuance: return "circle"
        }
    }
} 