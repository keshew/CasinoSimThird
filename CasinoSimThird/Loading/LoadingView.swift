import SwiftUI

struct LoadingView: View {
    @StateObject var loadingModel = LoadingViewModel()
    @ObservedObject private var soundManager = SoundManager.shared
    @State private var progress: CGFloat = 0
    @State private var percentText: Int = 0
    @State var isTab = false
    var body: some View {
        ZStack {
            Color.clear
                .overlay {
                    Image("bgLoading")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .ignoresSafeArea()
                }
                .ignoresSafeArea()
            
            VStack(spacing: 110) {
                Spacer()
                
                Text("GAME NAME")
                    .font(.custom("AbeleRUSDaymarius", size: 38))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [
                                Color(red: 188/255, green: 125/255, blue: 233/255),
                                Color(red: 76/255, green: 28/255, blue: 160/255)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(radius: 3, y: 3)
                
                Image("dice")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 250, height: 200)
                
                VStack {
                    Text("\(percentText)%")
                        .font(.custom("AbeleRUSDaymarius", size: 18))
                        .foregroundStyle(Color(red: 251/255, green: 196/255, blue: 179/255))
                    
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Rectangle()
                                .fill(Color(red: 57/255, green: 16/255, blue: 128/255))
                                .cornerRadius(20)
                            
                            Rectangle()
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 228/255, green: 189/255, blue: 141/255),
                                            Color(red: 215/255, green: 53/255, blue: 118/255)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: geometry.size.width * progress)
                                .cornerRadius(20)
                                .animation(.linear(duration: 3), value: progress)
                        }
                    }
                    .frame(height: 15)
                    .padding(.horizontal, 50)
                    .padding(.bottom, 50)
                }
            }
        }
        .onAppear {
            progress = 0
            percentText = 0
            progress = 1
            
            Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { timer in
                if percentText >= 100 {
                    timer.invalidate()
                    isTab = true
                } else {
                    percentText += 1
                }
            }
        }
        .fullScreenCover(isPresented: $isTab) {
            TabBarView()
        }
    }
}

#Preview {
    LoadingView()
}
