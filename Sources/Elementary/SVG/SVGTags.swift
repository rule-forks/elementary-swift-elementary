// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

extension SVGTag {
    public enum svg: SVGTagDefinition, MarkupTrait.AllowsAttributes, HTMLTagDefinition { public static let name = "svg" }
    public enum g: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "g" }
    public enum defs: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "defs" }
    public enum symbol: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "symbol" }
    public enum use: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "use" }
    public enum a: SVGTagDefinition, MarkupTrait.AllowsAttributes, SVGTrait.RenderedInline { public static let name = "a" }
    public enum path: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "path" }
    public enum rect: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "rect" }
    public enum circle: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "circle" }
    public enum ellipse: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "ellipse" }
    public enum line: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "line" }
    public enum polyline: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "polyline" }
    public enum polygon: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "polygon" }
    public enum text: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "text" }
    public enum tspan: SVGTagDefinition, MarkupTrait.AllowsAttributes, SVGTrait.RenderedInline { public static let name = "tspan" }
    public enum textPath: SVGTagDefinition, MarkupTrait.AllowsAttributes, SVGTrait.RenderedInline { public static let name = "textPath" }
    public enum title: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "title" }
    public enum desc: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "desc" }
    public enum style: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "style" }
    public enum linearGradient: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "linearGradient" }
    public enum radialGradient: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "radialGradient" }
    public enum stop: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "stop" }
    public enum clipPath: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "clipPath" }
    public enum mask: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "mask" }
    public enum image: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "image" }
    public enum marker: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "marker" }
    public enum pattern: SVGTagDefinition, MarkupTrait.AllowsAttributes { public static let name = "pattern" }
}

extension SVG {
    public typealias svg<Content: SVGContent> = SVGElement<SVGTag.svg, Content>
    public typealias g<Content: SVGContent> = SVGElement<SVGTag.g, Content>
    public typealias defs<Content: SVGContent> = SVGElement<SVGTag.defs, Content>
    public typealias symbol<Content: SVGContent> = SVGElement<SVGTag.symbol, Content>
    public typealias a<Content: SVGContent> = SVGElement<SVGTag.a, Content>
    public typealias text<Content: SVGContent> = SVGElement<SVGTag.text, Content>
    public typealias tspan<Content: SVGContent> = SVGElement<SVGTag.tspan, Content>
    public typealias textPath<Content: SVGContent> = SVGElement<SVGTag.textPath, Content>
    public typealias title<Content: SVGContent> = SVGElement<SVGTag.title, Content>
    public typealias desc<Content: SVGContent> = SVGElement<SVGTag.desc, Content>
    public typealias style<Content: SVGContent> = SVGElement<SVGTag.style, Content>
    public typealias linearGradient<Content: SVGContent> = SVGElement<SVGTag.linearGradient, Content>
    public typealias radialGradient<Content: SVGContent> = SVGElement<SVGTag.radialGradient, Content>
    public typealias clipPath<Content: SVGContent> = SVGElement<SVGTag.clipPath, Content>
    public typealias mask<Content: SVGContent> = SVGElement<SVGTag.mask, Content>
    public typealias marker<Content: SVGContent> = SVGElement<SVGTag.marker, Content>
    public typealias pattern<Content: SVGContent> = SVGElement<SVGTag.pattern, Content>

    public typealias use<Content: SVGContent> = SVGElement<SVGTag.use, Content>
    public typealias path<Content: SVGContent> = SVGElement<SVGTag.path, Content>
    public typealias rect<Content: SVGContent> = SVGElement<SVGTag.rect, Content>
    public typealias circle<Content: SVGContent> = SVGElement<SVGTag.circle, Content>
    public typealias ellipse<Content: SVGContent> = SVGElement<SVGTag.ellipse, Content>
    public typealias line<Content: SVGContent> = SVGElement<SVGTag.line, Content>
    public typealias polyline<Content: SVGContent> = SVGElement<SVGTag.polyline, Content>
    public typealias polygon<Content: SVGContent> = SVGElement<SVGTag.polygon, Content>
    public typealias stop<Content: SVGContent> = SVGElement<SVGTag.stop, Content>
    public typealias image<Content: SVGContent> = SVGElement<SVGTag.image, Content>
}
