import SwiftUI

struct LanguageSelectionView: View {
    @Binding var selected: LanguageOption?
    @EnvironmentObject var textManager: TextManager
    
    private let languages: [LanguageOption] = [
        .init(name: "英語", emoji: "🇺🇸", color: Color(hex: "#AED9FF")),
        .init(name: "韓国語", emoji: "🇰🇷"),
        .init(name: "中国語", emoji: "🇨🇳"),
        .init(name: "フランス語", emoji: "🇫🇷"),
        .init(name: "ドイツ語", emoji: "🇩🇪"),
        .init(name: "スペイン語", emoji: "🇪🇸"),
        .init(name: "ヒンディー語", emoji: "🇮🇳"),
        .init(name: "アラビア語", emoji: "🇸🇦")
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(textManager.getText(for: .languageSelection).title ?? "")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 24)
                .padding(.horizontal, 16)
            
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)], spacing: 16) {
                    ForEach(languages) { lang in
                        Button(action: {
                            HapticManager.shared.mediumImpact()
                            // 選択されたボタンを再度押した場合は選択解除
                            if selected == lang {
                                selected = nil
                            } else {
                                selected = lang
                            }
                        }) {
                            LanguageTile(option: lang, isSelected: selected == lang)
                        }
                        .buttonStyle(ChunkyButton(isSelected: selected == lang))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 96) // ボタン領域
            }
        }
    }
}

struct LanguageTile: View {
    let option: LanguageOption
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            Text(option.emoji)
                .font(.system(size: 64))
            Text(option.name)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.black)
        }
        .frame(height: 143)
        .frame(maxWidth: .infinity)
    }
}



struct LanguageOption: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let emoji: String
    let color: Color?
    
    init(name: String, emoji: String, color: Color? = nil) {
        self.name = name
        self.emoji = emoji
        self.color = color
    }
}

 

