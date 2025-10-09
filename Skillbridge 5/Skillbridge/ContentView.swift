import SwiftUI

struct ContentView: View {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false

    var body: some View {
        if isLoggedIn {
            SkillBridgeHomeView()
        } else {
            WelcomeView()
        }
    }
}

