///
/// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
/// Use of this file is governed by the BSD 3-clause license that
/// can be found in the LICENSE.txt file in the project root.
///

///
/// Represents the serialization type of a `atn.LexerAction`.
///
/// -  Sam Harwell
/// -  4.2
///
public enum LexerActionType: Int {
    ///
    /// The type of a `atn.LexerChannelAction` action.
    ///
    case channel = 0

    ///
    /// The type of a `atn.LexerCustomAction` action.
    ///
    case custom

    ///
    /// The type of a `atn.LexerModeAction` action.
    ///
    case mode

    ///
    /// The type of a `atn.LexerMoreAction` action.
    ///
    case more

    ///
    /// The type of a `atn.LexerPopModeAction` action.
    ///
    case popMode

    ///
    /// The type of a `atn.LexerPushModeAction` action.
    ///
    case pushMode

    ///
    /// The type of a `atn.LexerSkipAction` action.
    ///
    case skip

    ///
    /// The type of a `atn.LexerTypeAction` action.
    ///
    case type
}
