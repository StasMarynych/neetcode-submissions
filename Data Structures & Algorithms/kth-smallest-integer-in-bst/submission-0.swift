/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func kthSmallest(_ root: TreeNode?, _ k: Int) -> Int {
        var count = 0
        var result = 0

        func visit(_ node: TreeNode?) {
            guard let node, count < k else {
                return
            }

            visit(node.left)

            count += 1
            if count == k {
                result = node.val
                return
            }

            visit(node.right)
        }

        visit(root)

        return result
    }
}
