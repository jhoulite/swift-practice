import Foundation

struct Expense {
    var date: String
    var type: ExpenseType
    var amount: Int
    var noteText: String?
    var hasNote: Bool {
        guard let noteText else { return false }
        return !noteText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    var displayText: String {
        hasNote ? noteText! : "沒有備註"
    }
    
    init(date: String, type: ExpenseType, amount: Int) {
        self.date = date
        self.type = type
        self.amount = amount
        self.noteText = nil
    }
    
    init(date: String, type: ExpenseType, amount: Int, noteText: String?) {
        self.date = date
        self.type = type
        self.amount = amount
        self.noteText = noteText
    }
}

enum ExpenseType: String {
    case food = "餐飲"
    case transport = "交通"
    case entertainment = "娛樂"
    case dailyGoods = "日用品"
}

let allExpenses: [Expense] = [
    Expense(date: "2026-11-25", type: .food, amount: 50, noteText: "乾麵"),
    Expense(date: "2026-11-25", type: .food, amount: 350, noteText: "生日蛋糕"),
    Expense(date: "2026-11-25", type: .dailyGoods, amount: 199, noteText: "洗髮精"),
    Expense(date: "2026-11-25", type: .entertainment, amount: 1499, noteText: "時之笛NS2"),
    Expense(date: "2026-11-25", type: .transport, amount: 45)
]

print(allExpenses.count)

var foodTypeTotalAmount: Int = 0
for singleExpense in allExpenses {
    if singleExpense.type == .food {
        foodTypeTotalAmount += singleExpense.amount
    } else {}
}
print(foodTypeTotalAmount)
