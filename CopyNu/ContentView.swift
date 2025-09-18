//
//  ContentView.swift
//  CopyNu
//
//  Created by WIN603 on 10/09/25.
//

import SwiftUI

struct ContentView: View {
    @State var dinero: String = "$0.00"
    @State var bandera: Bool = false
    @State var icon_eye: String = "eye.fill"
    var body: some View {
        ScrollView(.vertical) {
            VStack(spacing: 0) {
                HStack {
                    ZStack {
                        Circle()
                        .fill(.white)
                        .frame(width: 50, height: 50)
                        .opacity(0.3)
                        Image(systemName: "photo.badge.plus")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(.white)
                    }
                    Spacer()
                    Button(
                        action: {
                            withAnimation(){
                                bandera.toggle()
                            }
                        })
                    {
                        Image(systemName: bandera ? "eye.slash.fill" : "eye.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 28, height: 28)
                            .foregroundStyle(.white)
                            .padding(.trailing, 20.0)
                    }
                    Image(systemName: "questionmark.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 28, height: 28)
                        .foregroundStyle(.white)
                        .padding(.trailing, 20.0)
                    Image(systemName: "person.2.badge.plus.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundStyle(.white)
                        .padding(.trailing, 20.0)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .padding([.top, .leading, .bottom], 20.0)
                .background(Color("primarycolor"))
                HStack() {
                    HStack{
                        Image("recursootro")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 35, height: 35)
                            .foregroundStyle(Color("secondcolor"))
                        Text("Haz crecer tu linea de crédito y tus\nahorros")
                            .padding(.horizontal, 10.0)
                            .frame(width: .infinity, height: 30)
                            .font(.system(size: 12, weight: .medium, design: .default))
                            .foregroundStyle(Color("secondcolor"))
                        Spacer()
                        Image(systemName: "ellipsis")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 15, height: 15)
                            .foregroundStyle(Color("secondcolor"))
                            .rotationEffect(.degrees(90))
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(.white)
                    .cornerRadius(10)
                    .shadow(radius: 10)
                }
                .padding(30)
                .frame(maxWidth: .infinity)
                .frame(height: 100)
                .background(Color("primarycolor"))
                HStack(alignment: .top){
                    VStack(alignment: .leading){
                        Text("Cuenta Nu")
                            .font(.system(size: 16, weight: .medium, design: .default))
                            .foregroundStyle(Color("thirdcolor"))
                            .padding(.bottom, 10.0)
                        Text(dinero)
                                .font(.system(size: 16, weight: .medium, design: .default))
                                .foregroundStyle(Color("thirdcolor"))
                                .opacity(bandera ? 0 : 1)
                                .overlay(
                                    Group {
                                        if bandera {
                                            RoundedRectangle(cornerRadius: 4)
                                                .fill(Color.gray.opacity(0.3))
                                        }
                                    }
                                )
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 15, height: 15)
                        .foregroundStyle(Color("thirdcolor"))
                }
                .padding(.all, 20.0)
                .frame(maxWidth: .infinity)
                .frame(height: 100)
                .background(.black)
                ScrollView(.horizontal) {
                    HStack() {
                        Icons(
                            descripcion: "Recibir y depositar",
                            sheet: "Nuevo",
                            icon: "square.and.arrow.up"
                        )
                        .scaleEffect(0.8)

                        Icons(
                            showSheet: true,
                            descripcion: "Pagar servicio",
                            sheet: "Nuevo",
                            icon: "barcode.viewfinder"
                        )
                        .scaleEffect(0.8)
                          
                        Icons(
                            descripcion: "Transferir dinero",
                            sheet: "Nuevo",
                            icon: "arrow.up.right.square"
                        )
                        .scaleEffect(0.8)

                        Icons(
                            showSheet: true,
                            descripcion: "Bloquear tarjeta",
                            sheet: "Nuevo",
                            icon: "lock.fill"
                        )
                        .scaleEffect(0.8)

                        Icons(
                            showSheet: true,
                            descripcion: "Invertir",
                            sheet: "Pronto",
                            icon: "chart.pie.fill"
                        )
                        .scaleEffect(0.8)
                    }
                }
                .scrollIndicators(.hidden)
                .padding([.top, .bottom, .trailing], 20.0)
                .frame(maxWidth: .infinity)
                .frame(height: 100)
                .background(.black)
                Divider()
                HStack(alignment: .top){
                    VStack(alignment: .leading){
                        Text("Tarjeta de crédito")
                            .font(.system(size: 16, weight: .medium, design: .default))
                            .foregroundStyle(Color("thirdcolor"))
                            .padding(.bottom, 10.0)
                        Text("Saldo actual").font(.system(size: 14, weight: .regular, design: .default)).foregroundStyle(.white).padding(.bottom, 1.0)
                        Text(dinero)
                                .font(.system(size: 16, weight: .medium, design: .default))
                                .foregroundStyle(Color("thirdcolor"))
                                .opacity(bandera ? 0 : 1)
                                .overlay(
                                    Group {
                                        if bandera {
                                            RoundedRectangle(cornerRadius: 4)
                                                .fill(Color.gray.opacity(0.3))
                                        }
                                    }
                                )
                                .padding(.bottom, 10.0)
                        Text("Fecha de corte: 16 SEP")
                            .font(.system(size: 12, weight: .regular, design: .default)).foregroundStyle(.white).padding(.bottom, 1.0)
                        Text("Limite disponible: $7,981.36")
                            .font(.system(size: 12, weight: .regular, design: .default)).foregroundStyle(.white).padding(.bottom, 1.0)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 15, height: 15)
                        .foregroundStyle(Color("thirdcolor"))
                }
                .padding(.all, 20.0)
                .frame(maxWidth: .infinity)
                .frame(height: 150)
                .background(.black)
                Divider()
                HStack{
                    HStack{
                        Image(systemName: "creditcard")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 25, height: 25)
                            .foregroundStyle(.white)
                        Text("Mis tarjetas")
                            .padding(.horizontal, 10.0)
                            .frame(width: .infinity, height: 30)
                            .font(.system(size: 14, weight: .medium, design: .default))
                            .foregroundStyle(.white)
                        Spacer()
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color("rat"))
                    .cornerRadius(10)
                    .shadow(radius: 10)
                }
                .padding(.all, 20.0)
                .frame(maxWidth: .infinity)
                .frame(height: 100)
                .background(.black)
                Divider()
                HStack(alignment: .top){
                    VStack(alignment: .leading){
                        Text("Préstamo personal")
                            .font(.system(size: 16, weight: .medium, design: .default))
                            .foregroundStyle(Color("thirdcolor"))
                            .padding(.bottom, 10.0)
                        Text("Simula y descubre en segundos la oferta que\ntenemos para ti").font(.system(size: 14, weight: .regular, design: .default)).foregroundStyle(Color("thirdcolor")).padding(.bottom, 1.0)
                        Button(
                            action: {
                               
                            })
                        {
                            Text("Simular préstamo")
                                .font(.system(size: 14, weight: .regular, design: .default)).foregroundStyle(.white).padding(.horizontal, 5.0)
                        }.padding(.all, 5.0).background(Color("primarycolor")).cornerRadius(10)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 15, height: 15)
                        .foregroundStyle(Color("thirdcolor"))
                }
                .padding(.all, 20.0)
                .frame(maxWidth: .infinity)
                .frame(height: 150)
                .background(.black)
                Divider()
                HStack(alignment: .top){
                    VStack(alignment: .leading){
                        Text("Descubre más")
                        .font(.system(size: 16, weight: .medium, design: .default))
                        .foregroundStyle(Color("thirdcolor"))
                        .padding(.bottom, 10.0)
                        ScrollView(.horizontal){
                            HStack(spacing: 10){
                                ContentCard(title: "Prueba la Billetera de Google", descripcion: "Agrega tu tarjeta de manera\nrápida y segura",accion: "Saber más",image: "img1")
                                ContentCard(title: "Prueba la Billetera de Google", descripcion: "Agrega tu tarjeta de manera\nrápida y segura",accion: "Saber más",image: "img2")
                                ContentCard(title: "Prueba la Billetera de Google", descripcion: "Agrega tu tarjeta de manera\nrápida y segura",accion: "Saber más",image: "img3")
                            }
                        }
                    }
                    Spacer()
                }
                .padding(.all, 20.0)
                .frame(maxWidth: .infinity)
                .background(.black)
            }
        }
    }
}

#Preview {
    ContentView()
}
