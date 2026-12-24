// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct _StoredAttribute: Equatable, Sendable {
    @usableFromInline
    enum MergeMode: Equatable, Sendable {
        case appendValue(_ separator: String = " ")
        case replaceValue
        case ignoreIfSet

        @usableFromInline
        static func == (lhs: MergeMode, rhs: MergeMode) -> Bool {
            switch (lhs, rhs) {
            case (.appendValue(let lhsSeparator), .appendValue(let rhsSeparator)): return lhsSeparator.utf8Equals(rhsSeparator)
            case (.replaceValue, .replaceValue): return true
            case (.ignoreIfSet, .ignoreIfSet): return true
            default:
                return false
            }
        }
    }

    @usableFromInline
    enum Value: Equatable, Sendable {
        case empty
        case plain(String)
        case styles(Styles)
        case classes(Classes)
        indirect case ignoredWithSuffix(value: Value, separator: String, suffix: Value)

        var isEmpty: Bool {
            if case .empty = self { true } else { false }
        }

        @usableFromInline
        static func == (lhs: Value, rhs: Value) -> Bool {
            switch (lhs, rhs) {
            case (.empty, .empty): return true
            case (.plain(let lhsValue), .plain(let rhsValue)): return lhsValue.utf8Equals(rhsValue)
            case (.styles(let lhsStyles), .styles(let rhsStyles)): return lhsStyles == rhsStyles
            case (.classes(let lhsClasses), .classes(let rhsClasses)): return lhsClasses == rhsClasses
            case (.ignoredWithSuffix(let lhsValue, let lhsSeparator, let lhsSuffix), .ignoredWithSuffix(let rhsValue, let rhsSeparator, let rhsSuffix)):
                return lhsValue == rhsValue && lhsSeparator.utf8Equals(rhsSeparator) && lhsSuffix == rhsSuffix
            default: return false
            }
        }
    }

    public var name: String
    @usableFromInline
    var _value: Value

    public var value: String? {
        get { _value.flattened }
        set {
            _value = newValue.map { .plain($0) } ?? .empty
        }
    }

    @usableFromInline
    var mergeMode: MergeMode = .replaceValue

    @usableFromInline
    init(name: String, value: String? = nil, mergeMode: MergeMode = .replaceValue) {
        self.name = name
        self._value = value.map { .plain($0) } ?? .empty
        self.mergeMode = mergeMode
    }

    @usableFromInline
    init(_ styles: Styles) {
        self.name = "style"
        self._value = .styles(styles)
        self.mergeMode = .appendValue(";")
    }

    @usableFromInline
    init(_ classes: Classes) {
        self.name = "class"
        self._value = .classes(classes)
        self.mergeMode = .appendValue(" ")
    }

    mutating func mergeWith(_ attribute: consuming _StoredAttribute) {
        switch attribute.mergeMode {
        case .replaceValue:
            _value = attribute._value
            mergeMode = .replaceValue
        case .ignoreIfSet:
            if case .ignoredWithSuffix(_, let separator, let suffix) = attribute._value {
                append(suffix, separator: separator)
            }
        case .appendValue(let separator):
            append(attribute._value, separator: separator)
        }
    }

    private mutating func append(_ suffix: Value, separator: String) {
        guard !suffix.isEmpty else { return }

        switch mergeMode {
        case .replaceValue:
            _value.append(suffix, separator: separator)
        case .appendValue:
            if _value.isEmpty { mergeMode = .appendValue(separator) }
            _value.append(suffix, separator: separator)
        case .ignoreIfSet:
            if case .ignoredWithSuffix(let value, let ownSeparator, let ownSuffix) = _value {
                _value = .ignoredWithSuffix(
                    value: value.appending(suffix, separator: separator),
                    separator: ownSeparator,
                    suffix: ownSuffix.appending(suffix, separator: separator)
                )
            } else {
                _value.append(suffix, separator: separator)
                _value = .ignoredWithSuffix(value: _value, separator: separator, suffix: suffix)
            }
        }
    }

    @inlinable
    public static func == (lhs: _StoredAttribute, rhs: _StoredAttribute) -> Bool {
        lhs.name.utf8Equals(rhs.name) && lhs._value == rhs._value && lhs.mergeMode == rhs.mergeMode
    }
}

extension _StoredAttribute {
    @inlinable
    public func _hasKnownEqualValue(to other: borrowing _StoredAttribute) -> Bool {
        _value == other._value
    }
}

extension _StoredAttribute.Value {
    var flattened: String? {
        switch self {
        case .empty: return nil
        case .plain(let value): return value
        case .styles(let styles): return styles.flatten()
        case .classes(let classes): return classes.flatten()
        case .ignoredWithSuffix(let value, _, _): return value.flattened
        }
    }

    func appending(_ other: Self, separator: String) -> Self {
        var result = self
        result.append(other, separator: separator)
        return result
    }

    mutating func append(_ other: Self, separator: String) {
        switch self {
        case _ where other.isEmpty:
            return
        case .empty:
            self = other
        case .plain(var existing):
            switch other {
            case .plain(let other):
                self = .empty
                existing.append(separator)
                existing.append(other)
                self = .plain(existing)
            case .styles(let other):
                var styles = _StoredAttribute.Styles(plainValue: existing)
                styles.append(contentsOf: other)
                self = .styles(styles)
            case .classes(let other):
                var classes = _StoredAttribute.Classes([existing])
                classes.append(contentsOf: other)
                self = .classes(classes)
            case .empty, .ignoredWithSuffix:
                preconditionFailure("unreachable")
            }
        case .styles(var existing):
            switch other {
            case .styles(let other):
                self = .empty
                existing.append(contentsOf: other)
                self = .styles(existing)
            case .plain(let other):
                self = .empty
                existing.append(plainValue: other)
                self = .styles(existing)
            case .classes:
                assertionFailure("Cannot merge styles and classes")
                self = other
            case .empty, .ignoredWithSuffix:
                preconditionFailure("unreachable")
            }
        case .classes(var existing):
            switch other {
            case .classes(let other):
                self = .empty
                existing.append(contentsOf: other)
                self = .classes(existing)
            case .plain(let other):
                self = .empty
                existing.append(plainValue: other)
                self = .classes(existing)
            case .styles:
                assertionFailure("Cannot merge styles and classes")
                self = other
            case .empty, .ignoredWithSuffix:
                preconditionFailure("unreachable")
            }
        case .ignoredWithSuffix:
            preconditionFailure("unreachable: values with a pending suffix are merged by `_StoredAttribute.append`")
        }
    }
}

extension _StoredAttribute {
    @usableFromInline
    struct Styles: Equatable, Sendable {
        @usableFromInline
        struct Entry: Equatable, Sendable {
            @usableFromInline
            let key: String
            @usableFromInline
            let value: String

            @usableFromInline
            init(key: String, value: String) {
                self.key = key
                self.value = value
            }

            @usableFromInline
            static func == (lhs: Entry, rhs: Entry) -> Bool {
                lhs.value.utf8Equals(rhs.value) && lhs.key.utf8Equals(rhs.key)
            }
        }

        @usableFromInline
        var styles: [Entry]

        @inlinable
        init(_ elements: some Sequence<(key: String, value: String)>) {
            self.styles = elements.map { Entry(key: $0.0, value: $0.1) }
        }

        @usableFromInline
        init(plainValue: String) {
            self.styles = [Entry(key: "", value: plainValue)]
        }

        mutating func append(plainValue: String) {
            styles.append(Entry(key: "", value: plainValue))
        }

        mutating func append(contentsOf other: consuming Styles) {
            let originalCount = styles.count
            for entry in other.styles {
                if entry.key.isEmpty {
                    styles.append(entry)
                } else {
                    for i in 0..<originalCount {
                        if styles[i].key.utf8Equals(entry.key) {
                            styles.remove(at: i)
                            break
                        }
                    }
                    styles.append(entry)
                }
            }
        }

        consuming func flatten() -> String {
            var result = ""
            for (index, entry) in styles.enumerated() {
                if index > 0 {
                    result += ";"
                }
                if entry.key.isEmpty {
                    result += entry.value
                } else {
                    result += "\(entry.key):\(entry.value)"
                }
            }
            return result
        }
    }

    @usableFromInline
    struct Classes: Equatable, Sendable {
        @usableFromInline
        var classes: [String]

        @inlinable
        init(_ elements: [String]) {
            self.classes = elements
        }

        @inlinable
        init(_ elements: some Sequence<String>) {
            self.classes = Array(elements)
        }

        mutating func append(plainValue newClass: String) {
            classes.append(newClass)
        }

        mutating func append(contentsOf other: consuming Classes) {
            let originalCount = classes.count
            for newClass in other.classes {
                if !classes.prefix(originalCount).contains(where: { $0.utf8Equals(newClass) }) {
                    classes.append(newClass)
                }
            }
        }

        consuming func flatten() -> String {
            classes.joined(separator: " ")
        }

        @usableFromInline
        static func == (lhs: Classes, rhs: Classes) -> Bool {
            guard lhs.classes.count == rhs.classes.count else { return false }
            if lhs.classes.isTriviallyIdentical(to: rhs.classes) { return true }
            for index in lhs.classes.indices where !lhs.classes[index].utf8Equals(rhs.classes[index]) {
                return false
            }
            return true
        }
    }
}

extension String {
    @inline(__always)
    @usableFromInline
    func utf8Equals(_ other: borrowing String) -> Bool {
        if isTriviallyIdentical(to: other) { return true }
        guard utf8.count == other.utf8.count else { return false }
        let lhs = utf8.span
        let rhs = other.utf8.span
        for index in lhs.indices where lhs[index] != rhs[index] {
            return false
        }
        return true
    }
}
