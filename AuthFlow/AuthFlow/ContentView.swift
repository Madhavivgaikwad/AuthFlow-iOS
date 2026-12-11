//
//  ContentView.swift
//  AuthFlow
//
//  Created by Madhavi Gaikwad on 11/12/26.
//

import SwiftUI

struct ContentView: View {

    @State private var showSplash = true

    var body: some View {
        Group {
            if showSplash {
                SplashView()
            } else {
                WelcomeView()
            }
        }
        .task {
            try? await Task.sleep(for: .seconds(2.5))

            withAnimation {
                showSplash = false
            }
        }
    }
}
