// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

#if !hasFeature(Embedded)
    extension HTML {
        public func taskLocalValue<T: Sendable>(_ taskLocal: TaskLocal<T>, _ value: T) -> _ModifiedTaskLocal<T, Self> {
            _ModifiedTaskLocal(wrappedContent: self, taskLocal: taskLocal, value: value)
        }

        @available(*, deprecated, renamed: "taskLocalValue(_:_:)")
        public func environment<T: Sendable>(_ taskLocal: TaskLocal<T>, _ value: T) -> _ModifiedTaskLocal<T, Self> {
            taskLocalValue(taskLocal, value)
        }
    }
#endif
