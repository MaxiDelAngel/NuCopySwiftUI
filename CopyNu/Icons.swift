//
//  Icons.swift
//  CopyNu
//
//  Created by WIN603 on 10/09/25.
//

import SwiftUI

struct Icons: View {
    @State var showSheet: Bool = false
    @State var descripcion: String
    @State var sheet: String
    @State var icon: String
    
    var body: some View {
        VStack {
                ZStack {
                    Circle()
                    .fill(Color("rat"))
                    .frame(width: 70, height: 70)
                    .opacity(0.8)
                    if showSheet {
                        Image(systemName: icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(.white)
                        .offset(y: -5)
                        Rectangle()
                            .frame(width: 50, height: 20)
                            .cornerRadius(5)
                            .offset(y: 28)
                            .foregroundColor(.primarycolor)
                        Text(sheet).font(.caption).bold().foregroundColor(.white).offset(y: 28)
                    } else {
                        Image(systemName: icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(.white)
                    }
                }
            Text(descripcion).lineLimit(2).font(.subheadline).foregroundStyle(.white)
        }
    }
}

#Preview {
    Icons(
        showSheet: true,
        descripcion: "Recibir y depositar",
        sheet: "Nuevo",
        icon: "square.and.arrow.up"
    )
}
