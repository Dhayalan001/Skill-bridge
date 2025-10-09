//
//  employerhomeView.swift
//  Skillbridge
//
//  Created by SAIL on 28/07/25.
//import SwiftUI

import SwiftUI

struct EmployerhomeView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
            
            EmployerNotificationsView()
                .tabItem {
                    Image(systemName: "message")
                    Text("Notifications")
                }
            
            EmployerProfileView()
                .tabItem {
                    Image(systemName: "person.crop.circle")
                    Text("Profile")
                }
        }
    }
    
    struct DashboardView: View {
        var body: some View {
            NavigationView {
                ScrollView {
                    VStack(spacing: 20) {
                        StatsCard()
                        
                        VStack(spacing: 16) {
                            HStack(spacing: 16) {
                                NavigationLink(destination: PostJobView()) {
                                    ActionCard(title: "Post a Job", icon: "plus")
                                }
                                NavigationLink(destination:  EmployerJobApplicationsView()) {
                                    ActionCard(title: "View Applications", icon: "doc.text")
                                }
                            }
                            HStack(spacing: 16) {
                                NavigationLink(destination: PostedJobsView()) {
                                    ActionCard(title: "My Posted Jobs", icon: "briefcase")
                                }
                                NavigationLink(destination: WorkerSearchView()) {
                                    ActionCard(title: "Worker Search", icon: "magnifyingglass")
                                }
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Recent Worker Profiles")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding(.horizontal)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    WorkerCard(name: "Sarah Wilson", role: "UI Designer", experience: "5 years", imageName: "person")
                                    WorkerCard(name: "Michael Scott", role: "Full Stack Dev", experience: "7 years", imageName: "person")
                                }
                                .padding(.horizontal)
                                
                            }
                        }
                    }
                    .padding(.top)
                }
                .background(Color.black.ignoresSafeArea())
                .navigationBarTitle("SkillBridge", displayMode: .inline)
            }
        }
    }
    
    
    // MARK: - Dummy Views and Components
    struct StatsCard: View {
        var body: some View {
            HStack {
                statItem(icon: "person.3.fill", title: "Total Applicants", value: "24")
                statItem(icon: "briefcase.fill", title: "Open Jobs", value: "8")
                statItem(icon: "person.crop.circle.badge.plus", title: "New Profiles", value: "12")
            }
            .padding()
            .background(Color(red: 0.13, green: 0.15, blue: 0.25))
            .cornerRadius(20)
            .padding(.horizontal)
        }
    }
    
    struct statItem: View {
        let icon: String
        let title: String
        let value: String
        
        var body: some View {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title)
                    .foregroundColor(.blue)
                Text(value)
                    .font(.title2)
                    .bold()
                    .foregroundColor(.white)
                Text(title)
                    .font(.caption)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity)
        }
    }
    
    struct ActionCard: View {
        let title: String
        let icon: String
        
        var body: some View {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title)
                    .foregroundColor(.white)
                Text(title)
                    .foregroundColor(.white)
                    .font(.footnote)
            }
            .frame(width: 160, height: 120)
            .background(Color.blue)
            .cornerRadius(20)
        }
    }
    
    struct WorkerCard: View {
        let name: String
        let role: String
        let experience: String
        let imageName: String
        
        var body: some View {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: imageName)
                        .resizable()
                        .frame(width: 50, height: 50)
                        .clipShape(Circle())
                        .foregroundColor(.white)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(name).foregroundColor(.white).bold()
                        Text(role).foregroundColor(.gray)
                    }
                }
                Text(experience + " experience").foregroundColor(.gray).font(.caption)
            }
            .padding()
            .background(Color(red: 0.15, green: 0.17, blue: 0.22))
            .cornerRadius(16)
        }
    }
    
    
    struct notificationsView1: View {
        var body: some View {
            NavigationView {
                VStack {
                    Text("Notifications")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.black.ignoresSafeArea())
                .navigationBarTitle("Notifications", displayMode: .inline)
            }
        }
    }
    
    // MARK: - Employee Settings Page
    
    struct customTextField: View {
        var title: String
        var placeholder: String
        @Binding var text: String
        
        var body: some View {
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .foregroundColor(.blue)
                    .fontWeight(.semibold)
                
                TextField(placeholder, text: $text)
                    .foregroundColor(.white)
                    .padding(.top, 5)
                    .overlay(
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.gray),
                        alignment: .bottom
                    )
            }
            .padding(16)
            .background(Color(red: 0.05, green: 0.05, blue: 0.10))
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.blue, lineWidth: 1)
            )
            .padding(.horizontal, 24)
        }
    }
}


#Preview {
    EmployerhomeView()
}
