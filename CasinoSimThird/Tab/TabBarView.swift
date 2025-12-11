import SwiftUI

struct TabBarView: View {
    @State private var selectedTab: CustomTabBar.TabType = .Home
    
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack {
                if selectedTab == .Home {
                    MenuView(selectedTab: $selectedTab)
                } else if selectedTab == .Games {
                    GamesView()
                } else if selectedTab == .Shop {
                    ShopView()
                }
            }
            .frame(maxHeight: .infinity)
            .safeAreaInset(edge: .bottom) {
                Color.clear.frame(height: 0)
            }
            
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    TabBarView()
}

struct CustomTabBar: View {
    @Binding var selectedTab: TabType
    
    enum TabType: Int {
        case Home
        case Games
        case Shop
        case Achiev
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ZStack(alignment: .top) {
                Rectangle()
                    .fill(LinearGradient(colors: [Color(red: 130/255, green: 90/255, blue: 155/255).opacity(0.7),
                                                  Color(red: 79/255, green: 62/255, blue: 134/255).opacity(0.7)], startPoint: .top, endPoint: .bottom))
                    .frame(height: 110)
                    .edgesIgnoringSafeArea(.bottom)
                
                Rectangle()
                    .fill(Color(red: 177/255, green: 125/255, blue: 216/255))
                    .frame(height: 1)
                    .edgesIgnoringSafeArea(.top)
            }
            .offset(y: 35)
            
            HStack(spacing: 0) {
                TabBarItem(imageName: "tab1", tab: .Home, selectedTab: $selectedTab)
                TabBarItem(imageName: "tab2", tab: .Games, selectedTab: $selectedTab)
                TabBarItem(imageName: "tab3", tab: .Shop, selectedTab: $selectedTab)
            }
            .padding(.top, 10)
            .frame(height: 60)
        }
    }
}

struct TabBarItem: View {
    let imageName: String
    let tab: CustomTabBar.TabType
    @Binding var selectedTab: CustomTabBar.TabType
    
    var body: some View {
        Button(action: {
            selectedTab = tab
        }) {
            VStack(spacing: 12) {
                Image(selectedTab == tab ? imageName + "Picked" : imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 42, height: 42)
            }
            .frame(maxWidth: .infinity)
        }
    }
}
