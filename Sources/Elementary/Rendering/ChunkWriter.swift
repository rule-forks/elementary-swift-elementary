#if !hasFeature(Embedded)
    import HTML

    struct ChunkWriter<Writer: HTMLStreamWriter>: _AsyncHTMLRendering {
        private var writer: Writer
        private let chunkSize: Int
        private var tokens = TokenWriter(.default)

        init(writer: Writer, chunkSize: Int) {
            self.writer = writer
            self.chunkSize = chunkSize
        }

        mutating func appendToken(_ token: consuming _HTMLRenderToken) async throws {
            tokens.append(token)
            if tokens.count >= chunkSize { try await flush() }
        }

        mutating func flush() async throws {
            guard tokens.count > 0 else { return }
            try await writer.write(tokens.take()[...])
        }
    }

    final class BufferWriter: HTMLStreamWriter {
        private(set) var result: [UInt8] = []

        func write(_ bytes: ArraySlice<UInt8>) async throws {
            result.append(contentsOf: bytes)
        }
    }
#endif
