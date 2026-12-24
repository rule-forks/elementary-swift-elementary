// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public protocol HTML<Tag>: MarkupContent where Tag: HTMLTagDefinition, Body: HTML {}

public protocol HTMLTagDefinition: MarkupTagDefinition {
    static var _rendersInline: Bool { get }
}

extension Never: HTMLTagDefinition {}

extension HTMLTagDefinition {
    @inlinable
    public static var _rendersInline: Bool { false }
}

extension HTMLTagDefinition where Self: HTMLTrait.RenderedInline {
    public static var _rendersInline: Bool { true }
}

public typealias HTMLBuilder = ContentBuilder

public typealias EmptyHTML = EmptyContent

public typealias HTMLText = StringContent

extension _AttributedContent: HTML where Content: HTML {}

public typealias HTMLAttribute = MarkupAttribute

public typealias HTMLAttributeMergeAction = MarkupAttributeMergeAction

@available(*, deprecated, renamed: "_ArrayContent")
public typealias _HTMLArray<Element> = _ArrayContent<Element>

@available(*, deprecated, renamed: "_ConditionalContent")
public typealias _HTMLConditional<TrueContent, FalseContent> = _ConditionalContent<TrueContent, FalseContent>

@available(*, deprecated, renamed: "_AttributedContent")
public typealias _AttributedElement<Content: HTML> = _AttributedContent<Content>

@available(*, deprecated)
extension _AttributedElement {
    @available(*, renamed: "_attributes")
    public var attributes: _AttributeStorage {
        _read { yield _attributes }
        _modify { yield &_attributes }
    }
}
