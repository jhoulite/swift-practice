struct Message {
    let sender: String
    var text: String
    let sentTime: String
    var isRead: Bool
}

class MessageClass {
    let sender: String
    var text: String
    
    init(texts: String) {
        self.text = texts
        self.sender = "unknown"
    }
    
    init(senderName: String, text: String) {
        self.sender = senderName
        self.text = text
    }
}

let msgA = Message(sender: "u1", text: "早安", sentTime: "09:00", isRead: false)
var msgB = msgA
msgB.text = "晚安"

print(msgA.text)
print(msgB.text)

let classMsgA = MessageClass(senderName: "u1", text: "早安")
var classMsgB = classMsgA
classMsgB.text = "晚安"

print(classMsgA.text)
print(classMsgB.text)

classMsgA.text = "午安"
print(classMsgA.text)

classMsgB = MessageClass(senderName: "us", text: "阿囉哈哈")
classMsgB.text = "晚安"
print(classMsgA.text)
print(classMsgB.text)
