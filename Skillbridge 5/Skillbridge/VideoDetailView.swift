import SwiftUI
import UniformTypeIdentifiers

// MARK: - JobMatch Model
struct JobMatch: Identifiable {
    let id: String
    let jobTitle: String
    let companyName: String
    let matchPercentage: Int
    let matchedWordsCount: Int
    let suggestions: [String]
}

// MARK: - Main View
struct ResumeUploadView: View {
    @State private var selectedFileURL: URL?
    @State private var isDocumentPickerPresented = false
    @State private var isLoading = false
    @State private var matchingJobs: [JobMatch] = []
    @State private var errorMessage: String?

    var body: some View {
        NavigationView {
            ZStack {
                // Dark background
                Color.black.ignoresSafeArea()

                VStack(spacing: 20) {

                    // Upload Resume Button
                    Button(action: { isDocumentPickerPresented = true }) {
                        Text("Upload Resume .pdf")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .fileImporter(
                        isPresented: $isDocumentPickerPresented,
                        allowedContentTypes: [.pdf, .plainText],
                        allowsMultipleSelection: false
                    ) { result in
                        do {
                            let urls = try result.get()
                            if let url = urls.first {
                                // Copy file to app sandbox temporary directory
                                let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(url.lastPathComponent)
                                if FileManager.default.fileExists(atPath: tempURL.path) {
                                    try FileManager.default.removeItem(at: tempURL)
                                }
                                try FileManager.default.copyItem(at: url, to: tempURL)
                                selectedFileURL = tempURL

                                // Process with dummy data asynchronously
                                Task { await processResumeWithDummyData(fileURL: tempURL) }
                            }
                        } catch {
                            errorMessage = "File selection failed: \(error.localizedDescription)"
                        }
                    }

                    // Loading Indicator
                    if isLoading {
                        ProgressView("Matching jobs...")
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .foregroundColor(.white)
                            .padding()
                    }

                    // Error message
                    if let error = errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .padding()
                    }

                    // Matching Jobs List
                    if !matchingJobs.isEmpty {
                        List(matchingJobs) { job in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(job.jobTitle)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Text("Match: \(job.matchPercentage)% (\(job.matchedWordsCount) keywords)")
                                    .font(.subheadline)
                                    .foregroundColor(job.matchPercentage >= 50 ? .green : .orange)
                                if !job.suggestions.isEmpty {
                                    Text("Add these to improve: \(job.suggestions.joined(separator: ", "))")
                                        .font(.footnote)
                                        .foregroundColor(.cyan)
                                }
                            }
                            .padding(.vertical, 4)
                            .listRowBackground(Color.gray.opacity(0.2))
                        }
                        .background(Color.black)
                        .scrollContentBackground(.hidden)
                    } else if !isLoading && errorMessage == nil {
                        Spacer()
                        Text("No jobs matched yet. Upload a resume to see results.")
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding()
                        Spacer()
                    }

                }
            }
            .navigationTitle("AI Job Matcher")
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    // MARK: - Process Resume with Dummy Data
    func processResumeWithDummyData(fileURL: URL) async {
        isLoading = true
        errorMessage = nil
        matchingJobs.removeAll()

        // Simulate network delay
        try? await Task.sleep(nanoseconds: 2_000_000_000) // 2 seconds

        // Create dummy job matches
        let dummyJobs = [
            JobMatch(
                id: "1",
                jobTitle: "Senior iOS Developer",
                companyName: "TechCorp Inc.",
                matchPercentage: 85,
                matchedWordsCount: 12,
                suggestions: ["SwiftUI", "Core Data", "Unit Testing"]
            ),
            JobMatch(
                id: "2",
                jobTitle: "Mobile App Developer",
                companyName: "StartupXYZ",
                matchPercentage: 72,
                matchedWordsCount: 9,
                suggestions: ["React Native", "Firebase", "API Integration"]
            ),
            JobMatch(
                id: "3",
                jobTitle: "Software Engineer - Mobile",
                companyName: "BigTech Solutions",
                matchPercentage: 68,
                matchedWordsCount: 8,
                suggestions: ["Kotlin", "Flutter", "CI/CD"]
            ),
            JobMatch(
                id: "4",
                jobTitle: "Junior iOS Developer",
                companyName: "AppStudio",
                matchPercentage: 45,
                matchedWordsCount: 5,
                suggestions: ["UIKit", "Auto Layout", "Objective-C", "MVC Pattern"]
            ),
            JobMatch(
                id: "5",
                jobTitle: "Full Stack Mobile Developer",
                companyName: "InnovateNow",
                matchPercentage: 38,
                matchedWordsCount: 4,
                suggestions: ["Node.js", "MongoDB", "REST APIs", "Docker"]
            )
        ]

        // Simulate successful response
        await MainActor.run {
            matchingJobs = dummyJobs
            isLoading = false
        }
    }
}

// MARK: - Preview
struct ResumeUploadView_Previews: PreviewProvider {
    static var previews: some View {
        ResumeUploadView()
            .preferredColorScheme(.dark)
    }
}
