///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

///
/// Represents a single action which can be executed following the successful
/// match of a lexer rule. Lexer actions are used for both embedded action syntax
/// and ANTLR 4's new lexer command syntax.
///
/// -  Sam Harwell
/// -  4.2
///
public enum LexerAction: Hashable, CustomStringConvertible, Sendable {
    ///
    /// Implements the `channel` lexer action by calling
    /// `Lexer.setChannel` with the assigned channel.
    ///
    case channel(Int)

    ///
    /// Executes a custom lexer action by calling `Recognizer.action` with the
    /// rule and action indexes assigned to the custom action. The implementation of
    /// a custom action is added to the generated code for the lexer in an override
    /// of `Recognizer.action` when the grammar is compiled.
    ///
    /// This class may represent embedded actions created with the {...}
    /// syntax in ANTLR 4, as well as actions created for lexer commands where the
    /// command argument could not be evaluated when the grammar was compiled.
    ///
    case custom(ruleIndex: Int, actionIndex: Int)

    ///
    /// Implements the `mode` lexer action by calling `Lexer.mode` with
    /// the assigned mode.
    ///
    case mode(Int)

    ///
    /// Implements the `more` lexer action by calling `Lexer.more`.
    ///
    /// The `more` command does not have any parameters, so this action is
    /// implemented as a singleton instance exposed by `INSTANCE`.
    ///
    case more

    ///
    /// Implements the `popMode` lexer action by calling `Lexer.popMode`.
    ///
    /// The `popMode` command does not have any parameters, so this action is
    /// implemented as a singleton instance exposed by `INSTANCE`.
    ///
    case popMode

    ///
    /// Implements the `pushMode` lexer action by calling
    /// `Lexer.pushMode` with the assigned mode.
    ///
    case pushMode(Int)

    ///
    /// Implements the `skip` lexer action by calling `Lexer.skip`.
    ///
    /// The `skip` command does not have any parameters, so this action is
    /// implemented as a singleton instance exposed by `INSTANCE`.
    ///
    case skip

    ///
    /// Implements the `type` lexer action by calling `Lexer.setType`
    /// with the assigned type.
    ///
    case type(Int)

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
    indirect case indexedCustom(offset: Int, Self)

    public var description: String {
        switch self {
        case .channel(let channel):
            return "channel(\(channel))"

        case .custom(let ruleIndex, let actionIndex):
            return "custom(\(ruleIndex), \(actionIndex))"

        case .mode(let mode):
            return "mode(\(mode))"

        case .more:
            return "more"

        case .popMode:
            return "popMode"

        case .pushMode(let mode):
            return "pushMode(\(mode))"

        case .skip:
            return "skip"

        case .type(let type):
            return "type(\(type))"

        case .indexedCustom(let index, let action):
            return "indexedCustom(\(index), \(action))"
        }
    }

    ///
    /// Gets the serialization type of the lexer action.
    ///
    /// - returns: The serialization type of the lexer action.
    ///
    public func getActionType() -> LexerActionType {
        switch self {
        case .channel:
            return .channel

        case .custom:
            return .custom

        case .mode:
            return .mode

        case .more:
            return .more

        case .popMode:
            return .popMode

        case .pushMode:
            return .pushMode

        case .skip:
            return .skip

        case .type:
            return .type

        case .indexedCustom(_, let inner):
            return inner.getActionType()
        }
    }

    ///
    /// Gets whether the lexer action is position-dependent. Position-dependent
    /// actions may have different semantics depending on the `CharStream`
    /// index at the time the action is executed.
    ///
    /// Many lexer commands, including `type`, `skip`, and
    /// `more`, do not check the input index during their execution.
    /// Actions like this are position-independent, and may be stored more
    /// efficiently as part of the `LexerATNConfig.lexerActionExecutor`.
    ///
    /// - returns: `true` if the lexer action semantics can be affected by the
    /// position of the input `CharStream` at the time it is executed;
    /// otherwise, `false`.
    ///
    public func isPositionDependent() -> Bool {
        switch self {
        case .channel:
            return false

        case .custom:
            return true

        case .mode:
            return false

        case .more:
            return false

        case .popMode:
            return false

        case .pushMode:
            return false

        case .skip:
            return false

        case .type:
            return false

        case .indexedCustom:
            return true
        }
    }

    ///
    /// Execute the lexer action in the context of the specified `Lexer`.
    ///
    /// For position-dependent actions, the input stream must already be
    /// positioned correctly prior to calling this method.
    ///
    /// - parameter lexer: The lexer instance.
    ///
    public func execute(_ lexer: Lexer) throws {
        switch self {
        case .channel(let channel):
            lexer.setChannel(channel)

        case .custom(let ruleIndex, let actionIndex):
            try lexer.action(nil, ruleIndex, actionIndex)

        case .mode(let mode):
            lexer.mode(mode)

        case .more:
            lexer.more()

        case .popMode:
            try lexer.popMode()

        case .pushMode(let mode):
            lexer.pushMode(mode)

        case .skip:
            lexer.skip()

        case .type(let type):
            lexer.setType(type)

        case .indexedCustom(_, let action):
            try action.execute(lexer)
        }
    }
}

/*
public class LexerAction: Hashable, @unchecked Sendable {
    ///
    /// Gets the serialization type of the lexer action.
    ///
    /// - returns: The serialization type of the lexer action.
    ///
    public func getActionType() -> LexerActionType {
        fatalError(#function + " must be overridden")
    }

    ///
    /// Gets whether the lexer action is position-dependent. Position-dependent
    /// actions may have different semantics depending on the `CharStream`
    /// index at the time the action is executed.
    ///
    /// Many lexer commands, including `type`, `skip`, and
    /// `more`, do not check the input index during their execution.
    /// Actions like this are position-independent, and may be stored more
    /// efficiently as part of the `LexerATNConfig.lexerActionExecutor`.
    ///
    /// - returns: `true` if the lexer action semantics can be affected by the
    /// position of the input `CharStream` at the time it is executed;
    /// otherwise, `false`.
    ///
    public func isPositionDependent() -> Bool {
        fatalError(#function + " must be overridden")
    }

    ///
    /// Execute the lexer action in the context of the specified `Lexer`.
    ///
    /// For position-dependent actions, the input stream must already be
    /// positioned correctly prior to calling this method.
    ///
    /// - parameter lexer: The lexer instance.
    ///
    public func execute(_ lexer: Lexer) throws {
        fatalError(#function + " must be overridden")
    }

    public func hash(into hasher: inout Hasher) {
        fatalError(#function + " must be overridden")
    }

    public static func == (lhs: LexerAction, rhs: LexerAction) -> Bool {
        if lhs === rhs {
            return true
        }

        if (lhs is LexerChannelAction) && (rhs is LexerChannelAction) {
            return (lhs as! LexerChannelAction) == (rhs as! LexerChannelAction)
        } else if (lhs is LexerCustomAction) && (rhs is LexerCustomAction) {
            return (lhs as! LexerCustomAction) == (rhs as! LexerCustomAction)
        } else if (lhs is LexerIndexedCustomAction) && (rhs is LexerIndexedCustomAction) {
            return (lhs as! LexerIndexedCustomAction) == (rhs as! LexerIndexedCustomAction)
        } else if (lhs is LexerModeAction) && (rhs is LexerModeAction) {
            return (lhs as! LexerModeAction) == (rhs as! LexerModeAction)
        } else if (lhs is LexerMoreAction) && (rhs is LexerMoreAction) {
            return (lhs as! LexerMoreAction) == (rhs as! LexerMoreAction)
        } else if (lhs is LexerPopModeAction) && (rhs is LexerPopModeAction) {
            return (lhs as! LexerPopModeAction) == (rhs as! LexerPopModeAction)
        } else if (lhs is LexerPushModeAction) && (rhs is LexerPushModeAction) {
            return (lhs as! LexerPushModeAction) == (rhs as! LexerPushModeAction)
        } else if (lhs is LexerSkipAction) && (rhs is LexerSkipAction) {
            return (lhs as! LexerSkipAction) == (rhs as! LexerSkipAction)
        } else if (lhs is LexerTypeAction) && (rhs is LexerTypeAction) {
            return (lhs as! LexerTypeAction) == (rhs as! LexerTypeAction)
        }

        return false
    }
}
*/

extension LexerAction {
    public var isChannel: Bool {
        switch self {
        case .channel:
            return true
        default:
            return false
        }
    }

    public var isCustom: Bool {
        switch self {
        case .custom:
            return true
        default:
            return false
        }
    }

    public var isMode: Bool {
        switch self {
        case .mode:
            return true
        default:
            return false
        }
    }

    public var isMore: Bool {
        switch self {
        case .more:
            return true
        default:
            return false
        }
    }

    public var isPopMode: Bool {
        switch self {
        case .popMode:
            return true
        default:
            return false
        }
    }

    public var isPushMode: Bool {
        switch self {
        case .pushMode:
            return true
        default:
            return false
        }
    }

    public var isSkip: Bool {
        switch self {
        case .skip:
            return true
        default:
            return false
        }
    }

    public var isType: Bool {
        switch self {
        case .type:
            return true
        default:
            return false
        }
    }

    public var isIndexedCustom: Bool {
        switch self {
        case .indexedCustom:
            return true
        default:
            return false
        }
    }
}
