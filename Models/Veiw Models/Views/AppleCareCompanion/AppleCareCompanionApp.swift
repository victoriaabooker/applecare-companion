//
//  AppleCareCompanionApp.swift
//  AppleCareCompanion
//
//  Created by Victoria Booker on 10/24/25.
//
import SwiftUI

@main
struct AppleCareCompanionApp: App {
    // shared data for the whole app
    @StateObject private var issueStore = IssueStore()

    var body: some Scene {
        WindowGroup {
            IssueListView()
                .environmentObject(issueStore)
        }
    }
}
