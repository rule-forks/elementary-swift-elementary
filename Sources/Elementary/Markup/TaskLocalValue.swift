// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

#if !hasFeature(Embedded)
    @propertyWrapper
    public struct TaskLocalValue<T: Sendable>: Sendable {
        enum _Storage {
            case taskLocal(TaskLocal<T>)
            case optionalTaskLocal(TaskLocal<T?>)
        }

        var storage: _Storage

        public init(_ taskLocal: TaskLocal<T>) {
            storage = .taskLocal(taskLocal)
        }

        public init(requiring taskLocal: TaskLocal<T?>) {
            storage = .optionalTaskLocal(taskLocal)
        }

        public var wrappedValue: T {
            switch storage {
            case .taskLocal(let taskLocal): return taskLocal.wrappedValue
            case .optionalTaskLocal(let taskLocal):
                guard let value = taskLocal.wrappedValue else {
                    fatalError("No value set for \(T.self) in \(taskLocal)")
                }

                return value
            }
        }
    }

    @available(*, deprecated, renamed: "TaskLocalValue")
    public typealias Environment<T: Sendable> = TaskLocalValue<T>

    public struct _ModifiedTaskLocal<T: Sendable, Content> {
        var wrappedContent: Content
        var taskLocal: TaskLocal<T>
        var value: T
    }

    extension _ModifiedTaskLocal: Sendable where Content: Sendable {}
#endif
