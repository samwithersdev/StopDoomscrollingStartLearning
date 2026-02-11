//
//  ArticleView.swift
//  StopDoomscrollingStartLearning
//
//  Created by Sam Withers on 11/02/2026.
//

import SwiftUI

struct ArticleView: View {
    let article: WikipediaArticle
    @Binding var showArticle: Bool
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            // Background
            Color.black
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Back button
                    Button(action: {
                        showArticle = false
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                            Text("Back")
                                .font(.system(size: 18, weight: .semibold))
                        }
                        .foregroundColor(Color(red: 0.7, green: 0.4, blue: 0.9))
                        .padding(.vertical, 12)
                        .padding(.horizontal, 20)
                    }
                    .padding(.top, 10)
                    .padding(.leading, 10)
                    
                    VStack(alignment: .leading, spacing: 16) {
                        // Article Image (if available)
                        if let imageUrlString = article.imageUrl ?? article.thumbnailUrl,
                           let imageUrl = URL(string: imageUrlString) {
                            AsyncImage(url: imageUrl) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView()
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 250)
                                case .success(let image):
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(maxWidth: .infinity)
                                        .frame(maxHeight: 300)
                                        .clipped()
                                        .cornerRadius(12)
                                case .failure:
                                    Rectangle()
                                        .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 250)
                                        .cornerRadius(12)
                                        .overlay(
                                            Image(systemName: "photo")
                                                .foregroundColor(.gray)
                                                .font(.system(size: 50))
                                        )
                                @unknown default:
                                    EmptyView()
                                }
                            }
                        }
                        
                        // Article Title
                        Text(article.title)
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        // Article Description (if available)
                        if let description = article.description, !description.isEmpty {
                            Text(description)
                                .font(.system(size: 18, weight: .medium, design: .rounded))
                                .foregroundColor(Color(red: 0.7, green: 0.4, blue: 0.9))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        
                        // Divider
                        Rectangle()
                            .fill(Color(red: 0.3, green: 0.3, blue: 0.3))
                            .frame(height: 1)
                            .padding(.vertical, 8)
                        
                        // Article Content (HTML rendered)
                        HTMLTextView(htmlContent: article.htmlContent)
                            .frame(minHeight: 500)
                        
                        // Read Full Article Button
                        if let pageUrlString = article.pageUrl,
                           let pageUrl = URL(string: pageUrlString) {
                            Button(action: {
                                UIApplication.shared.open(pageUrl)
                            }) {
                                HStack {
                                    Text("Read Full Article on Wikipedia")
                                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                                    Image(systemName: "arrow.up.right.square")
                                        .font(.system(size: 18, weight: .semibold))
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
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
                                .cornerRadius(28)
                                .shadow(color: Color(red: 0.5, green: 0.2, blue: 0.7).opacity(0.3), radius: 10, x: 0, y: 5)
                            }
                            .padding(.top, 20)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                }
            }
        }
    }
}
