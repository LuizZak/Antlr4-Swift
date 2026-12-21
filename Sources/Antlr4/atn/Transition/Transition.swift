///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

import Foundation

///
/// An ATN transition between any two ATN states.  Subclasses define
/// atom, set, epsilon, action, predicate, rule transitions.
///
/// This is a one way link.  It emanates from a state (usually via a list of
/// transitions) and has a target state.
///
/// Since we never have to change the ATN transitions once we construct it,
/// we can fix these transitions as specific classes. The DFA transitions
/// on the other hand need to update the labels as it adds transitions to
/// the states. We'll use the term Edge for the DFA to distinguish them from
/// ATN transitions.
///
public struct Transition {
    // constants for serialization
    public static let EPSILON: Int = 1
    public static let RANGE: Int = 2
    public static let RULE: Int = 3
    public static let PREDICATE: Int = 4
    // e.g., {isType(input.LT(1))}?
    public static let ATOM: Int = 5
    public static let ACTION: Int = 6
    public static let SET: Int = 7
    // ~(A|B) or ~atom, wildcard, which convert to next 2
    public static let NOT_SET: Int = 8
    public static let WILDCARD: Int = 9
    public static let PRECEDENCE: Int = 10

    internal var _tag: Int = -1 // Used in rule bypass transition generation during deserialization

    public var target: ATNState
    public var kind: Kind

    public var description: String {
        switch kind {
        case .action(let ruleIndex, let actionIndex, _):
            return "action_\(ruleIndex):\(actionIndex))"

        case .atom(let label):
            return label.description

        case .epsilon:
            return "epsilon"

        case .notSet(let set):
            return "~\(set)"

        case .precedence(let precedence):
            return "\(precedence)  >= _p"

        case .predicate(let ruleIndex, let predIndex, _):
            return "pred_\(ruleIndex):\(predIndex)"

        case .range(let from, let to):
            return "'\(from)'..'\(to)'"

        case .rule:
            return "{rule}"

        case .set(let set):
            return set.description

        case .wildcard:
            return "."
        }
    }

    public init(target: ATNState, kind: Kind) {
        self.target = target
        self.kind = kind
    }

    public func getSerializationType() -> Int {
        switch kind {
        case .action:
            return Self.ACTION

        case .atom:
            return Self.ATOM

        case .epsilon:
            return Self.EPSILON

        case .notSet:
            return Self.NOT_SET

        case .precedence:
            return Self.PRECEDENCE

        case .predicate:
            return Self.PREDICATE

        case .range:
            return Self.RANGE

        case .rule:
            return Self.RULE

        case .set:
            return Self.SET

        case .wildcard:
            return Self.WILDCARD
        }
    }

    ///
    /// Determines if the transition is an "epsilon" transition.
    ///
    /// The default implementation returns `false`.
    ///
    /// - returns: `true` if traversing this transition in the ATN does not
    /// consume an input symbol; otherwise, `false` if traversing this
    /// transition consumes (matches) an input symbol.
    ///
    public func isEpsilon() -> Bool {
        switch kind {
        case .action:
            return true

        case .atom:
            return false

        case .epsilon:
            return true

        case .notSet:
            return false

        case .precedence:
            return true

        case .predicate:
            return true

        case .range:
            return false

        case .rule:
            return true

        case .set:
            return false

        case .wildcard:
            return false
        }
    }

    public func labelIntervalSet() -> IntervalSet? {
        switch kind {
        case .action:
            return nil

        case .atom(let label):
            return IntervalSet(label)

        case .epsilon:
            return nil

        case .notSet(let set):
            return set

        case .precedence:
            return nil

        case .predicate:
            return nil

        case .range(let from, let to):
            return .of(from, to)

        case .rule:
            return nil

        case .set(let set):
            return set

        case .wildcard:
            return nil
        }
    }

    public func matches(_ symbol: Int, _ minVocabSymbol: Int, _ maxVocabSymbol: Int) -> Bool {
        switch kind {
        case .action:
            return false

        case .atom(let label):
            return label == symbol

        case .epsilon:
            return false

        case .notSet(let set):
            return symbol >= minVocabSymbol
                && symbol <= maxVocabSymbol
                && !set.contains(symbol)

        case .precedence:
            return false

        case .predicate:
            return false

        case .range(let from, let to):
            return symbol >= from && symbol <= to

        case .rule:
            return false

        case .set(let set):
            return set.contains(symbol)

        case .wildcard:
            return symbol >= minVocabSymbol && symbol <= maxVocabSymbol
        }
    }

    public enum Kind {
        case action(ruleIndex: Int, actionIndex: Int, isCtxDependent: Bool)
        case atom(label: Int)
        case epsilon(_outermostPrecedenceReturnInside: Int = -1)
        case notSet(IntervalSet)
        case precedence(Int)
        ///
        /// TODO: this is old comment:
        /// A tree of semantic predicates from the grammar AST if label==SEMPRED.
        /// In the ATN, labels will always be exactly one predicate, but the DFA
        /// may have to combine a bunch of them as it collects predicates from
        /// multiple ATN configurations into a single DFA state.
        ///
        case predicate(ruleIndex: Int, predIndex: Int, isCtxDependent: Bool)
        case range(Int, Int)
        case rule(ruleIndex: Int, precedence: Int, followState: ATNState)
        ///
        /// A transition containing a set of values.
        ///
        case set(IntervalSet)
        case wildcard

        var isAction: Bool {
            switch self {
            case .action:
                return true

            default:
                return false
            }
        }

        var isAtom: Bool {
            switch self {
            case .atom:
                return true

            default:
                return false
            }
        }

        var isEpsilon: Bool {
            switch self {
            case .epsilon:
                return true

            default:
                return false
            }
        }

        var isNotSet: Bool {
            switch self {
            case .notSet:
                return true

            default:
                return false
            }
        }

        var isPrecedence: Bool {
            switch self {
            case .precedence:
                return true

            default:
                return false
            }
        }

        var isPredicate: Bool {
            switch self {
            case .predicate:
                return true

            default:
                return false
            }
        }

        var isRange: Bool {
            switch self {
            case .range:
                return true

            default:
                return false
            }
        }

        var isRule: Bool {
            switch self {
            case .rule:
                return true

            default:
                return false
            }
        }

        var isSet: Bool {
            switch self {
            case .set:
                return true

            default:
                return false
            }
        }

        var isWildcard: Bool {
            switch self {
            case .wildcard:
                return true

            default:
                return false
            }
        }
    }
}

public extension Transition {
    var isActionKind: Bool {
        kind.isAction
    }

    var isAtomKind: Bool {
        kind.isAtom
    }

    var isEpsilonKind: Bool {
        kind.isEpsilon
    }

    var isNotSetKind: Bool {
        kind.isNotSet
    }

    var isPrecedenceKind: Bool {
        kind.isPrecedence
    }

    var isPredicateKind: Bool {
        kind.isPredicate
    }

    var isRangeKind: Bool {
        kind.isRange
    }

    var isRuleKind: Bool {
        kind.isRule
    }

    var isSetKind: Bool {
        kind.isSet
    }

    var isWildcardKind: Bool {
        kind.isWildcard
    }
}

public extension Transition {
    static func action(_ target: ATNState, ruleIndex: Int, actionIndex: Int, isCtxDependent: Bool) -> Self {
        self.init(target: target, kind: .action(ruleIndex: ruleIndex, actionIndex: actionIndex, isCtxDependent: isCtxDependent))
    }

    static func atom(_ target: ATNState, label: Int) -> Self {
        self.init(target: target, kind: .atom(label: label))
    }

    static func epsilon(_ target: ATNState, _outermostPrecedenceReturnInside: Int = -1) -> Self {
        self.init(target: target, kind: .epsilon(_outermostPrecedenceReturnInside: _outermostPrecedenceReturnInside))
    }

    static func notSet(_ target: ATNState, _ set: IntervalSet) -> Self {
        self.init(target: target, kind: .notSet(set))
    }

    static func precedence(_ target: ATNState, _ precedence: Int) -> Self {
        self.init(target: target, kind: .precedence(precedence))
    }

    ///
    /// TODO: this is old comment:
    /// A tree of semantic predicates from the grammar AST if label==SEMPRED.
    /// In the ATN, labels will always be exactly one predicate, but the DFA
    /// may have to combine a bunch of them as it collects predicates from
    /// multiple ATN configurations into a single DFA state.
    ///
    static func predicate(_ target: ATNState, ruleIndex: Int, predIndex: Int, isCtxDependent: Bool) -> Self {
        self.init(target: target, kind: .predicate(ruleIndex: ruleIndex, predIndex: predIndex, isCtxDependent: isCtxDependent))
    }

    static func range(_ target: ATNState, _ start: Int, _ stop: Int) -> Self {
        self.init(target: target, kind: .range(start, stop))
    }

    static func rule(_ target: ATNState, ruleIndex: Int, precedence: Int, followState: ATNState) -> Self {
        self.init(target: target, kind: .rule(ruleIndex: ruleIndex, precedence: precedence, followState: followState))
    }

    ///
    /// A transition containing a set of values.
    ///
    static func set(_ target: ATNState, _ set: IntervalSet) -> Self {
        self.init(target: target, kind: .set(set))
    }

    static func wildcard(_ target: ATNState) -> Self {
        self.init(target: target, kind: .wildcard)
    }
}
