struct Expense {
    var date: String
    var type: ExpenseType
    var amount: Int
    var noteText: String?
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
