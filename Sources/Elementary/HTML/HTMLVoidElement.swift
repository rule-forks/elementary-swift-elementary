// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct HTMLVoidElement<Tag: HTMLTrait.Unpaired>: _Attributed, HTML {
    public typealias Tag = Tag
    public typealias Body = Never

    public var _attributes: _AttributeStorage

    @inlinable
    public init() {
        self._attributes = .init()
    }

    @inlinable
    public init(_ attribute: MarkupAttribute<Tag>) {
        self._attributes = .init(attribute)
    }

    @inlinable
    public init(_ attributes: MarkupAttribute<Tag>...) {
        self._attributes = .init(attributes)
    }

    @inlinable
    public init(attributes: [MarkupAttribute<Tag>]) {
        self._attributes = .init(attributes)
    }
}

extension HTMLVoidElement: Sendable {}
