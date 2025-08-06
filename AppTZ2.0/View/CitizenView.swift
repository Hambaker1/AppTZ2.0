//
//  CitizenView.swift
//  AppTZ2.0
//
//  Created by Никита  Соколов on 04.08.2025.
//

import SwiftUI

struct City: Identifiable {
    let id = UUID()
    let name: String
    let year: String
}

struct CitizenView: View {
    @State private var cities = [
        City(name: "Париж", year: "III век до н.э"),
        City(name: "Вена", year: "1147 год"),
        City(name: "Берлин", year: "1893 год"),
        City(name: "Варшава", year: "1321 год"),
        City(name: "Милан", year: "1899 год")
            
            
    ]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(cities) { city in
                    HStack {
                        Text(city.name)
                        Spacer()
                        Text("\(city.year)")
                            .foregroundColor(.gray)
                    }
                }
                .onMove { indices, newOffset in
                    cities.move(fromOffsets: indices, toOffset: newOffset)
                }
                .onDelete { indices in
                    cities.remove(atOffsets: indices)
                }
            }
            .navigationTitle("Города")
            .font(.custom("PlaypenSans-Regular", size:15))
            
            .navigationBarTitleDisplayMode(.inline)
            
            // Центрируем заголовок
            .toolbar {
                EditButton()
                    .font(.custom("PlaypenSans-Regular", size:15))
            }
        }
    }
}

#Preview {
    CitizenView()
}
