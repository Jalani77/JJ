import SwiftUI

struct ContentView: View {
    @EnvironmentObject var expenseManager: ExpenseManager
    @State private var isPresentingAddExpense = false

    private var currencyCode: String {
        Locale.current.currency?.identifier ?? "USD"
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                // Total spending at the top
                Text("Total Spent")
                    .font(.headline)
                    .foregroundColor(.secondary)

                Text(expenseManager.totalAmount, format: .currency(code: currencyCode))
                    .font(.largeTitle)
                    .fontWeight(.bold)

                // List of expenses
                if expenseManager.expenses.isEmpty {
                    Spacer()
                    Text("No expenses yet.\nTap the + button to add one.")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)
                    Spacer()
                } else {
                    List {
                        ForEach(expenseManager.expenses) { expense in
                            ExpenseRowView(expense: expense)
                        }
                        .onDelete(perform: expenseManager.deleteExpenses)
                    }
                }
            }
            .padding()
            .navigationTitle("Budget Tracker")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isPresentingAddExpense = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add Expense")
                }
            }
            .sheet(isPresented: $isPresentingAddExpense) {
                AddExpenseView()
                    .environmentObject(expenseManager)
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        let manager = ExpenseManager()
        ContentView()
            .environmentObject(manager)
    }
}

