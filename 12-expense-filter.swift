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

let allExpenses: [Expense] = [
    Expense(date: "2026-11-25", type: .food, amount: 50, noteText: "乾麵"),
    Expense(date: "2026-11-25", type: .food, amount: 350, noteText: "生日蛋糕"),
    Expense(date: "2026-11-25", type: .dailyGoods, amount: 199, noteText: "洗髮精"),
    Expense(date: "2026-11-25", type: .entertainment, amount: 1499, noteText: "時之笛NS2"),
    Expense(date: "2026-11-25", type: .transport, amount: 45),
    Expense(date: "2026-11-25", type: .food, amount: 60, noteText: "五十嵐轉運茶"),
    Expense(date: "2026-12-01", type: .food, amount: 50, noteText: "熊比登豬腳"),
    Expense(date: "2026-12-01", type: .food, amount: 70)
]

let expensiveExpenses = allExpenses.filter { expense in
    expense.amount >= 100
}

let listedExpensiveExpenses = allExpenses.filter{(expense: Expense) -> Bool in
    return expense.amount >= 100
}

// 此段是完整 closure 到簡寫為 trailing closure 的過程
var filteredExpenses = allExpenses.filter({ (singleExpense: Expense) -> Bool in
    return singleExpense.amount >= 100 })
filteredExpenses = allExpenses.filter(){ singleExpense in singleExpense.amount >= 100 }
filteredExpenses = allExpenses.filter{ singleExpense in singleExpense.amount >= 100 }
filteredExpenses = allExpenses.filter{ $0.amount >= 100 }


print(filteredExpenses.count)
print(expensiveExpenses.count)
print("大於 100 元的消費總共有：\(listedExpensiveExpenses.count) 筆，分別是：\(listedExpensiveExpenses)")


let filteredNoNoteFoodExpenses = allExpenses.filter{ $0.type == .food && !$0.hasNote}
print(filteredNoNoteFoodExpenses)
print(filteredNoNoteFoodExpenses.count)

let amountOfExpenses = allExpenses.map{ $0.amount }

print(amountOfExpenses)

let amountAndTypeOfExpenses = allExpenses.map{ "\($0.type.rawValue) \($0.amount) 元" }
print(amountAndTypeOfExpenses)

// Use sorted to sort expenses by amount
let sortedByAmount = allExpenses.sorted(by: { $0.amount < $1.amount })

let sortedByAmountMap = sortedByAmount.map { "\($0.amount) 元 備註：\($0.displayText)" }
print(sortedByAmountMap)

// 會違反 sorted 本身的特性（stable sort: 一樣大的元素，保留原本的順序），金額相等時會有兩個 true，但一樣大時應回 false
// 結果產生矛盾，排序的結果會非預期或不可靠，請注意使用沒有 ! 的判斷式來做排序判斷
let anotherSortedByAmount = allExpenses.sorted(by: { !($0.amount > $1.amount) })
let anotherSortedByAmountMap = anotherSortedByAmount.map { "\($0.amount) 元 備註：\($0.displayText)" }
print(anotherSortedByAmountMap)
