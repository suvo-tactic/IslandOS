import SwiftUI
import UserNotifications

struct DashboardView: View {
    @State private var selectedTab = 0
    @State private var note = ""
    @AppStorage("islandos.memory.note") private var savedNote = ""
    @AppStorage("islandos.theme") private var themeIndex = 0
    @State private var selectedMinutes = 25
    @State private var secondsRemaining = 25 * 60
    @State private var timerRunning = false
    @State private var stopwatchRunning = false
    @State private var stopwatchSeconds = 0
    @State private var timer: Timer?
    @State private var showSaved = false

    private let themes: [(name: String, accent: Color, background: Color)] = [
        ("Neon", Color(red: 34/255, green: 211/255, blue: 238/255), Color(red: 8/255, green: 10/255, blue: 18/255)),
        ("Violet", Color(red: 192/255, green: 132/255, blue: 252/255), Color(red: 17/255, green: 10/255, blue: 29/255)),
        ("Emerald", Color(red: 52/255, green: 211/255, blue: 153/255), Color(red: 5/255, green: 18/255, blue: 17/255)),
        ("Sunset", Color(red: 251/255, green: 146/255, blue: 60/255), Color(red: 25/255, green: 12/255, blue: 12/255))
    ]

    private var accent: Color { themes[min(max(themeIndex, 0), themes.count - 1)].accent }
    private var background: Color { themes[min(max(themeIndex, 0), themes.count - 1)].background }

    var body: some View {
        ZStack {
            background.ignoresSafeArea()
            RadialGradient(colors: [accent.opacity(0.17), .clear], center: .topTrailing, startRadius: 10, endRadius: 360).ignoresSafeArea()
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        header
                        switch selectedTab {
                        case 1: focusContent
                        case 2: memoryContent
                        case 3: studioContent
                        default: dashboardContent
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 18)
                    .padding(.bottom, 28)
                }
                bottomBar
            }
        }
        .tint(accent)
        .onAppear {
            note = savedNote
            requestNotificationPermission()
        }
        .onReceive(Timer.publish(every: 1, on: .main, in: .common).autoconnect()) { _ in
            if timerRunning && secondsRemaining > 0 {
                secondsRemaining -= 1
                if secondsRemaining == 0 {
                    timerRunning = false
                    sendCompletionNotification()
                }
            }
            if stopwatchRunning { stopwatchSeconds += 1 }
        }
        .onDisappear { timer?.invalidate() }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text("ISLANDOS").font(.system(size: 12, weight: .bold, design: .rounded)).tracking(3).foregroundStyle(accent)
                Text(["Your space.", "Find your focus.", "Memory capsule.", "Make it yours."][selectedTab])
                    .font(.system(size: 29, weight: .bold, design: .rounded)).foregroundStyle(.white)
            }
            Spacer()
            Image(systemName: "sparkles").font(.system(size: 19, weight: .semibold)).foregroundStyle(accent)
                .frame(width: 48, height: 48).background(Circle().fill(accent.opacity(0.10)))
                .overlay(Circle().stroke(accent.opacity(0.35), lineWidth: 1))
        }
    }

    private var dashboardContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            NeonCard(tint: accent) {
                VStack(alignment: .leading, spacing: 13) {
                    HStack {
                        Label("LIFE DASHBOARD", systemImage: "circle.hexagongrid.fill").font(.system(size: 11, weight: .bold)).tracking(1.5).foregroundStyle(accent)
                        Spacer()
                        Text(Date.now.formatted(date: .abbreviated, time: .omitted)).font(.caption).foregroundStyle(IslandOSTheme.muted)
                    }
                    Text("Everything important,\none glance away.").font(.system(size: 25, weight: .bold, design: .rounded)).foregroundStyle(.white)
                    Text("A calmer home for your focus, plans and thoughts.").font(.subheadline).foregroundStyle(IslandOSTheme.muted)
                }
            }
            HStack(spacing: 12) {
                metricCard(icon: "timer", title: "FOCUS TIMER", value: timerRunning ? "Running" : "Ready", tint: accent)
                metricCard(icon: "brain.head.profile", title: "MEMORY", value: savedNote.isEmpty ? "Ready" : "Saved", tint: IslandOSTheme.purple)
            }
            NeonCard(tint: accent) {
                VStack(alignment: .leading, spacing: 13) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("FOCUS SESSION").font(.system(size: 11, weight: .bold)).tracking(1.4).foregroundStyle(accent)
                            Text(timerRunning ? "You're in the zone." : "Make room for deep work.").font(.headline).foregroundStyle(.white)
                        }
                        Spacer()
                        Image(systemName: "waveform.path").font(.system(size: 25)).foregroundStyle(accent)
                    }
                    Text(timeString(secondsRemaining)).font(.system(size: 40, weight: .bold, design: .rounded).monospacedDigit()).foregroundStyle(.white)
                    Button { selectedTab = 1 } label: {
                        Label("Open focus timer", systemImage: "play.fill").font(.system(size: 15, weight: .semibold)).foregroundStyle(.black)
                            .frame(maxWidth: .infinity).padding(.vertical, 14).background(accent, in: Capsule())
                    }
                }
            }
            Text("QUICK ACCESS").font(.system(size: 11, weight: .bold)).tracking(1.6).foregroundStyle(IslandOSTheme.muted)
            HStack(spacing: 12) {
                quickTile(icon: "brain", title: "Memory", subtitle: "Save a thought") { selectedTab = 2 }
                quickTile(icon: "paintpalette", title: "Island Studio", subtitle: "Personalise") { selectedTab = 3 }
            }
        }
    }

    private var focusContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            NeonCard(tint: accent) {
                VStack(alignment: .leading, spacing: 15) {
                    Label("FOCUS TIMER", systemImage: "timer").font(.system(size: 11, weight: .bold)).tracking(1.4).foregroundStyle(accent)
                    Text(timeString(secondsRemaining)).font(.system(size: 54, weight: .bold, design: .rounded).monospacedDigit()).foregroundStyle(.white).frame(maxWidth: .infinity)
                    HStack(spacing: 10) {
                        Button { timerRunning.toggle() } label: {
                            Label(timerRunning ? "Pause" : "Start", systemImage: timerRunning ? "pause.fill" : "play.fill")
                                .fontWeight(.semibold).foregroundStyle(.black).frame(maxWidth: .infinity).padding(.vertical, 13).background(accent, in: Capsule())
                        }
                        Button { timerRunning = false; secondsRemaining = selectedMinutes * 60 } label: {
                            Label("Reset", systemImage: "arrow.counterclockwise").fontWeight(.semibold).foregroundStyle(.white)
                                .frame(maxWidth: .infinity).padding(.vertical, 13).background(.white.opacity(0.10), in: Capsule())
                        }
                    }
                    Text("Choose a session length").font(.caption).foregroundStyle(IslandOSTheme.muted)
                    HStack(spacing: 8) {
                        ForEach([5, 15, 25, 45, 60], id: \.self) { minutes in
                            Button { selectedMinutes = minutes; secondsRemaining = minutes * 60; timerRunning = false } label: {
                                Text("\(minutes)m").font(.system(size: 13, weight: .semibold)).foregroundStyle(selectedMinutes == minutes ? .black : .white)
                                    .frame(maxWidth: .infinity).padding(.vertical, 10).background(selectedMinutes == minutes ? accent : .white.opacity(0.09), in: Capsule())
                            }
                        }
                    }
                    Text("A notification will let you know when your session ends.").font(.caption).foregroundStyle(IslandOSTheme.muted)
                }
            }
            NeonCard(tint: IslandOSTheme.purple) {
                VStack(alignment: .leading, spacing: 13) {
                    Label("STOPWATCH", systemImage: "stopwatch").font(.system(size: 11, weight: .bold)).tracking(1.4).foregroundStyle(IslandOSTheme.purple)
                    Text(timeString(stopwatchSeconds)).font(.system(size: 38, weight: .bold, design: .rounded).monospacedDigit()).foregroundStyle(.white).frame(maxWidth: .infinity)
                    HStack(spacing: 10) {
                        Button { stopwatchRunning.toggle() } label: {
                            Text(stopwatchRunning ? "Pause" : "Start").fontWeight(.semibold).foregroundStyle(.black).frame(maxWidth: .infinity).padding(.vertical, 12).background(IslandOSTheme.purple, in: Capsule())
                        }
                        Button { stopwatchRunning = false; stopwatchSeconds = 0 } label: {
                            Text("Reset").fontWeight(.semibold).foregroundStyle(.white).frame(maxWidth: .infinity).padding(.vertical, 12).background(.white.opacity(0.10), in: Capsule())
                        }
                    }
                }
            }
        }
    }

    private var memoryContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            NeonCard(tint: IslandOSTheme.purple) {
                VStack(alignment: .leading, spacing: 10) {
                    Label("MEMORY CAPSULE", systemImage: "brain.head.profile").font(.system(size: 11, weight: .bold)).tracking(1.3).foregroundStyle(IslandOSTheme.purple)
                    Text("Catch the thought before it disappears.").font(.title3.bold()).foregroundStyle(.white)
                    Text("Keep names, ideas, follow-ups and moments you want to remember.").font(.subheadline).foregroundStyle(IslandOSTheme.muted)
                }
            }
            NeonCard(tint: accent) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("QUICK NOTE").font(.system(size: 11, weight: .bold)).tracking(1.4).foregroundStyle(accent)
                    TextEditor(text: $note).scrollContentBackground(.hidden).frame(minHeight: 150).padding(8)
                        .background(Color.black.opacity(0.28), in: RoundedRectangle(cornerRadius: 14)).foregroundStyle(.white)
                    Button {
                        savedNote = note.trimmingCharacters(in: .whitespacesAndNewlines)
                        note = savedNote
                        showSaved = true
                    } label: {
                        Text("Save note").fontWeight(.semibold).foregroundStyle(.black).frame(maxWidth: .infinity).padding(.vertical, 13).background(accent, in: Capsule())
                    }
                    if showSaved { Label("Saved on this iPhone", systemImage: "checkmark.circle.fill").font(.caption).foregroundStyle(accent) }
                    if !savedNote.isEmpty {
                        Text("SAVED NOTE").font(.caption.bold()).foregroundStyle(IslandOSTheme.muted)
                        Text(savedNote).foregroundStyle(.white).frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }
        }
    }

    private var studioContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            NeonCard(tint: accent) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("ISLAND STUDIO").font(.system(size: 11, weight: .bold)).tracking(1.4).foregroundStyle(accent)
                    Text("A little more you.").font(.title.bold()).foregroundStyle(.white)
                    Text("Choose an accent and background for your IslandOS dashboard.").font(.subheadline).foregroundStyle(IslandOSTheme.muted)
                }
            }
            ForEach(Array(themes.enumerated()), id: \.offset) { index, theme in
                Button { themeIndex = index } label: {
                    HStack(spacing: 14) {
                        RoundedRectangle(cornerRadius: 12).fill(theme.background).frame(width: 54, height: 48)
                            .overlay(Circle().fill(theme.accent).frame(width: 19, height: 19))
                            .overlay(RoundedRectangle(cornerRadius: 12).stroke(theme.accent.opacity(0.6), lineWidth: 1))
                        Text(theme.name).font(.headline).foregroundStyle(.white)
                        Spacer()
                        if themeIndex == index { Image(systemName: "checkmark.circle.fill").foregroundStyle(theme.accent) }
                    }
                    .padding(13).background(IslandOSTheme.panel, in: RoundedRectangle(cornerRadius: 17))
                    .overlay(RoundedRectangle(cornerRadius: 17).stroke(theme.accent.opacity(themeIndex == index ? 0.65 : 0.20), lineWidth: 1))
                }.buttonStyle(.plain)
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
                Image(systemName: icon).font(.title2).foregroundStyle(accent)
                Text(title).font(.headline).foregroundStyle(.white)
                Text(subtitle).font(.caption).foregroundStyle(IslandOSTheme.muted)
            }.frame(maxWidth: .infinity, alignment: .leading).padding(17)
                .background(IslandOSTheme.panel, in: RoundedRectangle(cornerRadius: 21))
                .overlay(RoundedRectangle(cornerRadius: 21).stroke(accent.opacity(0.25), lineWidth: 1))
        }.buttonStyle(.plain)
    }

    private var bottomBar: some View {
        HStack(spacing: 0) {
            tabButton(icon: "square.grid.2x2.fill", title: "Home", index: 0)
            tabButton(icon: "timer", title: "Focus", index: 1)
            tabButton(icon: "brain.head.profile", title: "Memory", index: 2)
            tabButton(icon: "slider.horizontal.3", title: "Studio", index: 3)
        }.padding(.top, 12).padding(.bottom, 8).background(.ultraThinMaterial)
            .overlay(alignment: .top) { Rectangle().fill(.white.opacity(0.08)).frame(height: 1) }
    }

    private func tabButton(icon: String, title: String, index: Int) -> some View {
        Button { selectedTab = index } label: {
            VStack(spacing: 5) {
                Image(systemName: icon).font(.system(size: 18, weight: .semibold))
                Text(title).font(.system(size: 10, weight: .medium))
            }.foregroundStyle(selectedTab == index ? accent : IslandOSTheme.muted).frame(maxWidth: .infinity)
        }.buttonStyle(.plain)
    }

    private func timeString(_ seconds: Int) -> String {
        String(format: "%02d:%02d:%02d", seconds / 3600, (seconds % 3600) / 60, seconds % 60)
    }

    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { _, _ in }
    }

    private func sendCompletionNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Focus session complete"
        content.body = "Nice work. Take a short break before your next session."
        content.sound = .default
        let request = UNNotificationRequest(identifier: "islandos.focus.finished.\(UUID().uuidString)", content: content, trigger: nil)
        UNUserNotificationCenter.current().add(request)
    }
}
