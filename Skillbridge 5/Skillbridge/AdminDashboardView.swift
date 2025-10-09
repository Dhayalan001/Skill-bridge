//
//  AdminDashboardView.swift
//  Skill Bridge
//
//  Created by SAIL on 12/06/25.
//

import SwiftUI

struct AdminDashboardView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("SkillBridge Admin")
                            .font(.title)
                            .foregroundColor(.white)
                        Text("Dashboard Overview")
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    Image(systemName: "person.circle")
                        .resizable()
                        .frame(width: 30, height: 30)
                        .foregroundColor(.white)
                }
                .padding(.horizontal)
                
                // Stats Cards
                HStack(spacing: 16) {
                    StatCard(icon: "person.fill", value: "2,458", title: "Total Users")
                    StatCard(icon: "building.2.fill", value: "186", title: "Active Jobs")
                }
                .padding(.horizontal)
                
                // Users List
                Text("Users")
                    .foregroundColor(.white)
                    .font(.headline)
                    .padding(.horizontal)
                
                Divider().background(Color.gray)
                
                ScrollView {
                    VStack(spacing: 16) {
                        UserCard(image: "person1", name: "Sarah Johnson", email: "sarah.j@example.com", status: "Active")
                        UserCard(image: "person2", name: "Michael Chen", email: "m.chen@example.com", status: "Pending")
                        UserCard(image: "person3", name: "Emily Davis", email: "emily.d@example.com", status: "Banned")
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .padding(.top)
        }
    }
}

struct StatCard: View {
    let icon: String
    let value: String
    let title: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 30))
                .foregroundColor(.blue)
            Text(value)
                .font(.title)
                .bold()
                .foregroundColor(.white)
            Text(title)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray5).opacity(0.1))
        .cornerRadius(16)
    }
}

struct UserCard: View {
    let image: String
    let name: String
    let email: String
    let status: String
    
    var statusColor: Color {
        switch status {
        case "Active": return .green
        case "Pending": return .orange
        case "Banned": return .red
        default: return .gray
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "person.circle.fill") // You can replace this with actual profile images
                    .resizable()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                
                VStack(alignment: .leading) {
                    Text(name)
                        .foregroundColor(.white)
                        .font(.headline)
                    Text(email)
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }
                
                Spacer()
                
                Text(status)
                    .font(.caption)
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(statusColor)
                    .cornerRadius(20)
            }
            
            HStack(spacing: 10) {
                Button(action: {}) {
                    Text("Approve")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                Button(action: {}) {
                    Text("Reject")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                Button(action: {}) {
                    Text("Ban")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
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

#Preview {
    AdminDashboardView()
}


#Preview {
    AdminDashboardView()
}
