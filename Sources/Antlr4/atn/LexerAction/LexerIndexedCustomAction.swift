///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

///
/// This implementation of `atn.LexerAction` is used for tracking input offsets
/// for position-dependent actions within a `atn.LexerActionExecutor`.
///
/// This action is not serialized as part of the ATN, and is only required for
/// position-dependent lexer actions which appear at a location other than the
/// end of a rule. For more information about DFA optimizations employed for
/// lexer actions, see `LexerActionExecutor.append` and
/// `LexerActionExecutor.fixOffsetBeforeMatch`.
///
/// -  Sam Harwell
/// -  4.2
///
public final class LexerIndexedCustomAction: LexerAction, @unchecked Sendable {
    fileprivate let offset: Int
    fileprivate let action: LexerAction

    ///
    /// Constructs a new indexed custom action by associating a character offset
    /// with a `atn.LexerAction`.
    ///
    /// Note: This class is only required for lexer actions for which
    /// `LexerAction.isPositionDependent` returns `true`.
    ///
    /// - parameter offset: The offset into the input `CharStream`, relative to
    /// the token start index, at which the specified lexer action should be
    /// executed.
    /// - parameter action: The lexer action to execute at a particular offset in the
    /// input `CharStream`.
    ///
    public init(_ offset: Int, _ action: LexerAction) {
        self.offset = offset
        self.action = action
    }

    ///
    /// Gets the location in the input `CharStream` at which the lexer
    /// action should be executed. The value is interpreted as an offset relative
    /// to the token start index.
    ///
    /// - returns: The location in the input `CharStream` at which the lexer
    /// action should be executed.
    ///
    public func getOffset() -> Int {
        offset
    }

    ///
    /// Gets the lexer action to execute.
    ///
    /// - returns: A `atn.LexerAction` object which executes the lexer action.
    ///
    public func getAction() -> LexerAction {
        action
    }

    ///
    ///
    ///
    /// - returns: This method returns the result of calling `getActionType`
    /// on the `atn.LexerAction` returned by `getAction`.
    ///
    public override func getActionType() -> LexerActionType {
        action.getActionType()
    }

    ///
    ///
    /// - returns: This method returns `true`.
    ///
    public override func isPositionDependent() -> Bool {
        true
    }

    ///
    ///
    ///
    /// This method calls `execute` on the result of `getAction`
    /// using the provided `lexer`.
    ///
    public override func execute(_ lexer: Lexer) throws {
        // assume the input stream position was properly set by the calling code
        try action.execute(lexer)
    }

    public override func hash(into hasher: inout Hasher) {
        hasher.combine(offset)
        hasher.combine(action)
    }

    public static func == (lhs: LexerIndexedCustomAction, rhs: LexerIndexedCustomAction) -> Bool {
        if lhs === rhs {
            return true
        }

        return lhs.offset == rhs.offset
            && lhs.action == rhs.action
    }
}
