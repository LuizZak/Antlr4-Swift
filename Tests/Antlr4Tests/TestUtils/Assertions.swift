import Testing

func fail(
    _ message: Comment? = nil,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    Issue.record(message, sourceLocation: sourceLocation)
}

func assertUnwrap<T>(
    _ value: T?,
    _ message: Comment? = nil,
    sourceLocation: SourceLocation = #_sourceLocation
) throws -> T {
    if let value = value {
        return value
    }

    throw AssertError.failedToUnwrap
}

func assertTrue(
    _ value: Bool,
    _ message: Comment? = nil,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    #expect(value, message, sourceLocation: sourceLocation)
}

func assertFalse(
    _ value: Bool,
    _ message: Comment? = nil,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    #expect(!value, message, sourceLocation: sourceLocation)
}

func assertEquals<T: Equatable>(
    _ lhs: T,
    _ rhs: T,
    _ message: Comment? = nil,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    #expect(lhs == rhs, message, sourceLocation: sourceLocation)
}

func assertNotEquals<T: Equatable>(
    _ lhs: T,
    _ rhs: T,
    _ message: Comment? = nil,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    #expect(lhs != rhs, message, sourceLocation: sourceLocation)
}

enum AssertError: Error {
    case failedToUnwrap
}
