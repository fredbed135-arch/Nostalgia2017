import SwiftUI

let navBlue = Color(red: 0.0, green: 0.47, blue: 0.78)
let brandBlue = Color(red: 0.0, green: 0.64, blue: 1.0)
let pageGray = Color(red: 0.94, green: 0.94, blue: 0.95)

@main
struct NostalgiaApp: App {
    var body: some Scene {
        WindowGroup { Root() }
    }
}

struct Root: View {
    @State private var loaded = false
    var body: some View {
        ZStack {
            if loaded {
                MainTabs().transition(.opacity)
            } else {
                Splash()
            }
        }
        .statusBarHidden(true)
        .task {
            try? await Task.sleep(nanoseconds: 2_400_000_000)
            withAnimation(.easeInOut(duration: 0.4)) { loaded = true }
        }
    }
}

// MARK: - Loading screen

struct LogoMark: View {
    var size: CGFloat = 120
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.06).fill(Color.white)
                .frame(width: size, height: size)
            RoundedRectangle(cornerRadius: size * 0.02).fill(navBlue)
                .frame(width: size * 0.36, height: size * 0.36)
        }
        .rotationEffect(.degrees(15))
    }
}

struct Splash: View {
    var body: some View {
        ZStack {
            Color(red: 0.0, green: 0.455, blue: 0.753).ignoresSafeArea()
            VStack(spacing: 28) {
                LogoMark(size: 120)
                Text("ROBLOX")
                    .font(.system(size: 46, weight: .black)).italic()
                    .tracking(2).foregroundColor(.white)
                ProgressView().progressViewStyle(.circular).tint(.white).scaleEffect(1.4)
                Text("Loading...").foregroundColor(Color.white.opacity(0.85))
            }
        }
    }
}

// MARK: - Data

struct Game: Identifiable {
    let id = UUID()
    let title: String
    let art: String
    let playing: Int
    let likes: Int
    let colors: [Color]
}

enum Sample {
    static let obby = Game(title: "Classic Obby", art: "OBBY!", playing: 38774, likes: 5,
                           colors: [Color(red: 0.3, green: 0.75, blue: 1.0), Color(red: 0.1, green: 0.4, blue: 0.8)])
    static let base = Game(title: "Baseplate", art: "BASE", playing: 5676, likes: 4,
                           colors: [Color(red: 0.55, green: 0.8, blue: 0.4), Color(red: 0.25, green: 0.55, blue: 0.3)])
    static let speed = Game(title: "Speed Course", art: "SPEED", playing: 2153, likes: 4,
                            colors: [Color(red: 0.7, green: 0.4, blue: 0.95), Color(red: 0.3, green: 0.2, blue: 0.7)])
    static let lava = Game(title: "Lava Run", art: "LAVA", playing: 1285, likes: 3,
                           colors: [Color(red: 1.0, green: 0.6, blue: 0.2), Color(red: 0.8, green: 0.15, blue: 0.1)])
    static let tower = Game(title: "Sky Tower", art: "TOWER", playing: 612, likes: 4,
                            colors: [Color(red: 0.5, green: 0.85, blue: 0.95), Color(red: 0.2, green: 0.5, blue: 0.75)])
    static let hall = Game(title: "Brick Hall", art: "HALL", playing: 314, likes: 3,
                           colors: [Color(red: 0.95, green: 0.8, blue: 0.3), Color(red: 0.75, green: 0.5, blue: 0.15)])

    static let recent = [obby, speed, base]
    static let favorites = [lava, tower, hall]
    static let friends = [speed, obby, tower]
    static let all = [obby, base, speed, lava, tower, hall]
}

// MARK: - Pieces

struct Badge: View {
    let n: Int
    var body: some View {
        Text("\(n)").font(.system(size: 12, weight: .bold)).foregroundColor(.white)
            .frame(minWidth: 20, minHeight: 20)
            .background(Color.red).clipShape(Circle())
    }
}

struct TopBar: View {
    let title: String
    var body: some View {
        HStack(spacing: 22) {
            Text(title).font(.system(size: 24, weight: .semibold))
            Spacer()
            Image(systemName: "magnifyingglass").font(.system(size: 24))
            ZStack {
                Circle().stroke(Color.white, lineWidth: 2).frame(width: 30, height: 30)
                Text("R$").font(.system(size: 12, weight: .bold))
            }
            ZStack(alignment: .topTrailing) {
                Image(systemName: "list.bullet.rectangle").font(.system(size: 28))
                Badge(n: 2).offset(x: 10, y: -10)
            }
        }
        .foregroundColor(.white)
        .padding(.horizontal, 24).padding(.vertical, 14)
        .background(navBlue.ignoresSafeArea(edges: .top))
    }
}

struct LikeBar: View {
    let filled: Int
    var body: some View {
        HStack(spacing: 3) {
            Image(systemName: "hand.thumbsup.fill").font(.system(size: 14))
                .foregroundColor(Color(white: 0.45))
            ForEach(0..<5, id: \.self) { i in
                Rectangle().fill(i < filled ? Color(white: 0.45) : Color(white: 0.82))
                    .frame(height: 5)
            }
        }
    }
}

struct GameCard: View {
    let game: Game
    let width: CGFloat
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .bottomLeading) {
                LinearGradient(colors: game.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                Text(game.art)
                    .font(.system(size: width * 0.2, weight: .black)).italic()
                    .foregroundColor(.white)
                    .shadow(color: Color.black.opacity(0.4), radius: 0, x: 2, y: 2)
                    .padding(8)
            }
            .frame(width: width, height: width)
            VStack(alignment: .leading, spacing: 4) {
                Text(game.title).font(.system(size: 17)).foregroundColor(Color(white: 0.15)).lineLimit(1)
                Text("\(game.playing.formatted()) Playing").font(.system(size: 15)).foregroundColor(.gray)
                LikeBar(filled: game.likes)
            }
            .padding(8)
        }
        .frame(width: width)
        .background(Color.white)
        .cornerRadius(3)
        .shadow(color: Color.black.opacity(0.08), radius: 1, x: 0, y: 1)
    }
}

struct Shelf: View {
    let title: String
    let games: [Game]
    @Binding var picked: Game?
    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Text(title).font(.system(size: 28, weight: .light)).foregroundColor(Color(white: 0.2))
                Spacer()
                Text("See All").font(.system(size: 20)).foregroundColor(.white)
                    .padding(.horizontal, 40).padding(.vertical, 10).background(brandBlue)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(games) { g in
                        GameCard(game: g, width: 190).onTapGesture { picked = g }
                    }
                }
            }
        }
    }
}

struct ComingSoon: View {
    let game: Game
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        VStack(spacing: 18) {
            GameCard(game: game, width: 220)
            Text("Offline map coming soon").font(.title3.bold()).foregroundColor(Color(white: 0.15))
            Text("This is the home screen preview. Playable maps come next.")
                .multilineTextAlignment(.center).foregroundColor(.gray)
            Button { dismiss() } label: {
                Text("Close").font(.system(size: 20)).foregroundColor(.white)
                    .padding(.horizontal, 40).padding(.vertical, 10).background(brandBlue)
            }
        }
        .padding(30)
    }
}

// MARK: - Screens

struct HomeScreen: View {
    @State private var picked: Game?
    var body: some View {
        VStack(spacing: 0) {
            TopBar(title: "Home")
            ScrollView {
                VStack(spacing: 22) {
                    Shelf(title: "Recently Played", games: Sample.recent, picked: $picked)
                    Shelf(title: "My Favorites", games: Sample.favorites, picked: $picked)
                    Shelf(title: "Friend Activity", games: Sample.friends, picked: $picked)
                }
                .padding(16)
            }
            .background(pageGray)
        }
        .sheet(item: $picked) { g in ComingSoon(game: g) }
    }
}

struct GamesScreen: View {
    @State private var picked: Game?
    var body: some View {
        VStack(spacing: 0) {
            TopBar(title: "Games")
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 180), spacing: 14)], spacing: 14) {
                    ForEach(Sample.all) { g in
                        GameCard(game: g, width: 180).onTapGesture { picked = g }
                    }
                }
                .padding(16)
            }
            .background(pageGray)
        }
        .sheet(item: $picked) { g in ComingSoon(game: g) }
    }
}

struct BlockyAvatar: View {
    let skin: Color
    let shirt: Color
    let pants: Color
    private var face: some View {
        VStack(spacing: 6) {
            HStack(spacing: 18) {
                Circle().fill(Color.black).frame(width: 7, height: 7)
                Circle().fill(Color.black).frame(width: 7, height: 7)
            }
            Capsule().fill(Color.black).frame(width: 22, height: 4)
        }
    }
    var body: some View {
        let u: CGFloat = 36
        VStack(spacing: 2) {
            RoundedRectangle(cornerRadius: 6).fill(skin).frame(width: u * 2, height: u).overlay(face)
            HStack(spacing: 2) {
                Rectangle().fill(skin).frame(width: u, height: u * 2)
                Rectangle().fill(shirt).frame(width: u * 2, height: u * 2)
                Rectangle().fill(skin).frame(width: u, height: u * 2)
            }
            HStack(spacing: 2) {
                Rectangle().fill(pants).frame(width: u, height: u * 2)
                Rectangle().fill(pants).frame(width: u, height: u * 2)
            }
        }
    }
}

struct Swatches: View {
    let label: String
    @Binding var selection: Color
    let palette: [Color]
    var body: some View {
        HStack(spacing: 12) {
            Text(label).foregroundColor(Color(white: 0.2)).frame(width: 60, alignment: .leading)
            ForEach(0..<palette.count, id: \.self) { i in
                Button { selection = palette[i] } label: {
                    Rectangle().fill(palette[i]).frame(width: 40, height: 40)
                        .overlay(Rectangle().stroke(Color.black.opacity(0.25), lineWidth: 1))
                }
            }
            Spacer()
        }
    }
}

struct AvatarScreen: View {
    @State private var skin = Color(red: 0.96, green: 0.8, blue: 0.19)
    @State private var shirt = Color(red: 0.05, green: 0.41, blue: 0.67)
    @State private var pants = Color(red: 0.29, green: 0.59, blue: 0.29)
    private let palette: [Color] = [
        Color(red: 0.96, green: 0.8, blue: 0.19), Color(red: 0.05, green: 0.41, blue: 0.67),
        Color(red: 0.29, green: 0.59, blue: 0.29), Color(red: 0.77, green: 0.16, blue: 0.11),
        Color(red: 0.85, green: 0.52, blue: 0.25), Color(red: 0.42, green: 0.2, blue: 0.49),
        Color(red: 0.64, green: 0.64, blue: 0.65), Color(red: 0.1, green: 0.1, blue: 0.1)
    ]
    var body: some View {
        VStack(spacing: 0) {
            TopBar(title: "Avatar")
            ScrollView {
                VStack(spacing: 24) {
                    BlockyAvatar(skin: skin, shirt: shirt, pants: pants).padding(.top, 24)
                    Swatches(label: "Skin", selection: $skin, palette: palette)
                    Swatches(label: "Shirt", selection: $shirt, palette: palette)
                    Swatches(label: "Pants", selection: $pants, palette: palette)
                }
                .padding(20)
            }
            .background(pageGray)
        }
    }
}

struct ChatScreen: View {
    var body: some View {
        VStack(spacing: 0) {
            TopBar(title: "Chat")
            ZStack {
                pageGray
                Text("No chats yet.").font(.system(size: 22)).foregroundColor(.gray)
            }
        }
    }
}

struct MoreScreen: View {
    private let rows = ["Profile", "Friends", "Messages", "Inventory", "Trade", "Groups", "Settings", "Log Out"]
    var body: some View {
        VStack(spacing: 0) {
            TopBar(title: "More")
            ScrollView {
                VStack(spacing: 1) {
                    ForEach(0..<rows.count, id: \.self) { i in
                        HStack {
                            Text(rows[i]).font(.system(size: 20)).foregroundColor(Color(white: 0.15))
                            Spacer()
                            Image(systemName: "chevron.right").foregroundColor(.gray)
                        }
                        .padding(18).background(Color.white)
                    }
                }
                .padding(.top, 16)
            }
            .background(pageGray)
        }
    }
}

// MARK: - Tabs

struct TabBar: View {
    @Binding var selected: Int
    private let items: [(String, String, Int)] = [
        ("HOME", "house.fill", 0),
        ("GAMES", "gamecontroller.fill", 0),
        ("AVATAR", "figure.stand", 0),
        ("CHAT", "bubble.left.and.bubble.right.fill", 0),
        ("MORE", "ellipsis", 1)
    ]
    var body: some View {
        VStack(spacing: 0) {
            Divider()
            HStack {
                ForEach(0..<items.count, id: \.self) { i in
                    Button { selected = i } label: {
                        VStack(spacing: 4) {
                            ZStack(alignment: .topTrailing) {
                                Image(systemName: items[i].1).font(.system(size: 26))
                                if items[i].2 > 0 { Badge(n: items[i].2).offset(x: 14, y: -8) }
                            }
                            .frame(height: 32)
                            Text(items[i].0).font(.system(size: 13))
                        }
                        .foregroundColor(selected == i ? brandBlue : Color(white: 0.6))
                        .frame(maxWidth: .infinity)
                    }
                }
            }
            .padding(.top, 8).padding(.bottom, 6)
        }
        .background(Color.white.ignoresSafeArea(edges: .bottom))
    }
}

struct MainTabs: View {
    @State private var tab = 0
    var body: some View {
        VStack(spacing: 0) {
            Group {
                switch tab {
                case 0: HomeScreen()
                case 1: GamesScreen()
                case 2: AvatarScreen()
                case 3: ChatScreen()
                default: MoreScreen()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            TabBar(selected: $tab)
        }
    }
}
