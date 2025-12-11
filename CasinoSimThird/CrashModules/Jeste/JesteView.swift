import SwiftUI

struct JesteView: View {
    @StateObject var viewModel =  JesteViewModel()
    @Environment(\.presentationMode) var presentationMode
    @State var dices = UserDefaultsManager.shared.dices
    var body: some View {
        ZStack {
            Color.clear
                .overlay {
                    Image("bgjeste")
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
                                        GridItem(.flexible(minimum: 50, maximum: 60)),
                                        GridItem(.flexible(minimum: 50, maximum: 60)),
                                        GridItem(.flexible(minimum: 50, maximum: 60)),
                                        GridItem(.flexible(minimum: 50, maximum: 60)),
                                        GridItem(.flexible(minimum: 50, maximum: 60))
                                    ], spacing: 10) {
                                        ForEach(0..<15, id: \.self) { index in
                                            Button(action: {
                                                viewModel.selectCard(at: index)
                                            }) {
                                                Group {
                                                    if viewModel.cards[index].isOpen, let symbol = viewModel.cards[index].symbol {
                                                        Image(symbol.rawValue)
                                                            .resizable()
                                                            .frame(width: 40, height: 60)
                                                            .scaleEffect(viewModel.isAnimating ? 1.1 : 1.0)
                                                    } else {
                                                        Image("jesteBack")
                                                            .resizable()
                                                            .frame(width: 40, height: 60)
                                                    }
                                                }
                                                .opacity(viewModel.isAnimating || !viewModel.gameStarted || viewModel.openedCount >= 5 ? 0.7 : 1.0)
                                            }
                                            .disabled(!viewModel.gameStarted || viewModel.isAnimating || viewModel.openedCount >= 5 || viewModel.cards[index].isOpen)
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
                    .disabled(viewModel.gameStarted || viewModel.isAnimating)

                    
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
                        .frame(height: 200)
                        .overlay {
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(red: 177/255, green: 125/255, blue: 216/255))
                                .overlay {
                                    Text("""
Select a card. Each bet you place will be equal to the cost of opening the card. The cards feature images that give different multipliers to your bet.

A pair of identical symbols - x10

Three identical symbols - x15

Symbols of the same color - x100

Symbols of different colors open one after another - x0.5
""")
                                    .font(.custom("PaytoneOne-Regular", size: 14))
                                    .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                    .padding(.vertical, 5)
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
    JesteView()
}

