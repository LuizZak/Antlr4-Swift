/* Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
 * Use of this file is governed by the BSD 3-clause license that
 * can be found in the LICENSE.txt file in the project root.
 */

//
//  Stack.swift
//  antlr.swift
//
//  Created by janyou on 15/9/8.
//

import Foundation

public struct Stack<T> {
    private var items = [T]()

    public var isEmpty: Bool {
        items.isEmpty
    }

    public mutating func push(_ item: T) {
        items.append(item)
    }

    @discardableResult
    public mutating func pop() -> T {
        items.removeLast()
    }

    public mutating func clear() {
        items.removeAll()
    }

    public func peek() -> T? {
        items.last
    }
}

extension Stack: Sendable where T: Sendable { }

extension Stack: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: T...) {
        self.init(items: elements)
    }
}
