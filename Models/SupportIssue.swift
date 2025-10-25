//
//  SupportIssue.swift
//  AppleCareCompanion
//
//  Created by Victoria Booker on 10/24/25.
//
import Foundation

struct SupportIssue: Identifiable, Hashable {
    let id: UUID
    var deviceName: String      // "iPhone 15 Pro", "MacBook Air (M2)"
    var osVersion: String       // "iOS 18.1", "macOS Sequoia"
    var issueTitle: String      // short summary
    var issueDetails: String    // full description / symptoms
    var stepsTried: String      // what the user already attempted
    var status: IssueStatus     // "Open", "Monitoring", "Resolved"
    var createdAt: Date

    init(
        id: UUID = UUID(),
        deviceName: String,
        osVersion: String,
        issueTitle: String,
        issueDetails: String,
        stepsTried: String,
        status: IssueStatus = .open,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.deviceName = deviceName
        self.osVersion = osVersion
        self.issueTitle = issueTitle
        self.issueDetails = issueDetails
        self.stepsTried = stepsTried
        self.status = status
        self.createdAt = createdAt
    }
}

enum IssueStatus: String, CaseIterable, Codable {
    case open = "Open"
    case monitoring = "Monitoring"
    case resolved = "Resolved"
}

