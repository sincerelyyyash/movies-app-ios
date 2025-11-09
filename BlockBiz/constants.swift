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
    static let downloadString = "Downloads"
    static let playString = "Play"
    static let trendingMovieString = "Trending Movies"
    static let trendingTVString = "Trending TV"
    static let topRatedMovieString = "Top Rated Movies"
    static let topRatedTVString = "Top Rated TV"
    
    
    
    static let homeIconString = "house"
    static let upcomingIconString = "play.circle"
    static let searchIconString = "magnifyingglass"
    static let downloadIconString = "arrow.down.to.line"
    
    static let testTitleURL = "https://i.pinimg.com/736x/d1/75/34/d175347e71cda554788aa68450eda0de.jpg"
    static let testTitleURL2 = "https://i.pinimg.com/736x/52/08/24/5208248efd0b52f119c5d80922ba1a16.jpg"
    static let testTitleURL3 = "https://i.pinimg.com/1200x/73/fe/ac/73feaca8e9b1e7952a95580d27a966d9.jpg"
}

extension Text {
    func ghostButton() -> some View {
        self
            .frame(width: 100, height: 50)
            .foregroundStyle(.buttonText)
            .bold()
            .background {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(.buttonBorder,lineWidth: 5)
            }
    }
}
