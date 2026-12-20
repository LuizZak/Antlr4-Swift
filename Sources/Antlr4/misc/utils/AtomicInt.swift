import Synchronization

final class AtomicInt {
    private let _storage: Atomic<Int>

    init() {
        _storage = Atomic<Int>(0)
    }

    @discardableResult
    func increment() -> Int {
        _storage.wrappingAdd(1, ordering: .relaxed).newValue
    }

    func load() -> Int {
        _storage.load(ordering: .sequentiallyConsistent)
    }
}
