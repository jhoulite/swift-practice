import Foundation

func sendMsg(_ fieldText: String?){
    let trimmedText = fieldText?.trimmingCharacters(in: .whitespacesAndNewlines)
    guard let trimmedText, !trimmedText.isEmpty else {
        print("沒有內容，不送出")
        return
    }
    print("送出：\(trimmedText)")
}

sendMsg("")
sendMsg(" ")
sendMsg(nil)
sendMsg(" 嗨喲 ")
