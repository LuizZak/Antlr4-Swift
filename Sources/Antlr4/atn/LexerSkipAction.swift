///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

///
/// Implements the `skip` lexer action by calling `Lexer.skip`.
///
/// The `skip` command does not have any parameters, so this action is
/// implemented as a singleton instance exposed by `INSTANCE`.
///
/// -  Sam Harwell
/// -  4.2
///
public final class LexerSkipAction: LexerAction, CustomStringConvertible, @unchecked Sendable {
    ///
    /// Provides a singleton instance of this parameterless lexer action.
    ///
    public static let INSTANCE: LexerSkipAction = LexerSkipAction()

    ///
    /// Constructs the singleton instance of the lexer `skip` command.
    ///
    private override init() {
    }

    ///
    ///
    /// - returns: This method returns `LexerActionType.SKIP`.
    ///
    override public func getActionType() -> LexerActionType {
        LexerActionType.skip
    }

    ///
    ///
    /// - returns: This method returns `false`.
    ///
    override public func isPositionDependent() -> Bool {
        false
    }

    ///
    ///
    ///
    /// This action is implemented by calling `Lexer.skip`.
    ///
    override public func execute(_ lexer: Lexer) {
        lexer.skip()
    }

    public override func hash(into hasher: inout Hasher) {
        hasher.combine(ObjectIdentifier(self))
    }

    public var description: String {
        "skip"
    }

    public static func == (lhs: LexerSkipAction, rhs: LexerSkipAction) -> Bool {
        lhs === rhs
    }
}
