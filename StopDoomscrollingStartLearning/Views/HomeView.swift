//
//  HomeView.swift
//  StopDoomscrollingStartLearning
//
//  Created by Sam Withers on 11/02/2026.
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var wikipediaService: WikipediaService
    @Binding var showArticle: Bool
    
    var body: some View {
        ZStack {
            // Background
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Title
                Text("Stop Doomscrolling,\nStart Learning")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                
                Spacer()
                
                // Main Button
                Button(action: {
                    Task {
                        await wikipediaService.fetchRandomArticle()
                        if wikipediaService.currentArticle != nil {
                            showArticle = true
                        }
                    }
                }) {
                    Text("Show me something")
                        .font(.system(size: 22, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 70)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(red: 0.4, green: 0.1, blue: 0.6),
                                    Color(red: 0.5, green: 0.2, blue: 0.7)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .cornerRadius(35)
                        .shadow(color: Color(red: 0.5, green: 0.2, blue: 0.7).opacity(0.5), radius: 15, x: 0, y: 8)
                }
                .disabled(wikipediaService.isLoading)
                .padding(.horizontal, 40)
                
                // Loading indicator
                if wikipediaService.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: Color(red: 0.7, green: 0.4, blue: 0.9)))
                        .scaleEffect(1.5)
                        .padding(.top, 20)
                }
                
                Spacer()
            }
        }
        .alert("Error", isPresented: Binding(
            get: { wikipediaService.errorMessage != nil },
            set: { if !$0 { wikipediaService.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {
                wikipediaService.errorMessage = nil
            }
        } message: {
            Text(wikipediaService.errorMessage ?? "An error occurred")
        }
    }
}

#Preview {
    HomeView(wikipediaService: WikipediaService(), showArticle: .constant(false))
}
