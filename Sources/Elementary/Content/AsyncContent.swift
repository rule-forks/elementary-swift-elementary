// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

@_unavailableInEmbedded
public struct AsyncContent<Content>: Sendable {
    @usableFromInline
    var content: @Sendable () async throws -> Content

    public init(@ContentBuilder content: @escaping @Sendable () async throws -> Content) {
        self.content = content
    }
}
