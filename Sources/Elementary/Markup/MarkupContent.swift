// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public protocol MarkupContent<Tag>: _Renderable {
    associatedtype Tag: MarkupTagDefinition = Body.Tag

    associatedtype Body: MarkupContent

    @ContentBuilder var body: Body { get }
}

extension MarkupContent where Body == Never {
    public var body: Never {
        #if hasFeature(Embedded)
            fatalError("content was called on an unsupported type")
        #else
            fatalError("content cannot be called on \(Self.self)")
        #endif
    }
}
