//
//  IssueDetailView.swift
//  AppleCareCompanion
//
//  Created by Victoria Booker on 10/24/25.
//
import SwiftUI

struct IssueDetailView: View {
    @EnvironmentObject var store: IssueStore
    @State var issue: SupportIssue

    private var suggestedSteps: [String] {
        var tips: [String] = []

        let text = (issue.issueDetails + " " + issue.issueTitle).lowercased()

        if text.contains("battery") {
            tips.append("Check Battery Health in Settings > Battery.")
            tips.append("Turn off Background App Refresh for non-essential apps.")
        }

        if text.contains("overheat") || text.contains("fan") {
            tips.append("Inspect for runaway processes in Activity Monitor.")
            tips.append("Ensure device is on a hard surface with ventilation.")
        }

        if text.contains("wifi") || text.contains("network") {
            tips.append("Reset network settings and test on a secondary network if possible.")
        }

        if tips.isEmpty {
            tips.append("Document exact steps to reproduce the issue.")
            tips.append("Capture screenshot / screen recording if possible.")
            tips.append("Note timestamp so engineering can correlate logs.")
        }

        return tips
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                headerSection

                GroupBox("Issue Details") {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(issue.issueDetails.isEmpty ? "No details provided." : issue.issueDetails)
                        Divider()
                        Text("Steps tried:")
                            .font(.subheadline).bold()
                        Text(issue.stepsTried.isEmpty ? "No steps logged yet." : issue.stepsTried)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                GroupBox("Suggested Next Steps") {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(suggestedSteps, id: \.self) { step in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "lightbulb.fill")
                                    .font(.caption)
                                Text(step)
                                    .font(.subheadline)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                Text("Created \(issue.createdAt.formatted(date: .abbreviated, time: .shortened))")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                Spacer(minLength: 40)
            }
            .padding()
        }
        .navigationTitle(issue.issueTitle)
        .toolbar {
            Menu {
                Button("Mark Resolved") {
                    issue.status = .resolved
                    store.updateIssue(issue)
                }

                Button("Mark Monitoring") {
                    issue.status = .monitoring
                    store.updateIssue(issue)
                }

                Button("Mark Open") {
                    issue.status = .open
                    store.updateIssue(issue)
                }

            } label: {
                Label("Update Status", systemImage: "ellipsis.circle")
            }
        }
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(issue.deviceName)
                        .font(.headline)
                    Text(issue.osVersion)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                StatusTag(status: issue.status)
            }
        }
    }
}
