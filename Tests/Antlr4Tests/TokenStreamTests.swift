/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.

import Testing
import Antlr4

@Suite(.serialized)
struct TokenStreamTests {
    /// Test fetchEOF reset after setTokenSource
    @Test
    func bufferedTokenStreamClearFetchEOFWithNewSource() throws {
        let inputStream1 = ANTLRInputStream("A")
        let tokenStream = CommonTokenStream(VisitorBasicLexer(inputStream1))

        try tokenStream.fill();
        assertEquals(2, tokenStream.size())
        assertEquals(VisitorBasicLexer.A, try tokenStream.get(0).getType())
        assertEquals(Lexer.EOF, try tokenStream.get(1).getType())

        let inputStream2 = ANTLRInputStream("AA");
        tokenStream.setTokenSource(VisitorBasicLexer(inputStream2));
        try tokenStream.fill();
        assertEquals(3, tokenStream.size())
        assertEquals(VisitorBasicLexer.A, try tokenStream.get(0).getType())
        assertEquals(VisitorBasicLexer.A, try tokenStream.get(1).getType())
        assertEquals(Lexer.EOF, try tokenStream.get(2).getType())
    }
}
