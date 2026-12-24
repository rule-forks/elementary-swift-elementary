// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public enum SVGTrait {
    public protocol RenderedInline {}

    public enum Attributes {}
}

extension SVGAttribute where Tag == SVGTag.svg {
    public static func xmlns(_ value: String = SVGAttributeValue.xmlNamespace) -> Self {
        SVGAttribute(name: "xmlns", value: value)
    }
}

extension SVGTrait.Attributes {
    public protocol PreserveAspectRatio {}
    public protocol ViewBox: PreserveAspectRatio {}
}

extension SVGTag.svg: SVGTrait.Attributes.ViewBox {}
extension SVGTag.symbol: SVGTrait.Attributes.ViewBox {}
extension SVGTag.marker: SVGTrait.Attributes.ViewBox {}
extension SVGTag.pattern: SVGTrait.Attributes.ViewBox {}
extension SVGTag.image: SVGTrait.Attributes.PreserveAspectRatio {}

extension SVGAttribute where Tag: SVGTrait.Attributes.PreserveAspectRatio {
    public static func preserveAspectRatio(_ value: SVGAttributeValue.PreserveAspectRatio) -> Self {
        SVGAttribute(name: "preserveAspectRatio", value: value)
    }
}

extension SVGAttribute where Tag: SVGTrait.Attributes.ViewBox {
    public static func viewBox(
        _ minX: SVGAttributeValue.Number,
        _ minY: SVGAttributeValue.Number,
        _ width: SVGAttributeValue.Number,
        _ height: SVGAttributeValue.Number
    ) -> Self {
        SVGAttribute(name: "viewBox", value: "\(minX.value) \(minY.value) \(width.value) \(height.value)")
    }
}

extension SVGTrait.Attributes {
    public protocol Sizing {}
}

extension SVGTag.svg: SVGTrait.Attributes.Sizing {}
extension SVGTag.symbol: SVGTrait.Attributes.Sizing {}
extension SVGTag.use: SVGTrait.Attributes.Sizing {}
extension SVGTag.rect: SVGTrait.Attributes.Sizing {}
extension SVGTag.mask: SVGTrait.Attributes.Sizing {}
extension SVGTag.image: SVGTrait.Attributes.Sizing {}
extension SVGTag.pattern: SVGTrait.Attributes.Sizing {}

extension SVGAttribute where Tag: SVGTrait.Attributes.Sizing {
    public static func width(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "width", value: value.value)
    }

    public static func height(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "height", value: value.value)
    }
}

extension SVGTrait.Attributes {
    public protocol Position {}
}

extension SVGTag.svg: SVGTrait.Attributes.Position {}
extension SVGTag.symbol: SVGTrait.Attributes.Position {}
extension SVGTag.use: SVGTrait.Attributes.Position {}
extension SVGTag.rect: SVGTrait.Attributes.Position {}
extension SVGTag.text: SVGTrait.Attributes.Position {}
extension SVGTag.tspan: SVGTrait.Attributes.Position {}
extension SVGTag.mask: SVGTrait.Attributes.Position {}
extension SVGTag.image: SVGTrait.Attributes.Position {}
extension SVGTag.pattern: SVGTrait.Attributes.Position {}

extension SVGAttribute where Tag: SVGTrait.Attributes.Position {
    public static func x(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "x", value: value.value)
    }

    public static func y(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "y", value: value.value)
    }
}

extension SVGTrait.Attributes {
    public protocol Points {}
}

extension SVGTag.polyline: SVGTrait.Attributes.Points {}
extension SVGTag.polygon: SVGTrait.Attributes.Points {}

extension SVGAttribute where Tag: SVGTrait.Attributes.Points {
    public static func points(_ value: String) -> Self {
        SVGAttribute(name: "points", value: value)
    }
}

extension SVGTrait.Attributes {
    public protocol Presentation {}
}

extension SVGTag.svg: SVGTrait.Attributes.Presentation {}
extension SVGTag.g: SVGTrait.Attributes.Presentation {}
extension SVGTag.symbol: SVGTrait.Attributes.Presentation {}
extension SVGTag.use: SVGTrait.Attributes.Presentation {}
extension SVGTag.a: SVGTrait.Attributes.Presentation {}
extension SVGTag.path: SVGTrait.Attributes.Presentation {}
extension SVGTag.rect: SVGTrait.Attributes.Presentation {}
extension SVGTag.circle: SVGTrait.Attributes.Presentation {}
extension SVGTag.ellipse: SVGTrait.Attributes.Presentation {}
extension SVGTag.line: SVGTrait.Attributes.Presentation {}
extension SVGTag.polyline: SVGTrait.Attributes.Presentation {}
extension SVGTag.polygon: SVGTrait.Attributes.Presentation {}
extension SVGTag.text: SVGTrait.Attributes.Presentation {}
extension SVGTag.tspan: SVGTrait.Attributes.Presentation {}
extension SVGTag.textPath: SVGTrait.Attributes.Presentation {}
extension SVGTag.clipPath: SVGTrait.Attributes.Presentation {}
extension SVGTag.mask: SVGTrait.Attributes.Presentation {}
extension SVGTag.image: SVGTrait.Attributes.Presentation {}
extension SVGTag.marker: SVGTrait.Attributes.Presentation {}
extension SVGTag.pattern: SVGTrait.Attributes.Presentation {}

extension SVGAttribute where Tag: SVGTrait.Attributes.Presentation {
    public static func fill(_ value: SVGAttributeValue.Paint) -> Self {
        SVGAttribute(name: "fill", value: value.value)
    }

    public static func fillOpacity(_ value: Double) -> Self {
        SVGAttribute(name: "fill-opacity", value: "\(value)")
    }

    public static func fillRule(_ value: SVGAttributeValue.FillRule) -> Self {
        SVGAttribute(name: "fill-rule", value: value)
    }

    public static func stroke(_ value: SVGAttributeValue.Paint) -> Self {
        SVGAttribute(name: "stroke", value: value.value)
    }

    public static func strokeOpacity(_ value: Double) -> Self {
        SVGAttribute(name: "stroke-opacity", value: "\(value)")
    }

    public static func strokeWidth(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "stroke-width", value: value.value)
    }

    public static func strokeLinecap(_ value: SVGAttributeValue.LineCap) -> Self {
        SVGAttribute(name: "stroke-linecap", value: value)
    }

    public static func strokeLinejoin(_ value: SVGAttributeValue.LineJoin) -> Self {
        SVGAttribute(name: "stroke-linejoin", value: value)
    }

    public static func strokeDasharray(_ value: String) -> Self {
        SVGAttribute(name: "stroke-dasharray", value: value)
    }

    public static func strokeDashoffset(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "stroke-dashoffset", value: value.value)
    }

    public static func strokeMiterlimit(_ value: SVGAttributeValue.Number) -> Self {
        SVGAttribute(name: "stroke-miterlimit", value: value.value)
    }

    public static func opacity(_ value: Double) -> Self {
        SVGAttribute(name: "opacity", value: "\(value)")
    }

    public static func transform(_ value: String) -> Self {
        SVGAttribute(name: "transform", value: value)
    }

    public static func color(_ value: SVGAttributeValue.Paint) -> Self {
        SVGAttribute(name: "color", value: value.value)
    }

    public static func clipRule(_ value: SVGAttributeValue.FillRule) -> Self {
        SVGAttribute(name: "clip-rule", value: value)
    }

    public static func clipPath(_ value: String) -> Self {
        SVGAttribute(name: "clip-path", value: value)
    }

    public static func mask(_ value: String) -> Self {
        SVGAttribute(name: "mask", value: value)
    }
}

extension SVGTrait.Attributes {
    public protocol TextPresentation {}
}

extension SVGTag.text: SVGTrait.Attributes.TextPresentation {}
extension SVGTag.tspan: SVGTrait.Attributes.TextPresentation {}
extension SVGTag.textPath: SVGTrait.Attributes.TextPresentation {}

extension SVGAttribute where Tag: SVGTrait.Attributes.TextPresentation {
    public static func fontFamily(_ value: String) -> Self {
        SVGAttribute(name: "font-family", value: value)
    }

    public static func fontSize(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "font-size", value: value.value)
    }

    public static func fontWeight(_ value: String) -> Self {
        SVGAttribute(name: "font-weight", value: value)
    }

    public static func fontStyle(_ value: String) -> Self {
        SVGAttribute(name: "font-style", value: value)
    }

    public static func fontVariant(_ value: String) -> Self {
        SVGAttribute(name: "font-variant", value: value)
    }

    public static func letterSpacing(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "letter-spacing", value: value.value)
    }

    public static func wordSpacing(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "word-spacing", value: value.value)
    }

    public static func textDecoration(_ value: String) -> Self {
        SVGAttribute(name: "text-decoration", value: value)
    }

    public static func textAnchor(_ value: String) -> Self {
        SVGAttribute(name: "text-anchor", value: value)
    }

    public static func dominantBaseline(_ value: String) -> Self {
        SVGAttribute(name: "dominant-baseline", value: value)
    }
}

extension SVGTrait.Attributes {
    public protocol Gradient {}
}

extension SVGTag.linearGradient: SVGTrait.Attributes.Gradient {}
extension SVGTag.radialGradient: SVGTrait.Attributes.Gradient {}

extension SVGAttribute where Tag: SVGTrait.Attributes.Gradient {
    public static func gradientUnits(_ value: SVGAttributeValue.CoordinateSystem) -> Self {
        SVGAttribute(name: "gradientUnits", value: value)
    }

    public static func gradientTransform(_ value: String) -> Self {
        SVGAttribute(name: "gradientTransform", value: value)
    }

    public static func spreadMethod(_ value: SVGAttributeValue.SpreadMethod) -> Self {
        SVGAttribute(name: "spreadMethod", value: value)
    }
}

extension SVGAttribute where Tag == SVGTag.path {
    public static func d(_ value: String) -> Self {
        SVGAttribute(name: "d", value: value)
    }
}

extension SVGTrait.Attributes {
    public protocol Href {}
}

extension SVGTag.use: SVGTrait.Attributes.Href {}
extension SVGTag.image: SVGTrait.Attributes.Href {}
extension SVGTag.a: SVGTrait.Attributes.Href {}
extension SVGTag.textPath: SVGTrait.Attributes.Href {}

extension SVGAttribute where Tag: SVGTrait.Attributes.Href {
    public static func href(_ value: String) -> Self {
        SVGAttribute(name: "href", value: value)
    }
}

extension SVGAttribute where Tag == SVGTag.a {
    public static func target(_ value: SVGAttributeValue.Target) -> Self {
        SVGAttribute(name: "target", value: value)
    }
}

extension SVGAttribute where Tag == SVGTag.rect {
    public static func rx(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "rx", value: value.value)
    }

    public static func ry(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "ry", value: value.value)
    }
}

extension SVGAttribute where Tag == SVGTag.circle {
    public static func cx(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "cx", value: value.value)
    }

    public static func cy(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "cy", value: value.value)
    }

    public static func r(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "r", value: value.value)
    }
}

extension SVGAttribute where Tag == SVGTag.ellipse {
    public static func cx(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "cx", value: value.value)
    }

    public static func cy(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "cy", value: value.value)
    }

    public static func rx(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "rx", value: value.value)
    }

    public static func ry(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "ry", value: value.value)
    }
}

extension SVGAttribute where Tag == SVGTag.line {
    public static func x1(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "x1", value: value.value)
    }

    public static func y1(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "y1", value: value.value)
    }

    public static func x2(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "x2", value: value.value)
    }

    public static func y2(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "y2", value: value.value)
    }
}

extension SVGAttribute where Tag == SVGTag.textPath {
    public static func startOffset(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "startOffset", value: value.value)
    }

    public static func method(_ value: SVGAttributeValue.TextPathMethod) -> Self {
        SVGAttribute(name: "method", value: value)
    }

    public static func spacing(_ value: SVGAttributeValue.TextPathSpacing) -> Self {
        SVGAttribute(name: "spacing", value: value)
    }
}

extension SVGAttribute where Tag == SVGTag.linearGradient {
    public static func x1(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "x1", value: value.value)
    }

    public static func y1(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "y1", value: value.value)
    }

    public static func x2(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "x2", value: value.value)
    }

    public static func y2(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "y2", value: value.value)
    }
}

extension SVGAttribute where Tag == SVGTag.radialGradient {
    public static func cx(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "cx", value: value.value)
    }

    public static func cy(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "cy", value: value.value)
    }

    public static func r(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "r", value: value.value)
    }

    public static func fx(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "fx", value: value.value)
    }

    public static func fy(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "fy", value: value.value)
    }

    public static func fr(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "fr", value: value.value)
    }
}

extension SVGAttribute where Tag == SVGTag.marker {
    public static func markerWidth(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "markerWidth", value: value.value)
    }

    public static func markerHeight(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "markerHeight", value: value.value)
    }

    public static func markerUnits(_ value: SVGAttributeValue.MarkerUnits) -> Self {
        SVGAttribute(name: "markerUnits", value: value)
    }

    public static func refX(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "refX", value: value.value)
    }

    public static func refY(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "refY", value: value.value)
    }

    public static func orient(_ value: SVGAttributeValue.Orient) -> Self {
        SVGAttribute(name: "orient", value: value)
    }
}

extension SVGAttribute where Tag == SVGTag.pattern {
    public static func patternUnits(_ value: SVGAttributeValue.CoordinateSystem) -> Self {
        SVGAttribute(name: "patternUnits", value: value)
    }

    public static func patternContentUnits(_ value: SVGAttributeValue.CoordinateSystem) -> Self {
        SVGAttribute(name: "patternContentUnits", value: value)
    }

    public static func patternTransform(_ value: String) -> Self {
        SVGAttribute(name: "patternTransform", value: value)
    }
}

extension SVGAttribute where Tag == SVGTag.stop {
    public static func offset(_ value: SVGAttributeValue.Length) -> Self {
        SVGAttribute(name: "offset", value: value.value)
    }

    public static func stopColor(_ value: SVGAttributeValue.Paint) -> Self {
        SVGAttribute(name: "stop-color", value: value.value)
    }

    public static func stopOpacity(_ value: Double) -> Self {
        SVGAttribute(name: "stop-opacity", value: "\(value)")
    }
}

extension SVGAttribute where Tag == SVGTag.clipPath {
    public static func clipPathUnits(_ value: SVGAttributeValue.CoordinateSystem) -> Self {
        SVGAttribute(name: "clipPathUnits", value: value)
    }
}

extension SVGAttribute where Tag == SVGTag.mask {
    public static func maskType(_ value: SVGAttributeValue.MaskType) -> Self {
        SVGAttribute(name: "mask-type", value: value)
    }

    public static func maskUnits(_ value: SVGAttributeValue.CoordinateSystem) -> Self {
        SVGAttribute(name: "maskUnits", value: value)
    }

    public static func maskContentUnits(_ value: SVGAttributeValue.CoordinateSystem) -> Self {
        SVGAttribute(name: "maskContentUnits", value: value)
    }
}
