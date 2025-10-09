//
//  JobApplication.swift
//  Skillbridge
//
//  Created by SAIL on 17/07/25.
//

import SwiftUI

// MARK: - Model
struct JobApplication: Identifiable, Codable {
    let id: Int
    let full_name: String
    let email: String
    let phone_number: String
    let experience_level: String
    let resume_file_path: String
    let message_to_employer: String
    let is_confirmed: Int
    let applied_at: String
    
    // Derived properties
    var status: String {
        is_confirmed == 1 ? "Confirmed" : "Pending"
    }
    var statusColor: Color {
        is_confirmed == 1 ? .green : .orange
    }
}

// MARK: - ViewModel
class JobApplicationViewModel: ObservableObject {
    @Published var applications: [JobApplication] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    func fetchApplications(for email: String) {
        guard let url = URL(string: "http://localhost/skillbridge/myapplication.php?email=\(email)") else {
            self.errorMessage = "Invalid URL"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                self.isLoading = false
            }
            
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                }
                return
            }
            
            guard let data = data else { return }
            
            do {
                let decoded = try JSONDecoder().decode([JobApplication].self, from: data)
                DispatchQueue.main.async {
                    self.applications = decoded
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to decode response"
                }
            }
        }.resume()
    }
}

// MARK: - View
struct MyApplicationsView: View {
    @StateObject private var viewModel = JobApplicationViewModel()
    let userEmail = "john@example.com" // Replace with logged-in user email
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 16) {
                Text("My Applications")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(Color.blue)
                    .padding(.top, 20)
                    .padding(.horizontal)
                
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .foregroundColor(.white)
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()
                } else if viewModel.applications.isEmpty {
                    Text("No applications found.")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(viewModel.applications) { app in
                                HStack {
                                    Circle()
                                        .fill(Color.blue.opacity(0.1))
                                        .frame(width: 50, height: 50)
                                        .overlay(
                                            Image(systemName: "building.2.fill")
                                                .foregroundColor(Color.blue)
                                                .font(.system(size: 24))
                                        )
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(app.full_name)
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundColor(.white)
                                        Text(app.email)
                                            .font(.system(size: 14))
                                            .foregroundColor(.gray)
                                        Text(app.applied_at)
                                            .font(.system(size: 13))
                                            .foregroundColor(.gray)
                                    }
                                    Spacer()
                                    
                                    Text(app.status)
                                        .font(.system(size: 13, weight: .semibold))
                                        .padding(.vertical, 4)
                                        .padding(.horizontal, 10)
                                        .background(app.statusColor)
                                        .foregroundColor(.white)
                                        .cornerRadius(20)
                                }
                                .padding()
                                .background(Color(red: 0.1, green: 0.1, blue: 0.1))
                                .cornerRadius(15)
                                .padding(.horizontal)
                            }
                        }
                        .padding(.bottom, 20)
                    }
                }
            }
        }
        .onAppear {
            viewModel.fetchApplications(for: userEmail)
        }
    }
}

// MARK: - Preview
struct MyApplicationsView_Previews: PreviewProvider {
    static var previews: some View {
        MyApplicationsView()
    }
}



