# AppleCare Companion (SwiftUI)

AppleCare Companion is an iOS app built with SwiftUI that helps users document, track, and resolve issues with their Apple devices.

## Why I built this
After supporting Apple platforms, I saw that people often describe an issue, try a few fixes, and then lose track of what worked. This app treats troubleshooting like a first-class workflow: clear logging, reproducible steps, and suggested next actions.

## Features
- Log device issues (Mac, iPhone, etc.) with OS version and symptoms
- Track troubleshooting steps
- Mark status as Open / Monitoring / Resolved
- View auto-suggested next steps (based on issue keywords)
- Update issues over time to build a personal repair log

## Tech Stack
- SwiftUI  
- ObservableObject / StateObject  
- NavigationStack for modern iOS navigation  
- Core Data (planned for persistence)  
- CloudKit sync (planned)  

## Screenshots
| Issue List | Add Issue | Issue Detail |
| ----------- | ---------- | ------------- |
| ![Issue List](Screenshots/issue-list.png) | ![Add Issue](Screenshots/add-issue.png) | ![Issue Detail](Screenshots/issue-detail.png) |

## Roadmap
- Persist issues with Core Data
- Add export to PDF
- Add iCloud sync# applecare-companion
# applecare-companion
# applecare-companion
