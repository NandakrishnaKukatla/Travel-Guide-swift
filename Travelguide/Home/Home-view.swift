//
//  Home-view.swift
//  Travel Guide
//
//  Created by Nxtwave on 19/11/25.
//

import SwiftUI

struct Home_view: View {
    @State private var currentTime = Date()
    var body: some View {
        VStack {
            Text(currentTime.greeting)
                .font(.system(size: 25))
                .padding()
        }
    }
}

#Preview {
    Home_view()
}
