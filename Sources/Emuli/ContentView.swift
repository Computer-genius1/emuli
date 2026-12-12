import SwiftUI

private struct DemoApp: Identifiable {
    let name: String
    let symbol: String
    let color: Color
    var id: String { name }
}

struct ContentView: View {
    @State private var selectedProfile = DeviceProfile.iPhone18ProMax
    @State private var showingControlCenter = false
    @State private var showingProfilePicker = false
    @State private var showingAbout = false

    private let apps: [DemoApp] = [
        .init(name: "Phone", symbol: "phone.fill", color: .green),
        .init(name: "Messages", symbol: "message.fill", color: .green),
        .init(name: "Safari", symbol: "safari.fill", color: .blue),
        .init(name: "Photos", symbol: "photo.fill", color: .white),
        .init(name: "Camera", symbol: "camera.fill", color: .gray),
        .init(name: "Music", symbol: "music.note", color: .pink),
        .init(name: "Settings", symbol: "gearshape.fill", color: .gray),
        .init(name: "Weather", symbol: "cloud.sun.fill", color: .cyan)
    ]

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.035, green: 0.055, blue: 0.13), Color(red: 0.12, green: 0.08, blue: 0.25), .black],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 18) {
                    header

                    Spacer(minLength: 0)

                    phoneCanvas(available: geometry.size)

                    Spacer(minLength: 0)

                    footer
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 18)

                if showingControlCenter {
                    controlCenter
                        .transition(.move(edge: .top).combined(with: .opacity))
                        .zIndex(2)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .animation(.spring(response: 0.42, dampingFraction: 0.86), value: showingControlCenter)
            .sheet(isPresented: $showingProfilePicker) { profilePicker }
            .sheet(isPresented: $showingAbout) { aboutSheet }
        }
    }

    private var header: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 4) {
                Text("emuli")
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .tracking(-1.2)
                Text("THE IPHONE EXPERIENCE, REIMAGINED.")
                    .font(.system(size: 9, weight: .semibold, design: .rounded))
                    .tracking(1.7)
                    .foregroundStyle(.white.opacity(0.55))
            }
            Spacer()
            Button { showingProfilePicker = true } label: {
                HStack(spacing: 7) {
                    Image(systemName: "iphone")
                    Text("Models")
                    Image(systemName: "chevron.down").font(.system(size: 9, weight: .bold))
                }
                .font(.system(size: 12, weight: .semibold))
                .padding(.horizontal, 13)
                .padding(.vertical, 10)
                .background(.white.opacity(0.09), in: Capsule())
                .overlay(Capsule().stroke(.white.opacity(0.12), lineWidth: 1))
            }
            .buttonStyle(.plain)
        }
        .foregroundStyle(.white)
    }

    private func phoneCanvas(available: CGSize) -> some View {
        let maxHeight = max(available.height - 190, 280)
        let phoneHeight = min(maxHeight, available.width * 0.78 / selectedProfile.aspectRatio)
        let phoneWidth = phoneHeight * selectedProfile.aspectRatio

        return ZStack {
            RoundedRectangle(cornerRadius: phoneWidth * 0.13, style: .continuous)
                .fill(Color(red: 0.025, green: 0.03, blue: 0.045))
                .overlay {
                    RoundedRectangle(cornerRadius: phoneWidth * 0.13, style: .continuous)
                        .stroke(LinearGradient(colors: [.white.opacity(0.55), .white.opacity(0.08), .white.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 2)
                }
                .shadow(color: .black.opacity(0.65), radius: 35, y: 22)

            ZStack {
                wallpaper. clipShape(RoundedRectangle(cornerRadius: phoneWidth * 0.115, style: .continuous))

                VStack(spacing: 0) {
                    statusBar
                    if selectedProfile.hasDynamicIsland {
                        Capsule()
                            .fill(.black)
                            .frame(width: phoneWidth * 0.31, height: max(17, phoneHeight * 0.027))
                            .overlay(alignment: .trailing) {
                                Circle().fill(Color(red: 0.08, green: 0.12, blue: 0.18))
                                    .frame(width: 5, height: 5)
                                    .padding(.trailing, 10)
                            }
                    }
                    dateWidget
                    Spacer(minLength: 8)
                    appGrid
                    dock
                    Capsule().fill(.white.opacity(0.85))
                        .frame(width: phoneWidth * 0.34, height: 4)
                        .padding(.top, 9)
                        .padding(.bottom, 7)
                }
                .padding(.horizontal, phoneWidth * 0.075)
                .padding(.top, 8)
                .padding(.bottom, 5)
            }
            .padding(5)
        }
        .frame(width: phoneWidth, height: phoneHeight)
        .overlay(alignment: .topTrailing) {
            Button {
                showingControlCenter = true
            } label: {
                Image(systemName: "switch.2")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(.white.opacity(0.85))
                    .padding(9)
                    .background(.black.opacity(0.25), in: Circle())
            }
            .buttonStyle(.plain)
            .offset(x: -phoneWidth * 0.09, y: phoneHeight * 0.075)
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Emuli iPhone preview")
    }

    private var wallpaper: some View {
        GeometryReader { proxy in
            ZStack {
                LinearGradient(colors: [Color(red: 0.08, green: 0.16, blue: 0.34), Color(red: 0.23, green: 0.13, blue: 0.39), Color(red: 0.04, green: 0.07, blue: 0.17)], startPoint: .topLeading, endPoint: .bottomTrailing)
                Circle()
                    .fill(Color.cyan.opacity(0.48))
                    .frame(width: proxy.size.width * 0.9)
                    .blur(radius: 48)
                    .offset(x: -proxy.size.width * 0.35, y: -proxy.size.height * 0.2)
                Circle()
                    .fill(Color.purple.opacity(0.52))
                    .frame(width: proxy.size.width * 0.8)
                    .blur(radius: 55)
                    .offset(x: proxy.size.width * 0.38, y: proxy.size.height * 0.2)
            }
        }
    }

    private var statusBar: some View {
        HStack {
            Text("9:41").font(.system(size: 10, weight: .bold, design: .rounded))
            Spacer()
            HStack(spacing: 4) {
                Image(systemName: "cellularbars")
                Image(systemName: "wifi")
                Image(systemName: "battery.100")
            }
            .font(.system(size: 9, weight: .semibold))
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 9)
        .padding(.top, 4)
    }

    private var dateWidget: some View {
        VStack(spacing: 2) {
            Text(Date.now.formatted(.dateTime.weekday(.wide).month(.wide).day()).uppercased())
                .font(.system(size: 9, weight: .semibold, design: .rounded))
                .tracking(1.1)
                .foregroundStyle(.white.opacity(0.85))
            Text("9:41")
                .font(.system(size: 52, weight: .light, design: .rounded))
                .tracking(-2)
                .foregroundStyle(.white)
            Text(selectedProfile.name)
                .font(.system(size: 8, weight: .medium))
                .foregroundStyle(.white.opacity(0.65))
        }
        .padding(.top, 15)
    }

    private var appGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 9), count: 4), spacing: 15) {
            ForEach(apps) { app in
                VStack(spacing: 5) {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(LinearGradient(colors: [app.color.opacity(0.95), app.color.opacity(0.65)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .overlay {
                            Image(systemName: app.symbol)
                                .font(.system(size: 19, weight: .medium))
                                .foregroundStyle(.white)
                                .shadow(color: .black.opacity(0.15), radius: 3, y: 2)
                        }
                        .aspectRatio(1, contentMode: .fit)
                    Text(app.name)
                        .font(.system(size: 7, weight: .medium))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                }
            }
        }
        .padding(.bottom, 13)
    }

    private var dock: some View {
        HStack(spacing: 10) {
            ForEach(Array(apps.prefix(4))) { app in
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(app.color.gradient)
                    .overlay {
                        Image(systemName: app.symbol)
                            .font(.system(size: 18, weight: .medium))
                            .foregroundStyle(.white)
                    }
                    .aspectRatio(1, contentMode: .fit)
            }
        }
        .padding(9)
        .background(.ultraThinMaterial.opacity(0.7), in: RoundedRectangle(cornerRadius: 19, style: .continuous))
    }

    private var footer: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("CURRENT PROFILE")
                    .font(.system(size: 8, weight: .bold))
                    .tracking(1.4)
                    .foregroundStyle(.white.opacity(0.48))
                Text(selectedProfile.name)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white)
            }
            Spacer()
            Button { showingAbout = true } label: {
                Image(systemName: "info.circle")
                    .font(.system(size: 17))
                    .foregroundStyle(.white.opacity(0.8))
                    .padding(10)
                    .background(.white.opacity(0.08), in: Circle())
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 3)
    }

    private var profilePicker: some View {
        NavigationStack {
            List(DeviceProfile.available) { profile in
                Button {
                    selectedProfile = profile
                    showingProfilePicker = false
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "iphone")
                            .font(.title2)
                            .frame(width: 35)
                        VStack(alignment: .leading, spacing: 3) {
                            Text(profile.name).font(.headline)
                            Text(profile.subtitle).font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        if selectedProfile == profile {
                            Image(systemName: "checkmark.circle.fill").foregroundStyle(.tint)
                        }
                    }
                }
                .foregroundStyle(.primary)
            }
            .navigationTitle("Device profiles")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { showingProfilePicker = false }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private var controlCenter: some View {
        ZStack {
            Color.black.opacity(0.76).ignoresSafeArea()
            VStack(spacing: 18) {
                HStack {
                    Text("Control Center").font(.title2.bold())
                    Spacer()
                    Button { showingControlCenter = false } label: {
                        Image(systemName: "xmark.circle.fill").font(.title2).foregroundStyle(.white.opacity(0.7))
                    }
                }
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    controlTile("Airplane Mode", icon: "airplane", color: .orange)
                    controlTile("Wi-Fi", icon: "wifi", color: .blue)
                    controlTile("Bluetooth", icon: "bluetooth", color: .blue)
                    controlTile("Focus", icon: "moon.fill", color: .purple)
                }
                controlTile("Display", icon: "sun.max.fill", color: .yellow)
                Spacer()
            }
            .padding(28)
            .foregroundStyle(.white)
        }
    }

    private func controlTile(_ title: String, icon: String, color: Color) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundStyle(color).frame(width: 25)
            Text(title).font(.system(size: 14, weight: .semibold))
            Spacer()
            Image(systemName: "chevron.right").font(.system(size: 10, weight: .bold)).foregroundStyle(.white.opacity(0.45))
        }
        .padding(16)
        .background(.white.opacity(0.11), in: RoundedRectangle(cornerRadius: 17))
    }

    private var aboutSheet: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 14) {
                Text("A new perspective on iPad.")
                    .font(.title2.bold())
                Text("Emuli is an experimental iPhone-inspired interface environment for iPad. This early preview demonstrates the visual direction and device-profile architecture.")
                    .foregroundStyle(.secondary)
                Label("Designed for iPad", systemImage: "ipad")
                Label("A13 Bionic and newer target hardware", systemImage: "cpu")
                Spacer()
                Text("Emuli is an independent project and is not affiliated with Apple. It does not run iOS or replace iPadOS.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding(24)
            .navigationTitle("About Emuli")
            .navigationBarTitleDisplayMode(.inline)
        }
        .presentationDetents([.medium, .large])
    }
}
