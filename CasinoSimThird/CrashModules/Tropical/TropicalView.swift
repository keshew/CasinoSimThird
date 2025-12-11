import SwiftUI

struct TropicalView: View {
    @StateObject var viewModel =  TropicalViewModel()
    @Environment(\.presentationMode) var presentationMode
    @State var dices = UserDefaultsManager.shared.dices
    var body: some View {
        ZStack {
            Color.clear
                .overlay {
                    Image("tropicalBg")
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
                        .fill(LinearGradient(colors: [Color(red: 222/255, green: 112/255, blue: 167/255),
                                                      Color(red: 199/255, green: 28/255, blue: 96/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .overlay {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.black.opacity(0.5))
                                .overlay {
                                    LazyVGrid(columns: [
                                        GridItem(.flexible(minimum: 40, maximum: 50)),
                                        GridItem(.flexible(minimum: 40, maximum: 50)),
                                        GridItem(.flexible(minimum: 40, maximum: 50)),
                                        GridItem(.flexible(minimum: 40, maximum: 50)),
                                        GridItem(.flexible(minimum: 40, maximum: 50))
                                    ], spacing: 5) {
                                        ForEach(0..<25, id: \.self) { index in
                                            Button(action: {
                                                viewModel.selectCard(at: index)
                                            }) {
                                                Group {
                                                    if viewModel.cards[index].isOpen, let symbol = viewModel.cards[index].symbol {
                                                        Image(symbol.imageName)
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 35, height: 35)
                                                    } else {
                                                        Text("?")
                                                            .font(.custom("PaytoneOne-Regular", size: 24))
                                                            .foregroundStyle(Color(red: 255/255, green: 223/255, blue: 171/255))
                                                    }
                                                }
                                                .frame(width: 40, height: 40)
                                                .background(
                                                    RoundedRectangle(cornerRadius: 10)
                                                        .fill(
                                                            LinearGradient(
                                                                colors: viewModel.cards[index].symbol?.backgroundColors ?? [
                                                                    Color(red: 236/255, green: 186/255, blue: 114/255),
                                                                    Color(red: 198/255, green: 111/255, blue: 65/255)
                                                                ],
                                                                startPoint: .top,
                                                                endPoint: .bottom
                                                            )
                                                        )
                                                        .overlay(
                                                            RoundedRectangle(cornerRadius: 10)
                                                                .stroke(Color(red: 236/255, green: 152/255, blue: 21/255).opacity(0.7), lineWidth: 2)
                                                        )
                                                )
                                                .scaleEffect(viewModel.isAnimating ? 1.1 : 1.0)
                                                .animation(.easeInOut(duration: 0.2), value: viewModel.isAnimating)
                                            }
                                            .disabled(!viewModel.gameStarted || viewModel.isAnimating || viewModel.openedCount >= 8 || viewModel.cards[index].isOpen)
                                            .opacity(viewModel.isAnimating || !viewModel.gameStarted || viewModel.openedCount >= 8 ? 0.7 : 1.0)
                                        }
                                    }
                                }
                        }
                        .frame(height: 245)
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
                        viewModel.startGame()
                    }) {
                        Rectangle()
                            .fill(LinearGradient(colors: [
                                Color(red: 240/255, green: 203/255, blue: 142/255),
                                Color(red: 233/255, green: 121/255, blue: 84/255),
                                Color(red: 220/255, green: 54/255, blue: 117/255)
                            ], startPoint: .top, endPoint: .bottom))
                            .overlay {
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(Color(red: 236/255, green: 152/255, blue: 21/255).opacity(0.7), lineWidth: 2)
                                    .overlay {
                                        Text(viewModel.gameStarted ? "GAME ON" : "BET")
                                            .font(.custom("PaytoneOne-Regular", size: 24))
                                            .foregroundStyle(Color(red: 255/255, green: 223/255, blue: 171/255))
                                    }
                            }
                            .frame(height: 40)
                            .cornerRadius(30)
                    }
                    .padding(.top, 10)
                    .disabled(viewModel.gameStarted)

                    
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
                        .frame(height: 100)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    Text("""
Open the cards one at a time. The cost of one card is your bet. Each symbol increases your bonus to the bet x5. The volcano symbol resets your accumulated bonus. A special coin increases your bonus x100.
""")
                                    .font(.custom("PaytoneOne-Regular", size: 14))
                                    .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                    .padding(.vertical, 5)
                                    .padding(.horizontal, 10)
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
    TropicalView()
}

