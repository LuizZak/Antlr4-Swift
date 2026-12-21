/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.

import Foundation
import Testing
@testable import Antlr4

struct StringExtensionTests {
    @Test
    func lastIndex() {
        doLastIndexTest("", "", nil)
        doLastIndexTest("a", "", nil)
        doLastIndexTest("a", "a", 0)
        doLastIndexTest("aba", "a", 2)
        doLastIndexTest("aba", "b", 1)
        doLastIndexTest("abc", "d", nil)
        doLastIndexTest("abcdde", "de", 4)
        doLastIndexTest("abcdede", "de", 5)
        doLastIndexTest("abcded", "de", 3)
    }
}

private func doLastIndexTest(_ str: String, _ target: String, _ expectedOffset: Int?, sourceLocation: SourceLocation = #_sourceLocation) {
    let expectedIdx: String.Index?
    if let expectedOffset = expectedOffset {
        expectedIdx = str.index(str.startIndex, offsetBy: expectedOffset)
    } else {
        expectedIdx = nil
    }

    assertEquals(str.lastIndex(of: target), expectedIdx, sourceLocation: sourceLocation)
}
