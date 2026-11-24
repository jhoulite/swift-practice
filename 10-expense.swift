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

let newExpense = Expense(date: "2026-11-24", type: .food, amount: 120, noteText: "水餃")

print(newExpense.type.rawValue)
print(newExpense.amount)

var newExpense01 = Expense(date: "2026-11-24", type: .dailyGoods, amount: 99, noteText: nil)

print(newExpense.displayText)
print(newExpense01.displayText)

newExpense01.noteText = "買新拖鞋"
print(newExpense01.displayText)
