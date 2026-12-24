// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public protocol SVGContent<Tag>: MarkupContent where Tag: SVGTagDefinition, Body: SVGContent {
    var _isKnownEmpty: Bool { get }
}

extension SVGContent {
    @inlinable
    public var _isKnownEmpty: Bool { false }
}

public enum SVG {}

public enum SVGTag {}

public protocol SVGTagDefinition: MarkupTagDefinition {
    static var _svgRendersInline: Bool { get }
}

extension SVGTagDefinition {
    @inlinable
    public static var _svgRendersInline: Bool { false }
}

extension SVGTagDefinition where Self: SVGTrait.RenderedInline {
    @inlinable
    public static var _svgRendersInline: Bool { true }
}

public typealias SVGAttribute = MarkupAttribute

public typealias SVGRaw = HTMLRaw

extension Never: SVGTagDefinition {}

extension _AttributedContent: SVGContent where Content: SVGContent {}
extension HTMLRaw: SVGContent {}
