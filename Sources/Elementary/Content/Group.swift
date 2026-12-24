// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct Group<Content> {
    public typealias Content = Content

    public let content: Content

    @inlinable
    public init(@ContentBuilder content: () -> Content) {
        self.content = content()
    }
}

extension Group: Sendable where Content: Sendable {}
