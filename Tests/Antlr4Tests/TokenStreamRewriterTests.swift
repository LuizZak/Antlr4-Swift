/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.

import Testing
import Antlr4

@Suite(.serialized)
struct TokenStreamRewriterTests {
    @Test
    func insertBeforeIndex0() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(0, "0")
        let result = try tokens.getText()
        let expecting = "0abc"
        assertEquals(expecting, result)
    }

    @Test
    func insertAfterLastIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertAfter(2, "x")
        let result = try tokens.getText()
        let expecting = "abcx"
        assertEquals(expecting, result)
    }

    @Test
    func test2InsertBeforeAfterMiddleIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(1, "x")
        tokens.insertAfter(1, "x")
        let result = try tokens.getText()
        let expecting = "axbxc"
        assertEquals(expecting, result)
    }

    @Test
    func replaceIndex0() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(0, "x")
        let result = try tokens.getText()
        let expecting = "xbc"
        assertEquals(expecting, result)
    }

    @Test
    func replaceLastIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, "x")
        let result = try tokens.getText()
        let expecting = "abx"
        assertEquals(expecting, result)
    }

    @Test
    func replaceMiddleIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(1, "x")
        let result = try tokens.getText()
        let expecting = "axc"
        assertEquals(expecting, result)
    }

    @Test
    func toStringStartStop() throws {
        // Tokens: 0123456789
        // Input:  x = 3 * 0
        let input = ANTLRInputStream("x = 3 * 0;")
        let lexer = LexerB(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)

        // replace 3 * 0 with 0
        try tokens.replace(4, 8, "0")
        try stream.fill()

        var result = try tokens.getTokenStream().getText()
        var expecting = "x = 3 * 0;"
        assertEquals(expecting, result)

        result = try tokens.getText()
        expecting = "x = 0;"
        assertEquals(expecting, result)

        result = try tokens.getText(Interval.of(0, 9))
        expecting = "x = 0;"
        assertEquals(expecting, result)

        result = try tokens.getText(Interval.of(4, 8))
        expecting = "0"
        assertEquals(expecting, result)
    }

    @Test
    func toStringStartStop2() throws {
        // Tokens: 012345678901234567
        // Input:  x = 3 * 0 + 2 * 0;
        let input = ANTLRInputStream("x = 3 * 0 + 2 * 0;")
        let lexer = LexerB(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)

        var result = try tokens.getTokenStream().getText()
        var expecting = "x = 3 * 0 + 2 * 0;"
        assertEquals(expecting, result)

        // replace 3 * 0 with 0
        try tokens.replace(4, 8, "0")
        try stream.fill()

        result = try tokens.getText()
        expecting = "x = 0 + 2 * 0;"
        assertEquals(expecting, result)

        result = try tokens.getText(Interval.of(0, 17))
        expecting = "x = 0 + 2 * 0;"
        assertEquals(expecting, result)

        result = try tokens.getText(Interval.of(4, 8))
        expecting = "0"
        assertEquals(expecting, result)

        result = try tokens.getText(Interval.of(0, 8))
        expecting = "x = 0"
        assertEquals(expecting, result)

        result = try tokens.getText(Interval.of(12, 16))
        expecting = "2 * 0"
        assertEquals(expecting, result)

        tokens.insertAfter(17, "// comment")
        result = try tokens.getText(Interval.of(12, 18))
        expecting = "2 * 0;// comment"
        assertEquals(expecting, result)

        result = try tokens.getText(Interval.of(0, 8))
        try stream.fill()
        // try again after insert at end
        expecting = "x = 0"
        assertEquals(expecting, result)
    }

    @Test
    func test2ReplaceMiddleIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(1, "x")
        try tokens.replace(1, "y")
        let result = try tokens.getText()
        let expecting = "ayc"
        assertEquals(expecting, result)
    }

    @Test
    func test2ReplaceMiddleIndex1InsertBefore() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(0, "_")
        try tokens.replace(1, "x")
        try tokens.replace(1, "y")
        let result = try tokens.getText()
        let expecting = "_ayc"
        assertEquals(expecting, result)
    }

    @Test
    func replaceThenDeleteMiddleIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(1, "x")
        try tokens.delete(1)
        let result = try tokens.getText()
        let expecting = "ac"
        assertEquals(expecting, result)
    }

    @Test
    func insertInPriorReplace() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(0, 2, "x")
        tokens.insertBefore(1, "0")

        do {
            _ = try tokens.getText()
            fail("Expected exception not thrown.")
        } catch ANTLRError.illegalArgument(let msg) {
            let expecting = "insert op <InsertBeforeOp@[@1,1:1='b',<2>,1:1]:\"0\"> within boundaries of previous <ReplaceOp@[@0,0:0='a',<1>,1:0]..[@2,2:2='c',<3>,1:2]:\"x\">"

            assertEquals(expecting, msg)
        }
    }

    @Test
    func insertThenReplaceSameIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(0, "0")
        try tokens.replace(0, "x")
        let result = try tokens.getText()
        let expecting = "0xbc"
        assertEquals(expecting, result)
    }

    @Test
    func test2InsertMiddleIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(1, "x")
        tokens.insertBefore(1, "y")
        let result = try tokens.getText()
        let expecting = "ayxbc"
        assertEquals(expecting, result)
    }

    @Test
    func test2InsertThenReplaceIndex0() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(0, "x")
        tokens.insertBefore(0, "y")
        try tokens.replace(0, "z")
        let result = try tokens.getText()
        let expecting = "yxzbc"
        assertEquals(expecting, result)
    }

    @Test
    func replaceThenInsertBeforeLastIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, "x")
        tokens.insertBefore(2, "y")
        let result = try tokens.getText()
        let expecting = "abyx"
        assertEquals(expecting, result)
    }

    @Test
    func insertThenReplaceLastIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(2, "y")
        try tokens.replace(2, "x")
        let result = try tokens.getText()
        let expecting = "abyx"
        assertEquals(expecting, result)
    }

    @Test
    func replaceThenInsertAfterLastIndex() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, "x")
        tokens.insertAfter(2, "y")
        let result = try tokens.getText()
        let expecting = "abxy"
        assertEquals(expecting, result)
    }

    @Test
    func replaceThenInsertAtLeftEdge() throws {
        let input = ANTLRInputStream("abcccba")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, 4, "x")
        tokens.insertBefore(2, "y")
        let result = try tokens.getText()
        let expecting = "abyxba"
        assertEquals(expecting, result)
    }

    @Test
    func replaceRangeThenInsertAtRightEdge() throws {
        let input = ANTLRInputStream("abcccba")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, 4, "x")
        tokens.insertBefore(4, "y")

        do {
            _ = try tokens.getText()
            fail("Expected exception not thrown.")
        } catch ANTLRError.illegalArgument(let msg) {
            let expecting = "insert op <InsertBeforeOp@[@4,4:4='c',<3>,1:4]:\"y\"> within boundaries of previous <ReplaceOp@[@2,2:2='c',<3>,1:2]..[@4,4:4='c',<3>,1:4]:\"x\">"

            assertEquals(expecting, msg)
        }
    }

    @Test
    func replaceRangeThenInsertAfterRightEdge() throws {
        let input = ANTLRInputStream("abcccba")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, 4, "x")
        tokens.insertAfter(4, "y")
        let result = try tokens.getText()
        let expecting = "abxyba"
        assertEquals(expecting, result)
    }

    @Test
    func replaceAll() throws {
        let input = ANTLRInputStream("abcccba")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(0, 6, "x")
        let result = try tokens.getText()
        let expecting = "x"
        assertEquals(expecting, result)
    }

    @Test
    func replaceSubsetThenFetch() throws {
        let input = ANTLRInputStream("abcccba")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, 4, "xyz")
        let result = try tokens.getText(Interval.of(0, 6))
        let expecting = "abxyzba"
        assertEquals(expecting, result)
    }

    @Test
    func replaceThenReplaceSuperset() throws {
        let input = ANTLRInputStream("abcccba")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, 4, "xyz")
        try tokens.replace(3, 5, "foo")

        do {
            _ = try tokens.getText()
            fail("Expected exception not thrown.")
        } catch ANTLRError.illegalArgument(let msg) {
            let expecting = "replace op boundaries of <ReplaceOp@[@3,3:3='c',<3>,1:3]..[@5,5:5='b',<2>,1:5]:\"foo\"> overlap with previous <ReplaceOp@[@2,2:2='c',<3>,1:2]..[@4,4:4='c',<3>,1:4]:\"xyz\">"
            assertEquals(expecting, msg)
        }
    }

    @Test
    func replaceThenReplaceLowerIndexedSuperset() throws {
        let input = ANTLRInputStream("abcccba")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, 4, "xyz")
        try tokens.replace(1, 3, "foo")

        do {
            _ = try tokens.getText()
            fail("Expected exception not thrown.")
        } catch ANTLRError.illegalArgument(let msg) {
            let expecting = "replace op boundaries of <ReplaceOp@[@1,1:1='b',<2>,1:1]..[@3,3:3='c',<3>,1:3]:\"foo\"> overlap with previous <ReplaceOp@[@2,2:2='c',<3>,1:2]..[@4,4:4='c',<3>,1:4]:\"xyz\">"
            assertEquals(expecting, msg)
        }
    }

    @Test
    func replaceSingleMiddleThenOverlappingSuperset() throws {
        let input = ANTLRInputStream("abcba")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, 2, "xyz")
        try tokens.replace(0, 3, "foo")
        let result = try tokens.getText()
        let expecting = "fooa"
        assertEquals(expecting, result)
    }

    @Test
    func combineInserts() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(0, "x")
        tokens.insertBefore(0, "y")
        let result = try tokens.getText()
        let expecting = "yxabc"
        assertEquals(expecting, result)
    }

    @Test
    func combine3Inserts() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(1, "x")
        tokens.insertBefore(0, "y")
        tokens.insertBefore(1, "z")
        let result = try tokens.getText()
        let expecting = "yazxbc"
        assertEquals(expecting, result)
    }

    @Test
    func combineInsertOnLeftWithReplace() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        // combine with left edge of rewrite
        try tokens.replace(0, 2, "foo")
        tokens.insertBefore(0, "z")
        try stream.fill()
        let result = try tokens.getText()
        let expecting = "zfoo"
        assertEquals(expecting, result)
    }

    @Test
    func combineInsertOnLeftWithDelete() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        // combine with left edge of rewrite
        try tokens.delete(0, 2)
        tokens.insertBefore(0, "z")
        try stream.fill()
        let result = try tokens.getText()
        let expecting = "z"
        // make sure combo is not znull
        try stream.fill()
        assertEquals(expecting, result)
    }

    @Test
    func disjointInserts() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(1, "x")
        tokens.insertBefore(2, "y")
        tokens.insertBefore(0, "z")
        try stream.fill()
        let result = try tokens.getText()
        let expecting = "zaxbyc"
        assertEquals(expecting, result)
    }

    @Test
    func overlappingReplace() throws {
        let input = ANTLRInputStream("abcc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(1, 2, "foo")
        try tokens.replace(0, 3, "bar")
        try stream.fill()
        // wipes prior nested replace
        let result = try tokens.getText()
        let expecting = "bar"
        assertEquals(expecting, result)
    }

    @Test
    func overlappingReplace2() throws {
        let input = ANTLRInputStream("abcc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(0, 3, "bar")
        try tokens.replace(1, 2, "foo")
        try stream.fill()
        // cannot split earlier replace

        do {
            _ = try tokens.getText()
            fail("Expected exception not thrown.")
        } catch ANTLRError.illegalArgument(let msg) {
            let expecting = "replace op boundaries of <ReplaceOp@[@1,1:1='b',<2>,1:1]..[@2,2:2='c',<3>,1:2]:\"foo\"> overlap with previous <ReplaceOp@[@0,0:0='a',<1>,1:0]..[@3,3:3='c',<3>,1:3]:\"bar\">"
            assertEquals(expecting, msg)
        }
    }

    @Test
    func overlappingReplace3() throws {
        let input = ANTLRInputStream("abcc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(1, 2, "foo")
        try tokens.replace(0, 2, "bar")
        try stream.fill()
        // wipes prior nested replace
        let result = try tokens.getText()
        let expecting = "barc"
        assertEquals(expecting, result)
    }

    @Test
    func overlappingReplace4() throws {
        let input = ANTLRInputStream("abcc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(1, 2, "foo")
        try tokens.replace(1, 3, "bar")
        try stream.fill()
        // wipes prior nested replace
        let result = try tokens.getText()
        let expecting = "abar"
        assertEquals(expecting, result)
    }

    @Test
    func dropIdenticalReplace() throws {
        let input = ANTLRInputStream("abcc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(1, 2, "foo")
        try tokens.replace(1, 2, "foo")
        try stream.fill()
        // drop previous, identical
        let result = try tokens.getText()
        let expecting = "afooc"
        assertEquals(expecting, result)
    }

    @Test
    func dropPrevCoveredInsert() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(1, "foo")
        try tokens.replace(1, 2, "foo")
        try stream.fill()
        // kill prev insert
        let result = try tokens.getText()
        let expecting = "afoofoo"
        assertEquals(expecting, result)
    }

    @Test
    func leaveAloneDisjointInsert() throws {
        let input = ANTLRInputStream("abcc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(1, "x")
        try tokens.replace(2, 3, "foo")
        let result = try tokens.getText()
        let expecting = "axbfoo"
        assertEquals(expecting, result)
    }

    @Test
    func leaveAloneDisjointInsert2() throws {
        let input = ANTLRInputStream("abcc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        try tokens.replace(2, 3, "foo")
        tokens.insertBefore(1, "x")
        let result = try tokens.getText()
        let expecting = "axbfoo"
        assertEquals(expecting, result)
    }

    @Test
    func insertBeforeTokenThenDeleteThatToken() throws {
        let input = ANTLRInputStream("abc")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(2, "y")
        try tokens.delete(2)
        let result = try tokens.getText()
        let expecting = "aby"
        assertEquals(expecting, result)
    }

    @Test
    func distinguishBetweenInsertAfterAndInsertBeforeToPreserverOrder() throws {
        let input = ANTLRInputStream("aa")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(0, "<b>")
        tokens.insertAfter(0, "</b>")
        tokens.insertBefore(1, "<b>")
        tokens.insertAfter(1, "</b>")
        let result = try tokens.getText()
        let expecting = "<b>a</b><b>a</b>" // fails with <b>a<b></b>a</b>"
        assertEquals(expecting, result)
    }

    @Test
    func distinguishBetweenInsertAfterAndInsertBeforeToPreserverOrder2() throws {
        let input = ANTLRInputStream("aa")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(0, "<p>")
        tokens.insertBefore(0, "<b>")
        tokens.insertAfter(0, "</p>")
        tokens.insertAfter(0, "</b>")
        tokens.insertBefore(1, "<b>")
        tokens.insertAfter(1, "</b>")
        let result = try tokens.getText()
        let expecting = "<b><p>a</p></b><b>a</b>"
        assertEquals(expecting, result)
    }

    @Test
    func preservesOrderOfContiguousInserts() throws {
        let input = ANTLRInputStream("ab")
        let lexer = LexerA(input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let tokens = TokenStreamRewriter(stream)
        tokens.insertBefore(0, "<p>")
        tokens.insertBefore(0, "<b>")
        tokens.insertBefore(0, "<div>")
        tokens.insertAfter(0, "</p>")
        tokens.insertAfter(0, "</b>")
        tokens.insertAfter(0, "</div>")
        tokens.insertBefore(1, "!")
        let result = try tokens.getText()
        let expecting = "<div><b><p>a</p></b></div>!b"
        assertEquals(expecting, result)
    }
}
