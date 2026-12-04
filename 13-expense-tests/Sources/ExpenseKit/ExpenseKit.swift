import Foundation

struct Expense: Equatable {
    var date: String
    var type: ExpenseType
    var amount: Int
    var noteText: String?
    var hasNote: Bool {
        return !trimmedNoteText.isEmpty
    }
    var displayText: String {
        if !hasNote { return "沒有備註" }
        return trimmedNoteText
    }
    
    private var trimmedNoteText: String {
        guard let noteText else { return "" }
        return noteText.trimmed
    }
}

enum ExpenseType: String {
    case food = "餐飲"
    case transport = "交通"
    case entertainment = "娛樂"
    case dailyGoods = "日用品"
}



extension String {
    /// 修剪首尾空白字元
    var trimmed: String { return self.trimmingCharacters(in: .whitespacesAndNewlines) }
}
