import SwiftUI

struct ContentView: View {
    @State private var isExpanded = false
    @State private var glow = false

    var body: some View {
        ZStack {
            Color(red: 0.045, green: 0.055, blue: 0.09)
                .ignoresSafeArea()

            Circle()
                .fill(.purple.opacity(0.30))
                .frame(width: 260, height: 260)
                .blur(radius: 70)
                .offset(x: glow ? 115 : -115, y: glow ? -260 : -190)

            Circle()
                .fill(.blue.opacity(0.25))
                .frame(width: 240, height: 240)
                .blur(radius: 75)
                .offset(x: glow ? -120 : 100, y: 260)

            VStack(alignment: .leading, spacing: 28) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("YOUR APP")
                            .font(.caption.weight(.bold))
                            .tracking(2.5)
                            .foregroundStyle(.white.opacity(0.55))
                        Text("A fresh start.")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                    }
                    Spacer()
                    Image(systemName: "sparkles")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(14)
                        .background(.white.opacity(0.10), in: Circle())
                }

                Spacer()

                VStack(alignment: .leading, spacing: 14) {
                    Image(systemName: "wand.and.stars")
                        .font(.system(size: 34, weight: .medium))
                        .foregroundStyle(.white)
                    Text("Make it yours.")
                        .font(.system(size: 27, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Text("This is a starter canvas. Once you choose the app to reference, we'll shape its screens, interactions and motion.")
                        .font(.body)
                        .foregroundStyle(.white.opacity(0.68))
                        .fixedSize(horizontal: false, vertical: true)

                    Button {
                        withAnimation(.spring(response: 0.48, dampingFraction: 0.62)) {
                            isExpanded.toggle()
                        }
                    } label: {
                        HStack {
                            Text(isExpanded ? "Looking good" : "Explore animation")
                            Spacer()
                            Image(systemName: isExpanded ? "checkmark" : "arrow.up.right")
                        }
                        .font(.headline)
                        .foregroundStyle(.black)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 17)
                        .background(.white, in: RoundedRectangle(cornerRadius: 18))
                    }
                    .scaleEffect(isExpanded ? 1.02 : 1)
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white.opacity(0.085), in: RoundedRectangle(cornerRadius: 28))
                .overlay {
                    RoundedRectangle(cornerRadius: 28)
                        .stroke(.white.opacity(0.12), lineWidth: 1)
                }
                .rotation3DEffect(.degrees(isExpanded ? 2 : 0), axis: (x: 1, y: 0, z: 0))

                Spacer()

                HStack {
                    Label("SwiftUI", systemImage: "swift")
                    Spacer()
                    Text("iOS starter")
                }
                .font(.caption.weight(.medium))
                .foregroundStyle(.white.opacity(0.48))
            }
            .padding(24)
        }
        .preferredColorScheme(.dark)
        .onAppear {
            withAnimation(.easeInOut(duration: 6).repeatForever(autoreverses: true)) {
                glow = true
            }
        }
    }
}

#Preview {
    ContentView()
}
