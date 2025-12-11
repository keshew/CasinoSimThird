import SwiftUI

struct GamesView: View {
    @StateObject var gamesModel =  GamesViewModel()
    @State var isSlot = true
    @State var isCrush = true
    @State var showAlert = false
    @State var crash1 = false
    @State var crash2 = false
    @State var crash3 = false
    @State var slot1 = false
    @State var slot2 = false
    @State var slot3 = false
    @State var coin = UserDefaultsManager.shared.coins
    @State var dices = UserDefaultsManager.shared.dices
    @State var isSettings = false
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
                    .padding(.top)
                    
                    HStack {
                        Button(action: {
                            withAnimation {
                                if isCrush, !isSlot {
                                    isSlot = true
                                    isCrush = true
                                } else {
                                    isCrush.toggle()
                                }
                            }
                        }) {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255),
                                                              Color(red: 79/255, green: 62/255, blue: 134/255)], startPoint: .leading, endPoint: .trailing))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                        .overlay {
                                            Text("CRUSH")
                                                .font(.custom("AbeleRUSDaymarius", size: 16))
                                                .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                        }
                                }
                                .frame(width: 120, height: 35)
                                .cornerRadius(20)
                        }
                        .shadow(color: isCrush ? Color(red: 177/255, green: 125/255, blue: 216/255) : .clear, radius: 5, y: 3)
                        
                        Button(action: {
                            withAnimation {
                                if !isCrush, isSlot {
                                    isSlot = true
                                    isCrush = true
                                } else {
                                    isSlot.toggle()
                                }
                            }
                        }) {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255),
                                                              Color(red: 79/255, green: 62/255, blue: 134/255)], startPoint: .leading, endPoint: .trailing))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                        .overlay {
                                            Text("SLOT")
                                                .font(.custom("AbeleRUSDaymarius", size: 16))
                                                .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                        }
                                }
                                .frame(width: 120, height: 35)
                                .cornerRadius(20)
                        }
                        .shadow(color: isSlot ? Color(red: 177/255, green: 125/255, blue: 216/255) : .clear, radius: 5, y: 3)
                    }
                    .padding(.top)
                    
                    if isCrush {
                        LazyVGrid(columns: [GridItem(.flexible(minimum: 110, maximum: 130)),
                                            GridItem(.flexible(minimum: 110, maximum: 130)),
                                            GridItem(.flexible(minimum: 110, maximum: 130))], spacing: 0) {
                            ForEach(0..<9, id: \.self) { index in
                                Button(action: {
                                    if index <= 2 {
                                        switch index {
                                        case 0: crash1 = true
                                        case 1: crash2 = true
                                        case 2: crash3 = true
                                        default: print("ohh")
                                        }
                                    } else {
                                        showAlert = true
                                    }
                                }) {
                                    Image("crash\(index + 1)")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 110, height: 147)
                                }
                                .alert("You can find more games in the store", isPresented: $showAlert) {
                                    Button("OK") {}
                                }
                            }
                            .padding(.top)
                        }
                    }
                    
                    if isCrush, isSlot {
                        Rectangle()
                            .fill(Color(red: 204/255, green: 166/255, blue: 232/255))
                            .frame(height: 2)
                            .padding(.top)
                    }
                    
                    if isSlot {
                        LazyVGrid(columns: [GridItem(.flexible(minimum: 110, maximum: 130)),
                                            GridItem(.flexible(minimum: 110, maximum: 130)),
                                            GridItem(.flexible(minimum: 110, maximum: 130))], spacing: 0) {
                            ForEach(0..<9, id: \.self) { index in
                                Button(action: {
                                    if index <= 2 {
                                        switch index {
                                        case 0: slot1 = true
                                        case 1: slot2 = true
                                        case 2: slot3 = true
                                        default: print("oooh")
                                        }
                                    } else {
                                        showAlert = true
                                    }
                                }) {
                                    Image("slot\(index + 1)")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 110, height: 147)
                                }
                                .alert("You can find more games in the store", isPresented: $showAlert) {
                                    Button("OK") {}
                                }
                            }
                            .padding(.top)
                        }
                    }
                    
                    Color.clear.frame(height: 80)
                }
                .padding(.horizontal)
            }
        }
        .fullScreenCover(isPresented: $crash1) {
            DiceView()
        }
        .fullScreenCover(isPresented: $crash2) {
            JesteView()
        }
        .fullScreenCover(isPresented: $crash3) {
            TropicalView()
        }
        .fullScreenCover(isPresented: $slot1) {
            NeonView()
        }
        .fullScreenCover(isPresented: $slot2) {
            FruitsView()
        }
        .fullScreenCover(isPresented: $slot3) {
            ManaView()
        }
        .fullScreenCover(isPresented: $isSettings) {
            SettingsView()
        }
        .onAppear {
            NotificationCenter.default.addObserver(forName: Notification.Name("RefreshData"), object: nil, queue: .main) { _ in
                coin = UserDefaultsManager.shared.coins
                dices = UserDefaultsManager.shared.dices
            }
        }
    }
}

#Preview {
    GamesView()
}

