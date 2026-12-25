import Elementary

struct Page: Sendable {
    var nodes: [Tree]
    var isDocument: Bool
    var title: String
    var language: String
    var isAsync: Bool

    init(_ random: inout Random) {
        var maker = Maker(isAsync: random.chance(25))
        switch random.number(1...100) {
        case 1...3: nodes = [maker.deep(&random)]
        case 4...6: nodes = (0..<random.number(200...1500)).map { _ in maker.tree(&random, depth: 1) }
        default: nodes = maker.trees(&random, depth: 4, atMost: 5)
        }
        isDocument = random.chance(10)
        title = maker.text(&random)
        language = random.pick(["", "en", "nl-NL"])
        isAsync = maker.isAsync
        if random.chance(2) {
            nodes = random.pick(ByHand.pages)
            isAsync = nodes.contains { if case .awaited = $0 { true } else { false } }
        }
    }

    var text: String {
        "\(isDocument ? "document \(title.debugDescription) \(language) " : "")\(isAsync ? "async " : "")\(nodes)"
    }

    func mapValues(_ change: (String) -> String) -> Page {
        var page = self
        page.nodes = nodes.map { $0.mapValues(change) }
        page.title = change(title)
        return page
    }

    func render() -> String {
        isDocument ? Whole(title: title, lang: language, nodes: nodes).render() : Fragment(nodes: nodes).render()
    }

    func renderAsync() async throws -> String {
        isDocument
            ? try await Whole(title: title, lang: language, nodes: nodes).renderAsync()
            : try await Fragment(nodes: nodes).renderAsync()
    }

    func chunked(_ size: Int) async throws -> String {
        let chunks = Chunks()
        if isDocument {
            try await Whole(title: title, lang: language, nodes: nodes).render(into: chunks, chunkSize: size)
        } else {
            try await Fragment(nodes: nodes).render(into: chunks, chunkSize: size)
        }
        return String(decoding: chunks.all, as: UTF8.self)
    }
}

final class Chunks: HTMLStreamWriter {
    private(set) var all: [UInt8] = []

    func write(_ bytes: ArraySlice<UInt8>) async throws {
        all.append(contentsOf: bytes)
    }
}

struct Fragment: HTML {
    let nodes: [Tree]

    var body: some HTML {
        ForEach(nodes) { Node($0) }
    }
}

struct Whole: HTMLDocument {
    let title: String
    let lang: String
    let nodes: [Tree]

    var head: some HTML {
        meta(.name("description"), .content(title))
    }

    var body: some HTML {
        ForEach(nodes) { Node($0) }
    }
}
