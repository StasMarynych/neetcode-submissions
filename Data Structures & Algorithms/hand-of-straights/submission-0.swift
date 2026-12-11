class Solution {
    func isNStraightHand(_ hand: [Int], _ groupSize: Int) -> Bool {
        guard hand.count % groupSize == 0 else {
            return false
        }

        var count: [Int: Int] = [:]
        for card in hand {
            count[card, default: 0] += 1
        }

        for card in count.keys.sorted() {
            guard let n = count[card], n > 0 else {
                continue
            }

            for next in card..<(card + groupSize) {
                guard let c = count[next], c >= n else {
                    return false
                }

                count[next] = c - n
            }
        }

        return true
    }
}
