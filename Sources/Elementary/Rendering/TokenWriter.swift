#if !hasFeature(Embedded)
    import Byte
    import HTML
    import Renderer_Document

    struct TokenWriter {
        private var context: HTML::HTML.Context

        init(_ configuration: HTML::HTML.Render.Configuration) {
            context = .init(configuration)
        }

        var count: Int { context.bytes.count }

        mutating func append(_ token: consuming _HTMLRenderToken) {
            switch token {
            case .startTag(let name, let attributes, let isUnpaired, let type):
                open(name, attributes, type: type, isVoid: isUnpaired)
                if isUnpaired { context.close() }
            case .endTag:
                context.close()
            case .selfClosingTag(let name, let attributes):
                open(name, attributes, type: .block, isVoid: true)
                context.bytes.removeLast()
                context.write(raw: [Byte](utf8: " />"))
                context.close()
            case .text(let text):
                context.text(text)
            case .raw(let raw):
                context.write(raw: [Byte](utf8: raw))
            case .comment(let comment):
                context.write(raw: [Byte](utf8: "<!--"))
                context.text(comment)
                context.write(raw: [Byte](utf8: "-->"))
            }
        }

        private mutating func open(_ name: String, _ attributes: borrowing _MergedAttributes, type: _HTMLRenderToken.RenderingType, isVoid: Bool) {
            attributes._withSpan { attributes in
                for index in attributes.indices {
                    context.attributes[attributes[index].name] = attributes[index].value ?? ""
                }
            }
            context.open(
                tagName: name,
                display: type == .block ? .block : .inline,
                kind: isVoid ? .void : .normal,
                whitespace: name == "pre" ? .preserved : .collapsed
            )
        }

        mutating func take() -> [UInt8] {
            defer { context.bytes.removeAll(keepingCapacity: true) }
            return context.bytes.map(\.bitPattern)
        }

        consuming func collect() -> String {
            String(decoding: context.bytes, as: UTF8.self)
        }
    }

    extension TokenWriter: _HTMLRendering {
        mutating func appendToken(_ token: consuming _HTMLRenderToken) {
            append(token)
        }
    }
#endif
