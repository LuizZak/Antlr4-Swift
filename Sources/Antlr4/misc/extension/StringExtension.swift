///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

import Foundation

extension String {
    func lastIndex(of target: String) -> String.Index? {
        if isEmpty || target.isEmpty {
            return nil
        }
        if target.count > count {
            return nil
        }
        if target.count == count {
            return self == target ? startIndex : nil
        }

        let lastIndex = index(endIndex, offsetBy: -target.count)

        var index = startIndex
        var latestIndex: Index?

        while index <= lastIndex {
            if self[index...].hasPrefix(target) {
                latestIndex = index
            }

            formIndex(after: &index)
        }

        return latestIndex
    }

    subscript(integerRange: Range<Int>) -> String {
        let start = index(startIndex, offsetBy: integerRange.lowerBound)
        let end = index(startIndex, offsetBy: integerRange.upperBound)
        let range = start ..< end

        return String(self[range])
    }
}
