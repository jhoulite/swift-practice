import Foundation

let msgArray: [String] = ["安安", "你好", "要喝飲料嗎", "今天要買牛奶", "", "  ", " 蛤 "]

func countMsg(messages: [String]) -> Int {
    var messagesCount = 0
    for oneMsg in messages {
        let trimmed = oneMsg.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { continue }
        messagesCount += 1
    }
    return messagesCount
}


let msgCount = countMsg(messages: msgArray)
print(msgCount)
