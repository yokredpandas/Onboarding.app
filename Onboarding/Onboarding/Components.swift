import SwiftUI

struct PrimaryButton: View {
    var title: String
    var action: () -> Void
    
    var body: some View {
        Button(action: {
            HapticManager.shared.mediumImpact()
            action()
        }) {
            Text(title)
                .font(.system(size: 20))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color(hex: "#207BCA"))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
        .shadow(color: Color.black.opacity(0.1), radius: 0, x: 0, y: 0)
    }
}

// 3D風の厚みのあるボタンスタイルを定義する構造体
struct ChunkyButton: ButtonStyle {
    // Viewから受け取る選択状態
    let isSelected: Bool

    func makeBody(configuration: Configuration) -> some View {
        // 色の定義は変更なし
        let normalStrokeColor = Color(hex: "B6B6B6")
        let normalFillColor = Color(hex: "FFFFFF")
        let selectedStrokeColor = Color(hex: "207BCA")
        let selectedFillColor = Color(hex: "AED9FF")
        
        configuration.label
            .background {
                ZStack {
                    // 下のレイヤー（影のように見える部分）
                    RoundedRectangle(cornerRadius: 7.1)
                        // まずは指定の色で塗りつぶすだけ
                        .fill(isSelected ? selectedStrokeColor : normalStrokeColor)
                        // overlayを使って、塗りつぶした図形の上に枠線を描画する
                        .overlay(
                            RoundedRectangle(cornerRadius: 7.1)
                                .stroke(isSelected ? Color(hex: "207BCA") : Color(hex: "B6B6B6"), lineWidth: 1.42)
                        )
                        .offset(y: configuration.isPressed ? 0 : 6)

                    // 上のレイヤー（ボタンの表面）
                    RoundedRectangle(cornerRadius: 7.1)
                        // こちらも同様に、まず塗りつぶす
                        .fill(isSelected ? selectedFillColor : normalFillColor)
                        // overlayで枠線を上に重ねる
                        .overlay(
                            RoundedRectangle(cornerRadius: 7.1)
                                .stroke(isSelected ? Color(hex: "207BCA") : Color(hex: "B6B6B6"), lineWidth: 1.42)
                        )
                }
            }
            .offset(y: configuration.isPressed ? 6 : 0)
    }
}

// MARK: - Utils

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255, opacity: Double(a) / 255)
    }
} 