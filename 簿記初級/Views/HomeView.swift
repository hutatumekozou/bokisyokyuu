import SwiftUI

// 共通の背景ビュー
struct QuizBackground<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            Image("LaunchBackground")
                .resizable()
                .scaledToFill()      // 画面全体を埋める
                .ignoresSafeArea()   // ノッチ裏まで

            content
        }
    }
}

struct HomeView: View {
    private var bookkeepingTopics: [QuizTopic] {
        QuizTopic.allCases.filter { $0.isBookkeeping }
    }

    private let gridColumns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        NavigationView {
            QuizBackground {
                VStack(spacing: 20) {
                    // タイトルセクション
                    VStack(spacing: 8) {
                        Text("簿記初級")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.black)

                        Text("本番テスト対策")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.black)

                        Text("各セット10問演習")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.black)
                    }
                    .padding(.top, 40)

                    // クイズボタングリッド
                    ScrollView {
                        VStack(spacing: 32) {
                            if !bookkeepingTopics.isEmpty {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("簿記初級セット")
                                        .font(.headline)
                                        .foregroundColor(.black)

                                    LazyVGrid(columns: gridColumns, spacing: 16) {
                                        ForEach(bookkeepingTopics) { topic in
                                            NavigationLink(destination: QuizView(topic: topic)) {
                                                Text(topic.title)
                                                    .font(.subheadline)
                                                    .foregroundColor(
                                                        Color(red: 0.2, green: 0.4, blue: 0.8)
                                                    )
                                                    .multilineTextAlignment(.center)
                                                    .padding(.vertical, 16)
                                                    .frame(maxWidth: .infinity)
                                                    .background(Color.white)
                                                    .cornerRadius(16)
                                                    .shadow(
                                                        color: .gray.opacity(0.3),
                                                        radius: 3,
                                                        x: 0,
                                                        y: 2
                                                    )
                                            }
                                            .buttonStyle(PlainButtonStyle())
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 24)
                    }

                    Spacer()
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                AdsManager.shared.preload()
            }
        }
    }
}

