// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public protocol HTMLDocument: HTML {
    associatedtype HTMLHead: HTML
    associatedtype HTMLBody: HTML

    var title: String { get }

    var lang: String { get }

    var bodyAttributes: [HTMLAttribute<HTMLTag.body>] { get }

    var dir: HTMLAttributeValue.Direction { get }

    @ContentBuilder var head: HTMLHead { get }

    @ContentBuilder var body: HTMLBody { get }
}

private let defaultUndefinedLanguage = ""
private let defaultUndefinedDirection = ""

extension HTMLDocument {
    public var lang: String { defaultUndefinedLanguage }
    public var dir: HTMLAttributeValue.Direction { .init(value: defaultUndefinedDirection) }
    public var bodyAttributes: [HTMLAttribute<HTMLTag.body>] { [] }
}

#if !hasFeature(Embedded)
    extension HTMLDocument {
        public static func _render<Renderer: _HTMLRendering>(
            _ html: consuming Self,
            into renderer: inout Renderer,
            with context: consuming _RenderingContext
        ) {
            func render<H: HTML>(_ html: H, into renderer: inout some _HTMLRendering, with context: consuming _RenderingContext) {
                H._render(html, into: &renderer, with: context)
            }

            render(html.__body, into: &renderer, with: context)
        }

        @_unavailableInEmbedded
        public static func _render<Renderer: _AsyncHTMLRendering>(
            _ html: consuming Self,
            into renderer: inout Renderer,
            with context: consuming _RenderingContext
        ) async throws {
            func render<H: HTML>(
                _ html: H,
                into renderer: inout some _AsyncHTMLRendering,
                with context: consuming _RenderingContext
            ) async throws {
                try await H._render(html, into: &renderer, with: context)
            }

            try await render(html.__body, into: &renderer, with: context)
        }

        @ContentBuilder public var __body: some HTML {
            HTMLRaw("<!DOCTYPE html>")
            html {
                Elementary.head {
                    meta(.charset(.utf8))
                    Elementary.title { self.title }
                    self.head
                }
                Elementary.body(attributes: self.bodyAttributes) { self.body }
            }
            .attributes(.lang(lang), when: lang != defaultUndefinedLanguage)
            .attributes(.dir(dir), when: dir.value != defaultUndefinedDirection)
        }
    }
#endif
