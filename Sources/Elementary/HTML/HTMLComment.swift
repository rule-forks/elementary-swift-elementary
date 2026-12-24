// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct HTMLComment: HTML {
    public typealias Tag = Never
    public typealias Body = Never

    public var text: String

    public init(_ text: String) {
        self.text = text
    }
}

extension HTMLComment: Sendable {}
