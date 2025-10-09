import SwiftUI

struct workerLoginView: View {
   
    @State private var mailID = "dhayalan@gmail.com"
    @State private var password = "dhayalan"
    @State private var showPassword = false
    @State private var isLoading = false
    @State private var errorMessage = ""
    @State private var navigateToRegistration = false
    @State private var navigateToForgotPassword = false
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject  var appState : AppState

  

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 25) {
                    Spacer().frame(height: 30)

                    // Title
                    VStack(spacing: 6) {
                        Text("Worker Login")
                            .font(.largeTitle.bold())
                                .foregroundColor(.white)

                        Text("Login to find jobs and get hired")
                            .foregroundColor(.gray)
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity)

                    // Phone Number
                    VStack(alignment: .leading, spacing: 10) {
                        Text("mail id")
                            .foregroundColor(.gray)

                            TextField("Enter maid", text: $mailID)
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

                    // Login Button
                    Button(action: {
                        loginWorker()
                    }) {
                        Text("Log In")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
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
                NavigationLink("", destination: WorkerRegistrationView(), isActive: $navigateToRegistration)
                NavigationLink("", destination: ForgotPasswordView(), isActive: $navigateToForgotPassword)
            }
        }
    }
    func loginWorker() {
            guard !mailID.isEmpty, !password.isEmpty else {
                errorMessage = "Please enter both email and password."
                return
            }

            isLoading = true
            errorMessage = ""

            guard let url = URL(string: "http://localhost/skillbridge/workerlogin.php") else {
                errorMessage = "Invalid URL"
                isLoading = false
                return
            }

            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            let postString = "mail_id=\(mailID)&password=\(password)"
            request.httpBody = postString.data(using: .utf8)
            request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

            URLSession.shared.dataTask(with: request) { data, response, error in
                DispatchQueue.main.async {
                    self.isLoading = false

                    if let error = error {
                        self.errorMessage = "Error: \(error.localizedDescription)"
                        return
                    }

                    guard let data = data else {
                        self.errorMessage = "No response from server."
                        return
                    }

                    if let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                        if json["status"] as? String == "success",
                           let id = json["worker_id"] as? Int,
                           let fullName = json["full_name"] as? String {
                            
                            appState.userType = "worker"
                            appState.workerID = id
                            appState.fullName = fullName

                            
                            appState.isLoggedIn = true
                           
                            print("✅ Logged in as \(fullName), ID: \(id)")
                            dismiss() // Go back to RootView
                        } else {
                            self.errorMessage = json["message"] as? String ?? "Unknown error"
                        }
                    } else {
                        self.errorMessage = "Failed to parse response."
                    }
                }
            }.resume()
        }
}



#Preview {
    workerLoginView()
        .environmentObject(AppState())
}
