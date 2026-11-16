let nickNames: [String: String] = [
    "u1": "Mochi",
    "u2": "小花"
]

func findNickname(_ userID: String) -> String {
    return nickNames[userID] ?? "默默無名的喵子"
}

var outputNickname = findNickname("u1")
print(outputNickname)
outputNickname = findNickname("u9")
print(outputNickname)
