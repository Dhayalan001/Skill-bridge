//
//  EmployerJobApplications.swift
//  Skillbridge
//
//  Created by SAIL on 03/09/25.
//

import SwiftUI

// MARK: - Model
struct EmployerJobApplication: Identifiable, Codable {
    let id: Int
    let full_name: String
    let email: String
    let phone_number: String
    let resume_file_path: String
    let message_to_employer: String
    var is_confirmed: Int   // 0 = Pending, 1 = Selected, 2 = Rejected
    let applied_at: String
    
    var status: String {
        switch is_confirmed {
        case 1: return "Selected"
        case 2: return "Rejected"
        default: return "Pending"
        }
    }
    
    var statusColor: Color {
        switch is_confirmed {
        case 1: return .green
        case 2: return .red
        default: return .orange
        }
    }
}

// MARK: - ViewModel
class EmployerApplicationsViewModel: ObservableObject {
    @Published var applications: [EmployerJobApplication] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var successMessage: String? = nil
    
    // Fetch applications for employer
    func fetchApplications(for email: String) {
        guard let url = URL(string: "http://localhost/skillbridge/myapplication.php?email=\(email)") else {
            self.errorMessage = "Invalid URL"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            DispatchQueue.main.async { self.isLoading = false }
            
            if let error = error {
                DispatchQueue.main.async { self.errorMessage = error.localizedDescription }
                return
            }
            
            guard let data = data else { return }
            
            do {
                let decoded = try JSONDecoder().decode([EmployerJobApplication].self, from: data)
                DispatchQueue.main.async {
                    self.applications = decoded
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to decode applications"
                }
            }
        }.resume()
    }
    
    // Update application status (Select/Reject)
    func updateStatus(for appId: Int, to status: Int) {
        guard let url = URL(string: "http://localhost/skillbridge/Employerapplication.php") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let body = "id=\(appId)&status=\(status)"
        request.httpBody = body.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                }
                return
            }
            
            guard let data = data else { return }
            if let response = try? JSONSerialization.jsonObject(with: data) as? [String: Any] {
                DispatchQueue.main.async {
                    if let statusValue = response["status"] as? String, statusValue == "success" {
                        if let index = self.applications.firstIndex(where: { $0.id == appId }) {
                            self.applications[index].is_confirmed = status
                        }
                        self.successMessage = "Application updated successfully ✅"
                    } else {
                        self.errorMessage = response["message"] as? String ?? "Unknown error"
                    }
                }
            }
        }.resume()
    }
}

// MARK: - Employer Applications View
struct EmployerJobApplicationsView: View {
    @StateObject private var viewModel = EmployerApplicationsViewModel()
    let employerEmail = "john@example.com" // Replace with actual logged-in employer email
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Employer Dashboard")
                            .font(.title)
                            .foregroundColor(.white)
                        Text("Job Applications")
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    Image(systemName: "briefcase.fill")
                        .resizable()
                        .frame(width: 30, height: 30)
                        .foregroundColor(.white)
                }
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
                                EmployerApplicationCard(app: app) { action in
                                    if action == .select {
                                        viewModel.updateStatus(for: app.id, to: 1)
                                    } else if action == .reject {
                                        viewModel.updateStatus(for: app.id, to: 2)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                Spacer()
            }
            .padding(.top)
            .alert(item: Binding(
                get: {
                    if let success = viewModel.successMessage {
                        return AlertMessage(message: success)
                    } else if let error = viewModel.errorMessage {
                        return AlertMessage(message: error)
                    }
                    return nil
                },
                set: { _ in
                    viewModel.successMessage = nil
                    viewModel.errorMessage = nil
                }
            )) { alertData in
                Alert(title: Text(alertData.message))
            }
        }
        .onAppear {
            viewModel.fetchApplications(for: employerEmail)
        }
    }
}

// MARK: - Alert Wrapper
struct AlertMessage: Identifiable {
    let id = UUID()
    let message: String
}

// MARK: - Card View
enum ApplicationAction {
    case select, reject
}

struct EmployerApplicationCard: View {
    let app: EmployerJobApplication
    var onAction: (ApplicationAction) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                
                VStack(alignment: .leading) {
                    Text(app.full_name)
                        .foregroundColor(.white)
                        .font(.headline)
                    Text(app.email)
                        .foregroundColor(.gray)
                        .font(.subheadline)
                    Text(app.phone_number)
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }
                
                Spacer()
                
                Text(app.status)
                    .font(.caption)
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(app.statusColor)
                    .cornerRadius(20)
            }
            
            Text("Applied at: \(app.applied_at)")
                .foregroundColor(.gray)
                .font(.footnote)
            
            Text("Message: \(app.message_to_employer)")
                .foregroundColor(.white)
                .font(.footnote)
                .lineLimit(2)
            
            // Action buttons
            HStack(spacing: 10) {
                Button(action: { onAction(.select) }) {
                    Text("Select")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                Button(action: { onAction(.reject) }) {
                    Text("Reject")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                Button(action: {
                    if let url = URL(string: "http://localhost/skillbridge/\(app.resume_file_path)") {
                        UIApplication.shared.open(url)
                    }
                }) {
                    Text("Resume")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
        }
        .padding()
        .background(Color(.systemGray5).opacity(0.1))
        .cornerRadius(16)
    }
}


// MARK: - Preview
#Preview {
    EmployerJobApplicationsView()
}

