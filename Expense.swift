import Foundation

/// Represents a single expense item in the budget tracker.
struct Expense: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var amount: Double
    var category: ExpenseCategory
    var date: Date

    init(
        id: UUID = UUID(),
        name: String,
        amount: Double,
        category: ExpenseCategory,
        date: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.amount = amount
        self.category = category
        self.date = date
    }
}

/// The different types of expense categories a user can choose from.
enum ExpenseCategory: String, Codable, CaseIterable, Identifiable {
    case food = "Food"
    case transport = "Transport"
    case shopping = "Shopping"
    case other = "Other"

    var id: String { rawValue }

    /// A user-friendly name for the category.
    var displayName: String {
        rawValue
    }
}

