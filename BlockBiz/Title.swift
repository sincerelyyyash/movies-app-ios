//
//  Title.swift
//  BlockBiz
//
//  Created by Yash Thakur on 09/11/25.
//

import Foundation

struct Title: Decodable, Identifiable {
    var id: Int?
    var title: String?
    var name: String?
    var overview: String?
    var posterPath: String?
}
