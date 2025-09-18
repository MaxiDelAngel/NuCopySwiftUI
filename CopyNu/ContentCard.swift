//
//  ContentCard.swift
//  CopyNu
//
//  Created by WIN603 on 12/09/25.
//

import SwiftUI

struct ContentCard: View {
    @State var title: String = ""
    @State var descripcion: String = ""
    @State var accion: String = ""
    @State var image: String = ""
    var body: some View {
        HStack{
            VStack(spacing: 0) {
                Image(image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 125)
                    .clipped()
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.system(size: 16, weight: .medium, design: .default))
                        .foregroundStyle(.white)
                    Text(descripcion).frame(height: 40)
                        .font(.system(size: 14, weight: .regular, design: .default))
                        .foregroundStyle(Color("thirdcolor"))
                    Spacer()
                    Button(action: {}) {
                        Text(accion)
                            .font(.system(size: 14, weight: .regular, design: .default))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 5.0)
                    }
                    .padding(.all, 5.0)
                    .background(Color("primarycolor"))
                    .cornerRadius(10)
                }
                .padding()
            }
            .frame(width: 250, height: 250)
            .background(Color("rat"))
            .cornerRadius(10)
            .shadow(radius: 10)
        }
    }
}

#Preview {
    ContentCard(title: "Prueba la Billetera de Google", descripcion: "Agrega tu tarjeta de manera\nrápida y segura",accion: "Saber más",image: "img3")
}
