import Synchronization

public final class AtomicBool: Sendable {
    private let _storage: Atomic<Bool>

    init(_ value: Bool) {
        _storage = Atomic<Bool>(value)
    }

    func setTrue() {
        setValue(true)
    }

    func setFalse() {
        setValue(false)
    }

    func setValue(_ value: Bool) {
        _storage.store(value, ordering: .relaxed)
    }

    func load() -> Bool {
        _storage.load(ordering: .sequentiallyConsistent)
    }
}

extension AtomicBool: ExpressibleByBooleanLiteral {
    public convenience init(booleanLiteral value: Bool) {
        self.init(value)
    }
}
