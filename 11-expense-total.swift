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
        guard let noteText, hasNote else { return "沒有備註" }
        return noteText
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
    Expense(date: "2026-11-25", type: .transport, amount: 45),
    Expense(date: "2026-11-25", type: .food, amount: 60, noteText: "五十嵐轉運茶")
]

print(allExpenses.count)
func calcCertainTypeTotalAmount(type: ExpenseType, expenses: [Expense]) -> Int {
    var typeTotalAmount = 0
    for element in expenses {
        if element.type == type { typeTotalAmount += element.amount }
    }
    return typeTotalAmount
}

let foodTotalAmount = calcCertainTypeTotalAmount(type: .food, expenses: allExpenses)
let transportTotalAmount = calcCertainTypeTotalAmount(type: .transport, expenses: allExpenses)
let entertainmentTotalAmount = calcCertainTypeTotalAmount(type: .entertainment, expenses: allExpenses)

print("餐飲總花費是：\(foodTotalAmount) 元")
print("交通總花費是：\(transportTotalAmount) 元")
print("娛樂總花費是：\(entertainmentTotalAmount) 元")
