//
//  WorkerRegistrationView.swift
//  SkillBridge
//
//  Created by SAIL on 30/06/25.
//

import SwiftUI

struct WorkerRegistrationView: View {
    @State private var fullName: String = ""
    @State private var age: Int?
    @State private var location: String = ""
    @State private var selectedSkills: [String] = []
    @State private var availability: String = "Select availability"
    @State private var preferredLanguage: String = "Select language"
    @State private var password: String = ""
    @State private var mobileNumber: Int?
    @State private var email: String = ""

    @State private var navigateToLogin = false

    let availableSkills = ["React", "JavaScript", "UI/UX", "Plumbing", "Electrician", "Carpentry"]
    let availabilityOptions = ["Immediately", "Within a month", "Looking"]
    let languageOptions = ["English", "Hindi", "Tamil"]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Worker Registration")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("Create your profile to get job opportunities")
                            .font(.subheadline)
                            .foregroundColor(.gray)

                        formField("Full Name", text: $fullName)
                        numberFormField("Age", value: $age)
                        numberFormField("Mobile Number", value: $mobileNumber)
                        formField("Mail ID", text: $email, keyboardType: .emailAddress)

                        locationField()
                        skillsField()
                        dropdownMenu("Availability", selection: $availability, options: availabilityOptions)
                        dropdownMenu("Preferred Language", selection: $preferredLanguage, options: languageOptions)
                        formField("Password", text: $password)

                        Button(action: {
                            navigateToLogin = true
                        }) {
                            Text("Create Account")
                                .foregroundColor(.white)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.blue)
                                .cornerRadius(8)
                        }

                        HStack {
                            Text("Already have an account?")
                                .foregroundColor(.gray)
                            Button("Sign in") {
                                navigateToLogin = true
                            }
                            .foregroundColor(.blue)
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                    }
                    .padding()
                }

                NavigationLink(destination: workerLoginView(), isActive: $navigateToLogin) {
                    EmptyView()
                }
                .hidden()
            }
        }
    }

    // MARK: - Components

    func formField(_ title: String, text: Binding<String>, keyboardType: UIKeyboardType = .default) -> some View {
        VStack(alignment: .leading) {
            Text(title)
                .foregroundColor(.black)
            TextField("Enter your \(title.lowercased())", text: text)
                .keyboardType(keyboardType)
                .padding()
                .background(Color(.secondarySystemBackground))
                .foregroundColor(.black)
                .cornerRadius(8)
        }
    }

    func numberFormField(_ title: String, value: Binding<Int?>) -> some View {
        let text = Binding<String>(
            get: {
                if let intValue = value.wrappedValue {
                    return String(intValue)
                } else {
                    return ""
                }
            },
            set: { newValue in
                let filtered = newValue.filter { "0123456789".contains($0) }
                value.wrappedValue = Int(filtered)
            }
        )

        return VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.black)
                .font(.subheadline)

            TextField("Enter your \(title.lowercased())", text: text)
                .keyboardType(.numberPad)
                .padding()
                .background(Color(.secondarySystemBackground))
                .foregroundColor(.black)
                .cornerRadius(8)
        }
        .padding(.vertical, 4)
    }

    func registerWorker(with fileURL: URL) {
        let url = URL(string: "http://localhost/Skillbridge/workerreg.php")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

        var data = Data()

        // Add text fields
        let formFields: [String: String] = [
            "full_name": fullName,
            "age": "\(age ?? 0)",
            "mail_id": email,
            "mobile_number": "\(mobileNumber ?? 0)",
            "password": password,
            "location": location,
            "skills": selectedSkills.joined(separator: ","),
            "availability": availability,
            "preferred_language": preferredLanguage
        ]

        for (key, value) in formFields {
            data.append("--\(boundary)\r\n".data(using: .utf8)!)
            data.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n".data(using: .utf8)!)
            data.append("\(value)\r\n".data(using: .utf8)!)
        }

        // Add file (optional)
        let filename = fileURL.lastPathComponent
        let mimetype = "application/pdf" // or image/jpeg/png if needed
        let fileData = try? Data(contentsOf: fileURL)

        if let fileData = fileData {
            data.append("--\(boundary)\r\n".data(using: .utf8)!)
            data.append("Content-Disposition: form-data; name=\"id_proof_file\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
            data.append("Content-Type: \(mimetype)\r\n\r\n".data(using: .utf8)!)
            data.append(fileData)
            data.append("\r\n".data(using: .utf8)!)
        }

        data.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = data

        // Execute request
        URLSession.shared.dataTask(with: request) { responseData, response, error in
            if let error = error {
                print("Error:", error.localizedDescription)
                return
            }

            if let data = responseData, let json = try? JSONSerialization.jsonObject(with: data) {
                print("Response:", json)
            }
        }.resume()
    }

    func locationField() -> some View {
        VStack(alignment: .leading) {
            Text("Location")
                .foregroundColor(.gray)
            HStack {
                TextField("Enter your location", text: $location)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .foregroundColor(.white)
                    .cornerRadius(8)
                Image(systemName: "location.fill")
                    .foregroundColor(.gray)
                    .padding(.trailing)
            }
        }
    }

    func skillsField() -> some View {
        VStack(alignment: .leading) {
            Text("Select Skills")
                .foregroundColor(.gray)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(availableSkills, id: \.self) { skill in
                        Button(action: {
                            toggleSkill(skill)
                        }) {
                            Text(skill)
                                .padding(.vertical, 6)
                                .padding(.horizontal, 12)
                                .background(selectedSkills.contains(skill) ? Color.blue : Color.gray.opacity(0.3))
                                .cornerRadius(16)
                                .foregroundColor(.white)
                        }
                    }
                }
            }
        }
    }

    func dropdownMenu(_ title: String, selection: Binding<String>, options: [String]) -> some View {
        VStack(alignment: .leading) {
            Text(title)
                .foregroundColor(.gray)
            Menu {
                ForEach(options, id: \.self) { option in
                    Button(option) {
                        selection.wrappedValue = option
                    }
                }
            } label: {
                HStack {
                    Text(selection.wrappedValue)
                    Spacer()
                    Image(systemName: "chevron.down")
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .foregroundColor(.white)
                .cornerRadius(8)
            }
        }
    }

    func toggleSkill(_ skill: String) {
        if selectedSkills.contains(skill) {
            selectedSkills.removeAll { $0 == skill }
        } else {
            selectedSkills.append(skill)
        }
    }
}


#Preview {
    WorkerRegistrationView()
}
