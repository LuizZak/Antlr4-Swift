// swift-tools-version:6.0
// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
// Use of this file is governed by the BSD 3-clause license that
// can be found in the LICENSE.txt file in the project root.

import PackageDescription

let package = Package(
    name: "Antlr4",
    products: [
        .library(
            name: "Antlr4",
            targets: ["Antlr4"]
        ),
    ],
    targets: [
        .target(
            name: "Antlr4"
        ),
        .testTarget(
            name: "Antlr4Tests",
            dependencies: ["Antlr4"],
            resources: [
                .copy("gen/LexerA.interp"),
                .copy("gen/LexerA.tokens"),
                .copy("gen/LexerB.interp"),
                .copy("gen/LexerB.tokens"),
                .copy("Threading.g4"),
                .copy("gen/VisitorBasicLexer.tokens"),
                .copy("gen/VisitorBasic.interp"),
                .copy("VisitorBasic.g4"),
                .copy("gen/ThreadingLexer.tokens"),
                .copy("LexerB.g4"),
                .copy("gen/VisitorCalcLexer.tokens"),
                .copy("gen/VisitorCalcLexer.interp"),
                .copy("LexerA.g4"),
                .copy("gen/VisitorBasicLexer.interp"),
                .copy("gen/VisitorCalc.interp"),
                .copy("gen/Threading.interp"),
                .copy("gen/Threading.tokens"),
                .copy("VisitorCalc.g4"),
                .copy("gen/VisitorCalc.tokens"),
                .copy("gen/VisitorBasic.tokens"),
                .copy("gen/ThreadingLexer.interp"),
                .copy("JavaScript/Fixtures/bezier.js"),
                .copy("JavaScript/Fixtures/utils.js"),
                .copy("JavaScript/Fixtures/EnhancedRegularExpression.js"),
                .copy("JavaScript/Fixtures/Function.js"),
                .copy("JavaScript/Fixtures/TemplateStrings.js"),
                .copy("JavaScript/Fixtures/Classes.js"),
                .copy("JavaScript/Fixtures/Stage3.js"),
                .copy("JavaScript/Fixtures/ClassInNonGlobalStrict.js"),
                .copy("JavaScript/Fixtures/ObjectInitializer.js"),
                .copy("JavaScript/Fixtures/DestructuringAssignment.js"),
                .copy("JavaScript/Fixtures/SymbolType.js"),
                .copy("JavaScript/Fixtures/Generators.js"),
                .copy("JavaScript/Fixtures/LetAndAsync.js"),
                .copy("JavaScript/Fixtures/Iterators.js"),
                .copy("JavaScript/Fixtures/Issue2178NewExpression.js"),
                .copy("JavaScript/Fixtures/EnhancedObjectProperties.js"),
                .copy("JavaScript/Fixtures/Modules.js"),
                .copy("JavaScript/Fixtures/TypedArrays.js"),
                .copy("JavaScript/Fixtures/MapSetAndWeakMapWeakSet.js"),
                .copy("JavaScript/Fixtures/TemplateLiterals.js"),
                .copy("JavaScript/Fixtures/ExtendedLiterals.js"),
                .copy("JavaScript/Fixtures/Constants.js"),
                .copy("JavaScript/Fixtures/Promises.js"),
                .copy("JavaScript/Fixtures/Outdated.js"),
                .copy("JavaScript/Fixtures/Misc.js"),
                .copy("JavaScript/Fixtures/ExtendedParameterHandling.js"),
                .copy("JavaScript/Fixtures/Scoping.js"),
                .copy("JavaScript/Fixtures/NewBuildInMethods.js"),
                .copy("JavaScript/Fixtures/StrictGlobal.js"),
                .copy("JavaScript/Fixtures/ArrowFunctions.js"),
                .copy("JavaScript/Fixtures/AsyncAwait.js"),
                .copy("JavaScript/Fixtures/StrictFunctions.js"),
                .copy("JavaScript/Fixtures/Meta-Programming.js"),
                .copy("JavaScript/Fixtures/InternationalizationAndLocalization.js"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)
