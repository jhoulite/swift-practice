import Testing
@testable import ExpenseKit

@Test("⚙️ 備註 nil 時，hasNote 應為 false，displayText 應為 沒有備註")
func testForNoteNil() {
    let testExpense: Expense = Expense(date: "1900-01-01", type: .food, amount: 1, noteText: nil)
    let hasNote = testExpense.hasNote
    let displayText = testExpense.displayText
    
    #expect(hasNote == false)
    #expect(displayText == "沒有備註")
}

@Test("⚙️ 備註為   \"    \" 時，hasNote 應為 false，displayText 應為 沒有備註")
func testForNoteOnlySpace() {
    let testExpense: Expense = Expense(date: "1900-01-01", type: .food, amount: 1, noteText: "    ")
    let hasNote = testExpense.hasNote
    let displayText = testExpense.displayText
    #expect(hasNote == false)
    #expect(displayText == "沒有備註")
}


@Test("⚙️ 備註為乾麵時，hasNote 應為 true，displayText 應為乾麵")
func testForNoteHasValue() {
    let testExpense: Expense = Expense(date: "1900-01-01", type: .food, amount: 1, noteText: "乾麵")
    let hasNote = testExpense.hasNote
    let displayText = testExpense.displayText
    #expect(hasNote == true)
    #expect(displayText == "乾麵")
}

@Test("⚙️ 備註為 \" 乾麵 \"時，hasNote 應為 true，displayText 應為乾麵")

func testForNoteLeadingTrailingWhitespace() {
    let testExpense: Expense = Expense(date: "1900-01-01", type: .food, amount: 1, noteText: " 乾麵 ")
    let hasNote = testExpense.hasNote
    let displayText = testExpense.displayText
    #expect(hasNote == true)
    #expect(displayText == "乾麵")
}
