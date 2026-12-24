// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public protocol MarkupTagDefinition: Sendable {
    static var name: String { get }
}

public enum MarkupTrait {
    public protocol AllowsAttributes {}
}

extension Never: MarkupTagDefinition {
    public static var name: String { fatalError("MarkupTag.name was called on Never") }
}
