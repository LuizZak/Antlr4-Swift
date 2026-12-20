/// Copyright (c) 2021 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.

import Testing
import Antlr4

@Suite(.serialized)
struct InterpreterDataTests {
    @Test
    func lexerA() throws {
        let input = ANTLRInputStream("abc")
        let interpPath = try assertUnwrap(Resources.bundle.url(forResource: "LexerA", withExtension: "interp")).path
        let data = try InterpreterDataReader(interpPath)
        let lexer = try data.createLexer(input:input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let result = try stream.getText()
        let expecting = "abc"
        assertEquals(expecting, result)
    }

    @Test
    func lexerB() throws {
        let input = ANTLRInputStream("x = 3 * 0 + 2 * 0;")
        let interpPath = try assertUnwrap(Resources.bundle.url(forResource: "LexerB", withExtension: "interp")).path
        let data = try InterpreterDataReader(interpPath)
        let lexer = try data.createLexer(input:input)
        let stream = CommonTokenStream(lexer)
        try stream.fill()
        let result = try stream.getText()
        let expecting = "x = 3 * 0 + 2 * 0;"
        assertEquals(expecting, result)
    }

    @Test
    func calculator() throws {
        let input = "2 + 8 / 2"
        let lexerInterpPath = try assertUnwrap(Resources.bundle.url(forResource: "VisitorCalcLexer", withExtension: "interp")).path
        let lexerInterpData = try InterpreterDataReader(lexerInterpPath)
        let lexer = try lexerInterpData.createLexer(input:ANTLRInputStream(input))
        let parserInterpPath = try assertUnwrap(Resources.bundle.url(forResource: "VisitorCalc", withExtension: "interp")).path
        let parserInterpData = try InterpreterDataReader(parserInterpPath)
        let parser = try parserInterpData.createParser(input:CommonTokenStream(lexer))

        let context = try parser.parse(parser.getRuleIndex("s"))
        assertEquals("(s (expr (expr 2) + (expr (expr 8) / (expr 2))) <EOF>)", context.toStringTree(parser))
    }
}
