import Foundation

/// Manages the list of expenses and handles saving/loading them from UserDefaults.
final class ExpenseManager: ObservableObject {
    @Published private(set) var expenses: [Expense] = []

    private let storageKey = "expenses_storage_key"

    init() {
        loadExpenses()
    }

    /// Adds a new expense to the list and saves the updated list.
    func addExpense(name: String, amount: Double, category: ExpenseCategory, date: Date = Date()) {
        let newExpense = Expense(
            name: name,
            amount: amount,
            category: category,
            date: date
        )
        expenses.append(newExpense)
        saveExpenses()
    }

    /// Deletes expenses at the given offsets (used by SwiftUI's List onDelete).
    func deleteExpenses(at offsets: IndexSet) {
        expenses.remove(atOffsets: offsets)
        saveExpenses()
    }

    /// The total amount of all expenses combined.
    var totalAmount: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }

    // MARK: - Persistence

    /// Saves the current list of expenses to UserDefaults.
    private func saveExpenses() {
        do {
            let data = try JSONEncoder().encode(expenses)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("Failed to save expenses: \(error)")
        }
    }

    /// Loads the list of expenses from UserDefaults.
    private func loadExpenses() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else {
            expenses = []
            return
        }

        do {
            let decoded = try JSONDecoder().decode([Expense].self, from: data)
            expenses = decoded
        } catch {
            print("Failed to load expenses: \(error)")
            expenses = []
        }
    }
}

