class Solution {
    func isValid(_ s: String) -> Bool {
        let characters = Array(s)

        guard characters.count % 2 == 0 else {
            return false
        }

        var stack = [Character]()
        stack.reserveCapacity(characters.count)

        for character in characters {
            switch character {
                case "[", "(", "{":
                    stack.append(character)
                case "]":
                    guard stack.popLast() == "[" else { return false }
                case ")":
                    guard stack.popLast() == "(" else { return false }
                case "}":
                    guard stack.popLast() == "{" else { return false }
                default: 
                    return false
            }
        }

        return stack.isEmpty
    }
}
