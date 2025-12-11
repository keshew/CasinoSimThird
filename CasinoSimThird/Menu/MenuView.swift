import SwiftUI

struct MenuView: View {
    @StateObject var menuModel =  MenuViewModel()
    @Binding var selectedTab: CustomTabBar.TabType
    @State var coin = UserDefaultsManager.shared.coins
    @State var dices = UserDefaultsManager.shared.dices
    @State var isSettings = false
    @State private var playerName = UserDefaultsManager.shared.playerName
    @State var manager = UserDefaultsManager.shared
    
    var body: some View {
        ZStack {
            Color.clear
                .overlay {
                    Image("bgMain")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .ignoresSafeArea()
                }
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack {
                    HStack {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                          Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                    .overlay {
                                        HStack {
                                            Image("coins")
                                                .resizable()
                                                .frame(width: 20, height: 20)
                                            
                                            Rectangle()
                                                .fill(Color(red: 177/255, green: 125/255, blue: 216/255))
                                                .frame(width: 1)
                                                .padding(.vertical, 5)
                                            
                                            Text("\(dices)")
                                                .font(.custom("AbeleRUSDaymarius", size: 16))
                                                .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                            
                                            Spacer()
                                        }
                                        .padding(.horizontal, 10)
                                    }
                            }
                            .frame(width: 120, height: 35)
                            .cornerRadius(20)
                        
                        Spacer()
                        
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                          Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                    .overlay {
                                        HStack {
                                            Image("money")
                                                .resizable()
                                                .frame(width: 18, height: 18)
                                            
                                            Rectangle()
                                                .fill(Color(red: 177/255, green: 125/255, blue: 216/255))
                                                .frame(width: 1)
                                                .padding(.vertical, 5)
                                            
                                            Text("\(coin)")
                                                .font(.custom("AbeleRUSDaymarius", size: 16))
                                                .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                            
                                            Spacer()
                                        }
                                        .padding(.horizontal, 10)
                                    }
                            }
                            .frame(width: 120, height: 35)
                            .cornerRadius(20)
                        
                        Spacer()
                        
                        Button(action: {
                            isSettings = true
                        }) {
                            ZStack {
                                Circle()
                                    .fill(Color(red: 177/255, green: 125/255, blue: 216/255))
                                    .frame(width: 35, height: 35)
                                
                                Circle()
                                    .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                                  Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                                    .frame(width: 33, height: 33)
                                
                                    Image("settings")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 16, height: 16)
                            }
                        }
                    }
                    .shadow(radius: 5, y: 3)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                      Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    Text("WELCOME, \(playerName)!")
                                        .font(.custom("AbeleRUSDaymarius", size: 18))
                                        .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                }
                        }
                        .frame(width: 280, height: 55)
                        .cornerRadius(30)
                        .shadow(radius: 5, y: 3)
                        .padding(.top, 10)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                      Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    VStack(spacing: 15) {
                                        Text("WINNING PERCENTAGE:")
                                            .font(.custom("AbeleRUSDaymarius", size: 19))
                                            .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                        
                                        Spacer()
                                        
                                        TwoRingProgressView(progress: manager.winRate)
                                        
                                        Spacer()
                                    }
                                    .padding(.vertical, 25)
                                }
                        }
                        .frame(width: 280, height: 315)
                        .cornerRadius(30)
                        .shadow(radius: 5, y: 3)
                        .padding(.top, 10)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                      Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    Text("FAVORITE GAMES:")
                                        .font(.custom("AbeleRUSDaymarius", size: 18))
                                        .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                }
                        }
                        .frame(width: 310, height: 40)
                        .cornerRadius(30)
                        .shadow(radius: 5, y: 3)
                        .padding(.top, 10)
                    
                    HStack {
                        ForEach(0..<3, id: \.self) { index in
                            Button(action: {
                                selectedTab = .Games
                            }) {
                             Image("crash\(index + 1)")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 110, height: 147)
                            }
                        }
                    }
                    .padding(.top, 10)
                }
                .padding(.horizontal)
                .padding(.top)
            }
        }
        .fullScreenCover(isPresented: $isSettings) {
            SettingsView()
        }
        .onAppear {
            NotificationCenter.default.addObserver(forName: Notification.Name("RefreshData"), object: nil, queue: .main) { _ in
                coin = UserDefaultsManager.shared.coins
                playerName = UserDefaultsManager.shared.playerName
                dices = UserDefaultsManager.shared.dices
            }
        }
    }
}

#Preview {
    MenuView(selectedTab: .constant(.Home))
}

struct TwoRingProgressView: View {
    var progress: Double
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255),
                                                Color(red: 79/255, green: 62/255, blue: 134/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 25)
                .frame(width: 200, height: 200)
            
            Circle()
                .trim(from: 0, to: CGFloat(progress))
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [Color(red: 240/255, green: 203/255, blue: 142/255),
                                                    Color(red: 233/255, green: 121/255, blue: 84/255),
                                                    Color(red: 220/255, green: 54/255, blue: 117/255)]),
                        center: .center,
                        startAngle: .degrees(0),
                        endAngle: .degrees(340)
                    ),
                    style: StrokeStyle(lineWidth: 25, lineCap: .round)
                )
                .rotationEffect(Angle(degrees: -90))
                .frame(width: 200, height: 200)
            
            VStack(spacing: 0) {
                Text(String(format: "%.0f%%", min(progress, 1.0) * 100))
                    .font(.custom("AbeleRUSDaymarius", size: 49))
                    .foregroundStyle(Color(red: 255/255, green: 201/255, blue: 184/255))
                    .offset(y: -8)
            }
            .offset(y: 10)
        }
    }
}
