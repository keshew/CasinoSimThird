import SwiftUI

struct DiceView: View {
    @StateObject var viewModel =  DiceViewModel()
    @Environment(\.presentationMode) var presentationMode
    @State var dices = UserDefaultsManager.shared.dices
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
                                            
                                            Text("\(viewModel.coin)")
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
                            }
                        }
                    }
                    .shadow(radius: 5, y: 3)
                    .padding(.top)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 216/255, green: 2/255, blue: 160/255),
                                                      Color(red: 48/255, green: 0/255, blue: 77/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.black.opacity(0.5))
                                .overlay {
                                    HStack(spacing: 40) {
                                        Rectangle()
                                            .fill(LinearGradient(colors: [
                                                Color(red: 248/255, green: 248/255, blue: 248/255),
                                                Color(red: 154/255, green: 168/255, blue: 200/255)
                                            ], startPoint: .topLeading, endPoint: .bottomTrailing))
                                            .frame(width: 80, height: 80)
                                            .cornerRadius(12)
                                            .shadow(radius: 2, x: 3, y: 3)
                                            .rotation3DEffect(
                                                .degrees(Double(viewModel.rotationStep) * 360.0),
                                                axis: (x: 0, y: 1, z: 0)
                                            )
                                            .animation(.easeInOut(duration: 0.25), value: viewModel.rotationStep)
                                            .overlay {
                                                ZStack {
                                                    Circle()
                                                        .fill(Color.white.opacity(0.9))
                                                        .frame(width: 36, height: 36)
                                                        .shadow(radius: 1)
                                                    
                                                    Text("\(viewModel.dice1)")
                                                        .font(.custom("PaytoneOne-Regular", size: 24))
                                                        .foregroundStyle(Color.black)
                                                }
                                            }

                                        Rectangle()
                                            .fill(LinearGradient(colors: [
                                                Color(red: 248/255, green: 248/255, blue: 248/255),
                                                Color(red: 154/255, green: 168/255, blue: 200/255)
                                            ], startPoint: .topLeading, endPoint: .bottomTrailing))
                                            .frame(width: 80, height: 80)
                                            .cornerRadius(12)
                                            .shadow(radius: 2, x: 3, y: 3)
                                            .rotation3DEffect(
                                                .degrees(Double(viewModel.rotationStep) * 360.0),
                                                axis: (x: 0, y: 1, z: 0)
                                            )
                                            .animation(.easeInOut(duration: 0.25), value: viewModel.rotationStep)
                                            .overlay {
                                                ZStack {
                                                    Circle()
                                                        .fill(Color.white.opacity(0.9))
                                                        .frame(width: 36, height: 36)
                                                        .shadow(radius: 1)
                                                    
                                                    Text("\(viewModel.dice2)")
                                                        .font(.custom("PaytoneOne-Regular", size: 24))
                                                        .foregroundStyle(Color.black)
                                                }
                                            }
                                    }
                                    .padding(.horizontal, 15)
                                }
                        }
                        .frame(height: 205)
                        .cornerRadius(20)
                        .padding(.top)
                    
                    ZStack {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                          Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                            .frame(height: 40)
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                    .overlay {
                                        Text("\(viewModel.bet)")
                                            .font(.custom("PaytoneOne-Regular", size: 28))
                                            .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                    }
                            }
                            .cornerRadius(12)
                            .padding(.horizontal)
                        
                        HStack(spacing: 20) {
                            Button(action: {
                                if (viewModel.bet + 50) <= viewModel.coin {
                                    viewModel.bet += 50
                                }
                            }) {
                                Circle()
                                    .fill(LinearGradient(colors: [Color(red: 240/255, green: 203/255, blue: 142/255),
                                                                  Color(red: 233/255, green: 121/255, blue: 84/255),
                                                                  Color(red: 220/255, green: 54/255, blue: 117/255)], startPoint: .top, endPoint: .bottom))
                                    .overlay {
                                        RoundedRectangle(cornerRadius: 30)
                                            .stroke(Color(red: 236/255, green: 152/255, blue: 21/255).opacity(0.7), lineWidth: 2)
                                            .overlay {
                                                Text("+")
                                                    .font(.custom("PaytoneOne-Regular", size: 40))
                                                    .foregroundStyle(.white)
                                                    .offset(y: -3)
                                            }
                                    }
                                    .frame(width: 40, height: 40)
                                    .cornerRadius(30)
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                if viewModel.bet >= 100 {
                                    viewModel.bet -= 50
                                }
                            }) {
                                Circle()
                                    .fill(LinearGradient(colors: [Color(red: 240/255, green: 203/255, blue: 142/255),
                                                                  Color(red: 233/255, green: 121/255, blue: 84/255),
                                                                  Color(red: 220/255, green: 54/255, blue: 117/255)], startPoint: .top, endPoint: .bottom))
                                    .overlay {
                                        RoundedRectangle(cornerRadius: 30)
                                            .stroke(Color(red: 236/255, green: 152/255, blue: 21/255).opacity(0.7), lineWidth: 2)
                                            .overlay {
                                                Text("-")
                                                    .font(.custom("PaytoneOne-Regular", size: 40))
                                                    .foregroundStyle(.white)
                                                    .offset(y: -1)
                                            }
                                    }
                                    .frame(width: 40, height: 40)
                                    .cornerRadius(30)
                            }
                        }
                    }
                    .padding(.top)
                    
                    Button(action: {
                        viewModel.startRoll()
                    }) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 240/255, green: 203/255, blue: 142/255),
                                                          Color(red: 233/255, green: 121/255, blue: 84/255),
                                                          Color(red: 220/255, green: 54/255, blue: 117/255)], startPoint: .top, endPoint: .bottom))
                            .overlay {
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(Color(red: 236/255, green: 152/255, blue: 21/255).opacity(0.7), lineWidth: 2)
                                    .overlay {
                                        Text("BET")
                                            .font(.custom("PaytoneOne-Regular", size: 24))
                                            .foregroundStyle(Color(red: 255/255, green: 223/255, blue: 171/255))
                                    }
                            }
                            .frame(height: 40)
                            .cornerRadius(30)
                    }
                    .padding(.top, 10)
                    
                    Text("LAST WIN")
                        .font(.custom("PaytoneOne-Regular", size: 24))
                        .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                        .padding(.top, 10)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                      Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                        .frame(height: 40)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    Text("\(viewModel.lastWin)")
                                        .font(.custom("PaytoneOne-Regular", size: 28))
                                        .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                }
                        }
                        .cornerRadius(12)
                        .padding(.top, 10)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.6),
                                                      Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.6)], startPoint: .leading, endPoint: .trailing))
                        .frame(height: 180)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    Text("""
When placing a bet, you roll the dice. Different combinations give different multipliers to your bet.

Combinations giving 3, 7, and 12 - x100

Combinations consisting of identical cubes (1-1, 2-2, etc.) give a similar bonus - 5-5 = x5

Combinations totaling 6 and 9 - x0
""")
                                    .font(.custom("PaytoneOne-Regular", size: 14))
                                    .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                }
                        }
                        .cornerRadius(12)
                        .padding(.top, 10)
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    DiceView()
}

