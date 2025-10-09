import SwiftUI
import UniformTypeIdentifiers

struct ApplyJobView: View {
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var phoneNumber: String = ""
    @State private var experienceLevel: String = "Mid-Level"
    @State private var messageToEmployer: String = ""
    @State private var isDetailsCorrect: Bool = false
    @State private var showingResumeImporter: Bool = false
    @State private var uploadedResumeFileName: String?
    @State private var uploadedResumeData: Data?
    @State private var uploadedResumeMimeType: String?
    @State private var navigateToSubmitted: Bool = false
    @State private var showError: Bool = false
    @State private var errorMessage: String = ""
    
    let experienceLevels = ["Entry Level", "Mid-Level", "Senior Level", "Expert"]
    
    private let allowedUTTypes: [UTType] = {
        var types: [UTType] = [.pdf, .plainText, .jpeg, .png, .commaSeparatedText]
        if let doc = UTType(filenameExtension: "doc") { types.append(doc) }
        if let docx = UTType(filenameExtension: "docx") { types.append(docx) }
        return types
    }()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 24) {
                        headerSection
                        personalInfoSection
                        experienceSection
                        resumeUploadSection
                        messageSection
                        confirmationSection
                        applyButton
                    }
                    .padding()
                }
            }
            .navigationTitle("Apply for Job")
            .navigationBarTitleDisplayMode(.inline)
            .fileImporter(
                isPresented: $showingResumeImporter,
                allowedContentTypes: allowedUTTypes,
                allowsMultipleSelection: false
            ) { result in
                handleResumeSelection(result)
            }
            .alert("Error", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage)
            }
            .navigationDestination(isPresented: $navigateToSubmitted) {
                ApplicationSubmittedView()
            }
        }
    }
    
    // MARK: - Sections
    
    private var headerSection: some View {
        HStack {
            Image(systemName: "chevron.backward").foregroundColor(.blue)
            Text("Apply for this Job").font(.headline).foregroundColor(.white)
        }
        .padding(.top)
    }
    
    private var personalInfoSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Full Name").foregroundColor(.white)
            TextField("Enter your full name", text: $fullName)
                .padding().background(Color(.darkGray)).cornerRadius(8).foregroundColor(.white)
            
            Text("Email Address").foregroundColor(.white)
            TextField("Enter your email address", text: $email)
                .padding().background(Color(.darkGray)).cornerRadius(8).foregroundColor(.white)
            
            Text("Phone Number").foregroundColor(.white)
            TextField("Enter your phone number", text: $phoneNumber)
                .padding().background(Color(.darkGray)).cornerRadius(8).foregroundColor(.white)
        }
    }
    
    private var experienceSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Experience Level").foregroundColor(.white)
            Menu {
                ForEach(experienceLevels, id: \.self) { level in
                    Button(level) { experienceLevel = level }
                }
            } label: {
                HStack {
                    Text(experienceLevel.isEmpty ? "Select your experience" : experienceLevel)
                        .foregroundColor(experienceLevel.isEmpty ? .gray : .white)
                    Spacer()
                    Image(systemName: "chevron.down").foregroundColor(.gray)
                }
                .padding().background(Color(.darkGray)).cornerRadius(8)
            }
        }
    }
    
    private var resumeUploadSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Upload Resume").foregroundColor(.white)
            
            if let fileName = uploadedResumeFileName {
                HStack {
                    Image(systemName: "doc.text.fill").foregroundColor(.green).font(.title2)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(fileName).foregroundColor(.white).lineLimit(1)
                        Text("Resume uploaded").font(.caption).foregroundColor(.green)
                        if let data = uploadedResumeData {
                            Text("\(ByteCountFormatter.string(fromByteCount: Int64(data.count), countStyle: .file))")
                                .font(.caption2).foregroundColor(.gray)
                        }
                    }
                    Spacer()
                    Button { showingResumeImporter = true } label: {
                        Image(systemName: "arrow.clockwise.circle.fill").foregroundColor(.blue)
                    }
                    Button {
                        uploadedResumeFileName = nil
                        uploadedResumeData = nil
                        uploadedResumeMimeType = nil
                    } label: {
                        Image(systemName: "trash.circle.fill").foregroundColor(.red)
                    }
                }
                .padding().background(Color.green.opacity(0.1)).cornerRadius(8)
            } else {
                Button {
                    showingResumeImporter = true
                } label: {
                    VStack(spacing: 8) {
                        Image(systemName: "cloud.upload").font(.largeTitle).foregroundColor(.blue)
                        Text("PDF, DOC, DOCX, TXT, PNG, JPG (Max 5MB)").foregroundColor(.gray).font(.caption)
                    }
                    .frame(maxWidth: .infinity, minHeight: 100)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.blue, style: StrokeStyle(lineWidth: 1, dash: [5]))
                    )
                }
            }
        }
    }
    
    private var messageSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Message to Employer (Optional)").foregroundColor(.white)
            TextEditor(text: $messageToEmployer)
                .frame(height: 100).padding(8).background(Color(.darkGray)).cornerRadius(8).foregroundColor(.white)
        }
    }
    
    private var confirmationSection: some View {
        HStack {
            Button { isDetailsCorrect.toggle() } label: {
                Image(systemName: isDetailsCorrect ? "checkmark.square.fill" : "square")
                    .foregroundColor(isDetailsCorrect ? .blue : .white)
            }
            Text("I confirm that all details are correct").foregroundColor(.white)
        }
    }
    
    private var applyButton: some View {
        Button("Apply Now") { submitApplication() }
            .frame(maxWidth: .infinity).padding()
            .background(isFormValid ? Color.blue : Color.gray)
            .foregroundColor(.white).cornerRadius(8)
            .disabled(!isFormValid)
    }
    
    private var isFormValid: Bool {
        !fullName.isEmpty &&
        !email.isEmpty &&
        !phoneNumber.isEmpty &&
        !experienceLevel.isEmpty &&
        isDetailsCorrect &&
        uploadedResumeFileName != nil
    }
    
    // MARK: - Resume Handling
    private func handleResumeSelection(_ result: Result<[URL], Error>) {
        switch result {
        case .success(let urls):
            guard let url = urls.first else { return }
            do {
                let data = try Data(contentsOf: url)
                if data.count > 5 * 1024 * 1024 {
                    errorMessage = "Selected file is larger than 5MB."
                    showError = true
                    return
                }
                uploadedResumeData = data
                uploadedResumeFileName = url.lastPathComponent
                uploadedResumeMimeType = mimeType(for: url)
            } catch {
                errorMessage = "Failed to read file"
                showError = true
            }
        case .failure(let error):
            errorMessage = error.localizedDescription
            showError = true
        }
    }
    
    private func mimeType(for url: URL) -> String {
        switch url.pathExtension.lowercased() {
        case "pdf": return "application/pdf"
        case "doc": return "application/msword"
        case "docx": return "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
        case "txt": return "text/plain"
        case "csv": return "text/csv"
        case "png": return "image/png"
        case "jpg", "jpeg": return "image/jpeg"
        default: return "application/octet-stream"
        }
    }
    
    // MARK: - Submit
    private func submitApplication() {
        guard let url = URL(string: "http://localhost/skillbridge/applyjob.php") else { return } // replace with your Mac IP
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let boundary = "Boundary-\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        var body = Data()
        
        func appendFormField(name: String, value: String) {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n".data(using: .utf8)!)
            body.append("\(value)\r\n".data(using: .utf8)!)
        }
        
        appendFormField(name: "full_name", value: fullName)
        appendFormField(name: "email", value: email)
        appendFormField(name: "phone_number", value: phoneNumber)
        appendFormField(name: "experience_level", value: experienceLevel)
        appendFormField(name: "message", value: messageToEmployer)
        appendFormField(name: "is_confirmed", value: isDetailsCorrect ? "1" : "0")
        
        if let data = uploadedResumeData, let filename = uploadedResumeFileName {
            let mime = uploadedResumeMimeType ?? "application/octet-stream"
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"resume\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
            body.append("Content-Type: \(mime)\r\n\r\n".data(using: .utf8)!)
            body.append(data)
            body.append("\r\n".data(using: .utf8)!)
        }
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            DispatchQueue.main.async {
                if let error = error {
                    self.errorMessage = error.localizedDescription
                    self.showError = true
                    return
                }
                guard let data = data else {
                    self.errorMessage = "No response from server."
                    self.showError = true
                    return
                }
                if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                   let status = json["status"] as? String {
                    if status == "success" {
                        navigateToSubmitted = true
                    } else {
                        errorMessage = json["message"] as? String ?? "Unknown error"
                        showError = true
                    }
                } else {
                    self.errorMessage = "Invalid server response."
                    showError = true
                }
            }
        }.resume()
    }
}

#Preview {
    ApplyJobView()
}
#Preview {
    ApplyJobView()
}

