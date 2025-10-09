//
//  EmployerLoginView.swift
//  SkillBridge
//
//  Created by SAIL on 30/06/25.
//

import SwiftUI

struct EmployerLoginView: View {
    @State private var mailID = "Dhayalan@gmail.cm"
    @State private var password = "123456789"
    @State private var showPassword = false
    @State private var isLoading = false
    @State private var errorMessage = ""
    @State private var navigateToRegistration = false
    @State private var navigateToForgotPassword = false

    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 25) {
                    Spacer().frame(height: 30)

                    // Title
                    VStack(spacing: 6) {
                        Text("Employer Login")
                            .font(.largeTitle.bold())
                            .foregroundColor(.white)

                        Text("Login to manage and hire workers")
                            .foregroundColor(.gray)
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity)

                    // Mail ID
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Mail ID")
                            .foregroundColor(.gray)

                        TextField("Enter mail ID", text: $mailID)
                            .keyboardType(.emailAddress)
                            .padding()
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                            .foregroundColor(.white)
                    }

                    // Password
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Password")
                            .foregroundColor(.gray)

                        HStack {
                            if showPassword {
                                TextField("Enter password", text: $password)
                            } else {
                                SecureField("Enter password", text: $password)
                            }

                            Button(action: {
                                showPassword.toggle()
                            }) {
                                Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                    }

                    // Error Message
                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.footnote)
                    }

                    // Login Button
                    Button(action: loginEmployer) {
                        if isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(10)
                        } else {
                            Text("Log In")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                    }

                    // Forgot Password
                    Button(action: {
                        navigateToForgotPassword = true
                    }) {
                        Text("Forgot Password?")
                            .foregroundColor(.blue)
                    }

                    // Register Navigation
                    HStack {
                        Text("New to SkillBridge?")
                            .foregroundColor(.white)
                        Button("Register") {
                            navigateToRegistration = true
                        }
                        .foregroundColor(.blue)
                    }

                    Spacer()

                    Text("By continuing, you agree to our Terms & Privacy Policy")
                        .font(.footnote)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding()

                // Navigation Links
                NavigationLink("", destination: employerRegistrationView(), isActive: $navigateToRegistration)
                NavigationLink("", destination: ForgotPasswordView(), isActive: $navigateToForgotPassword)
            }
        }
    }

    func loginEmployer() {
        guard !mailID.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter both email and password."
            return
        }

        isLoading = true
        errorMessage = ""

        guard let url = URL(string: "http://localhost/skillbridge/employerlogin.php") else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let postString = "email=\(mailID)&password=\(password)" // ✅ Corrected key name

        request.httpBody = postString.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                isLoading = false

                if let error = error {
                    errorMessage = "Error: \(error.localizedDescription)"
                    return
                }

                guard let data = data else {
                    errorMessage = "No response from server."
                    return
                }

                if let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    if let message = json["message"] as? String, message == "Login successful",
                       let debug = json["debug"] as? [String: Any],
                       let id = debug["employer_id"] as? Int {

                        // ✅ Set app state when login is successful
                       
                        appState.userType = "employer"
                        appState.workerID = id
                        appState.isLoggedIn = true
                        print("✅ Employer logged in. ID: \(id)")
                        dismiss() // Go back to RootView
                    } else {
                        errorMessage = json["message"] as? String ?? "Login failed."
                    }
                } else {
                    errorMessage = "Failed to parse response."
                }


            }
        }.resume()
    }
}

#Preview {
    EmployerLoginView()
}


