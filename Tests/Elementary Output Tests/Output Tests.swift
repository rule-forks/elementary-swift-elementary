import Elementary
import Testing

@Suite struct `Output Tests` {
    @Test func `an empty attribute value is written as the name alone`() async throws {
        let view = img(.alt(""), .src("a.png"))
        #expect(view.render() == #"<img alt src="a.png">"#)
        #expect(try await view.renderAsync() == view.render())
    }

    @Test func `an attribute value escapes the angle brackets and keeps an apostrophe`() {
        #expect(p(.title("a < b > c & 'd' \"e\"")) {}.render() == #"<p title="a &lt; b &gt; c &amp; 'd' &quot;e&quot;"></p>"#)
    }

    @Test func `an attribute stays on its own element`() {
        let view = div(.id("1")) {
            p(.id("2")) { "a" }
            p { "b" }
        }
        #expect(view.render() == #"<div id="1"><p id="2">a</p><p>b</p></div>"#)
    }

    @Test func `an empty shape closes itself, indented or not`() {
        let view = SVG.svg { SVG.path(.d("M0 0")) }
        #expect(view.render() == #"<svg><path d="M0 0" /></svg>"#)
        #expect(
            view.renderFormatted() == """
                <svg>
                  <path d="M0 0" />
                </svg>
                """
        )
    }

    @Test func `preformatted text keeps its whitespace when the page is indented`() {
        let view = div { pre { "a\n  b" } }
        #expect(
            view.renderFormatted() == """
                <div>
                  <pre>a
                  b</pre>
                </div>
                """
        )
    }

    @Test func `the first text of a block stays on its line`() {
        let view = div {
            "Hello"
            p { "World" }
        }
        #expect(
            view.renderFormatted() == """
                <div>Hello
                  <p>World</p>
                </div>
                """
        )
    }

    @Test(arguments: [1, 7, 64, 100_000])
    func `the chunks of a page join to the page`(size: Int) async throws {
        let view = ul { ForEach(1...50) { number in li(.class("n")) { "é & \(number)" } } }
        let chunks = Chunks()
        try await view.render(into: chunks, chunkSize: size)
        #expect(String(decoding: chunks.all.joined(), as: UTF8.self) == view.render())
        #expect(chunks.all.allSatisfy { !$0.isEmpty })
        #expect(chunks.all.dropLast().allSatisfy { $0.count >= size })
    }

    @Test func `a value that is not Sendable is taken once`() {
        let box = _SendableAnyHTMLBox(AsyncForEach(AsyncStream<Int> { $0.finish() }) { _ in p {} })
        #expect(box.tryTake() != nil)
        #expect(box.tryTake() == nil)
    }
}

private final class Chunks: HTMLStreamWriter {
    private(set) var all: [ArraySlice<UInt8>] = []

    func write(_ bytes: ArraySlice<UInt8>) async throws {
        all.append(bytes)
    }
}
