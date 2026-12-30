import SwiftUI

struct DashboardView: View {
    @StateObject private var liveActivity = LiveActivityController()
    @State private var selectedTab = 0
    @State private var note = ""
    @AppStorage("islandos.memory.note") private var savedNote = ""

    var body: some View {
        ZStack {
            IslandOSTheme.background.ignoresSafeArea()
            RadialGradient(colors: [IslandOSTheme.purple.opacity(0.18), .clear], center: .topTrailing, startRadius: 10, endRadius: 360)
                .ignoresSafeArea()
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        header
                        if selectedTab == 0 { dashboardContent }
                        else if selectedTab == 1 { memoryContent }
                        else { studioContent }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 18)
                    .padding(.bottom, 28)
                }
                bottomBar
            }
        }
        .tint(IslandOSTheme.cyan)
    }

    private var header: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 5) {
                Text("ISLANDOS")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .tracking(3)
                    .foregroundStyle(IslandOSTheme.cyan)
                Text(selectedTab == 0 ? "Your space." : selectedTab == 1 ? "Memory capsule." : "Make it yours.")
                    .font(.system(size: 29, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }
            Spacer()
            Image(systemName: "sparkles")
                .font(.system(size: 19, weight: .semibold))
                .foregroundStyle(IslandOSTheme.cyan)
                .frame(width: 48, height: 48)
                .background(Circle().fill(IslandOSTheme.cyan.opacity(0.10)))
                .overlay(Circle().stroke(IslandOSTheme.cyan.opacity(0.35), lineWidth: 1))
        }
    }

    private var dashboardContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            NeonCard(tint: IslandOSTheme.purple) {
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Label("LIFE DASHBOARD", systemImage: "circle.hexagongrid.fill")
                            .font(.system(size: 11, weight: .bold))
                            .tracking(1.5)
                            .foregroundStyle(IslandOSTheme.cyan)
                        Spacer()
                        Text(Date.now.formatted(date: .abbreviated, time: .omitted))
                            .font(.caption)
                            .foregroundStyle(IslandOSTheme.muted)
                    }
                    Text("Everything important,\none glance away.")
                        .font(.system(size: 25, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                    Text("A calmer home for your focus, plans and thoughts.")
                        .font(.subheadline)
                        .foregroundStyle(IslandOSTheme.muted)
                }
            }

            HStack(spacing: 12) {
                metricCard(icon: "timer", title: "FOCUS", value: liveActivity.isRunning ? "Active" : "25 min", tint: IslandOSTheme.cyan)
                metricCard(icon: "brain.head.profile", title: "MEMORY", value: savedNote.isEmpty ? "Ready" : "1 saved", tint: IslandOSTheme.purple)
            }

            NeonCard(tint: IslandOSTheme.cyan) {
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("FOCUS SESSION")
                                .font(.system(size: 11, weight: .bold))
                                .tracking(1.4)
                                .foregroundStyle(IslandOSTheme.cyan)
                            Text(liveActivity.isRunning ? "You're in the zone." : "Make room for deep work.")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        Spacer()
                        Image(systemName: "waveform.path")
                            .font(.system(size: 25))
                            .foregroundStyle(IslandOSTheme.cyan)
                    }
                    Button {
                        if liveActivity.isRunning { liveActivity.endSession() }
                        else { liveActivity.startFocusSession() }
                    } label: {
                        HStack {
                            Image(systemName: liveActivity.isRunning ? "stop.fill" : "play.fill")
                            Text(liveActivity.isRunning ? "End focus activity" : "Start 25-minute focus")
                        }
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(IslandOSTheme.cyan, in: Capsule())
                    }
                    Text("Starts a Live Activity that can appear on your Lock Screen and Dynamic Island on supported iPhones.")
                        .font(.caption)
                        .foregroundStyle(IslandOSTheme.muted)
                }
            }

            Text("QUICK ACCESS")
                .font(.system(size: 11, weight: .bold))
                .tracking(1.6)
                .foregroundStyle(IslandOSTheme.muted)
            HStack(spacing: 12) {
                quickTile(icon: "brain", title: "Memory", subtitle: "Save a thought") { selectedTab = 1 }
                quickTile(icon: "paintpalette", title: "Island Studio", subtitle: "Personalise") { selectedTab = 2 }
            }
        }
    }

    private func metricCard(icon: String, title: String, value: String, tint: Color) -> some View {
        NeonCard(tint: tint) {
            VStack(alignment: .leading, spacing: 9) {
                Image(systemName: icon).font(.title3).foregroundStyle(tint)
                Text(title).font(.system(size: 10, weight: .bold)).tracking(1.2).foregroundStyle(IslandOSTheme.muted)
                Text(value).font(.system(size: 18, weight: .bold, design: .rounded)).foregroundStyle(.white)
            }
        }
    }

    private func quickTile(icon: String, title: String, subtitle: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 9) {
                Image(systemName: icon).font(.title2).foregroundStyle(IslandOSTheme.purple)
                Text(title).font(.headline).foregroundStyle(.white)
                Text(subtitle).font(.caption).foregroundStyle(IslandOSTheme.muted)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(17)
            .background(IslandOSTheme.panel, in: RoundedRectangle(cornerRadius: 21))
            .overlay(RoundedRectangle(cornerRadius: 21).stroke(IslandOSTheme.purple.opacity(0.25), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    private var memoryContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            NeonCard(tint: IslandOSTheme.purple) {
                VStack(alignment: .leading, spacing: 10) {
                    Label("MEMORY CAPSULE", systemImage: "brain.head.profile")
                        .font(.system(size: 11, weight: .bold)).tracking(1.3).foregroundStyle(IslandOSTheme.purple)
                    Text("Catch the thought before it disappears.")
                        .font(.title3.bold()).foregroundStyle(.white)
                    Text("A simple local note space for names, ideas, follow-ups and moments you want to remember.")
                        .font(.subheadline).foregroundStyle(IslandOSTheme.muted)
                }
            }
            NeonCard(tint: IslandOSTheme.cyan) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("QUICK NOTE").font(.system(size: 11, weight: .bold)).tracking(1.4).foregroundStyle(IslandOSTheme.cyan)
                    TextEditor(text: $note)
                        .scrollContentBackground(.hidden)
                        .frame(minHeight: 130)
                        .padding(8)
                        .background(Color.black.opacity(0.28), in: RoundedRectangle(cornerRadius: 14))
                        .foregroundStyle(.white)
                    Button {
                        savedNote = note.trimmingCharacters(in: .whitespacesAndNewlines)
                        note = savedNote
                    } label: {
                        Text("Save note").fontWeight(.semibold).foregroundStyle(.black).frame(maxWidth: .infinity).padding(.vertical, 13).background(IslandOSTheme.cyan, in: Capsule())
                    }
                    if !savedNote.isEmpty {
                        Text("SAVED NOTE").font(.caption.bold()).foregroundStyle(IslandOSTheme.muted)
                        Text(savedNote).foregroundStyle(.white).frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }
        }
        .onAppear { note = savedNote }
    }

    private var studioContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            NeonCard(tint: IslandOSTheme.purple) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("ISLAND STUDIO").font(.system(size: 11, weight: .bold)).tracking(1.4).foregroundStyle(IslandOSTheme.purple)
                    Text("A little more you.").font(.title.bold()).foregroundStyle(.white)
                    Text("IslandOS starts with an obsidian canvas, electric cyan and neon violet. More themes and controls will arrive as the project grows.")
                        .font(.subheadline).foregroundStyle(IslandOSTheme.muted)
                }
            }
            HStack(spacing: 12) {
                colorSwatch("Obsidian", color: IslandOSTheme.background)
                colorSwatch("Violet", color: IslandOSTheme.purple)
                colorSwatch("Cyan", color: IslandOSTheme.cyan)
            }
        }
    }

    private func colorSwatch(_ title: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            RoundedRectangle(cornerRadius: 14).fill(color).frame(height: 72).overlay(RoundedRectangle(cornerRadius: 14).stroke(.white.opacity(0.2), lineWidth: 1))
            Text(title).font(.caption).foregroundStyle(IslandOSTheme.muted)
        }.frame(maxWidth: .infinity)
    }

    private var bottomBar: some View {
        HStack(spacing: 0) {
            tabButton(icon: "square.grid.2x2.fill", title: "Home", index: 0)
            tabButton(icon: "brain.head.profile", title: "Memory", index: 1)
            tabButton(icon: "slider.horizontal.3", title: "Studio", index: 2)
        }
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(.ultraThinMaterial)
        .overlay(alignment: .top) { Rectangle().fill(.white.opacity(0.08)).frame(height: 1) }
    }

    private func tabButton(icon: String, title: String, index: Int) -> some View {
        Button { selectedTab = index } label: {
            VStack(spacing: 5) {
                Image(systemName: icon).font(.system(size: 18, weight: .semibold))
                Text(title).font(.system(size: 10, weight: .medium))
            }
            .foregroundStyle(selectedTab == index ? IslandOSTheme.cyan : IslandOSTheme.muted)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}
