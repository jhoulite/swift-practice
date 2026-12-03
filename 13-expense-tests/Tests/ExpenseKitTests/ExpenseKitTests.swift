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
