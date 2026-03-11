//
//  ContentView.swift
//  MyApp
//
//  Created by 许珊宁 on 28.01.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
            Text("Swift Demo")
            .font(.title)
            .foregroundStyle(.white)
            .underline(pattern: .dashDot)
            .padding()
            .background(.black)
            .background(in: RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    ContentView()
}
