import SwiftUI

struct QuizBackground<Content: View>: View {
    @ViewBuilder private let content: () -> Content
    
    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }
    
    var body: some View {
        ZStack {
            Image("LaunchBackground")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            content()
        }
    }
}
