//
//  AddIssueView.swift
//  AppleCareCompanion
//
//  Created by Victoria Booker on 10/24/25.
//
import SwiftUI

struct AddIssueView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var store: IssueStore

    @State private var deviceName = ""
    @State private var osVersion = ""
    @State private var issueTitle = ""
    @State private var issueDetails = ""
    @State private var stepsTried = ""
    @State private var status: IssueStatus = .open

    var body: some View {
        NavigationStack {
            Form {
                Section("Device Info") {
                    TextField("Device name (e.g. MacBook Pro 14\")", text: $deviceName)
                    TextField("OS version (e.g. macOS Sequoia 15.0)", text: $osVersion)
                }

                Section("Issue Summary") {
                    TextField("Short title (e.g. High fan noise)", text: $issueTitle)
                    TextField("Details / symptoms", text: $issueDetails, axis: .vertical)
                        .lineLimit(3...6)
                    TextField("Steps already tried", text: $stepsTried, axis: .vertical)
                        .lineLimit(2...4)
                }

                Section("Status") {
                    Picker("Status", selection: $status) {
                        ForEach(IssueStatus.allCases, id: \.self) { status in
                            Text(status.rawValue).tag(status)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .navigationTitle("New Issue")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let newIssue = SupportIssue(
                            deviceName: deviceName.isEmpty ? "Unknown Device" : deviceName,
                            osVersion: osVersion.isEmpty ? "Unknown OS" : osVersion,
                            issueTitle: issueTitle.isEmpty ? "Untitled Issue" : issueTitle,
                            issueDetails: issueDetails,
                            stepsTried: stepsTried,
                            status: status
                        )
                        store.addIssue(newIssue)
                        dismiss()
                    }
                    .disabled(issueTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
