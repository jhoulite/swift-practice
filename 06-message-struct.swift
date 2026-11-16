struct Message {
    let sender: String
    var text: String
    let sentTime: String
    var isRead: Bool
}

var oneMsg = Message(sender: "小芬", text: "到此一遊", sentTime: "16:00", isRead: false)
print(oneMsg.text)
oneMsg.text = "到此一遊，再見"
print(oneMsg.text)

