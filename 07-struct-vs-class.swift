struct Message {
    let sender: String
    var text: String
    let sentTime: String
    var isRead: Bool
}

let msgA = Message(sender: "u1", text: "早安", sentTime: "09:00", isRead: false)
var msgB = msgA
msgB.text = "晚安"

print(msgA.text)
print(msgB.text)
