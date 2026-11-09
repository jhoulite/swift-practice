import Foundation

let nickname: String? = "Mochiya"

if let nickname, nickname.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false {
    print("嗨，\(nickname)")
} else {
    print("嗨，訪客")
}
