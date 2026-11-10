import Foundation

let nameStatusTestArray: [String?] = [nil, "", "  ", "Mochiyaya", "  Mochiyaya  "]

func showNameMsg(name nameStr: String?){
    let trimmedName = nameStr?.trimmingCharacters(in: .whitespacesAndNewlines)
    guard let trimmedName, trimmedName.isEmpty == false else {
        print("嗨，訪客")
        return
    }
    print("嗨，\(trimmedName)")
}

for str in nameStatusTestArray {
    showNameMsg(name: str)
}
