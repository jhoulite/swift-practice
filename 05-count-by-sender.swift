let senders = ["Mochi", "小花", "Mochi", "阿吉", "Mochi", "小花"]
var messageCountBySender: [String: Int] = [:]

for msgKey in senders {
    messageCountBySender[msgKey, default: 0] += 1
}

print(messageCountBySender)
