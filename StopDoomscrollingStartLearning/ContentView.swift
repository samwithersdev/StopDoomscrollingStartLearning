//
//  ContentView.swift
//  StopDoomscrollingStartLearning
//
//  Created by Sam Withers on 11/02/2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var wikipediaService = WikipediaService()
    @State private var showArticle = false
    
    var body: some View {
        ZStack {
            if !showArticle {
                HomeView(wikipediaService: wikipediaService, showArticle: $showArticle)
                    .transition(.opacity)
            } else if let article = wikipediaService.currentArticle {
                ArticleView(article: article, showArticle: $showArticle)
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: showArticle)
    }
}

#Preview {
    ContentView()
}
