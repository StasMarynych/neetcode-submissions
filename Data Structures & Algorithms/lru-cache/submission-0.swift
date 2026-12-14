class LRUCache {
    final class ListNode {
        let key: Int
        var value: Int
        var next: ListNode?
        weak var previous: ListNode?

        init(key: Int, value: Int, next: ListNode? = nil, previous: ListNode? = nil) {
            self.key = key
            self.value = value
            self.next = next
            self.previous = previous
        }
    }

    let capacity: Int
    let head = ListNode(key: -1, value: -1)
    let tail = ListNode(key: -1, value: -1)
    var cache = [Int: ListNode]()

    init(_ capacity: Int) {
        self.capacity = capacity
        head.next = tail
        tail.previous = head
    }

    func get(_ key: Int) -> Int {
        guard let node = cache[key] else {
            return -1
        }

        remove(node)
        insertAtFront(node)

        return node.value
    }

    func put(_ key: Int, _ value: Int) {
        if let node = cache[key] {
            node.value = value

            remove(node)
            insertAtFront(node)

            return
        }

        let node = ListNode(key: key, value: value)
        insertAtFront(node)
        cache[key] = node

        if cache.count > capacity {
            let lru = tail.previous!

            remove(lru)
            cache[lru.key] = nil
        }
    }

    private func insertAtFront(_ node: ListNode) {
        let first = head.next!

        node.previous = head
        node.next = first
        head.next = node
        first.previous = node
    }

    private func remove(_ node: ListNode) {
        let before = node.previous!
        let after = node.next!

        before.next = after
        after.previous = before
    }
}