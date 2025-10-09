//
//  EmployerNotificationsView.swift
//  SkillBridge
//
//  Created by SAIL on 03/07/25.
//

import SwiftUI

// MARK: - Model
struct EmployerNotification: Identifiable, Codable {
    let id: Int
    let employer_id: Int 
    let worker_id: Int
    let title: String
    let message: String
    let type: String
    let time_sent: String
    let status: String
}

// MARK: - Response Wrapper
struct NotificationResponse: Codable {
    let status: String
    let notifications: [EmployerNotification]
}

// MARK: - ViewModel
class EmployerNotificationViewModel: ObservableObject {
    @Published var notifications: [EmployerNotification] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    func fetchNotifications(for employerId: Int) {
        guard let url = URL(string: "http://localhost/skillbridge/employernotification.php?employer_id=\(employerId)") else {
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
                let decoded = try JSONDecoder().decode(NotificationResponse.self, from: data)
                DispatchQueue.main.async {
                    if decoded.notifications.isEmpty {
                        // Fallback dummy notification if empty
                        self.notifications = [
                            EmployerNotification(
                                id: 0,
                                employer_id: employerId,
                                worker_id: 0,
                                title: "No notifications yet",
                                message: "You will see notifications here once they arrive.",
                                type: "info",
                                time_sent: "",
                                status: "none"
                            )
                        ]
                    } else {
                        self.notifications = decoded.notifications
                    }
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to decode notifications"
                }
            }
        }.resume()
    }
}

// MARK: - Main View
struct EmployerNotificationsView: View {
    @StateObject private var viewModel = EmployerNotificationViewModel()
    let employerId = 1 // Replace with logged-in employer ID
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemBackground).ignoresSafeArea() // changed to systemBackground for visibility
                
                VStack(alignment: .leading, spacing: 16) {
                    // Title
                    Text("Notifications")
                        .font(.largeTitle).bold()
                        .foregroundColor(.primary)
                        .padding(.horizontal)
                        .padding(.top)
                    
                    if viewModel.isLoading {
                        ProgressView("Loading...")
                            .foregroundColor(.primary)
                            .padding()
                    } else if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .padding()
                    } else {
                        // Dynamic List
                        ScrollView {
                            VStack(spacing: 20) {
                                ForEach(viewModel.notifications) { notification in
                                    NotificationRow(
                                        icon: iconForType(notification.type),
                                        iconColor: colorForType(notification.type),
                                        title: notification.title,
                                        subtitle: notification.message,
                                        time: notification.time_sent
                                    )
                                }
                            }
                            .padding(.horizontal)
                            .padding(.top, 8)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                viewModel.fetchNotifications(for: employerId)
            }
        }
    }
}

// MARK: - Row UI
@ViewBuilder
func NotificationRow(icon: String, iconColor: Color, title: String, subtitle: String, time: String) -> some View {
    HStack(alignment: .top, spacing: 12) {
        Circle()
            .fill(iconColor.opacity(0.15))
            .frame(width: 50, height: 50)
            .overlay(
                Image(systemName: icon)
                    .foregroundColor(iconColor)
                    .font(.title2)
            )
        
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .foregroundColor(.primary)
                .font(.headline)
            Text(subtitle)
                .foregroundColor(.secondary)
                .font(.subheadline)
                .lineLimit(3)
        }
        
        Spacer()
        
        Text(time)
            .foregroundColor(.secondary)
            .font(.subheadline)
    }
    .padding()
    .background(Color(.secondarySystemBackground))
    .cornerRadius(12)
}

// MARK: - Helpers (map type → icon/color)
func iconForType(_ type: String) -> String {
    switch type.lowercased() {
    case "application": return "person.crop.circle.badge.plus"
    case "message": return "bubble.left.fill"
    case "approval": return "checkmark.seal.fill"
    default: return "bell.fill"
    }
}

func colorForType(_ type: String) -> Color {
    switch type.lowercased() {
    case "application": return .green
    case "message": return .orange
    case "approval": return .blue
    default: return .purple
    }
}



// MARK: - Preview
#Preview {
    EmployerNotificationsView()
}

