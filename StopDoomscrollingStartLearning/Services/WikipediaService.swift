//
//  WikipediaService.swift
//  StopDoomscrollingStartLearning
//
//  Created by Sam Withers on 11/02/2026.
//

import Foundation
import Combine

enum WikipediaError: Error {
    case invalidURL
    case networkError(Error)
    case decodingError(Error)
    case noData
    
    var message: String {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .decodingError(let error):
            return "Failed to decode data: \(error.localizedDescription)"
        case .noData:
            return "No data received"
        }
    }
}

@MainActor
class WikipediaService: ObservableObject {
    @Published var currentArticle: WikipediaArticle?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let summaryURL = "https://en.wikipedia.org/api/rest_v1/page/random/summary"
    
    func fetchRandomArticle() async {
        isLoading = true
        errorMessage = nil
        
        do {
            guard let summaryUrl = URL(string: summaryURL) else {
                throw WikipediaError.invalidURL
            }
            
            let (summaryData, _) = try await URLSession.shared.data(from: summaryUrl)
            
            let decoder = JSONDecoder()
            let summaryResponse = try decoder.decode(WikipediaRandomResponse.self, from: summaryData)
            
            currentArticle = WikipediaArticle(from: summaryResponse)
            isLoading = false
        } catch let error as WikipediaError {
            errorMessage = error.message
            isLoading = false
        } catch let decodingError as DecodingError {
            errorMessage = "Failed to parse article data: \(decodingError.localizedDescription)"
            isLoading = false
        } catch {
            errorMessage = "An unexpected error occurred. Please check your internet connection."
            isLoading = false
        }
    }
}
