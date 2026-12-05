import SwiftUI

@main
struct ZekariModMenuApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @State private var tab = 0
    @State private var selectedHero = "Alucard"
    @State private var showFPS = true
    @State private var showTimer = true
    @State private var notifications = true

    private let neon = Color(red: 0.20, green: 1.00, blue: 0.48)
    private let heroes = [
        "Alucard", "Gusion", "Fanny", "Ling",
        "Hayabusa", "Lancelot", "Miya", "Layla"
    ]

    var body: some View {
        ZStack {
            Color(red: 0.025, green: 0.035, blue: 0.04).ignoresSafeArea()
            VStack(spacing: 0) {
                header
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        switch tab {
                        case 0: dashboard
                        case 1: heroesPage
                        case 2: buildsPage
                        default: settingsPage
                        }
                    }
                    .padding(18)
                }
                navigation
            }
        }
        .tint(neon)
    }

    private var panel: some View {
        RoundedRectangle(cornerRadius: 18)
            .fill(Color(red: 0.055, green: 0.075, blue: 0.07))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(neon.opacity(0.20), lineWidth: 1)
            }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("ZEKARI")
                    .font(.system(size: 25, weight: .black))
                    .foregroundStyle(neon)
                Text("MOD MENU  •  MLBB COMPANION")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundStyle(.gray)
            }
            Spacer()
            Image(systemName: "bolt.shield.fill")
                .font(.system(size: 27))
                .foregroundStyle(neon)
                .padding(12)
                .background(neon.opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .padding()
        .background(.black.opacity(0.65))
    }

    private var dashboard: some View {
        VStack(spacing: 18) {
            VStack(alignment: .leading, spacing: 12) {
                Text("WELCOME BACK")
                    .font(.caption.bold())
                    .foregroundStyle(neon)
                Text("ZEKARI GAMING")
                    .font(.system(size: 27, weight: .black))
                    .foregroundStyle(.white)
                Text("Your MLBB companion dashboard")
                    .font(.system(size: 12))
                    .foregroundStyle(.gray)
                Label("COMPANION APP ACTIVE", systemImage: "checkmark.circle.fill")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(neon)
                    .padding(10)
                    .background(neon.opacity(0.10))
                    .clipShape(Capsule())
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
            .background(panel)

            HStack(spacing: 12) {
                statCard("GAME", "MLBB", "gamecontroller.fill")
                statCard("VERSION", "1.0.0", "app.fill")
            }

            VStack(alignment: .leading, spacing: 14) {
                sectionTitle("QUICK FEATURES")
                featureRow("FPS Display", "Personal performance notes", "speedometer", isOn: $showFPS)
                featureRow("Match Timer", "Track practice sessions", "timer", isOn: $showTimer)
                featureRow("Notifications", "App notification preference", "bell", isOn: $notifications)
            }
            .padding(18)
            .background(panel)

            Button { tab = 1 } label: {
                HStack {
                    Text("EXPLORE HEROES")
                    Spacer()
                    Image(systemName: "arrow.right")
                }
                .font(.system(size: 13, weight: .black))
                .foregroundStyle(.black)
                .padding(17)
                .background(neon)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
        }
    }

    private var heroesPage: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionTitle("HERO DATABASE")
            Text("Choose a hero for your practice notes.")
                .font(.caption)
                .foregroundStyle(.gray)

            ForEach(heroes, id: \.self) { hero in
                Button { selectedHero = hero } label: {
                    HStack {
                        Image(systemName: "person.fill").foregroundStyle(neon)
                        Text(hero).foregroundStyle(.white)
                        Spacer()
                        if selectedHero == hero {
                            Image(systemName: "checkmark.circle.fill").foregroundStyle(neon)
                        }
                    }
                    .padding(16)
                    .background(selectedHero == hero ? neon.opacity(0.13) : .white.opacity(0.04))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            Text("Selected Hero: \(selectedHero)")
                .font(.headline)
                .foregroundStyle(neon)
        }
    }

    private var buildsPage: some View {
        VStack(alignment: .leading, spacing: 18) {
            sectionTitle("BUILD PRESETS")
            buildCard("ATTACK BUILD", "Physical damage and attack speed", "flame.fill")
            buildCard("DEFENSE BUILD", "Durability and survival", "shield.fill")
            buildCard("MAGIC BUILD", "Magic power and penetration", "sparkles")
            Text("Reference presets only. Configure builds manually in MLBB.")
                .font(.caption)
                .foregroundStyle(.gray)
        }
    }

    private var settingsPage: some View {
        VStack(alignment: .leading, spacing: 18) {
            sectionTitle("APP SETTINGS")
            featureRow("FPS Display", "Personal performance notes", "speedometer", isOn: $showFPS)
            featureRow("Match Timer", "Practice timer preference", "timer", isOn: $showTimer)
            featureRow("Notifications", "App notification preference", "bell", isOn: $notifications)
            VStack(alignment: .leading, spacing: 8) {
                Text("ABOUT ZEKARI").foregroundStyle(neon).font(.headline)
                Text("Version 1.0.0\nUnofficial MLBB companion app.")
                    .foregroundStyle(.gray)
                    .font(.caption)
            }
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(panel)
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title).font(.system(size: 15, weight: .black)).foregroundStyle(neon)
    }

    private func statCard(_ title: String, _ value: String, _ icon: String) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon).foregroundStyle(neon)
            Text(value).font(.system(size: 21, weight: .black)).foregroundStyle(.white)
            Text(title).font(.system(size: 10, weight: .bold)).foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(17)
        .background(panel)
    }

    private func featureRow(
        _ title: String,
        _ subtitle: String,
        _ icon: String,
        isOn: Binding<Bool>
    ) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundStyle(neon).frame(width: 30)
            VStack(alignment: .leading, spacing: 4) {
                Text(title).foregroundStyle(.white).font(.system(size: 13, weight: .bold))
                Text(subtitle).foregroundStyle(.gray).font(.system(size: 10))
            }
            Spacer()
            Toggle("", isOn: isOn).labelsHidden().tint(neon).scaleEffect(0.8)
        }
    }

    private func buildCard(_ title: String, _ subtitle: String, _ icon: String) -> some View {
        HStack(spacing: 15) {
            Image(systemName: icon).font(.title2).foregroundStyle(neon)
            VStack(alignment: .leading, spacing: 5) {
                Text(title).font(.system(size: 13, weight: .black)).foregroundStyle(.white)
                Text(subtitle).font(.caption).foregroundStyle(.gray)
            }
            Spacer()
        }
        .padding(18)
        .background(panel)
    }

    private var navigation: some View {
        HStack {
            navButton("Home", "house.fill", 0)
            navButton("Heroes", "person.fill", 1)
            navButton("Builds", "bolt.fill", 2)
            navButton("Settings", "gearshape.fill", 3)
        }
        .padding(.vertical, 12)
        .background(.black)
    }

    private func navButton(_ title: String, _ icon: String, _ index: Int) -> some View {
        Button { tab = index } label: {
            VStack(spacing: 5) {
                Image(systemName: icon).font(.system(size: 18))
                Text(title).font(.system(size: 9, weight: .bold))
            }
            .foregroundStyle(tab == index ? neon : .gray)
            .frame(maxWidth: .infinity)
        }
    }
}
