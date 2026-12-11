/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        let head = ListNode(0)
        var tail = head
        var carry = 0
        var currentL1 = l1
        var currentL2 = l2

        while currentL1 != nil || currentL2 != nil || carry != 0 {
            let valueL1 = currentL1?.val ?? 0
            let valueL2 = currentL2?.val ?? 0

            let sum = valueL1 + valueL2 + carry
            let digit = sum % 10
            carry = sum / 10

            tail.next = ListNode(digit)
            tail = tail.next!

            currentL1 = currentL1?.next
            currentL2 = currentL2?.next
        }

        return head.next
    }
}
