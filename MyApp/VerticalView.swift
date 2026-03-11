//
//  VerticalView.swift
//  MyApp
//
//  Created by 许珊宁 on 28.01.26.
//

import SwiftUI

struct VerticalView: View {
    var body: some View {
        ZStack{
            Image("background")
                .resizable()
                .scaledToFill()
            VStack{
                Text("Swift Demo")
                    .font(.title)
                    .foregroundStyle(.white)
                    .underline(pattern: .dashDot)
                    .padding()
                    .background(.black)
                    .background(in: RoundedRectangle(cornerRadius: 8))
                Button("Send"){
                }
                .buttonStyle(.borderedProminent)
                .tint(.gray)
            }
        }
    }
}

#Preview {
    VerticalView()
}
