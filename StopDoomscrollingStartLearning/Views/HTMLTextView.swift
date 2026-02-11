//
//  HTMLTextView.swift
//  StopDoomscrollingStartLearning
//
//  Created by Sam Withers on 11/02/2026.
//

import SwiftUI
import WebKit

struct HTMLTextView: UIViewRepresentable {
    let htmlContent: String
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.isOpaque = false
        webView.backgroundColor = .clear
        webView.scrollView.backgroundColor = .clear
        webView.scrollView.isScrollEnabled = false
        return webView
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        let styledHTML = """
        <!DOCTYPE html>
        <html>
        <head>
            <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
            <style>
                body {
                    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
                    font-size: 17px;
                    line-height: 1.6;
                    color: #e5e5e5;
                    background-color: transparent;
                    margin: 0;
                    padding: 0;
                }
                p {
                    margin: 0 0 16px 0;
                }
                h1, h2, h3, h4, h5, h6 {
                    color: #b366ff;
                    margin-top: 24px;
                    margin-bottom: 12px;
                    font-weight: 600;
                }
                h2 {
                    font-size: 24px;
                }
                h3 {
                    font-size: 20px;
                }
                a {
                    color: #b366ff;
                    text-decoration: none;
                }
                img {
                    max-width: 100%;
                    height: auto;
                    border-radius: 8px;
                    margin: 16px 0;
                }
                ul, ol {
                    margin: 0 0 16px 0;
                    padding-left: 24px;
                }
                li {
                    margin: 8px 0;
                }
                blockquote {
                    border-left: 3px solid #b366ff;
                    padding-left: 16px;
                    margin: 16px 0;
                    font-style: italic;
                }
                table {
                    border-collapse: collapse;
                    width: 100%;
                    margin: 16px 0;
                }
                th, td {
                    border: 1px solid #444;
                    padding: 8px;
                    text-align: left;
                }
                th {
                    background-color: rgba(179, 102, 255, 0.2);
                }
            </style>
        </head>
        <body>
            \(htmlContent)
        </body>
        </html>
        """
        
        webView.loadHTMLString(styledHTML, baseURL: nil)
    }
}
