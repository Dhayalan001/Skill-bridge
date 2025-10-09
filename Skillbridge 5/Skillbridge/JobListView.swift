//
//  JobListView.swift
//  Skill Bridge
//
//  Created by SAIL on 11/06/25.
//




import SwiftUI

// MARK: - Job Model
struct Job: Identifiable, Codable {
    let id: Int
    let job_description: String
    let number_of_workers: Int
    let pay_rate: String
    let job_type: String
    let start_date: String
    let start_time: String
    let location: String
    let additional_notes: String?
    let created_at: String
}

// MARK: - API Response
struct JobResponse: Codable {
    let status: String
    let jobs: [Job]
}

// MARK: - ViewModel
class JobViewModel: ObservableObject {
    @Published var jobs: [Job] = []
    
    func fetchJobs() {
        guard let url = URL(string: "http://localhost/skillbridge/fetch_job.php") else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("API error:", error.localizedDescription)
                return
            }
            
            if let data = data {
                // Debug: print raw response
                if let raw = String(data: data, encoding: .utf8) {
                    print("RAW RESPONSE:\n", raw)
                }
                
                do {
                    let decoded = try JSONDecoder().decode(JobResponse.self, from: data)
                    DispatchQueue.main.async {
                        self.jobs = decoded.jobs
                    }
                } catch {
                    print("Decoding error:", error)
                }
            }
        }.resume()
    }
}

// MARK: - Main View
struct JobListView: View {
    @StateObject private var viewModel = JobViewModel()
    
 
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading) {
                    Text("SkillBridge")
                        .font(.largeTitle).bold()
                        .foregroundColor(.white)
                        .padding(.horizontal)
                    
                    // Search Bar (not functional yet)
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search jobs, companies, or keywords", text: .constant(""))
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(viewModel.jobs) { job in
                                JobCardView(
                                    imageName: "briefcase.fill",
                                    jobTitle: job.job_description,
                                    companyName: job.location,
                                    salary: "₹\(job.pay_rate)",
                                    distance: job.start_date,
                                    jobType: job.job_type,
                                    postedTime: job.start_date, location: job.location, jobId: job.id
                                )
                                
                               

                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                    }
                }
            }
            .onAppear {
                viewModel.fetchJobs()
            }
        }
    }
}

// MARK: - Job Card View
struct JobCardView: View {
    var imageName: String
    var jobTitle: String
    var companyName: String
    var salary: String
    var distance: String
    var jobType: String
    var postedTime: String
    var location: String
    var jobId: Int
    
    var showActions: Bool = true
    
    @EnvironmentObject  var appState : AppState
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top, spacing: 12) {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 50, height: 50)
                    .cornerRadius(10)
                    .overlay(
                        Image(systemName: imageName)
                            .foregroundColor(.white)
                    )
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(jobTitle)
                        .foregroundColor(.white)
                        .font(.headline)
                    Text(companyName)
                        .foregroundColor(.gray)
                        .font(.subheadline)
                    
                    HStack(spacing: 10) {
                        Label(salary, systemImage: "indianrupeesign.circle.fill")
                            .foregroundColor(.green)
                            .font(.subheadline)
                        Label(jobType, systemImage: "briefcase.fill")
                            .foregroundColor(.gray)
                            .font(.subheadline)
                    }
                    
                    Label(postedTime, systemImage: "clock.fill")
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }
            }
            
            if showActions {
                HStack(spacing: 16) {
                    // ✅ Fixed: Open ApplyJobView without arguments
                    NavigationLink(destination: ApplyJobView()) {
                        Text("Apply Now")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                    Button(action: {
                        // Save Job action
                        saveJob(
                            userID: appState.workerID ?? 0,
                            jobID: jobId,
                            jobDescription: jobTitle,
                            numberOfWorkers: 2,
                            payRate: Double(salary) ?? 0,
                            jobType: jobType,
                            startDate: postedTime,
                            startTime: "09:00:00",
                            location: location,
                            additionalNotes: "Bring tools"
                        )

                    }) {
                        Text("Save Job")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.blue, lineWidth: 1)
                            )
                            .foregroundColor(.white)
                    }
                }
                .padding(.top, 8)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(15)
    }
    
    
    func saveJob(
        userID: Int,
        jobID: Int,
        jobDescription: String,
        numberOfWorkers: Int,
        payRate: Double,
        jobType: String,
        startDate: String,
        startTime: String,
        location: String,
        additionalNotes: String
    ) {
        guard let url = URL(string: "http://localhost/skillbridge/savedjob.php") else {
            print("Invalid URL")
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        // Boundary for multipart/form-data
        let boundary = "Boundary-\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        // Build HTTP body
        var body = Data()
        func addField(_ name: String, _ value: String) {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n".data(using: .utf8)!)
            body.append("\(value)\r\n".data(using: .utf8)!)
        }
        
        addField("user_id", "\(userID)")
        addField("job_id", "\(jobID)")
        addField("job_description", jobDescription)
        addField("number_of_workers", "\(numberOfWorkers)")
        addField("pay_rate", "\(payRate)")
        addField("job_type", jobType)
        addField("start_date", startDate)
        addField("start_time", startTime)
        addField("location", location)
        addField("additional_notes", additionalNotes)
        
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body
        
        // Make request
        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Error:", error.localizedDescription)
                    return
                }
                
                guard let data = data else {
                    print("No data returned")
                    return
                }
                
                if let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    if let status = json["status"] as? String,
                       let message = json["message"] as? String {
                        print("Status: \(status), Message: \(message)")
                    }
                } else {
                    print("Failed to parse response")
                }
            }
        }.resume()
    }

}


#Preview {
    JobListView()
}
