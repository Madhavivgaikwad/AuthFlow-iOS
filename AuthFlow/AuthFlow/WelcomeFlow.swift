//
//  WelcomeFlow.swift
//  AuthFlow
//
//  Created by Madhavi Gaikwad on 11/12/26.
//


import SwiftUI

struct WelcomeView: View {

    var body: some View {
        VStack(spacing: 22) {

            Spacer()

            // App Logo
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 75))
                .foregroundStyle(.blue)

            // App Name
            Text("AuthFlow")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Your security starts here.")
                .font(.title3)
                .foregroundStyle(.secondary)

            Text("Choose how you want to continue.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()

            // Create Account
            Button(action: {
                print("Create Account tapped")
            }) {
                Text("Create Account")
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            // Login with Email
            Button(action: {
                print("Login with Email tapped")
            }) {
                Text("Login with Email")
                    .fontWeight(.semibold)
                    .foregroundStyle(.blue)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.blue.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            // OR Divider
            HStack {
                Rectangle()
                    .frame(height: 1)
                    .foregroundStyle(.secondary.opacity(0.3))

                Text("OR CONTINUE WITH")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize()

                Rectangle()
                    .frame(height: 1)
                    .foregroundStyle(.secondary.opacity(0.3))
            }
            .padding(.vertical, 5)

            // Google Sign In
            Button(action: {
                print("Google Sign In tapped")
            }) {
                HStack(spacing: 10) {
                    Image("googlelogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)

                    Text("Continue with Google")
                        .fontWeight(.semibold)
                }
                .foregroundStyle(.primary)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            // Apple Sign In
            Button(action: {
                print("Apple Sign In tapped")
            }) {
                HStack(spacing: 10) {
                    Image(systemName: "apple.logo")
                        .font(.title2)

                    Text("Continue with Apple")
                        .fontWeight(.semibold)
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.black)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            Spacer()

            Text("By continuing, you agree to our Terms & Privacy Policy.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.bottom, 10)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
    }
}

#Preview {
    WelcomeView()
}
