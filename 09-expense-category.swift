enum ExpenseType {
    case food
    case transport
    case entertainment
    case dailyGoods
}

let expenseType: ExpenseType = .entertainment
print(expenseType)

switch expenseType {
case .food:
    print("餐飲")
case .transport:
    print("交通")
case .entertainment:
    print("娛樂")
case .dailyGoods:
    print("日用品")
}
