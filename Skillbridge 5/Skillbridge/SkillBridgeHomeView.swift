//
//  SkillBridgeHomeView.swift
//  Skill Bridge
//
//  Created by SAIL on 11/06/25.
//
import SwiftUI

struct SkillBridgeHomeView: View {
    var body: some View {
        TabView {
            
            NavigationStack {   // ✅ Needed for navigation
                HomeContentView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            
            NavigationStack {
                JobListView()
            }
            .tabItem {
                Image(systemName: "magnifyingglass")
                Text("Search")
            }
            
            NavigationStack {
                NotificationsView()
            }
            .tabItem {
                Image(systemName: "bell.fill")
                Text("Notifications")
            }
            
            NavigationStack {
                SavedJobsView()
            }
            .tabItem {
                Image(systemName: "bookmark.fill")
                Text("Saved")
            }
        }
        .accentColor(.white)
        .background(Color.black.ignoresSafeArea())
    }
}

struct HomeContentView: View {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = true
    @State private var myApplication: Bool = false
    @State private var NearbyJobs: Bool = false
    @State private var AI: Bool = false
    @State private var Profile: Bool = false
    @State private var logout: Bool = false
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Good morning, Alex")
                        .font(.title.bold())
                        .foregroundColor(.white)
                    Text("Find your next opportunity")
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
                
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                    
                    Button(action: { myApplication = true }) {
                        ShortcutButton(title: "My Applications", icon: "briefcase.fill")
                    }
                    .navigationDestination(isPresented: $myApplication) {
                        MyApplicationsView()
                    }
                    
                    Button(action: { NearbyJobs = true }) {
                        ShortcutButton(title: "Nearby Jobs", icon: "mappin.and.ellipse")
                    }
                    .navigationDestination(isPresented: $NearbyJobs) {
                        JobListView()
                    }
                    
                    Button(action: { AI = true }) {
                        ShortcutButton(title: "AI", icon: "brain.head.profile")
                    }
                    .navigationDestination(isPresented: $AI) {
                        ResumeUploadView() // Replace with AIView() if you create a dedicated AI page
                    }
                    
                    Button(action: { Profile = true }) {
                        ShortcutButton(title: "Profile", icon: "person.fill")
                    }
                    .navigationDestination(isPresented: $Profile) {
                        WorkerProfileView()
                    }
                }
                
                Text("Recommended for You")
                    .font(.headline)
                    .foregroundColor(.white)
                
                JobCard(companyLogo: "BOND STREET", jobTitle: "Senior Developer", companyName: "TechCorp", salary: "$250/day", distance: "2.5 miles away")
                
                Text("Popular in Your Area")
                    .font(.headline)
                    .foregroundColor(.white)
                
                JobCard(companyLogo: "person.crop.circle", jobTitle: "Software Engineer", companyName: "GlobalTech", salary: "$280/day", distance: "4.1 miles away", isSystemImage: true)
                
                JobCard(companyLogo: "person.crop.circle.fill", jobTitle: "Graphic Designer", companyName: "CreativeStudio", salary: "$190/day", distance: "2.8 miles away", isSystemImage: true)
            }
            .padding()
            
            Button(action: {
                logout = true
            }) {
                Text("Logout")
                    .foregroundColor(.red)
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            .padding(.bottom, 40)
        }
        .background(Color.black.ignoresSafeArea())
        .navigationDestination(isPresented: $logout) {
            WelcomeView()
        }
    }
}

struct ShortcutButton: View {
    let title: String
    let icon: String
    
    var body: some View {
        VStack {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 60, height: 60)
                .overlay(
                    Image(systemName: icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30, height: 30)
                        .foregroundColor(.blue)
                )
            
            Text(title)
                .foregroundColor(.white)
                .font(.subheadline)
        }
        .frame(maxWidth: .infinity)
    }
}

struct JobCard: View {
    let companyLogo: String
    let jobTitle: String
    let companyName: String
    let salary: String
    let distance: String
    var isSystemImage: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 15) {
                if isSystemImage {
                    Image(systemName: companyLogo)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 50, height: 50)
                        .clipShape(Circle())
                } else {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 50, height: 50)
                        .overlay(
                            Text("BS")
                                .font(.caption.bold())
                                .foregroundColor(.white)
                        )
                }
                
                VStack(alignment: .leading) {
                    Text(jobTitle)
                        .foregroundColor(.white)
                        .font(.headline)
                    Text(companyName)
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }
            }
            
            HStack {
                Image(systemName: "clock")
                Text(salary)
                Image(systemName: "location.fill")
                Text(distance)
                Spacer()
            }
            .foregroundColor(.gray)
            .font(.subheadline)
            
            NavigationLink(destination: ApplyJobView()) {
                Text("Apply now")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(15)
    }
}

struct JobListView1: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack {
                Text("Job List")
                    .font(.largeTitle)
                    .foregroundColor(.white)
            }
        }
    }
}

struct NotificationsView1: View {
    @State private var selectedFilter: String = "All"
    let filters = ["All", "Jobs", "Training"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                VStack(alignment: .leading, spacing: 16) {
                    
                    Text("Notifications")
                        .font(.largeTitle).bold()
                        .foregroundColor(.white)
                        .padding(.horizontal)
                        .padding(.top)
                    
                    HStack {
                        ForEach(filters, id: \.self) { filter in
                            Button(action: {
                                selectedFilter = filter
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
                    
                    ScrollView {
                        VStack(spacing: 20) {
                            NavigationLink {
                                JobListView()
                            } label: {
                                notificationRow(
                                    icon: "briefcase.fill",
                                    iconColor: .blue,
                                    title: "New Job Match: Senior UX Designer",
                                    subtitle: "Google Inc.\nNew position matching your skills in San Francisco",
                                    time: "2h ago"
                                )
                            }
                            
                            NavigationLink {
                                ResumeUploadView()
                            } label: {
                                notificationRow(
                                    icon: "calendar",
                                    iconColor: .purple,
                                    title: "UI/UX Workshop Tomorrow",
                                    subtitle: "Don't forget your scheduled workshop at 2 PM",
                                    time: "5h ago"
                                )
                            }
                            
                            NavigationLink {
                                MyApplicationsView()
                            } label: {
                                notificationRow(
                                    icon: "doc.fill",
                                    iconColor: .green,
                                    title: "Application Status Update",
                                    subtitle: "Microsoft\nYour application has moved to the next round",
                                    time: "1d ago"
                                )
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                    }
                }
            }
        }
    }
}

struct notificationRow: View {
    var icon: String
    var iconColor: Color
    var title: String
    var subtitle: String
    var time: String
    
    var body: some View {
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
}

// ✅ Example Worker Profile
struct WorkerProfileView1: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Text("Worker Profile View")
                .font(.largeTitle)
                .foregroundColor(.white)
        }
    }
}

#Preview {
    SkillBridgeHomeView()
}
