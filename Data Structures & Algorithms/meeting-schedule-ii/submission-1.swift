/**
 * Definition of Interval:
 * class Interval {
 *     var start: Int
 *     var end: Int
 *     init(_ start: Int, _ end: Int) {
 *         self.start = start
 *         self.end = end
 *     }
 * }
 */

class Solution {
    func minMeetingRooms(_ intervals: [Interval]) -> Int {
        guard !intervals.isEmpty else {
            return 0
        }
        guard intervals.count > 1 else {
            return 1
        }

        var rooms = 1
        var startTimes = [Int]()
        var endTimes = [Int]()

        for interval in intervals {
            startTimes.append(interval.start)
            endTimes.append(interval.end)
        }

        startTimes.sort()
        endTimes.sort()

        var currentMeetingsCount = 0
        var lhsIndex = 0
        var rhsIndex = 0

        while lhsIndex < startTimes.count {
            if startTimes[lhsIndex] < endTimes[rhsIndex] {
                lhsIndex += 1
                currentMeetingsCount += 1

                rooms = max(rooms, currentMeetingsCount)
            } else {
                rhsIndex += 1
                currentMeetingsCount -= 1
            }
        }

        return rooms
    }
}
