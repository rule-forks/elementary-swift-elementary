// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public enum _AttributeStorage: Sendable, Equatable {
    case none
    case single(_StoredAttribute)
    case multiple([_StoredAttribute])

    @inlinable
    public init() {
        self = .none
    }

    @inlinable
    public init(_ attribute: MarkupAttribute<some MarkupTagDefinition>) {
        self = .single(attribute.htmlAttribute)
    }

    @inlinable
    public init(_ attributes: [MarkupAttribute<some MarkupTagDefinition>]) {
        switch attributes.count {
        case 0: self = .none
        case 1: self = .single(attributes[0].htmlAttribute)
        default: self.init(merging: attributes.map { $0.htmlAttribute })
        }
    }

    @usableFromInline
    init(merging attributes: consuming [_StoredAttribute]) {
        guard let firstDuplicate = Self.firstDuplicate(in: attributes) else {
            self = .multiple(attributes)
            return
        }

        var merged = Array(attributes[..<firstDuplicate])
        merged.merge(contentsOf: attributes[firstDuplicate...])
        self = .multiple(merged)
    }

    public var isEmpty: Bool {
        switch self {
        case .none: return true
        case .single: return false
        case .multiple(let attributes): return attributes.isEmpty
        }
    }

    public mutating func append(_ other: consuming _AttributeStorage) {
        switch other {
        case .none:
            return
        case .single(let attribute):
            append(attribute)
        case .multiple(let attributes):
            append(contentsOf: attributes)
        }
    }

    private mutating func append(_ attribute: consuming _StoredAttribute) {
        switch self {
        case .none:
            self = .single(attribute)
        case .single(var existing):
            if existing.name.utf8Equals(attribute.name) {
                self = .none
                existing.mergeWith(attribute)
                self = .single(existing)
            } else {
                self = .multiple([existing, attribute])
            }
        case .multiple(var existing):
            self = .none
            existing.merge(attribute)
            self = .multiple(existing)
        }
    }

    private mutating func append(contentsOf attributes: consuming [_StoredAttribute]) {
        switch self {
        case .none:
            self = .multiple(attributes)
        case .single(let existing):
            var merged = [existing]
            merged.reserveCapacity(attributes.count + 1)
            merged.merge(contentsOf: attributes)
            self = .multiple(merged)
        case .multiple(var existing):
            self = .none
            existing.merge(contentsOf: attributes)
            self = .multiple(existing)
        }
    }

    public consuming func flattened() -> _MergedAttributes {
        .init(self)
    }
}

extension _AttributeStorage {
    @inlinable
    public func _withSpan<Result, Failure: Error>(
        _ body: (Span<_StoredAttribute>) throws(Failure) -> Result
    ) throws(Failure) -> Result {
        switch self {
        case .none:
            return try body(Span())
        case .single(let attribute):
            return try body(CollectionOfOne(attribute).span)
        case .multiple(let attributes):
            return try body(attributes.span)
        }
    }

    static func firstDuplicate(in attributes: borrowing [_StoredAttribute]) -> Int? {
        var index = 1
        while index < attributes.count {
            if attributes.firstIndex(named: attributes[index].name, before: index) != nil {
                return index
            }
            index &+= 1
        }
        return nil
    }
}

extension [_StoredAttribute] {
    mutating func merge(_ attribute: consuming _StoredAttribute) {
        let index = firstIndex(named: attribute.name, before: count)

        if let index {
            self[index].mergeWith(attribute)
        } else {
            append(attribute)
        }
    }

    mutating func merge(contentsOf attributes: some Sequence<_StoredAttribute>) {
        for attribute in attributes {
            merge(attribute)
        }
    }
}

extension [_StoredAttribute] {
    @inline(__always)
    func firstIndex(named name: borrowing String, before end: Int) -> Int? {
        let nameLength = name.utf8.count

        var index = 0
        while index < end {
            if self[index].name.utf8.count == nameLength, self[index].name.utf8Equals(name) {
                return index
            }
            index &+= 1
        }

        return nil
    }
}

public struct _MergedAttributes: Sequence, Sendable {
    public typealias Element = _StoredAttribute
    @usableFromInline
    let storage: _AttributeStorage

    @inlinable
    init(_ storage: consuming _AttributeStorage) {
        self.storage = storage
    }

    public consuming func makeIterator() -> Iterator {
        Iterator(storage)
    }

    public var isEmpty: Bool {
        storage.isEmpty
    }

    @inlinable
    public func _withSpan<Result, Failure: Error>(
        _ body: (Span<_StoredAttribute>) throws(Failure) -> Result
    ) throws(Failure) -> Result {
        try storage._withSpan(body)
    }

    public struct Iterator: IteratorProtocol {
        let storage: _AttributeStorage
        var index = 0

        init(_ storage: consuming _AttributeStorage) {
            self.storage = storage
        }

        public mutating func next() -> _StoredAttribute? {
            defer { index += 1 }

            switch storage {
            case .none:
                return nil
            case .single(let attribute):
                return index == 0 ? attribute : nil
            case .multiple(let attributes):
                return index < attributes.count ? attributes[index] : nil
            }
        }
    }
}
