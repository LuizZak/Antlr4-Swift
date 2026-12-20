///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

///
/// Implements the `channel` lexer action by calling
/// `Lexer.setChannel` with the assigned channel.
///
/// -  Sam Harwell
/// -  4.2
///
public final class LexerChannelAction: LexerAction, CustomStringConvertible, @unchecked Sendable {
    fileprivate let channel: Int

    ///
    /// Constructs a new `channel` action with the specified channel value.
    /// - parameter channel: The channel value to pass to `Lexer.setChannel`.
    ///
    public init(_ channel: Int) {
        self.channel = channel
    }

    ///
    /// Gets the channel to use for the `Token` created by the lexer.
    ///
    /// - returns: The channel to use for the `Token` created by the lexer.
    ///
    public func getChannel() -> Int {
        channel
    }

    ///
    ///
    /// - returns: This method returns `LexerActionType.CHANNEL`.
    ///
    public override func getActionType() -> LexerActionType {
        LexerActionType.channel
    }

    ///
    ///
    /// - returns: This method returns `false`.
    ///
    public override func isPositionDependent() -> Bool {
        false
    }

    ///
    ///
    ///
    /// This action is implemented by calling `Lexer.setChannel` with the
    /// value provided by `getChannel`.
    ///
    public override func execute(_ lexer: Lexer) {
        lexer.setChannel(channel)
    }

    public override func hash(into hasher: inout Hasher) {
        hasher.combine(getActionType())
        hasher.combine(channel)
    }

    public var description: String {
        "channel\(channel)"
    }

    public static func ==(lhs: LexerChannelAction, rhs: LexerChannelAction) -> Bool {
        if lhs === rhs {
            return true
        }

        return lhs.channel == rhs.channel
    }
}
