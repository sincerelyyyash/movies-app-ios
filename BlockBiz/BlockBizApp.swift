//
//  BlockBizApp.swift
//  BlockBiz
//
//  Created by Yash Thakur on 08/11/25.
//

import SwiftUI
import SwiftData

@main
struct BlockBizApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Title.self)
    }
}
