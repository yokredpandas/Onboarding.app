import SwiftUI

struct LearningPurposeView: View {
    @Binding var selected: Set<Purpose>
    @EnvironmentObject var textManager: TextManager
    
    private let all: [Purpose] = Purpose.allCases
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(textManager.getText(for: .learningPurpose).title ?? "")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.black)
                .padding(.top, 24)
                .padding(.horizontal, 16)
            
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(all, id: \.self) { p in
                        Button(action: {
                            HapticManager.shared.mediumImpact()
                            if selected.contains(p) {
                                selected.remove(p)
                            } else {
                                selected.insert(p)
                            }
                        }) {
                            PurposeTile(title: p.title, isSelected: selected.contains(p))
                        }
                        .buttonStyle(ChunkyButton(isSelected: selected.contains(p)))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .padding(.bottom, 96)
            }
        }
    }
}

struct PurposeTile: View {
    let title: String
    let isSelected: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                .font(.system(size: 20))
                .foregroundColor(isSelected ? Color(hex: "#207BCA") : Color.gray)
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(.black)
            Spacer()
        }
        .padding(.horizontal, 16)
        .frame(height: 47)
        .frame(maxWidth: .infinity)
    }
}



enum Purpose: CaseIterable, Hashable {
    case travel, workDaily, meeting, career, exam, dailyTalk, listening, entertainment
    
    var title: String {
        switch self {
        case .travel: return "旅行・観光で困らないため"
        case .workDaily: return "仕事で使うから（日常業務・やり取り）"
        case .meeting: return "会議・プレゼン・交渉のため"
        case .career: return "就職・転職・昇進に備えるため"
        case .exam: return "資格試験対策（TOEIC／英検など)"
        case .dailyTalk: return "友人・パートナーとの日常会話を楽しむため"
        case .listening: return "発音・リスニングを集中的に伸ばしたい"
        case .entertainment: return "ドラマ／音楽／ゲームなどを原語で楽しみたい"
        }
    }
} 