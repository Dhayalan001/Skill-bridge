//
//  SavedJobsView.swift
//  Skill Bridge
//
//  Created by SAIL on 11/06/25.
//

import SwiftUI

// MARK: - Model
struct SavedJob: Identifiable, Decodable {
    let saved_id: Int
    let user_id: Int
    let job_id: Int
    let job_description: String?
    let number_of_workers: Int?
    let pay_rate: String?
    let job_type: String?
    let start_date: String?
    let start_time: String?
    let location: String?

    var id: Int { saved_id }
}

struct SavedJobsResponse: Decodable {
    let status: String
    let count: Int
    let jobs: [SavedJob]
}

// MARK: - View
struct SavedJobsView: View {
    
    @State private var selectedFilter: String = "All Jobs"
    @State private var searchText: String = ""
    @State private var savedJobs: [SavedJobsDatum] = []
    @State private var isLoading = true
    @State private var errorMessage: String? = nil
    
    @EnvironmentObject  var appState : AppState
    
    let filters = ["All Jobs"]
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 16) {
                    
                    // Back button
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.blue)
                                .font(.system(size: 24, weight: .bold))
                        }
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    Text("Saved Jobs")
                        .font(.largeTitle).bold()
                        .foregroundColor(.blue)
                        .padding(.horizontal)
                    
                    Text("Review and apply to your favorite opportunities")
                        .foregroundColor(.gray)
                        .padding(.horizontal)
                    
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search saved jobs...", text: $searchText)
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.blue, lineWidth: 1)
                    )
                    .padding(.horizontal)
                    
                    // Filters
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(filters, id: \.self) { filter in
                                Button(action: { selectedFilter = filter }) {
                                    Text(filter)
                                        .font(.subheadline).bold()
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 8)
                                        .background(selectedFilter == filter ? Color.blue : Color.clear)
                                        .foregroundColor(selectedFilter == filter ? .white : .blue)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(Color.blue, lineWidth: 1)
                                        )
                                        .cornerRadius(20)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Saved Job Cards
                    if isLoading {
                        Spacer()
                        ProgressView()
                            .tint(.blue)
                        Spacer()
                    } else if let errorMessage {
                        Spacer()
                        Text(errorMessage)
                            .foregroundColor(.red)
                        Spacer()
                    } else if savedJobs.isEmpty {
                        Spacer()
                        Text("No saved jobs found.")
                            .foregroundColor(.gray)
                        Spacer()
                    } else {
                        ScrollView {
                            VStack(spacing: 16) {
                                ForEach(savedJobs, id: \.id) { job in
                                    SavedJobCard(
                                        companyName: job.jobDescription ?? "",
                                        jobTitle: job.jobDescription ?? "",
                                        location: job.location ?? "Location",
                                        jobType: job.jobType ?? "Full-Time",
                                        salary: job.payRate ?? "$0",
                                        daysAgo: "Recently"
                                    )
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                            
                            
                        

                        }
                    }
                }
                .padding(.top)
            }
            .task {
                await fetchSavedJobs()
            }
        }
    }
    
    // MARK: - API Call
    func fetchSavedJobs() async {
        guard let url = URL(string: "http://localhost/skillbridge/fetchsavedjobs.php?user_id=\(appState.workerID ?? 0)") else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(SavedJobs.self, from: data)
            savedJobs = response.data
        } catch {
            errorMessage = "Failed to fetch jobs: \(error.localizedDescription)"
        }
        isLoading = false
    }
}

// MARK: - Job Card
struct SavedJobCard: View {
    
    let companyName: String
    let jobTitle: String
    let location: String
    let jobType: String
    let salary: String
    let daysAgo: String
    
    @State private var navigateToSubmitted = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(companyName)
                        .foregroundColor(.white)
                        .font(.subheadline)
                    
                    Text(jobTitle)
                        .font(.headline).bold()
                        .foregroundColor(.white)
                    
                    HStack(spacing: 5) {
                        Image(systemName: "mappin.and.ellipse")
                        Text(location)
                    }
                    .foregroundColor(.gray)
                    .font(.subheadline)
                }
                
                Spacer()
                
                Image(systemName: "heart.fill")
                    .foregroundColor(.blue)
            }
            
            HStack {
                Text(jobType)
                    .font(.caption).bold()
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.blue)
                    .cornerRadius(20)
                    .foregroundColor(.white)
                
                Spacer()
            }
            
            Text(salary)
                .font(.title3).bold()
                .foregroundColor(.blue)
            
            HStack {
                Image(systemName: "clock")
                Text(daysAgo)
                Spacer()
                
                Button(action: { navigateToSubmitted = true }) {
                    Text("Apply Now")
                        .padding(.horizontal, 24)
                        .padding(.vertical, 10)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                NavigationLink(destination: ApplicationSubmittedView2(), isActive: $navigateToSubmitted) {
                    EmptyView()
                }
                .hidden()
            }
            .foregroundColor(.gray)
            .font(.subheadline)
            
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.blue, lineWidth: 1)
        )
    }
}

// MARK: - Submission View
struct ApplicationSubmittedView2: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            Text("Application Submitted!")
                .font(.largeTitle)
                .foregroundColor(.blue)
        }
    }
}

#Preview {
    SavedJobsView().environmentObject(AppState())
}







struct SavedJobs: Codable {
    let status, message: String
    let data: [SavedJobsDatum]
}

// MARK: - Datum
struct SavedJobsDatum: Codable {
    let id, userID, jobID: Int
    let savedAt: String
    let jobDescription: String?
    let numberOfWorkers: Int?
    let payRate, jobType, startDate, startTime: String?
    let location, additionalNotes: String?
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id
        case userID = "user_id"
        case jobID = "job_id"
        case savedAt = "saved_at"
        case jobDescription = "job_description"
        case numberOfWorkers = "number_of_workers"
        case payRate = "pay_rate"
        case jobType = "job_type"
        case startDate = "start_date"
        case startTime = "start_time"
        case location
        case additionalNotes = "additional_notes"
        case createdAt = "created_at"
    }
}
