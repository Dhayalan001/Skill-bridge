//
//  NotificationsView.swift
//  Skill Bridge
//
//  Created by SAIL on 11/06/25.
//

import SwiftUI

struct NotificationsView: View {
    
    @State private var selectedFilter: String = "All"
    let filters = ["All", "Jobs", "Training"]
    
    @State private var navigateToTraining = false
    @State private var navigateToJobs = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 16) {
                    
                    // Top Title
                    Text("Notifications")
                        .font(.largeTitle).bold()
                        .foregroundColor(.white)
                        .padding(.horizontal)
                        .padding(.top)
                    
                    // Filter Buttons
                    HStack {
                        ForEach(filters, id: \.self) { filter in
                            Button(action: {
                                selectedFilter = filter
                                if filter == "Training" {
                                    navigateToTraining = true
                                } else if filter == "Jobs" {
                                    navigateToJobs = true
                                }
                            }) {
                                Text(filter)
                                    .font(.subheadline).bold()
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedFilter == filter ? Color.blue : Color.gray.opacity(0.3))
                                    .foregroundColor(selectedFilter == filter ? .white : .gray)
                                    .cornerRadius(20)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    // Hidden Navigation Triggers
                    NavigationLink(destination: ResumeUploadView(), isActive: $navigateToTraining) {
                        EmptyView()
                    }
                    NavigationLink(destination: JobListView(), isActive: $navigateToJobs) {
                        EmptyView()
                    }

                    // Notification List
                    ScrollView {
                        VStack(spacing: 20) {
                            NotificationRow(icon: "briefcase.fill", iconColor: .blue,
                                            title: "New Job Match: Senior UX Designer",
                                            subtitle: "Google Inc. \nNew position matching your skills in San Francisco",
                                            time: "2h ago")
                            
                            NotificationRow(icon: "calendar", iconColor: .purple,
                                            title: "UI/UX Workshop Tomorrow",
                                            subtitle: "Don't forget your scheduled workshop at 2 PM",
                                            time: "5h ago")
                            
                            NotificationRow(icon: "doc.fill", iconColor: .green,
                                            title: "Application Status Update",
                                            subtitle: "Microsoft \nYour application has moved to the next round",
                                            time: "1d ago")
                            
                            NotificationRow(icon: "bubble.left.fill", iconColor: .orange,
                                            title: "Message from Sarah Wilson",
                                            subtitle: "Thanks for your interest in the position...",
                                            time: "2d ago")
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Notification Row
@ViewBuilder
func notificationRow1(icon: String, iconColor: Color, title: String, subtitle: String, time: String) -> some View {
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
                .foregroundColor(.white)
                .font(.headline)
            Text(subtitle)
                .foregroundColor(.gray)
                .font(.subheadline)
                .lineLimit(3)
        }
        
        Spacer()
        
        Text(time)
            .foregroundColor(.gray)
            .font(.subheadline)
    }
}

// MARK: - Dummy Destination Views



struct jobListView1: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Text("Job List View")
                .foregroundColor(.white)
                .font(.title)
        }
    }
}

// MARK: - Preview

#Preview {
    NotificationsView()
}




#Preview {
    NotificationsView()
}
