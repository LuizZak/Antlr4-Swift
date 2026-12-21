import Synchronization

public final class AtomicInt: Sendable {
    private let _storage: Atomic<Int>

    convenience init() {
        self.init(0)
    }

    init(_ value: Int) {
        _storage = Atomic<Int>(value)
    }

    @discardableResult
    func increment() -> (oldValue: Int, newValue: Int) {
        _storage.wrappingAdd(1, ordering: .relaxed)
    }

    func load() -> Int {
        _storage.load(ordering: .sequentiallyConsistent)
    }
}

extension AtomicInt: ExpressibleByIntegerLiteral {
    public convenience init(integerLiteral value: Int) {
        self.init(value)
    }
}
