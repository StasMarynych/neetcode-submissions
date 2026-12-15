class Solution {
    struct MaxHeap {
        var count: Int { elements.count }
        var points: [[Int]] { elements.map(\.point) }

        private var elements = [(dist: Int, point: [Int])]()

        mutating func push(_ element: [Int]) {
            let x = element[0]
            let y = element[1]
            let dist = x * x + y * y

            elements.append((dist: dist, point: element))

            var index = elements.count - 1

            while index > 0 {
                let parent = (index - 1) / 2

                guard elements[index].dist > elements[parent].dist else { break }

                elements.swapAt(index, parent)
                index = parent
            }
        }

        @discardableResult
        mutating func pop() -> [Int]? {
            guard !elements.isEmpty else { return nil }

            elements.swapAt(0, elements.count - 1)
            let max = elements.removeLast()

            var index = 0
            while true {
                let left = 2 * index + 1
                let right = left + 1
                var largest = index

                if left < elements.count && elements[left].dist > elements[largest].dist { largest = left }
                if right < elements.count && elements[right].dist > elements[largest].dist { largest = right }
                if largest == index { break }

                elements.swapAt(index, largest)
                index = largest
            }

            return max.point
        }

    }

    var heap = MaxHeap()

    func kClosest(_ points: [[Int]], _ k: Int) -> [[Int]] {
        for point in points {
            heap.push(point)

            if heap.count > k {
                heap.pop()
            }
        }

        return heap.points
    }
}
