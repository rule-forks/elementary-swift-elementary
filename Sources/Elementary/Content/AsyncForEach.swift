// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

#if !hasFeature(Embedded)
    public struct AsyncForEach<Source: AsyncSequence, Content> {
        public var data: Source

        public var content: (Source.Element) -> Content

        public init(_ data: Source, @ContentBuilder content: @escaping (Source.Element) -> Content) {
            self.data = data
            self.content = content
        }
    }

    extension AsyncForEach {
        @available(*, deprecated, renamed: "init(_:content:)")
        @_disfavoredOverload
        public init(_ sequence: Source, @ContentBuilder contentBuilder: @escaping (Source.Element) -> Content) {
            self.init(sequence, content: contentBuilder)
        }
    }
#endif
