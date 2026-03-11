import SwiftUI

struct AddExpenseView: View {
    @EnvironmentObject var expenseManager: ExpenseManager
    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var amountText: String = ""
    @State private var selectedCategory: ExpenseCategory = .food

    private var currencyCode: String {
        Locale.current.currency?.identifier ?? "USD"
    }

    /// Returns the entered amount as a Double if it is valid and greater than zero.
    private var validAmount: Double? {
        guard let value = Double(amountText), value > 0 else {
            return nil
        }
        return value
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Details")) {
                    TextField("Name", text: $name)

                    TextField("Amount", text: $amountText)
                        .keyboardType(.decimalPad)
                }

                Section(header: Text("Category")) {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(ExpenseCategory.allCases) { category in
                            Text(category.displayName)
                                .tag(category)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .navigationTitle("Add Expense")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveExpense()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }

    /// Whether the Save button should be enabled.
    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && validAmount != nil
    }

    /// Creates a new expense using the form values and asks the manager to save it.
    private func saveExpense() {
        guard let amount = validAmount else {
            return
        }

        expenseManager.addExpense(
            name: name.trimmingCharacters(in: .whitespaces),
            amount: amount,
            category: selectedCategory
        )

        dismiss()
    }
}

struct AddExpenseView_Previews: PreviewProvider {
    static var previews: some View {
        let manager = ExpenseManager()
        AddExpenseView()
            .environmentObject(manager)
    }
}

