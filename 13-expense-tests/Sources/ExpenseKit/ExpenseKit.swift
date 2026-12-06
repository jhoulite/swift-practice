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
    
    // Error Handling
    init(date: String, type: ExpenseType, amount: Int, noteText: String?) throws {
        
        self.date = date
        self.type = type
        self.noteText = noteText
        
        if amount >= 0 && 999999 >= amount { self.amount = amount }
        else if amount > 999999 { throw ExpenseError.amountTooLarge }
        else { throw ExpenseError.invalidAmount }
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

enum ExpenseError: Error {
    case invalidAmount
    case amountTooLarge
}
