// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct HTMLElement<Tag: HTMLTrait.Paired, Content: HTML>: _Attributed, HTML {
    public typealias Content = Content
    public typealias Body = Never

    public var _attributes: _AttributeStorage

    public var content: Content

    @inlinable
    public init(@ContentBuilder content: () -> Content) {
        self._attributes = .init()
        self.content = content()
    }

    @inlinable
    public init(_ attribute: MarkupAttribute<Tag>, @ContentBuilder content: () -> Content) {
        self._attributes = .init(attribute)
        self.content = content()
    }

    @inlinable
    public init(_ attributes: MarkupAttribute<Tag>..., @ContentBuilder content: () -> Content) {
        self._attributes = .init(attributes)
        self.content = content()
    }

    @inlinable
    public init(attributes: [MarkupAttribute<Tag>], @ContentBuilder content: () -> Content) {
        self._attributes = .init(attributes)
        self.content = content()
    }
}

extension HTMLElement where Content == EmptyContent {
    @inlinable
    public init() {
        self._attributes = .init()
        self.content = EmptyContent()
    }

    @inlinable
    public init(_ attribute: MarkupAttribute<Tag>) {
        self._attributes = .init(attribute)
        self.content = EmptyContent()
    }

    @inlinable
    public init(_ attributes: MarkupAttribute<Tag>...) {
        self._attributes = .init(attributes)
        self.content = EmptyContent()
    }

    @inlinable
    public init(attributes: [MarkupAttribute<Tag>]) {
        self._attributes = .init(attributes)
        self.content = EmptyContent()
    }
}

#if !hasFeature(Embedded)
    extension HTMLElement {
        @inlinable
        @_unavailableInEmbedded
        public init<AwaitedContent: HTML>(
            _ attributes: MarkupAttribute<Tag>...,
            @ContentBuilder content: @escaping @Sendable () async throws -> AwaitedContent
        )
        where Content == AsyncContent<AwaitedContent> {
            self._attributes = .init(attributes)
            self.content = AsyncContent(content: content)
        }

        @inlinable
        @_unavailableInEmbedded
        public init<AwaitedContent: HTML>(
            attributes: [MarkupAttribute<Tag>],
            @ContentBuilder content: @escaping @Sendable () async throws -> AwaitedContent
        )
        where Content == AsyncContent<AwaitedContent> {
            self._attributes = .init(attributes)
            self.content = AsyncContent(content: content)
        }
    }
#endif

extension HTMLElement: Sendable where Content: Sendable {}
