
import SwiftUI

struct WelcomeView: View {
    @State private var navigateToWorkerLogin = false
    @State private var navigateToEmployerLogin = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 30) {
                    Spacer()

                    // SB Circle
                    ZStack {
                        Circle()
                            .fill(Color(.systemGray5).opacity(0.1))
                            .frame(width: 120, height: 120)

                        Text("SB")
                            .font(.system(size: 40, weight: .bold))
                            .foregroundColor(Color.blue)
                    }

                    // Subtitle
                    Text("Connecting Unskilled\nWorkers with Jobs")
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .font(.title3.weight(.semibold))

                    Spacer()

                    // Continue as Worker Button
                    Button(action: {
                        navigateToWorkerLogin = true
                    }) {
                        Text("Continue as Worker")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(15)
                    }
                    .navigationDestination(isPresented: $navigateToWorkerLogin){ workerLoginView()
                    }
                    .padding(.horizontal)

                    Button(action: {
                        navigateToEmployerLogin = true
                    }) {
                        Text("Continue as Employer")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.blue, lineWidth: 1)
                            )
                            .foregroundColor(Color.blue)
                    }
                    .padding(.horizontal)
                    .navigationDestination(isPresented: $navigateToEmployerLogin){
                        EmployerLoginView()
                        ;
                    }

                    Spacer()
                }
                .padding(.top)
            }
        }
    }
}

#Preview {
    WelcomeView()
        .environmentObject(AppState())
}

