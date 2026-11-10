let newMessages01 = ["早安安", "吃飯", "喝飲料嗎"]
let newMessages02: [String] = []

func lastMessage(messages:[String]) -> String {
    guard let lastMsg = messages.last else {
        return "還沒有訊息"
    }
    
    return "最新訊息是：\(lastMsg)"
}

//func lastMessage(messages:[String]) -> String {
//    if let lastMsg = messages.last {
//        return lastMsg
//    } else {
//        return "還沒有消息"
//    }
//}

var result = lastMessage(messages: newMessages01)
print(result)
result = lastMessage(messages: newMessages02)
print(result)
