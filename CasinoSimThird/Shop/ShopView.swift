import SwiftUI

struct ShopView: View {
    @StateObject var shopModel =  ShopViewModel()
    @State var showAlert = false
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
                                            
                                            Text("\(shopModel.dices)")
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
                                            
                                            Text("\(shopModel.coin)")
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
                    
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 234/255, green: 228/255, blue: 228/255),
                                                          Color(red: 243/255, green: 178/255, blue: 93/255),
                                                          Color(red: 238/255, green: 77/255, blue: 168/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                    .overlay {
                                        HStack {
                                            Spacer()
                                            
                                            VStack(spacing: 20) {
                                                VStack(alignment: .trailing, spacing: 15) {
                                                    Text("DAILY REWARD!")
                                                        .font(.custom("AbeleRUSDaymarius", size: 26))
                                                        .foregroundStyle(Color(red: 255/255, green: 223/255, blue: 171/255))
                                                    
                                                    Text("Daily reward for replenishing\nyour balance")
                                                        .font(.custom("AbeleRUSDaymarius", size: 14))
                                                        .foregroundStyle(Color(red: 255/255, green: 223/255, blue: 171/255))
                                                }
                                                
                                                VStack {
                                                    Text(shopModel.formattedTime())
                                                        .font(.custom("AbeleRUSDaymarius", size: 14))
                                                        .foregroundStyle(Color(red: 129/255, green: 52/255, blue: 46/255))
                                                    
                                                    Button(action: {
                                                        shopModel.claimReward()
                                                        shopModel.coin = UserDefaultsManager.shared.coins
                                                    }) {
                                                        Rectangle()
                                                            .fill(LinearGradient(colors: [Color(red: 219/255, green: 232/255, blue: 156/255),
                                                                                          Color(red: 159/255, green: 238/255, blue: 84/255),
                                                                                          Color(red: 62/255, green: 228/255, blue: 148/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                                            .frame(width: 100, height: 30)
                                                            .overlay {
                                                                Text("TAKE")
                                                                    .font(.custom("AbeleRUSDaymarius", size: 16))
                                                                    .foregroundStyle(Color(red: 24/255, green: 132/255, blue: 55/255))
                                                            }
                                                            .cornerRadius(20)
                                                            .shadow(color: Color(red: 24/255, green: 132/255, blue: 55/255), radius: 0, y: 2)
                                                    }
                                                }
                                            }
                                        }
                                        .padding(.horizontal, 15)
                                    }
                            }
                            .frame(height: 175)
                            .cornerRadius(20)
                        
                        Image("daily")
                            .resizable()
                            .frame(width: 170, height: 170)
                            .offset(x: 10)
                    }
                    .padding(.top)
                    
                    ZStack(alignment: .trailing) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 192/255, green: 138/255, blue: 219/255),
                                                          Color(red: 116/255, green: 61/255, blue: 183/255),
                                                          Color(red: 71/255, green: 130/255, blue: 197/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                    .overlay {
                                        HStack {
                                            VStack(spacing: 20) {
                                                VStack(alignment: .leading, spacing: 15) {
                                                    Text("SET OF DICE! x1.000")
                                                        .font(.custom("AbeleRUSDaymarius", size: 26))
                                                        .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                                    
                                                    Text("A set of dice that can be used\nto purchase NEW GAMES!")
                                                        .font(.custom("AbeleRUSDaymarius", size: 14))
                                                        .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                                }
                                                
                                                VStack {
                                                    HStack {
                                                        Image("money")
                                                            .resizable()
                                                            .frame(width: 12, height: 12)
                                                        
                                                        Text("1.000.000")
                                                            .font(.custom("AbeleRUSDaymarius", size: 14))
                                                            .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                                    }
                                                    
                                                    Button(action: {
                                                        shopModel.buyEnergy()
                                                    }) {
                                                        Rectangle()
                                                            .fill(LinearGradient(colors: [Color(red: 219/255, green: 232/255, blue: 156/255),
                                                                                          Color(red: 159/255, green: 238/255, blue: 84/255),
                                                                                          Color(red: 62/255, green: 228/255, blue: 148/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                                            .frame(width: 100, height: 30)
                                                            .overlay {
                                                                Text("BUY")
                                                                    .font(.custom("AbeleRUSDaymarius", size: 16))
                                                                    .foregroundStyle(Color(red: 24/255, green: 132/255, blue: 55/255))
                                                            }
                                                            .cornerRadius(20)
                                                            .shadow(color: Color(red: 24/255, green: 132/255, blue: 55/255), radius: 0, y: 2)
                                                    }
                                                    .alert("You don't have enough balance", isPresented: $shopModel.showAlert) {
                                                        Button("OK") {}
                                                    }
                                                }
                                            }
                                            
                                            Spacer()
                                        }
                                        .padding(.horizontal, 15)
                                    }
                            }
                            .frame(height: 175)
                            .cornerRadius(20)
                        
                        Image("dice2")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 170, height: 170)
                            .offset(x: -10)
                    }
                    .padding(.top, 5)
                    
                    LazyVGrid(columns: [GridItem(.flexible(minimum: 110, maximum: 130)),
                                        GridItem(.flexible(minimum: 110, maximum: 130)),
                                        GridItem(.flexible(minimum: 110, maximum: 130))], spacing: 0) {
                        ForEach(0..<12, id: \.self) { index in
                            ZStack {
                                Image("buy\(index + 1)")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 110, height: 147)
                                
                                VStack(spacing: 10) {
                                    HStack(spacing: 5) {
                                        Image("coins")
                                            .resizable()
                                            .frame(width: 12, height: 12)
                                        
                                        Text("1.000.000")
                                            .font(.custom("AbeleRUSDaymarius", size: 14))
                                            .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                    }
                                    
                                    Button(action: {
                                        showAlert = true
                                    }) {
                                        Rectangle()
                                            .fill(LinearGradient(colors: [Color(red: 219/255, green: 232/255, blue: 156/255),
                                                                          Color(red: 159/255, green: 238/255, blue: 84/255),
                                                                          Color(red: 62/255, green: 228/255, blue: 148/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                            .frame(width: 80, height: 20)
                                            .overlay {
                                                Text("BUY")
                                                    .font(.custom("AbeleRUSDaymarius", size: 12))
                                                    .foregroundStyle(Color(red: 24/255, green: 132/255, blue: 55/255))
                                            }
                                            .cornerRadius(10)
                                            .shadow(color: Color(red: 24/255, green: 132/255, blue: 55/255), radius: 0, y: 2)
                                    }
                                }
                            }
                            .alert("You don't have enough dices", isPresented: $showAlert) {
                                Button("OK") {}
                            }
                        }
                        .padding(.top)
                    }
                    
                    Color.clear.frame(height: 80)
                }
                .padding(.horizontal)
            }
        }
        .fullScreenCover(isPresented: $isSettings) {
            SettingsView()
        }
    }
}

#Preview {
    ShopView()
}

