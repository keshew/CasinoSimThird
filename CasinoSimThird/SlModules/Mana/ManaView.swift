import SwiftUI

struct ManaView: View {
    @StateObject var viewModel =  ManaViewModel()
    @Environment(\.presentationMode) var presentationMode
    @State var dices = UserDefaultsManager.shared.dices
    var paytable = [PayTable(image: "man1", mult: "640x"),
                    PayTable(image: "man2", mult: "320x"),
                    PayTable(image: "man3", mult: "160x"),
                    PayTable(image: "man4", mult: "80x"),
                    PayTable(image: "man5", mult: "40x"),
                    PayTable(image: "man6", mult: "20x"),
                    PayTable(image: "man7", mult: "10x"),
                    PayTable(image: "man8", mult: "5x")]
    
    var body: some View {
        ZStack {
            Color.clear
                .overlay {
                    Image("manaBg")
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
                        .fill(LinearGradient(colors: [Color(red: 240/255, green: 216/255, blue: 255/255),
                                                      Color(red: 124/255, green: 42/255, blue: 190/255),
                                                      Color(red: 240/255, green: 216/255, blue: 255/255),], startPoint: .top, endPoint: .bottom))
                        .overlay {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.black.opacity(0.5))
                                .overlay {
                                    ZStack {
                                        HStack(spacing: 120) {
                                            ForEach(0..<2, id: \.self) { index in
                                                Rectangle()
                                                    .fill(Color(red: 52/255, green: 18/255, blue: 105/255))
                                                    .frame(width: 2, height: 240)
                                            }
                                        }
                                        
                                        VStack(spacing: 10) {
                                            ForEach(0..<3, id: \.self) { row in
                                                HStack(spacing: 40) {
                                                    ForEach(0..<3, id: \.self) { col in
                                                        Image(viewModel.slots[row][col])
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 65, height: 65)
                                                            .padding(.horizontal, 5)
                                                            .shadow(
                                                                color: viewModel.winningPositions.contains(where: { $0.row == row && $0.col == col }) ? Color.yellow : .clear,
                                                                radius: viewModel.isSpinning ? 0 : 25
                                                            )
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                        }
                        .frame(width: 355, height: 240)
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
                        if viewModel.coin >= viewModel.bet {
                            viewModel.spin()
                        }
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
                                            .font(.custom("AbeleRUSDaymarius", size: 24))
                                            .foregroundStyle(Color(red: 255/255, green: 223/255, blue: 171/255))
                                    }
                            }
                            .frame(height: 40)
                            .cornerRadius(30)
                    }
                    .disabled(viewModel.isSpinning)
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
                                    Text("\(viewModel.win)")
                                        .font(.custom("AbeleRUSDaymarius", size: 28))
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
                                    VStack(spacing: 15) {
                                        Text("Collect combinations of symbols.")
                                            .font(.custom("AbeleRUSDaymarius", size: 14))
                                            .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                        
                                        LazyVGrid(columns: [GridItem(.flexible()),
                                                            GridItem(.flexible()),
                                                            GridItem(.flexible())]) {
                                            ForEach(paytable, id: \.id) { item in
                                                HStack {
                                                    Image(item.image)
                                                        .resizable()
                                                        .aspectRatio(contentMode: .fit)
                                                        .frame(width: 24, height: 24)
                                                    
                                                    Text(item.mult)
                                                        .font(.custom("AbeleRUSDaymarius", size: 14))
                                                        .foregroundStyle(Color(red: 204/255, green: 166/255, blue: 232/255))
                                                }
                                            }
                                        }
                                        
                                        Image("paytableMana")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(height: 40)
                                            .padding(.horizontal)
                                    }
                                }
                        }
                        .cornerRadius(12)
                        .padding(.top, 10)
                }
                .padding(.horizontal)
            }
            
            if viewModel.win >= 1000 {
                Color.clear
                    .overlay {
                        Image("jackMan")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .ignoresSafeArea()
                    }
                    .ignoresSafeArea()
                
                VStack {
                    Spacer()
                    
                    Image("jackManLb")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 250, height: 250)
                    
                    Spacer()
                    
                    VStack(spacing: 30) {
                        Text("\(viewModel.win)")
                            .font(.custom("AbeleRUSDaymarius", size: 46))
                            .foregroundStyle(LinearGradient(colors: [Color(red: 213/255, green: 140/255, blue: 239/255),
                                                                     Color(red: 192/255, green: 32/255, blue: 118/255)], startPoint: .top, endPoint: .bottom))
                        
                        Button(action: {
                            viewModel.win = 0
                        }) {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 240/255, green: 203/255, blue: 142/255),
                                                              Color(red: 233/255, green: 121/255, blue: 84/255),
                                                              Color(red: 220/255, green: 54/255, blue: 117/255)], startPoint: .top, endPoint: .bottom))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 30)
                                        .stroke(Color(red: 236/255, green: 152/255, blue: 21/255).opacity(0.7), lineWidth: 2)
                                        .overlay {
                                            Text("TAKE")
                                                .font(.custom("AbeleRUSDaymarius", size: 24))
                                                .foregroundStyle(Color(red: 255/255, green: 223/255, blue: 171/255))
                                        }
                                }
                                .frame(width: 100, height: 40)
                                .cornerRadius(30)
                        }
                    }
                    .padding(.top, 10)
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    ManaView()
}

