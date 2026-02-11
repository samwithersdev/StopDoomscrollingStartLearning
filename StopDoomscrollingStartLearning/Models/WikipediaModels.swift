//
//  WikipediaModels.swift
//  StopDoomscrollingStartLearning
//
//  Created by Sam Withers on 11/02/2026.
//

import Foundation

// Response from Wikipedia REST API for random article summary
struct WikipediaRandomResponse: Codable {
    let type: String
    let title: String
    let displaytitle: String?
    let description: String?
    let extract: String
    let extractHtml: String?
    let thumbnail: WikipediaThumbnail?
    let originalimage: WikipediaImage?
    let contentUrls: WikipediaContentUrls?
    
    enum CodingKeys: String, CodingKey {
        case type, title, displaytitle, description, extract
        case extractHtml = "extract_html"
        case thumbnail, originalimage
        case contentUrls = "content_urls"
    }
}

struct WikipediaThumbnail: Codable {
    let source: String
    let width: Int
    let height: Int
}

struct WikipediaImage: Codable {
    let source: String
    let width: Int
    let height: Int
}

struct WikipediaContentUrls: Codable {
    let desktop: WikipediaUrl?
    let mobile: WikipediaUrl?
}

struct WikipediaUrl: Codable {
    let page: String
}

// Simplified model for our app
struct WikipediaArticle: Identifiable {
    let id = UUID()
    let title: String
    let description: String?
    let content: String
    let htmlContent: String
    let imageUrl: String?
    let thumbnailUrl: String?
    let pageUrl: String?
    
    init(from response: WikipediaRandomResponse) {
        self.title = response.title
        self.description = response.description
        self.content = response.extract
        // Use extract_html if available, otherwise fall back to plain extract
        self.htmlContent = response.extractHtml ?? "<p>\(response.extract)</p>"
        self.imageUrl = response.originalimage?.source
        self.thumbnailUrl = response.thumbnail?.source
        self.pageUrl = response.contentUrls?.mobile?.page
    }
}
