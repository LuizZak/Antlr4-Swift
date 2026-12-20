final class MutexValue<T>: @unchecked Sendable {
    let mutex: Mutex
    var value: T

    init(value: T) {
        mutex = Mutex()
        self.value = value
    }

    func synchronized<R>(_ access: @Sendable (inout T) -> R) -> R {
        mutex.synchronized {
            access(&value)
        }
    }
}
