//
//  EmployerRegistrationView.swift
//  SkillBridge
//
//  Created by SAIL on 30/06/25.
//

import SwiftUI

struct employerRegistrationView: View {
    @State private var businessName = ""
    @State private var contactPerson = ""
    @State private var industry = ""
    @State private var location = ""
    @State private var mobileNumber = ""
    @State private var email = ""
    @State private var password = ""
    @State private var hiringTimeline = ""
    @State private var preferredLanguage = ""
    
    @State private var registrationMessage = ""
    @State private var isSuccess = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 15) {
                    Group {
                        TextField("Business Name", text: $businessName)
                        TextField("Contact Person", text: $contactPerson)
                        TextField("Industry", text: $industry)
                        TextField("Location", text: $location)
                        TextField("Mobile Number", text: $mobileNumber)
                            .keyboardType(.phonePad)
                        TextField("Email", text: $email)
                            .keyboardType(.emailAddress)
                        SecureField("Password", text: $password)
                        TextField("Hiring Timeline", text: $hiringTimeline)
                        TextField("Preferred Language", text: $preferredLanguage)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(8)

                    Button(action: registerEmployer) {
                        Text("Register")
                            .bold()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }

                    if !registrationMessage.isEmpty {
                        Text(registrationMessage)
                            .foregroundColor(isSuccess ? .green : .red)
                            .padding()
                    }
                }
                .padding()
            }
            .navigationTitle("Employer Registration")
        }
    }

    func registerEmployer() {
        guard let url = URL(string: "http://localhost/skillbridge/employerreg.php") else {
            registrationMessage = "Invalid server URL."
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

        var body = Data()

        let params: [String: String] = [
            "business_name": businessName,
            "contact_person": contactPerson,
            "industry": industry,
            "location": location,
            "mobile_number": mobileNumber,
            "email": email,
            "password": password,
            "hiring_timeline": hiringTimeline,
            "preferred_language": preferredLanguage
        ]

        for (key, value) in params {
            body.append("--\(boundary)\r\n")
            body.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n")
            body.append("\(value)\r\n")
        }

        body.append("--\(boundary)--\r\n")

        request.httpBody = body

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                DispatchQueue.main.async {
                    registrationMessage = "Network error: \(error.localizedDescription)"
                    isSuccess = false
                }
                return
            }

            guard let data = data else {
                DispatchQueue.main.async {
                    registrationMessage = "No response from server."
                    isSuccess = false
                }
                return
            }

            do {
                if let result = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    DispatchQueue.main.async {
                        if let status = result["status"] as? String,
                           let message = result["message"] as? String {
                            registrationMessage = message
                            isSuccess = status == "success"
                        } else {
                            registrationMessage = "Unexpected server response."
                            isSuccess = false
                        }
                    }
                }
            } catch {
                DispatchQueue.main.async {
                    registrationMessage = "JSON parsing error: \(error.localizedDescription)"
                    isSuccess = false
                }
            }
        }.resume()
    }
}
extension Data {
    mutating func append(_ string: String) {
        if let data = string.data(using: .utf8) {
            append(data)
        }
    }
}



#Preview {
    employerRegistrationView()
}


