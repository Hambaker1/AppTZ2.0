import SwiftUI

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
        VStack {
            Text("")
        }
    }
}
#Preview {
    CurtainView()
}
