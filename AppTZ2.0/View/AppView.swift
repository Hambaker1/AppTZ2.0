//
//  AppView.swift
//  AppTZ2.0
//
//  Created by Никита  Соколов on 04.08.2025.
//

import SwiftUI
struct AppView: View {
    @State var selectTab = "1" //выбираем какую кнопку использовать
    init() {
        UITabBar.appearance().isHidden = true
    }
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectTab){
                CitizenView()
                    .tag("1")
                PpView()
                    .tag("2")
            }
        }
        
        // Кнопка1:
        HStack{
            Button {
                selectTab = "1"
            } label: {
                HStack{
                    Image(systemName: "list.bullet")
                        .resizable()
                        .frame(width: 55, height: 45)
                        .padding(.leading, 0)
                        .foregroundStyle(.black)
                }
            }
            .padding(.horizontal, 110)
            
        }
    }
    // Вторая кнопка
    struct CurtainView: View {
        @State private var isShowingCurtain = false //показывает шторку
        
        var body: some View {
            ZStack(alignment: .bottomLeading) {
                Button(action: {
                    isShowingCurtain.toggle()//меняет булевое значение
                }) {
                    Image(systemName: "circle.fill")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .padding(.top, 700)
                        .padding(.leading, 260)
                        .foregroundColor(.blue)
                    
                }
                
                .padding(30)
                .sheet(isPresented: $isShowingCurtain){//шит-шторка
                    travelOptionView
                        .presentationDetents([.medium, .large])
                }
            }
        }
    
        var travelOptionView: some View {
                let lists: [CityyList] = [
                    CityyList(title: "Париж"),
                    CityyList(title: "Берлин"),
                    CityyList(title: "Рим")
                ]
                let colors: [Color] = [.orange, .blue, .pink]

                return VStack {
                    Text("Карусель")
                        .font(.title)

                    TabView {
                        ForEach(Array(zip(lists.indices, lists)), id: \.1.id) { index, item in
                            VStack(spacing: 20) {
                                Text(item.title)
                                    .font(.largeTitle)
                                Circle()
                                    .fill(colors[index % colors.count])
                                    .frame(width: 100, height: 100)
                                Text("Города Европы")
                                    .font(.custom("PlaypenSans-Regular", size: 15))
                            }
                        }
                    }
                    .tabViewStyle(PageTabViewStyle())
                    .frame(height: 300)
                }
                .padding()
            }
        }

        // MARK: - Модель списка
        struct CityyList: Identifiable {
            let id = UUID()
            let title: String
        }

}
        

#Preview {
    AppView()
}
