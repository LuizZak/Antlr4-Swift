///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

public class CommonToken: WritableToken {
    ///
    /// This is the backing field for `getType` and `setType`.
    ///
    internal var type: Int

    ///
    /// This is the backing field for `getLine` and `setLine`.
    ///
    internal var line = 0

    ///
    /// This is the backing field for `getCharPositionInLine` and
    /// `setCharPositionInLine`.
    ///
    internal var charPositionInLine = -1
    // set to invalid position

    ///
    /// This is the backing field for `getChannel` and
    /// `setChannel`.
    ///
    internal var channel = DEFAULT_CHANNEL

    ///
    /// This is the backing field for `getTokenSource` and
    /// `getInputStream`.
    ///
    ///
    /// These properties share a field to reduce the memory footprint of
    /// `CommonToken`. Tokens created by a `CommonTokenFactory` from
    /// the same source and input stream share a reference to the same
    /// `misc.Pair` containing these values.
    ///

    internal let source: TokenSourceAndStream

    ///
    /// This is the backing field for `getText` when the token text is
    /// explicitly set in the constructor or via `setText`.
    ///
    /// - seealso: #getText()
    ///
    internal var text: String?

    ///
    /// This is the backing field for `getTokenIndex` and
    /// `setTokenIndex`.
    ///
    internal var index = -1

    ///
    /// This is the backing field for `getStartIndex` and
    /// `setStartIndex`.
    ///
    internal var start = 0

    ///
    /// This is the backing field for `getStopIndex` and
    /// `setStopIndex`.
    ///
    internal var stop = 0

    ///
    /// Constructs a new `CommonToken` with the specified token type.
    ///
    /// - parameter type: The token type.
    ///
    private var _visited: Bool = false

    public init(_ type: Int) {
        self.type = type
        self.source = TokenSourceAndStream.EMPTY
    }

    public init(_ source: TokenSourceAndStream, _ type: Int, _ channel: Int, _ start: Int, _ stop: Int) {
        self.source = source
        self.type = type
        self.channel = channel
        self.start = start
        self.stop = stop

        if let tsource = source.tokenSource {
            self.line = tsource.getLine()
            self.charPositionInLine = tsource.getCharPositionInLine()
        }
    }

    ///
    /// Constructs a new `CommonToken` with the specified token type and
    /// text.
    ///
    /// - parameter type: The token type.
    /// - parameter text: The text of the token.
    ///
    public init(_ type: Int, _ text: String?) {
        self.type = type
        self.channel = CommonToken.DEFAULT_CHANNEL
        self.text = text
        self.source = TokenSourceAndStream.EMPTY
    }

    ///
    /// Constructs a new `CommonToken` as a copy of another `Token`.
    ///
    /// - parameter oldToken: The token to copy.
    ///
    public init(_ oldToken: Token) {
        type = oldToken.getType()
        line = oldToken.getLine()
        index = oldToken.getTokenIndex()
        charPositionInLine = oldToken.getCharPositionInLine()
        channel = oldToken.getChannel()
        start = oldToken.getStartIndex()
        stop = oldToken.getStopIndex()
        text = oldToken.getText()
        source = oldToken.getTokenSourceAndStream()
    }

    public func getType() -> Int {
        type
    }

    public func setLine(_ line: Int) {
        self.line = line
    }

    public func getText() -> String? {
        if let text = text {
            return text
        }

        if let input = getInputStream() {
            let n = input.size()
            if start < n && stop < n {
                do {
                    return try input.getText(Interval.of(start, stop))
                }
                catch {
                    return nil
                }
            } else {
                return "<EOF>"
            }
        }

        return nil
    }

    ///
    /// Explicitly set the text for this token. If {code text} is not
    /// `null`, then `getText` will return this value rather than
    /// extracting the text from the input.
    ///
    /// - parameter text: The explicit text of the token, or `null` if the text
    /// should be obtained from the input along with the start and stop indexes
    /// of the token.
    ///
    public func setText(_ text: String) {
        self.text = text
    }

    public func getLine() -> Int {
        line
    }

    public func getCharPositionInLine() -> Int {
        charPositionInLine
    }

    public func setCharPositionInLine(_ charPositionInLine: Int) {
        self.charPositionInLine = charPositionInLine
    }

    public func getChannel() -> Int {
        channel
    }

    public func setChannel(_ channel: Int) {
        self.channel = channel
    }

    public func setType(_ type: Int) {
        self.type = type
    }

    public func getStartIndex() -> Int {
        start
    }

    public func setStartIndex(_ start: Int) {
        self.start = start
    }

    public func getStopIndex() -> Int {
        stop
    }

    public func setStopIndex(_ stop: Int) {
        self.stop = stop
    }

    public func getTokenIndex() -> Int {
        index
    }

    public func setTokenIndex(_ index: Int) {
        self.index = index
    }

    public func getTokenSource() -> TokenSource? {
        source.tokenSource
    }

    public func getInputStream() -> CharStream? {
        source.stream
    }

    public func getTokenSourceAndStream() -> TokenSourceAndStream {
        source
    }

    public var description: String {
        toString(nil)
    }

    public func toString(_ r: Recognizer<ATNSimulator>?) -> String {
        let channelStr = (channel > 0 ? ",channel=\(channel)" : "")

        var txt: String
        if let tokenText = getText() {
            txt = tokenText.replacingOccurrences(of: "\n", with: "\\n")
            txt = txt.replacingOccurrences(of: "\r", with: "\\r")
            txt = txt.replacingOccurrences(of: "\t", with: "\\t")
        } else {
            txt = "<no text>"
        }
        let typeString: String
        if let r = r {
            typeString = r.getVocabulary().getDisplayName(type)
        } else {
            typeString = "\(type)"
        }
       return "[@\(getTokenIndex()),\(start):\(stop)='\(txt)',<\(typeString)>\(channelStr),\(line):\(getCharPositionInLine())]"
    }

    public var visited: Bool {
        get { _visited }
        set { _visited = newValue }
    }
}
