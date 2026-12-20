///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

///
/// This default implementation of `TokenFactory` creates
/// `CommonToken` objects.
///
public class CommonTokenFactory: TokenFactory {
    ///
    /// The default `CommonTokenFactory` instance.
    ///
    ///
    /// This token factory does not explicitly copy token text when constructing
    /// tokens.
    ///
    public static var DEFAULT: TokenFactory {
        CommonTokenFactory()
    }

    ///
    /// Indicates whether `CommonToken.setText` should be called after
    /// constructing tokens to explicitly set the text. This is useful for cases
    /// where the input stream might not be able to provide arbitrary substrings
    /// of text from the input after the lexer creates a token (e.g. the
    /// implementation of `CharStream.getText` in
    /// `UnbufferedCharStream` throws an
    /// _UnsupportedOperationException_). Explicitly setting the token text
    /// allows `Token.getText` to be called at any time regardless of the
    /// input stream implementation.
    ///
    ///
    /// The default value is `false` to avoid the performance and memory
    /// overhead of copying text for every token unless explicitly requested.
    ///
    internal let copyText: Bool

    ///
    /// Constructs a `CommonTokenFactory` with the specified value for
    /// `copyText`.
    ///
    ///
    /// When `copyText` is `false`, the `DEFAULT` instance
    /// should be used instead of constructing a new instance.
    ///
    /// - parameter copyText: The value for `copyText`.
    ///
    public init(_ copyText: Bool) {
        self.copyText = copyText
    }

    ///
    /// Constructs a `CommonTokenFactory` with `copyText` set to
    /// `false`.
    ///
    ///
    /// The `DEFAULT` instance should be used instead of calling this
    /// directly.
    ///
    public convenience init() {
        self.init(false)
    }

    public func create(
        _ source: TokenSourceAndStream,
        _ type: Int,
        _ text: String?,
        _ channel: Int,
        _ start: Int,
        _ stop: Int,
        _ line: Int,
        _ charPositionInLine: Int
    ) -> Token {
        let t = CommonToken(source, type, channel, start, stop)
        t.setLine(line)
        t.setCharPositionInLine(charPositionInLine)
        if let text = text {
            t.setText(text)
        } else if let cStream = source.stream, copyText {
            t.setText(try! cStream.getText(Interval.of(start, stop)))
        }

        return t
    }

    public func create(_ type: Int, _ text: String) -> Token {
        CommonToken(type, text)
    }
}
