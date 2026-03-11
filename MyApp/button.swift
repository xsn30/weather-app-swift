//
//  button.swift
//  MyApp
//
//  Created by 许珊宁 on 28.01.26.
//

import SwiftUI

struct button: View {
    var body: some View {
        Button("Send"){
        }
        .buttonStyle(.borderedProminent)
        .tint(.gray)
    }
}

#Preview {
    button()
}
