// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public struct ForEach<Data, Content>
where Data: Sequence {
    public var data: Data

    public var content: @Sendable (Data.Element) -> Content

    public init(_ data: Data, @ContentBuilder content: @escaping @Sendable (Data.Element) -> Content) {
        self.data = data
        self.content = content
    }
}

extension ForEach: Sendable where Data: Sendable {}

extension ForEach {
    @available(*, deprecated, renamed: "data")
    public var _data: Data {
        get { data }
        set { data = newValue }
    }

    @available(*, deprecated, renamed: "content")
    public var _contentBuilder: @Sendable (Data.Element) -> Content {
        get { content }
        set { content = newValue }
    }
}
