//
//  SplashView.swift
//  AuthFlow
//
//  Created by Madhavi Gaikwad on 11/12/26.
//


import SwiftUI

struct SplashView: View {

    @State private var animateLogo = false

    var body: some View {
        ZStack {
            Color.blue
                .ignoresSafeArea()

            VStack(spacing: 20) {

                Image(systemName: "lock.shield.fill")
                    .font(.system(size: 85))
                    .foregroundStyle(.white)
                    .scaleEffect(animateLogo ? 1.0 : 0.4)
                    .opacity(animateLogo ? 1.0 : 0.0)

                Text("AuthFlow")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .opacity(animateLogo ? 1.0 : 0.0)

                Text("Secure Authentication Made Simple")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.8))
                    .opacity(animateLogo ? 1.0 : 0.0)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.2)) {
                animateLogo = true
            }
        }
    }
}

#Preview {
    SplashView()
}
