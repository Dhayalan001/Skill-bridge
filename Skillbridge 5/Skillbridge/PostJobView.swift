import SwiftUI

struct PostJobView: View {
    @Environment(\.dismiss) var dismiss

    @State private var jobTitle = ""
    @State private var jobDescription = ""
    @State private var numberOfWorkers = ""
    @State private var payRate = ""
    @State private var jobType = "Daily"
    @State private var selectedDate = Date()
    @State private var selectedTime = Date()
    @State private var location = ""
    @State private var additionalNotes = ""

    @State private var selectedSkills: Set<String> = []
    @State private var isPosting = false
    @State private var responseMessage = ""
    @State private var searchText = ""
    @State private var showAlert = false

    let jobTypes = ["Daily", "Full-time", "Part-time"]

    let skillOptions = [
        "Swift", "JavaScript", "Python", "Java", "C#", "C++", "Go", "Rust", "Kotlin", "TypeScript",
        "SwiftUI", "UIKit", "iOS", "Xcode", "Core Data", "MVVM", "MVC", "Combine",
        "React", "Vue.js", "Angular", "Node.js", "Express.js", "HTML", "CSS", "SASS", "Bootstrap",
        "Spring Boot", "Django", "Flask", ".NET", "Laravel", "Ruby on Rails",
        "SQL", "MySQL", "PostgreSQL", "MongoDB", "Redis", "SQLite", "Firebase",
        "AWS", "Azure", "Google Cloud", "Docker", "Kubernetes", "Jenkins", "Terraform",
        "Git", "GitHub", "GitLab",
        "REST API", "GraphQL", "Microservices", "gRPC",
        "Machine Learning", "TensorFlow", "PyTorch", "Deep Learning", "NLP", "Pandas", "NumPy",
        "Unit Testing", "Jest", "Cypress", "TDD", "Integration Testing",
        "Figma", "Sketch", "Adobe XD", "Photoshop", "UI/UX", "Prototyping"
    ]

    var filteredSkills: [String] {
        searchText.isEmpty ? skillOptions : skillOptions.filter { $0.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    fieldView("Job Title", text: $jobTitle, placeholder: "Enter job title")
                    fieldView("Job Description", text: $jobDescription, placeholder: "Describe job requirements")
                    fieldView("Number of Workers", text: $numberOfWorkers, placeholder: "Enter number", keyboard: .numberPad)
                    fieldView("Pay Rate", text: $payRate, placeholder: "Enter amount", keyboard: .decimalPad)

                    JobTypeSelection(jobTypes: jobTypes, selectedType: $jobType)
                    SkillsSection(searchText: $searchText, skills: filteredSkills, selectedSkills: $selectedSkills)
                    DateTimeSection(selectedDate: $selectedDate, selectedTime: $selectedTime)
                    fieldView("Location", text: $location, placeholder: "Enter location")
                    fieldView("Additional Notes", text: $additionalNotes, placeholder: "Optional")

                    postJobButton
                }
                .padding()
            }
        }
        .navigationTitle("Post a Job")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Job Posted Successfully!", isPresented: $showAlert) {
            Button("OK") { dismiss() }
        }
    }

    // MARK: - Field View
    private func fieldView(_ title: String, text: Binding<String>, placeholder: String, keyboard: UIKeyboardType = .default) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .foregroundColor(.white)
                .font(.headline)
            TextField(placeholder, text: text)
                .keyboardType(keyboard)
                .padding()
                .background(Color.white.opacity(0.1))
                .cornerRadius(12)
                .foregroundColor(.white)
        }
    }

    // MARK: - Post Button
    private var postJobButton: some View {
        Button {
            Task { await postJob() }
        } label: {
            if isPosting {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
            } else {
                Text("Post Job")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(12)
            }
        }
        .disabled(isPosting)
    }

    // MARK: - Networking
    private func postJob() async {
        guard !jobTitle.isEmpty,
              !jobDescription.isEmpty,
              !numberOfWorkers.isEmpty,
              !payRate.isEmpty,
              !location.isEmpty,
              !selectedSkills.isEmpty else {
            responseMessage = "Please fill all required fields and select at least one skill"
            return
        }

        guard let url = URL(string: "http://localhost/skillbridge/PostJob.php") else {
            responseMessage = "Invalid URL"
            return
        }

        isPosting = true
        responseMessage = ""

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let timeFormatter = DateFormatter()
        timeFormatter.dateFormat = "HH:mm"
        let skillsString = selectedSkills.sorted().joined(separator: ",")

        let parameters: [String: String] = [
            "user_id": "1",
            "job_title": jobTitle,
            "job_description": jobDescription,
            "number_of_workers": numberOfWorkers,
            "pay_rate": payRate,
            "job_type": jobType,
            "start_date": dateFormatter.string(from: selectedDate),
            "start_time": timeFormatter.string(from: selectedTime),
            "location": location,
            "additional_notes": additionalNotes,
            "skills_required": skillsString
        ]

        let bodyString = parameters.map {
            "\($0.key)=\($0.value.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"
        }.joined(separator: "&")

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpBody = bodyString.data(using: .utf8)

        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
               let status = json["status"] as? String,
               let message = json["message"] as? String {
                DispatchQueue.main.async {
                    if status == "success" {
                        clearFields()
                        showAlert = true // show success alert
                    } else {
                        responseMessage = "Failed: \(message)"
                    }
                    isPosting = false
                }
            } else {
                DispatchQueue.main.async { responseMessage = "Invalid server response"; isPosting = false }
            }
        } catch {
            DispatchQueue.main.async { responseMessage = "Error: \(error.localizedDescription)"; isPosting = false }
        }
    }

    private func clearFields() {
        jobTitle = ""
        jobDescription = ""
        numberOfWorkers = ""
        payRate = ""
        location = ""
        additionalNotes = ""
        selectedSkills = []
    }
}
// MARK: - Job Type Selector
struct JobTypeSelection: View {
    let jobTypes: [String]
    @Binding var selectedType: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Job Type")
                .foregroundColor(.white)
                .font(.headline)
            HStack(spacing: 12) {
                ForEach(jobTypes, id: \.self) { type in
                    Button {
                        selectedType = type
                    } label: {
                        Text(type)
                            .fontWeight(selectedType == type ? .semibold : .regular)
                            .foregroundColor(selectedType == type ? .white : .gray)
                            .padding(.vertical, 8)
                            .padding(.horizontal, 20)
                            .background(selectedType == type ? Color.blue.cornerRadius(20) : Color.white.opacity(0.1).cornerRadius(20))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray.opacity(0.5))
                            )
                    }
                }
            }
        }
    }
}

// MARK: - Skill Button & Section
struct SkillButton: View {
    let skill: String
    let isSelected: Bool
    let toggle: () -> Void

    var body: some View {
        Button(action: toggle) {
            Text(skill)
                .font(.caption2)
                .fontWeight(.bold)
                .lineLimit(1)
                .padding(.vertical, 10)
                .padding(.horizontal, 16)
                .background(backgroundView)
                .foregroundColor(isSelected ? .white : .white.opacity(0.85))
                .scaleEffect(isSelected ? 1.1 : 1.0)
                .shadow(color: isSelected ? .purple.opacity(0.4) : .clear, radius: 4, x: 0, y: 2)
        }
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }

    private var backgroundView: some View {
        Group {
            if isSelected {
                LinearGradient(colors: [.blue, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .clipShape(Capsule())
            } else {
                Capsule()
                    .fill(Color.white.opacity(0.08))
                    .overlay(Capsule().stroke(Color.white.opacity(0.2), lineWidth: 1))
            }
        }
    }
}

struct SkillsSection: View {
    @Binding var searchText: String
    let skills: [String]
    @Binding var selectedSkills: Set<String>

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Skills Required")
                .foregroundColor(.white)
                .font(.headline)

            TextField("Search skills...", text: $searchText)
                .padding(10)
                .background(Color.white.opacity(0.1))
                .cornerRadius(12)
                .foregroundColor(.white)
                .overlay(
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                            .padding(.leading, 8)
                        Spacer()
                    }
                )

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(skills, id: \.self) { skill in
                        SkillButton(skill: skill, isSelected: selectedSkills.contains(skill)) {
                            if selectedSkills.contains(skill) {
                                selectedSkills.remove(skill)
                            } else {
                                selectedSkills.insert(skill)
                            }
                        }
                    }
                }
                .padding(.vertical, 5)
            }
        }
    }
}

// MARK: - Date & Time Picker
struct DateTimeSection: View {
    @Binding var selectedDate: Date
    @Binding var selectedTime: Date

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Start Date & Time")
                .foregroundColor(.white)
                .font(.headline)
            HStack {
                DatePicker("", selection: $selectedDate, displayedComponents: .date)
                    .labelsHidden()
                DatePicker("", selection: $selectedTime, displayedComponents: .hourAndMinute)
                    .labelsHidden()
            }
            .padding()
            .background(Color.white.opacity(0.1))
            .cornerRadius(12)
        }
    }
}

#Preview {
    PostJobView()
}
