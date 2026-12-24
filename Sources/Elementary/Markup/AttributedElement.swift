// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct _AttributedContent<Content: MarkupContent>: MarkupContent {
    public typealias Body = Never
    public typealias Tag = Content.Tag

    public var content: Content

    public var _attributes: _AttributeStorage

    @inlinable
    public init(content: Content) {
        self.content = content
        self._attributes = .init()
    }

    @inlinable
    public init(content: Content, attribute: MarkupAttribute<Tag>) {
        self.content = content
        self._attributes = .init(attribute)
    }

    @inlinable
    public init(content: Content, attributes: [MarkupAttribute<Tag>]) {
        self.content = content
        self._attributes = .init(attributes)
    }

    @inlinable
    public init(content: Content, attributes: _AttributeStorage) {
        self.content = content
        self._attributes = attributes
    }
}

extension _AttributedContent: Sendable where Content: Sendable {}
extension _AttributedContent: _Attributed {}

public protocol _Attributed {
    var _attributes: _AttributeStorage { get set }
}

extension MarkupContent where Self: _Attributed {
    @inlinable
    public consuming func attributes(_ attribute: MarkupAttribute<Tag>, when condition: Bool = true) -> Self {
        if condition { _attributes.append(_AttributeStorage(attribute)) }
        return self
    }

    @inlinable
    public consuming func attributes(_ attributes: MarkupAttribute<Tag>..., when condition: Bool = true) -> Self {
        self.attributes(contentsOf: attributes, when: condition)
    }

    @inlinable
    public consuming func attributes(contentsOf attributes: [MarkupAttribute<Tag>], when condition: Bool = true) -> Self {
        if condition { _attributes.append(_AttributeStorage(attributes)) }
        return self
    }
}

extension MarkupContent where Tag: MarkupTrait.AllowsAttributes {
    @inlinable @_disfavoredOverload
    public consuming func attributes(_ attribute: MarkupAttribute<Tag>, when condition: Bool = true) -> _AttributedContent<Self> {
        guard condition else { return _AttributedContent(content: self) }
        return _AttributedContent(content: self, attribute: attribute)
    }

    @inlinable @_disfavoredOverload
    public consuming func attributes(_ attributes: MarkupAttribute<Tag>..., when condition: Bool = true) -> _AttributedContent<Self> {
        _AttributedContent(content: self, attributes: condition ? attributes : [])
    }

    @inlinable @_disfavoredOverload
    public consuming func attributes(contentsOf attributes: [MarkupAttribute<Tag>], when condition: Bool = true) -> _AttributedContent<Self> {
        _AttributedContent(content: self, attributes: condition ? attributes : [])
    }
}
