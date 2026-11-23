enum ExpenseType: String {
    case food = "餐飲"
    case transport = "交通"
    case entertainment = "娛樂"
    case dailyGoods = "日用品"
}

let expenseType: ExpenseType = .entertainment
print(expenseType.rawValue)
