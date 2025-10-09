import SwiftUI

struct RootView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        Group {
            if appState.isLoggedIn {
                switch appState.userType.lowercased() {
                case "worker":
                    SkillBridgeHomeView()
                case "employer":
                    EmployerhomeView()
                default:
                    WelcomeView()
                }
            }
            else{
                switch appState.rootViewState
                {
                case .login:
                    WelcomeView()
                }
            }
        }
    }
}




