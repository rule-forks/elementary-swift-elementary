// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct MarkupAttribute<Tag: MarkupTagDefinition>: Sendable {
    @usableFromInline
    var htmlAttribute: _StoredAttribute

    public var name: String { htmlAttribute.name }

    public var value: String? { htmlAttribute.value }
}

public struct MarkupAttributeMergeAction: Sendable {
    @usableFromInline
    var mergeMode: _StoredAttribute.MergeMode

    init(mergeMode: _StoredAttribute.MergeMode) {
        self.mergeMode = mergeMode
    }

    public static var replacing: Self { .init(mergeMode: .replaceValue) }

    public static var ignoring: Self { .init(mergeMode: .ignoreIfSet) }

    public static func appending(separatedBy: String) -> Self { .init(mergeMode: .appendValue(separatedBy)) }
}

extension MarkupAttribute {
    @inlinable
    public init(name: String, value: String?, mergedBy action: MarkupAttributeMergeAction = .replacing) {
        htmlAttribute = .init(name: name, value: value, mergeMode: action.mergeMode)
    }

    @inlinable
    public consuming func mergedBy(_ action: MarkupAttributeMergeAction) -> MarkupAttribute {
        .init(name: name, value: value, mergedBy: action)
    }

    init(name: String, value: some RawRepresentable<String>) {
        self.init(name: name, value: value.rawValue)
    }

    @inlinable
    init(classes: _StoredAttribute.Classes) {
        htmlAttribute = .init(classes)
    }

    @inlinable
    init(styles: _StoredAttribute.Styles) {
        htmlAttribute = .init(styles)
    }
}

extension MarkupAttribute where Tag: MarkupTrait.AllowsAttributes {
    public static func custom(name: String, value: String? = nil) -> Self {
        MarkupAttribute(name: name, value: value)
    }

    public static func id(_ value: String) -> Self {
        MarkupAttribute(name: "id", value: value)
    }

    public static func data(_ key: String, value: String) -> Self {
        MarkupAttribute(name: "data-\(key)", value: value)
    }

    public static func role(_ role: MarkupAttributeValue.Role) -> Self {
        MarkupAttribute(name: "role", value: role)
    }

    public static func `class`(_ value: String) -> Self {
        MarkupAttribute(name: "class", value: value, mergedBy: .appending(separatedBy: " "))
    }

    @inlinable
    public static func `class`(_ values: some Sequence<String>) -> Self {
        MarkupAttribute(classes: .init(values))
    }

    public static func style(_ value: String) -> Self {
        MarkupAttribute(name: "style", value: value, mergedBy: .appending(separatedBy: ";"))
    }

    @inlinable
    public static func style(_ values: KeyValuePairs<String, String>) -> Self {
        MarkupAttribute(styles: .init(values))
    }

    @inlinable
    @_disfavoredOverload
    public static func style(_ values: some Sequence<(key: String, value: String)>) -> Self {
        MarkupAttribute(styles: .init(values))
    }
}

public enum MarkupAttributeValue {}

extension MarkupAttributeValue {
    public struct Role: ExpressibleByStringLiteral, RawRepresentable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }
    }
}
