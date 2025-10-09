//
//  WorkerProfileView.swift
//  Skill Bridge
//
//  Created by SAIL on 13/06/25.
//

import SwiftUI

// MARK: - Models
struct WorkerProfileResponse: Codable {
    let status: String
    let profile: WorkerProfile
}

struct WorkerProfile: Codable {
    let name: String
    let location: String
    let success_rate: String
    let rating: String
    let projects_count: String
    let availability: String
    let availability_hours: String
    let skills: [String]
}

// MARK: - WorkerProfileView
struct WorkerProfileView: View {
    @State private var profile: WorkerProfile?
    @State private var isLoading = true
    
    var workerID: Int = 2 // Change this to test different workers
    
    var body: some View {
        ScrollView {
            if isLoading {
                ProgressView("Loading...")
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let profile = profile {
                VStack(spacing: 24) {
                    
                    // Top Profile
                    VStack(spacing: 12) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 100, height: 100)
                            .foregroundColor(.gray)
                        Text(profile.name)
                            .font(.title2)
                            .foregroundColor(.white)
                            .bold()
                        HStack(spacing: 4) {
                            Image(systemName: "location.fill")
                                .font(.caption)
                                .foregroundColor(.gray)
                            Text(profile.location)
                                .foregroundColor(.gray)
                                .font(.caption)
                        }
                    }
                    
                    // Stats
                    HStack(spacing: 16) {
                        StatItem(title: "Success Rate", value: profile.success_rate)
                        StatItem(title: "Rating", value: profile.rating)
                        StatItem(title: "Projects", value: profile.projects_count)
                    }
                    .padding()
                    .background(Color(red: 0.15, green: 0.17, blue: 0.22))
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Buttons
                    HStack(spacing: 16) {
                        Button("Contact") {}
                            .buttonStyle(ProfileButtonStyle())
                        Button("Hire Me") {}
                            .buttonStyle(ProfileButtonStyle())
                    }
                    .padding(.horizontal)
                    
                    // Availability
                    HStack {
                        Circle().fill(Color.green).frame(width: 10, height: 10)
                        Text(profile.availability)
                            .foregroundColor(.white)
                        Spacer()
                        Text(profile.availability_hours)
                            .foregroundColor(.gray)
                            .font(.caption)
                    }
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    // Skills
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Skills")
                            .font(.headline)
                            .foregroundColor(.white)
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(profile.skills, id: \.self) { skill in
                                    SkillTag(title: skill)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.top)
            } else {
                Text("Worker not found")
                    .foregroundColor(.red)
            }
        }
        .background(Color.black.ignoresSafeArea())
        .onAppear {
            fetchProfile()
        }
    }
    
    // MARK: - Fetch Profile
    func fetchProfile() {
        // Replace localhost with 127.0.0.1 for simulator or your local IP for real device
        guard let url = URL(string: "http://127.0.0.1/skillbridge/workerprofil.php?worker_id=\(workerID)") else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async { isLoading = false }
            guard let data = data, error == nil else { return }
            do {
                let decoded = try JSONDecoder().decode(WorkerProfileResponse.self, from: data)
                DispatchQueue.main.async {
                    self.profile = decoded.profile
                }
            } catch {
                print("Decoding error:", error)
            }
        }.resume()
    }
}

// MARK: - Subviews
struct StatItem: View {
    let title: String
    let value: String
    var body: some View {
        VStack {
            Text(value)
                .font(.title2)
                .foregroundColor(.white)
                .bold()
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
    }
}

struct ProfileButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .cornerRadius(10)
            .foregroundColor(.white)
    }
}

struct SkillTag: View {
    let title: String
    var body: some View {
        Text(title)
            .padding(.vertical, 6)
            .padding(.horizontal, 12)
            .background(Color.blue)
            .cornerRadius(20)
            .foregroundColor(.white)
    }
}

// MARK: - Preview
struct WorkerProfileView_Previews: PreviewProvider {
    static var previews: some View {
        WorkerProfileView(workerID: 2)
    }
}


#Preview {
    WorkerProfileView()
}
