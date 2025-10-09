import Foundation
import Combine

enum RootViewState {
    case login
}

class AppState: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var userType: String = ""
    @Published var rootViewState: RootViewState = .login
    @Published var currentPage: String = "home"
    @Published var workerID: Int? = nil
    @Published var fullName: String = ""
}
