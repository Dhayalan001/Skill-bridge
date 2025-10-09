import SwiftUI

// MARK: - Models
struct EmployerProfileResponse: Decodable {
    let status: String
    let profile: EmployerProfile
}

struct EmployerProfile: Decodable {
    let name: String
    let company: String
    let location: String
    let email: String
    let mobile: String
    let industry: String
}

// MARK: - Employer Profile View
struct EmployerProfileView: View {
    @EnvironmentObject var appState: AppState   // ✅ use AppState
    @State private var profile: EmployerProfile?
    @State private var isLoading = true
    @State private var loadError: String?

    var employerID: Int = 1
    var baseURL: String = "http://127.0.0.1/skillbridge"

    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    if isLoading {
                        ProgressView("Loading...")
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .frame(maxWidth: .infinity, minHeight: 300)
                    } else if let profile = profile {
                        VStack(spacing: 24) {
                            // Header
                            VStack(spacing: 12) {
                                Image(systemName: "building.2.crop.circle.fill")
                                    .resizable()
                                    .frame(width: 100, height: 100)
                                    .foregroundColor(.gray)

                                Text(profile.name.isEmpty ? "No Name" : profile.name)
                                    .font(.title2).bold().foregroundColor(.white)

                                Text(profile.company.isEmpty ? "No Company" : profile.company)
                                    .font(.subheadline).foregroundColor(.gray)
                            }
                            .padding(.top, 24)

                            // Info Card
                            VStack(spacing: 12) {
                                InfoRow(icon: "mappin.and.ellipse", text: profile.location)
                                InfoRow(icon: "envelope.fill", text: profile.email.isEmpty ? "No Email" : profile.email)
                                InfoRow(icon: "phone.fill", text: profile.mobile)
                                InfoRow(icon: "hammer.fill", text: profile.industry.isEmpty ? "—" : profile.industry)
                            }
                            .padding()
                            .background(Color(red: 0.15, green: 0.17, blue: 0.22))
                            .cornerRadius(16)
                            .padding(.horizontal)

                            // Actions
                            HStack(spacing: 16) {
                                // 🚪 Logout replaces Edit Profile
                                Button(action: {
                                    logout()
                                }) {
                                    Text("Log Out")
                                }
                                .buttonStyle(PrimaryButtonStyle())

                                // ✅ Navigate to PostJobView
                                NavigationLink(destination: PostJobView()) {
                                    Text("Post Job")
                                }
                                .buttonStyle(PrimaryButtonStyle())
                            }
                            .padding(.horizontal)
                        }
                        .padding(.bottom, 24)
                    } else {
                        VStack(spacing: 12) {
                            Text(loadError ?? "Employer not found")
                                .foregroundColor(.red)
                            Button("Retry") { fetchProfile() }
                                .buttonStyle(PrimaryButtonStyle())
                                .padding(.horizontal)
                        }
                        .frame(maxWidth: .infinity, minHeight: 300)
                    }
                }
            }
            .navigationBarTitle("Employer Profile", displayMode: .inline)
        }
        .onAppear { fetchProfile() }
    }

    // MARK: - Fetch API
    private func fetchProfile() {
        isLoading = true
        loadError = nil
        profile = nil

        guard let url = URL(string: "\(baseURL)/employerprofil.php?employer_id=\(employerID)") else {
            isLoading = false
            loadError = "Bad URL"
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            DispatchQueue.main.async { isLoading = false }

            if let error = error {
                DispatchQueue.main.async { loadError = error.localizedDescription }
                return
            }
            guard let data = data else {
                DispatchQueue.main.async { loadError = "No data" }
                return
            }

            do {
                let decoded = try JSONDecoder().decode(EmployerProfileResponse.self, from: data)
                if decoded.status.lowercased() == "success" {
                    DispatchQueue.main.async { self.profile = decoded.profile }
                } else {
                    DispatchQueue.main.async { self.loadError = "Server error: \(decoded.status)" }
                }
            } catch {
                DispatchQueue.main.async { self.loadError = "Decoding error: \(error)" }
            }
        }.resume()
    }

    // MARK: - Logout
    private func logout() {
        // Clear stored session or token
        UserDefaults.standard.removeObject(forKey: "employer_id")

        // ✅ Update global app state
        appState.isLoggedIn = false
        appState.userType = ""
    }
}

// MARK: - Subviews
struct InfoRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon).foregroundColor(.blue)
            Text(text).foregroundColor(.white)
            Spacer()
        }
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue.opacity(configuration.isPressed ? 0.8 : 1.0))
            .cornerRadius(12)
            .foregroundColor(.white)
    }
}

#Preview {
    EmployerProfileView()
}
