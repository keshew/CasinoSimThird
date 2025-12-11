import SwiftUI

struct SettingsView: View {
    @StateObject var settingsModel = SettingsViewModel()
    @State var selectedIndex: Int = UserDefaultsManager.shared.selectedPersonIndex
    @State var coin = UserDefaultsManager.shared.coins
    @State var dices = UserDefaultsManager.shared.dices
    @Environment(\.presentationMode) var presentationMode
    @State var showAlert = false
    @State private var playerName = UserDefaultsManager.shared.playerName
    @State private var alertText = ""
    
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
                            NotificationCenter.default.post(name: Notification.Name("RefreshData"), object: nil)
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            ZStack {
                                Circle()
                                    .fill(Color(red: 177/255, green: 125/255, blue: 216/255))
                                    .frame(width: 35, height: 35)
                                
                                Circle()
                                    .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                                Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                                    .frame(width: 33, height: 33)
                                
                                Image("back")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 16, height: 16)
                                    .offset(x: -2)
                            }
                        }
                    }
                    .shadow(radius: 5, y: 3)
                    .padding(.top)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                     Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    HStack {
                                        Text(playerName)
                                            .font(.custom("AbeleRUSDaymarius", size: 18))
                                            .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                        
                                        Spacer()
                                        
                                        Button(action: {
                                            alertText = playerName
                                            showAlert = true
                                        }) {
                                            Image("edit")
                                                .resizable()
                                                .frame(width: 34, height: 34)
                                        }
                                    }
                                    .padding(.horizontal)
                                }
                        }
                        .frame(height: 50)
                        .cornerRadius(30)
                        .shadow(radius: 5, y: 3)
                        .padding(.top, 10)
                        .padding(.horizontal)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                     Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    LazyVGrid(columns: [GridItem(.flexible()),
                                                        GridItem(.flexible()),
                                                        GridItem(.flexible()),
                                                        GridItem(.flexible())]) {
                                        ForEach(0..<7, id: \.self) { index in
                                            Button(action: {
                                                selectedIndex = index
                                                UserDefaultsManager.shared.selectedPersonIndex = index
                                            }) {
                                                Image("per\(index + 1)")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 60, height: 70)
                                                    .shadow(color: selectedIndex == index ? Color(red: 255/255, green: 126/255, blue: 206/255) : .clear, radius: 5)
                                            }
                                        }
                                        .padding(.horizontal, 30)
                                    }
                                }
                        }
                        .frame(height: 160)
                        .cornerRadius(20)
                        .shadow(radius: 5, y: 3)
                        .padding(.top, 10)
                        .padding(.horizontal)
                    
                    HStack {
                        Image(systemName: "speaker.wave.3")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 24, height: 24)
                        
                        Text("Music")
                            .font(.custom("MPLUS1p-Bold", size: 14))
                            .foregroundStyle(.black)
                        
                        Toggle("", isOn: $settingsModel.isMusicOn)
                            .toggleStyle(CustomToggleStyle())
                    }
                    .padding(.horizontal)
                    .padding(.top)
                }
                .padding(.horizontal)
            }
        }
        .alert("Edit Player Name", isPresented: $showAlert) {
            TextField("Enter name", text: $alertText)
            Button("Save") {
                playerName = alertText
                UserDefaultsManager.shared.playerName = alertText
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Enter your new player name")
        }
        .onAppear {
            selectedIndex = UserDefaultsManager.shared.selectedPersonIndex
            playerName = UserDefaultsManager.shared.playerName
        }
    }
}


#Preview {
    SettingsView()
}

struct CustomToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
            Spacer()
            RoundedRectangle(cornerRadius: 16)
                .fill(configuration.isOn ? Color(red: 239/255, green: 24/255, blue: 17/255) : Color(red: 121/255, green: 121/255, blue: 121/255))
                .frame(width: 48, height: 24)
                .overlay(
                    Circle()
                        .fill(configuration.isOn ? Color(red: 250/255, green: 198/255, blue: 198/255) : Color(red: 176/255, green: 176/255, blue: 176/255))
                        .frame(width: 20, height: 20)
                        .offset(x: configuration.isOn ? 12 : -12)
                        .animation(.easeInOut, value: configuration.isOn)
                )
                .onTapGesture {
                    configuration.isOn.toggle()
                }
        }
    }
}
