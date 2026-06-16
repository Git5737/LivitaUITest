# Livita iOS Test Task — Pixel-Perfect SwiftUI Screens

SwiftUI implementation of the 2-screen UI test task based on the provided Figma design.

## 📋 Requirements
* **iOS:** 26.5+
* **Xcode:** 26.5+
* **Swift:** 5+

## 🚀 How to Run
1. Clone or download the repository.
2. Open `LivitaUITest.xcodeproj` in Xcode.
3. Select an iPhone simulator (e.g., iPhone 17).
4. Press `Cmd + R` to build and run.

## ✅ Definition of Done Completed
* Pixel-perfect layout, typography, and colors from Figma.
* Interactive and smooth Before/After slider using `GeometryReader` and `.mask`.
* Functional navigation between Home and Render screens.
* Custom floating Tab Bar (UI only).
* All interactive elements (buttons, cards) provide feedback via `@State` Alerts.
* Responsive layout supporting various iPhone sizes (handled via Safe Area and spacers).
