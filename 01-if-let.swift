import Foundation

let nickname: String? = "  Mochiya  "

if let trimmedName = nickname, trimmedName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false {
    print("嗨，\(trimmedName.trimmingCharacters(in: .whitespacesAndNewlines))")
} else {
    print("嗨，訪客")
}
