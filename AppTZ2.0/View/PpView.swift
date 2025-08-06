import SwiftUI

struct CityList: Identifiable {
    let id = UUID()
    let title: String
}

struct PpView: View {
    @State private var showCarousel = false

    // Пример данных
    let lists = [
        CityList(title: "Европа"),
        CityList(title: "Азия"),
        CityList(title: "Америка")
    ]

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        showCarousel = true
                    }) {
                        Image(systemName: "circle.fill")
                            .resizable()
                            .foregroundColor(.blue)
                            .frame(width: 60, height: 60)
                            .padding(.trailing, 30)
                        
                    }
                }
            }
        }
        .sheet(isPresented: $showCarousel) {
            CarouselMenu(lists: lists)
                .presentationDetents([.medium])
        }
    }
}

struct CarouselMenu: View {
    let lists: [CityList]
    @Environment(\.dismiss) var dismiss
    @State private var selectedIndex = 0

    let colors: [Color] = [.orange, .blue, .pink]

    var body: some View {
        VStack {
            HStack {
                Spacer()
                Button("Закрыть") {
                    dismiss()
                }
                .padding()
            }

            TabView(selection: $selectedIndex) {
                ForEach(lists.indices, id: \.self) { index in
                    VStack(spacing: 20) {
                        Text(lists[index].title)
                            .font(.largeTitle)
                            .bold()

                        Circle()
                            .fill(colors[index % colors.count])
                            .frame(width: 100, height: 100)
                        Text("Список городов в Европе")
                            .font(.custom("PlaypenSans-Regular", size:15))

                    }
                    .tag(index)
                }
            }
            .tabViewStyle(PageTabViewStyle())
            .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
            .frame(height: 300)

            Spacer()
        }
    }
}

#Preview {
    PpView()
}
