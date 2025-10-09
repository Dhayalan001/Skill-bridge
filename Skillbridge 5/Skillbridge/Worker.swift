import SwiftUI

// MARK: - Worker Model
struct Worker: Identifiable, Codable {
    let id: String
    let full_name: String
    let age: String
    let location: String
    let skills: String
    let availability: String
    let preferred_language: String
    let mobile_number: String
    let mail_id: String
}

// MARK: - API Response
struct Response: Codable {
    let status: String
    let data: [Worker]
}

// MARK: - ViewModel
class WorkerViewModel: ObservableObject {
    @Published var workers: [Worker] = []
    @Published var searchText: String = "" {
        didSet {
            fetchWorkers()
        }
    }
    
    func fetchWorkers() {
        guard let url = URL(string: "http://localhost/skillbridge/workersearch.php") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let postString = "search=\(searchText)"
        request.httpBody = postString.data(using: .utf8)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode(Response.self, from: data)
                    DispatchQueue.main.async {
                        self.workers = decoded.data
                    }
                } catch {
                    print("Decoding error:", error)
                }
            } else if let error = error {
                print("API error:", error)
            }
        }.resume()
    }
}

// MARK: - Main View
struct WorkerSearchView: View {
    @StateObject var viewModel = WorkerViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 16) {
                    
                    Text("Find Workers")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.cyan)
                    
                    Text("\(viewModel.workers.count) workers found")
                        .foregroundColor(.cyan)
                        .font(.subheadline)
                    
                    // Search field
                    TextField("Search by skill or name", text: $viewModel.searchText)
                        .padding()
                        .background(Color(#colorLiteral(red: 0.15, green: 0.15, blue: 0.25, alpha: 1)))
                        .foregroundColor(.cyan)
                        .cornerRadius(12)
                        .overlay(
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.cyan)
                                    .padding(.leading, 12)
                                Spacer()
                            }
                        )
                    
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(viewModel.workers) { worker in
                                WorkerCard(worker: worker)
                            }
                        }
                        .padding(.bottom, 16)
                    }
                }
                .padding()
            }
        }
        .onAppear {
            viewModel.fetchWorkers()
        }
    }
}

// MARK: - Worker Card View
struct WorkerCard: View {
    let worker: Worker
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                
                // Profile image placeholder
                Image(systemName: "person.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 50)
                    .foregroundColor(.cyan)
                    .padding(.top, 2)
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(worker.full_name)
                            .font(.headline)
                            .foregroundColor(.cyan)
                        Spacer()
                        HStack(spacing: 6) {
                            Circle()
                                .fill(worker.availability.lowercased() == "available" ? Color.green : Color.red)
                                .frame(width: 8, height: 8)
                            Text(worker.availability)
                                .font(.subheadline)
                                .foregroundColor(worker.availability.lowercased() == "available" ? .green : .red)
                        }
                    }
                    
                    Text("Skills: \(worker.skills)")
                        .foregroundColor(.cyan.opacity(0.9))
                    
                    Text("Location: \(worker.location)")
                        .foregroundColor(.cyan.opacity(0.7))
                        .font(.footnote)
                    
                    Text("Preferred Language: \(worker.preferred_language)")
                        .foregroundColor(.cyan.opacity(0.7))
                        .font(.footnote)
                    
                    Text("Age: \(worker.age)")
                        .foregroundColor(.cyan.opacity(0.7))
                        .font(.footnote)
                    
                    HStack {
                        Text("Mobile: \(worker.mobile_number)")
                            .foregroundColor(.cyan.opacity(0.7))
                            .font(.footnote)
                        Spacer()
                        Text("Email: \(worker.mail_id)")
                            .foregroundColor(.cyan.opacity(0.7))
                            .font(.footnote)
                    }
                }
            }
        }
        .padding()
        .background(Color(#colorLiteral(red: 0.15, green: 0.15, blue: 0.25, alpha: 1)))
        .cornerRadius(16)
    }
}

// MARK: - Preview
#Preview {
    WorkerSearchView()
        .preferredColorScheme(.dark)
}

