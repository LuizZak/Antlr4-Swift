import Synchronization

public final class AtomicInt: Sendable {
    private let _storage: Atomic<Int>

    init() {
        _storage = Atomic<Int>(0)
    }

    @discardableResult
    func increment() -> (oldValue: Int, newValue: Int) {
        _storage.wrappingAdd(1, ordering: .relaxed)
    }

    func load() -> Int {
        _storage.load(ordering: .sequentiallyConsistent)
    }
}
