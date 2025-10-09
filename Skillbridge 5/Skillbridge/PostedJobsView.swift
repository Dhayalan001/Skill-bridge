//
//  PostedJobsView.swift
//  Skill Bridge
//
//  Created by SAIL on 12/06/25.
import SwiftUI

// MARK: - Model
struct PostedJob: Identifiable, Codable {
    let id: Int
    let job_description: String
    let number_of_workers: Int
    let pay_rate: String
    let job_type: String
    let start_date: String
    let start_time: String
    let location: String
    let additional_notes: String
    let created_at: String
    let user_id: Int
}

// MARK: - ViewModel
class PostedJobsViewModel: ObservableObject {
    @Published var jobs: [PostedJob] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    func fetchJobs(for userId: Int) {
        guard let url = URL(string: "http://localhost/skillbridge/postedjob.php?user_id=\(userId)") else {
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
                let decoded = try JSONDecoder().decode([PostedJob].self, from: data)
                DispatchQueue.main.async {
                    self.jobs = decoded
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to decode jobs"
                }
            }
        }.resume()
    }
    
    // ✅ Delete Job API Integration
    func deleteJob(_ job: PostedJob) {
        guard let url = URL(string: "http://localhost/skillbridge/deletejob.php") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let body = "job_id=\(job.id)"
        request.httpBody = body.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                DispatchQueue.main.async { self.errorMessage = error.localizedDescription }
                return
            }
            
            guard let data = data else { return }
            
            do {
                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                   let status = json["status"] as? String, status == "success" {
                    
                    // Remove deleted job from the list
                    DispatchQueue.main.async {
                        self.jobs.removeAll { $0.id == job.id }
                    }
                } else {
                    DispatchQueue.main.async {
                        self.errorMessage = "Failed to delete job"
                    }
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = "Invalid response"
                }
            }
        }.resume()
    }
}

// MARK: - Main View
struct PostedJobsView: View {
    @StateObject private var viewModel = PostedJobsViewModel()
    @State private var sortBy: String = "Latest"
    @State private var showPostJobView = false
    let sortOptions = ["Latest", "Oldest"]
    
    let userId = 1 // Replace with dynamic user_id
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 16) {
                    
                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Posted Jobs")
                                .font(.largeTitle.bold())
                                .foregroundColor(.blue)
                            Text("Manage all your active job listings here")
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Button(action: {
                            showPostJobView = true
                        }) {
                            Image(systemName: "plus")
                                .font(.title)
                                .foregroundColor(.white)
                                .padding(12)
                                .background(Color.blue)
                                .clipShape(Circle())
                        }
                    }
                    .padding(.horizontal)
                    .navigationDestination(isPresented: $showPostJobView) {
                        PostJobView()
                    }
                    
                    // Sort Menu
                    Menu {
                        ForEach(sortOptions, id: \.self) { option in
                            Button(option) {
                                sortBy = option
                                sortJobs()
                            }
                        }
                    } label: {
                        HStack {
                            Text("Sort by: \(sortBy)")
                                .foregroundColor(.white)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                    
                    // Content
                    if viewModel.isLoading {
                        ProgressView("Loading...")
                            .foregroundColor(.white)
                    } else if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .padding()
                    } else if viewModel.jobs.isEmpty {
                        Text("No jobs posted yet.")
                            .foregroundColor(.gray)
                            .padding()
                    } else {
                        ScrollView {
                            VStack(spacing: 20) {
                                ForEach(viewModel.jobs) { job in
                                    PostedJobCard(job: job) {
                                        viewModel.deleteJob(job)
                                    }
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
            .onAppear {
                viewModel.fetchJobs(for: userId)
            }
        }
    }
    
    private func sortJobs() {
        switch sortBy {
        case "Latest":
            viewModel.jobs.sort { $0.id > $1.id }
        case "Oldest":
            viewModel.jobs.sort { $0.id < $1.id }
        default:
            break
        }
    }
}

// MARK: - Job Card
struct PostedJobCard: View {
    let job: PostedJob
    let onDelete: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(job.job_description.capitalized)
                    .font(.title3.bold())
                    .foregroundColor(.blue)
                Spacer()
                Text("₹\(job.pay_rate)")
                    .font(.subheadline.bold())
                    .foregroundColor(.green)
            }
            
            HStack {
                Image(systemName: "mappin.and.ellipse")
                Text(job.location)
                Spacer()
                Image(systemName: "clock")
                Text(job.start_date)
            }
            .foregroundColor(.gray)
            .font(.subheadline)
            
            HStack {
                Text(job.job_type)
                    .font(.subheadline.bold())
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.blue.opacity(0.2))
                    .cornerRadius(20)
                Spacer()
            }
            
            Text("Notes: \(job.additional_notes)")
                .foregroundColor(.white)
                .font(.footnote)
                .lineLimit(2)
            
            HStack {
                Spacer()
                Button(action: {
                    print("Edit Job ID: \(job.id)")
                }) {
                    Image(systemName: "pencil")
                        .foregroundColor(.blue)
                }
                
                Button(action: {
                    onDelete() // ✅ Delete job
                }) {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.15))
        .cornerRadius(20)
    }
}

// MARK: - Post Job View
struct postJobView: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Text("Post a New Job")
                .font(.largeTitle.bold())
                .foregroundColor(.white)
        }
    }
}

#Preview {
    PostedJobsView()
}

