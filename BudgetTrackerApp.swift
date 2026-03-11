import SwiftUI

@main
struct BudgetTrackerApp: App {
    @StateObject private var expenseManager = ExpenseManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(expenseManager)
        }
    }
}

