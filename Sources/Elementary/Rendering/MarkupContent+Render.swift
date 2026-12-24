// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

#if !hasFeature(Embedded)
    import HTML

    extension MarkupContent {
        public consuming func render() -> String {
            var renderer = TokenWriter(.default)
            Self._render(self, into: &renderer, with: .emptyContext)
            return renderer.collect()
        }

        public consuming func renderFormatted() -> String {
            var renderer = TokenWriter(.pretty)
            Self._render(self, into: &renderer, with: .emptyContext)
            return renderer.collect()
        }

        public consuming func render(into writer: some HTMLStreamWriter, chunkSize: Int = 1024) async throws {
            var renderer = ChunkWriter(writer: writer, chunkSize: chunkSize)
            try await Self._render(self, into: &renderer, with: .emptyContext)
            try await renderer.flush()
        }

        public consuming func renderAsync() async throws -> String {
            let writer = BufferWriter()
            try await render(into: writer)
            return String(decoding: writer.result, as: UTF8.self)
        }
    }

    public protocol HTMLStreamWriter {
        mutating func write(_ bytes: ArraySlice<UInt8>) async throws
    }
#endif
