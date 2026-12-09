import Testing
@testable import ExpenseKit

@Test("⚙️ 備註 nil 時，hasNote 應為 false，displayText 應為 沒有備註")
func testForNoteNil() throws {
    let testExpense: Expense = try Expense(date: "1900-01-01", type: .food, amount: 1, noteText: nil)
    let hasNote = testExpense.hasNote
    let displayText = testExpense.displayText
    
    #expect(hasNote == false)
    #expect(displayText == "沒有備註")
}

@Test("⚙️ 備註為   \"    \" 時，hasNote 應為 false，displayText 應為 沒有備註")
func testForNoteOnlySpace() throws {
    let testExpense: Expense = try Expense(date: "1900-01-01", type: .food, amount: 1, noteText: "    ")
    let hasNote = testExpense.hasNote
    let displayText = testExpense.displayText
    #expect(hasNote == false)
    #expect(displayText == "沒有備註")
}


@Test("⚙️ 備註為乾麵時，hasNote 應為 true，displayText 應為乾麵")
func testForNoteHasValue() throws {
    let testExpense: Expense = try Expense(date: "1900-01-01", type: .food, amount: 1, noteText: "乾麵")
    let hasNote = testExpense.hasNote
    let displayText = testExpense.displayText
    #expect(hasNote == true)
    #expect(displayText == "乾麵")
}

@Test("⚙️ 備註為 \" 乾麵 \"時，hasNote 應為 true，displayText 應為乾麵")
func testForNoteLeadingTrailingWhitespace() throws {
    let testExpense: Expense = try Expense(date: "1900-01-01", type: .food, amount: 1, noteText: " 乾麵 ")
    let hasNote = testExpense.hasNote
    let displayText = testExpense.displayText
    #expect(hasNote == true)
    #expect(displayText == "乾麵")
}

@Test("⚙️ 備註分別為\"乾麵\"與\" 乾麵 \"時，displayText 都會是乾麵，但這兩筆應為不相同")
func testForExpenseNotEqualWithDifferentNote() throws {
    let testExpense00: Expense = try Expense(date: "1900-01-01", type: .food, amount: 1, noteText: "乾麵")
    let testExpense01: Expense = try Expense(date: "1900-01-01", type: .food, amount: 1, noteText: " 乾麵 ")
    
    let displayText00 = testExpense00.displayText
    let displayText01 = testExpense01.displayText
    
    #expect(displayText00 == displayText01)
    #expect(testExpense00 != testExpense01)
}

// Amount Boundart Testing

@Test("⚙️ 當金額為可建立的下限：0 元時， expense 會建立成功")
func testForAmountLowwerBoundary() throws {
    let testExpense: Expense = try Expense(date: "1900-01-01", type: .food, amount: 0, noteText: nil)
    let amount = testExpense.amount
    
    #expect(amount == 0)
}


@Test("⚙️ 當金額為可建立的上限：99,9999 元時，expense 會建立成功")
func testForAmountUpperBoundary() throws {
    let testExpense: Expense = try Expense(date: "1900-01-01", type: .food, amount: 999999, noteText: nil)
    let amount = testExpense.amount
    
    #expect(amount == 999999)
}

@Test("⚙️ 當金額為 -1 時，expense 會丟出 invalidAmount，expense 建立失敗")
func testForAmountBelowLowerBoundary() throws {
    #expect(throws: ExpenseError.invalidAmount) { try Expense(date: "1900-01-01", type: .food, amount: -1, noteText: nil) }
}
@Test("⚙️ 當金額為 1000000 時，expense 會丟出 amountTooLarge，expense 建立失敗")
func testForAmountOverUpperBoundary() throws {
    #expect(throws: ExpenseError.amountTooLarge) { try Expense(date: "1900-01-01", type: .food, amount: 1000000, noteText: nil) }
}


// Test trimmed computed property in String type, cases: pure whitespace, with newline
@Test("⚙️ 測試 String 中的 trimmed：當字串為 \" \" 時，會回傳結果為\"\" ")
func testStringWithWhiteSpace() {
    let testString = " "
    let trimmedResult = testString.trimmed
    
    #expect(trimmedResult == "")
}

@Test("⚙️ 測試 String 中的 trimmed：當字串為\"乾麵\\n\"時，會回傳結果為\"乾麵\" ")
func testStringWithNewline() {
    let testString = "乾麵\n"
    let trimmedResult = testString.trimmed
    
    #expect(trimmedResult == "乾麵")
}
