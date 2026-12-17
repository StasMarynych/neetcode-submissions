class Solution {
    func generateParenthesis(_ n: Int) -> [String] {
        var result = [String]()

        func build(_ current: String, _ opened: Int, _ closed: Int) {
            if current.count == n * 2 {
                result.append(current)
                return
            }

            if opened < n {
                build(current + "(", opened + 1, closed)
            }

            if closed < opened {
                build(current + ")", opened, closed + 1)
            }
        }

        build("", 0, 0)
        return result
    }
}
