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
}

enum ExpenseType: String {
    case food = "餐飲"
    case transport = "交通"
    case entertainment = "娛樂"
    case dailyGoods = "日用品"
}
