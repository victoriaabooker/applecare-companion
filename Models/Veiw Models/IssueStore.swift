
import SwiftUI
import Combine
import Foundation

final class IssueStore: ObservableObject {
    @Published var issues: [SupportIssue] = [
        SupportIssue(
            deviceName: "MacBook Pro 14\"",
            osVersion: "macOS Sequoia 15.0",
            issueTitle: "Fans ramping up under light use",
            issueDetails: "Fans spike even when only Safari is open. Started after latest OS update.",
            stepsTried: "Reset SMC / reboot / checked Activity Monitor",
            status: .monitoring
        ),
        SupportIssue(
            deviceName: "iPhone 15 Pro",
            osVersion: "iOS 18.1",
            issueTitle: "Battery dropping 20% overnight",
            issueDetails: "Loses charge while idle in airplane mode.",
            stepsTried: "Disabled Background App Refresh for social apps.",
            status: .open
        )
    ]

    func addIssue(_ issue: SupportIssue) {
        issues.insert(issue, at: 0)
    }

    func updateIssue(_ issue: SupportIssue) {
        if let idx = issues.firstIndex(where: { $0.id == issue.id }) {
            issues[idx] = issue
        }
    }
}
