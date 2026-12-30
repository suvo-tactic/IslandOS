import SwiftUI

enum IslandOSTheme {
    static let background = Color(red: 8/255, green: 10/255, blue: 18/255)
    static let panel = Color(red: 22/255, green: 21/255, blue: 42/255)
    static let purple = Color(red: 168/255, green: 85/255, blue: 247/255)
    static let cyan = Color(red: 34/255, green: 211/255, blue: 238/255)
    static let muted = Color.white.opacity(0.58)
}

struct NeonCard<Content: View>: View {
    var tint: Color = IslandOSTheme.purple
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(LinearGradient(colors: [IslandOSTheme.panel, Color.black.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .overlay {
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(tint.opacity(0.35), lineWidth: 1)
                    }
                    .shadow(color: tint.opacity(0.12), radius: 18, y: 8)
            }
    }
}
