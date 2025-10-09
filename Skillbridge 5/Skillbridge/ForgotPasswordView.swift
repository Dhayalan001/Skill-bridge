//
//  ForgotPasswordView.swift
//  Skill Bridge
//
//  Created by SAIL on 16/05/25.
//

import SwiftUI

struct ForgotPasswordView: View {
    @State private var email: String = ""
    @State private var navigateToLogin = false // Add this line

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.edgesIgnoringSafeArea(.all)

                VStack {
                    HStack {
                        Image(systemName: "chevron.backward")
                            .foregroundColor(.white)
                        Text("Back")
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding(.leading)
                    .padding(.top)
                    .onTapGesture {
                        // Handle back button action
                        print("Back tapped")
                    }

                    Spacer()
                        .frame(height: 50)

                    Image(systemName: "lock.fill")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .padding(.bottom, 10)

                    Text("Forgot Password?")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("No worries. We'll help you reset it.")
                        .foregroundColor(.gray)
                        .padding(.bottom)

                    VStack(alignment: .leading) {
                        Text("Email address")
                            .foregroundColor(.gray)
                            .padding(.leading)

                        TextField("Enter your email", text: $email)
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                    .padding(.horizontal)

                    Button(action: {
                        // Handle send reset link action
                        print("Send Reset Link tapped")
                    }) {
                        Text("Send Reset Link")
                            .foregroundColor(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                    .padding()

                    // Navigation trigger
                    Button(action: {
                        navigateToLogin = true
                    }) {
                        Text("Back to Login")
                            .foregroundColor(.blue)
                    }
                    .padding(.bottom)

                    // Hidden NavigationLink
                    NavigationLink(destination: EmployerLoginView(), isActive: $navigateToLogin) {
                        EmptyView()
                    }

                    Spacer()
                }
            }
        }
    }
}

struct ForgotPasswordView_Previews: PreviewProvider {
    static var previews: some View {
        ForgotPasswordView()
    }
}
