//
//  ApplicationSubmittedView.swift
//  Skill Bridge
//
//  Created by SAIL on 16/05/25.
//
import SwiftUI

struct ApplicationSubmittedView: View {
    @AppStorage("showHomeAfterSubmit") private var showHomeAfterSubmit: Bool = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Spacer()

                Circle()
                    .fill(Color.blue)
                    .frame(width: 100, height: 100)
                    .overlay(
                        Image(systemName: "checkmark")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    )
                    .padding(.bottom)

                Text("Application Submitted")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Text("Successfully")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.bottom, 5)

                Text("We'll notify you when the employer responds.")
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .padding(.bottom)

                Button(action: {
                    // Set the flag to trigger navigation in root view
                    showHomeAfterSubmit = true
                }) {
                    Text("Go to Home")
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                .padding()

                Spacer()
            }
            .padding()
        }
        .fullScreenCover(isPresented: $showHomeAfterSubmit) {
            SkillBridgeHomeView()
        }
    }
}


#Preview {
    ApplicationSubmittedView()
}
