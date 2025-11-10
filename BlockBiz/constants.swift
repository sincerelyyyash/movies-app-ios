//
//  constants.swift
//  BlockBiz
//
//  Created by Yash Thakur on 08/11/25.
//

import Foundation
import SwiftUI

struct Constants {
    static let homeString = "Home"
    static let upcomingString = "Upcoming"
    static let searchString = "Search"
    static let downloadString = "Download"
    static let viewMoreString = "View More"
    static let trendingMovieString = "Trending Movies"
    static let trendingTVString = "Trending TV"
    static let topRatedMovieString = "Top Rated Movies"
    static let topRatedTVString = "Top Rated TV"
    static let movieSearchString = "Movie Search"
    static let tvSearchString = "TV Search"
    static let moviePlaceHolderString = "Search for a Movie"
    static let tvPlaceHolderString = "Search for a TV Show"
    
    
    
    static let homeIconString = "house"
    static let upcomingIconString = "play.circle"
    static let searchIconString = "magnifyingglass"
    static let downloadIconString = "arrow.down.to.line"
    static let tvIconString = "tv"
    static let movieIconString = "movieclapper"
    
    static let testTitleURL = "https://i.pinimg.com/736x/d1/75/34/d175347e71cda554788aa68450eda0de.jpg"
    static let testTitleURL2 = "https://i.pinimg.com/736x/52/08/24/5208248efd0b52f119c5d80922ba1a16.jpg"
    static let testTitleURL3 = "https://i.pinimg.com/1200x/73/fe/ac/73feaca8e9b1e7952a95580d27a966d9.jpg"
    
    static let posterURLStart = "https://image.tmdb.org/t/p/w500"
    
    static func addPosterPath(to titles: inout[Title]) {
        for index in titles.indices {
            if let path = titles[index].posterPath {
                titles[index].posterPath = Constants.posterURLStart + path
            }
        }
    }
}

extension View {
    func ghostButton(
        cornerRadius: CGFloat = 12,
        borderColor: Color = .gray.opacity(0.3),
        textColor: Color = .primary,
        pressedOpacity: Double = 0.85
    ) -> some View {
        self
            .padding(.vertical, 10)
            .padding(.horizontal, 18)
            .foregroundStyle(textColor)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(borderColor, lineWidth: 1)
            )
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color.clear)
            )
            .contentShape(RoundedRectangle(cornerRadius: cornerRadius))
            .opacity(1.0)
            .buttonStyle(PlainButtonStyle()) 
            .animation(.easeOut(duration: 0.15), value: pressedOpacity)
    }
}

extension Text {
    func errorMessage() -> some View {
        self
            .foregroundStyle(.red)
            .padding()
            .background(.ultraThinMaterial)
            .clipShape(.rect(cornerRadius: 10))
            }
}


    
