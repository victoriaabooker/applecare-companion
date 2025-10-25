//
//  IssueListVeiw.swift
//  AppleCareCompanion
//
//  Created by Victoria Booker on 10/24/25.
//
import SwiftUI

struct IssueListView: View {
    @EnvironmentObject var store: IssueStore
    @State private var showingAddSheet = false

    var body: some View {
        NavigationStack {
            List {
                if store.issues.isEmpty {
                    ContentUnavailableView(
                        "No logged issues",
                        systemImage: "wrench.and.screwdriver",
                        description: Text("Log a device issue to track steps and possible fixes.")
                    )
                } else {
                    ForEach(store.issues) { issue in
                        NavigationLink(value: issue) {
                            IssueRow(issue: issue)
                        }
                    }
                }
            }
            .navigationTitle("AppleCare Companion")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .accessibilityLabel("Add new issue")
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddIssueView()
                    .environmentObject(store)
            }
            .navigationDestination(for: SupportIssue.self) { issue in
                IssueDetailView(issue: issue)
                    .environmentObject(store)
            }
        }
    }
}

// row in the list
struct IssueRow: View {
    let issue: SupportIssue

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(issue.issueTitle)
                    .font(.headline)
                Spacer()
                StatusTag(status: issue.status)
            }

            Text(issue.deviceName)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(issue.osVersion)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

// status pill
struct StatusTag: View {
    let status: IssueStatus

    var body: some View {
        Text(status.rawValue)
            .font(.caption2)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                Capsule()
                    .fill(statusBackground)
            )
            .foregroundStyle(.white)
    }

    private var statusBackground: Color {
        switch status {
        case .open:
            return .red
        case .monitoring:
            return .orange
        case .resolved:
            return .green
        }
    }
}
