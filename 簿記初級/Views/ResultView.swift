import SwiftUI

struct ResultView: View {
    let topic: QuizTopic
    let correctAnswers: Int
    let totalQuestions: Int
    @Environment(\.dismiss) private var dismiss
    @Environment(\.presentationMode) var presentationMode
    
    private var scorePercentage: Double {
        Double(correctAnswers) / Double(totalQuestions) * 100
    }
    
    private var resultMessage: String {
        switch scorePercentage {
        case 81...100:
            return "素晴らしい！完璧に理解されています！\nこの調子で頑張ってください！"
        case 61...80:
            return "よくできました！\nもう少し勉強すれば満点も夢じゃありません！"
        case 41...60:
            return "まずまずの結果ですね。\n基礎をしっかり固めて再挑戦しましょう！"
        case 21...40:
            return "もう少し頑張りましょう！\n諦めずに勉強を続ければ必ず上達します！"
        default: // 0-20%
            return "大丈夫です、最初は誰でもこんなものです。\n一歩ずつ着実に学んでいきましょう！"
        }
    }
    
    private var illustrationColor: Color {
        switch scorePercentage {
        case 81...100:
            return Color.green
        case 61...80:
            return Color.blue
        case 41...60:
            return Color.orange
        case 21...40:
            return Color.purple
        default: // 0-20%
            return Color.pink
        }
    }

    private struct Feedback {
        let title: String
        let message: String
        let tips: [String]
        let accent: Color
        let symbol: String
    }

    private var feedback: Feedback {
        switch scorePercentage {
        case 90...100:
            return Feedback(
                title: "合格ライン超え！",
                message: "仕訳の筋がしっかり見えています。このまま総仕上げを。",
                tips: [
                    "弱い論点の仕訳を3回書き出して定着",
                    "計算問題は制限時間を決めて解く",
                    "模擬本試験を1セット通しで確認"
                ],
                accent: Color(red: 0.0, green: 0.55, blue: 0.3),
                symbol: "checkmark.seal.fill"
            )
        case 70..<90:
            return Feedback(
                title: "あとひと押し！",
                message: "理解は十分。ケアレスミスと時間配分を整えましょう。",
                tips: [
                    "貸借の向きを声に出しながら仕訳",
                    "減価償却・棚卸など頻出論点を復習",
                    "10問タイマー演習でリズムを作る"
                ],
                accent: Color(red: 0.05, green: 0.45, blue: 0.75),
                symbol: "sparkles"
            )
        case 50..<70:
            return Feedback(
                title: "基礎は掴めています",
                message: "仕訳パターンをもう少し反復すれば一気に伸びます。",
                tips: [
                    "借方・貸方を毎回ノートに書き分ける",
                    "勘定科目のセット暗記を5分だけ実施",
                    "間違えた問題の解説を自分の言葉で要約"
                ],
                accent: Color.orange,
                symbol: "chart.bar.doc.horizontal.fill"
            )
        case 30..<50:
            return Feedback(
                title: "積み上げ期",
                message: "まずは仕訳の型を身体に覚えさせましょう。",
                tips: [
                    "1取引=2科目の基本をノートに書く",
                    "資産・負債・純資産・収益・費用の5分類を声出し",
                    "1日10問の短時間ルーチンを作る"
                ],
                accent: Color.purple,
                symbol: "figure.run.circle.fill"
            )
        default:
            return Feedback(
                title: "ここからスタート！",
                message: "焦らず、毎日少しずつ解けば必ず積み上がります。",
                tips: [
                    "まずは用語と勘定科目を読むだけでもOK",
                    "仕訳例を見ながら同じ形で書き写す",
                    "正解よりも理解を優先してゆっくり進める"
                ],
                accent: Color(red: 0.9, green: 0.2, blue: 0.5),
                symbol: "lightbulb.fill"
            )
        }
    }
    
    var body: some View {
        QuizBackground {
            ScrollView {
                VStack(spacing: 24) {
                    VStack(spacing: 6) {
                        Text("簿記初級・結果")
                            .font(.largeTitle.weight(.bold))
                            .foregroundColor(.black)
                        Text(topic.title)
                            .font(.title3.weight(.semibold))
                            .foregroundColor(.black.opacity(0.85))
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 12)
                    
                    // スコアカード
                    VStack(spacing: 12) {
                        Text(feedback.title)
                            .font(.headline)
                            .foregroundColor(feedback.accent)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(feedback.accent.opacity(0.12))
                            .cornerRadius(12)
                        
                        HStack(alignment: .firstTextBaseline, spacing: 8) {
                            Text(String(format: "%.0f", scorePercentage))
                                .font(.system(size: 56, weight: .bold))
                                .foregroundColor(.black)
                            Text("% 正解")
                                .font(.title2.weight(.semibold))
                                .foregroundColor(.black.opacity(0.8))
                        }
                        
                        Text("\(correctAnswers) / \(totalQuestions) 問")
                            .font(.headline)
                            .foregroundColor(.black.opacity(0.8))
                        
                        ProgressView(value: scorePercentage, total: 100)
                            .tint(feedback.accent)
                            .padding(.horizontal)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.92))
                    .cornerRadius(24)
                    .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 6)
                    
                    // メッセージとイラスト
                    VStack(spacing: 18) {
                        HStack(spacing: 12) {
                            Image(systemName: feedback.symbol)
                                .font(.system(size: 26, weight: .bold))
                                .foregroundColor(feedback.accent)
                            Text(feedback.message)
                                .font(.headline)
                                .foregroundColor(.black)
                                .multilineTextAlignment(.leading)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        if let uiImage = UIImage(named: "woman_illustration") ??
                            UIImage(contentsOfFile: Bundle.main.path(forResource: "woman_illustration", ofType: "png") ?? "") ??
                            UIImage(contentsOfFile: "/Users/kukkiiboy/Desktop/Claude code/FK2QuizApp/Resources/Assets/woman_illustration.png") {
                            Image(uiImage: uiImage)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(maxWidth: 260)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(feedback.accent.opacity(0.35), lineWidth: 2)
                                )
                        } else {
                            Image(systemName: "book.fill")
                                .font(.system(size: 120))
                                .foregroundColor(illustrationColor)
                                .frame(maxWidth: .infinity)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("次の一歩")
                                .font(.subheadline.weight(.semibold))
                                .foregroundColor(.black.opacity(0.8))
                            ForEach(feedback.tips, id: \.self) { tip in
                                HStack(alignment: .top, spacing: 8) {
                                    Circle()
                                        .fill(feedback.accent.opacity(0.7))
                                        .frame(width: 8, height: 8)
                                        .padding(.top, 6)
                                    Text(tip)
                                        .font(.subheadline)
                                        .foregroundColor(.black.opacity(0.8))
                                        .multilineTextAlignment(.leading)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.94))
                    .cornerRadius(24)
                    .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 6)
                    
                    // ボタン
                    Button(action: {
                        AdsManager.shared.showInterstitialAndReturnToRoot()
                    }) {
                        Text("最初に戻る")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, minHeight: 52)
                            .background(Color(red: 0.15, green: 0.35, blue: 0.75))
                            .cornerRadius(14)
                    }
                }
                .padding()
            }
        }
        .navigationBarHidden(true)
    }
}
