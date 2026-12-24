// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct SVGElement<Tag: SVGTagDefinition, Content: SVGContent>: _Attributed, SVGContent {
    public typealias Body = Never

    public var _attributes: _AttributeStorage

    public var content: Content

    @inlinable
    public init(@ContentBuilder content: () -> Content) {
        self._attributes = .init()
        self.content = content()
    }

    @inlinable
    public init(_ attribute: SVGAttribute<Tag>, @ContentBuilder content: () -> Content) {
        self._attributes = .init(attribute)
        self.content = content()
    }

    @inlinable
    public init(_ attributes: SVGAttribute<Tag>..., @ContentBuilder content: () -> Content) {
        self._attributes = .init(attributes)
        self.content = content()
    }

    @inlinable
    public init(attributes: [SVGAttribute<Tag>], @ContentBuilder content: () -> Content) {
        self._attributes = .init(attributes)
        self.content = content()
    }
}

extension SVGElement where Content == EmptyContent {
    @inlinable
    public init() {
        self._attributes = .init()
        self.content = EmptyContent()
    }

    @inlinable
    public init(_ attribute: SVGAttribute<Tag>) {
        self._attributes = .init(attribute)
        self.content = EmptyContent()
    }

    @inlinable
    public init(_ attributes: SVGAttribute<Tag>...) {
        self._attributes = .init(attributes)
        self.content = EmptyContent()
    }

    @inlinable
    public init(attributes: [SVGAttribute<Tag>]) {
        self._attributes = .init(attributes)
        self.content = EmptyContent()
    }
}

extension SVGElement: Sendable where Content: Sendable {}

extension SVGElement: HTML where Tag == SVGTag.svg {}
