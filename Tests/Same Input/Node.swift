import Elementary

struct Node: HTML, Sendable {
    let tree: Tree

    init(_ tree: Tree) {
        self.tree = tree
    }

    var body: some HTML {
        switch tree {
        case .element(let tag, let first, let later, let children): Paired(tag: tag, first: first, later: later, children: children)
        case .empty(let tag, let attributes): Unpaired(tag: tag, attributes: attributes)
        case .wrapped(let attributes, let children):
            Wrapper(children: children).attributes(contentsOf: attributes.map { $0.made(for: HTMLTag.div.self) })

        case .drawing(let attributes, let children): Drawing(attributes: attributes, children: children)
        case .shape(_, _, let children): Fragment(nodes: children)
        case .text(let text): text
        case .raw(let text): HTMLRaw(text)
        case .comment(let text): HTMLComment(text)
        case .awaited(let children): Awaited(children: children)
        case .stream(let children): Streamed(children: children)
        }
    }
}

struct Wrapper: HTML {
    let children: [Tree]

    var body: some HTML<HTMLTag.div> {
        div { ForEach(children) { Node($0) } }
    }
}

struct Awaited: HTML {
    let children: [Tree]

    var body: some HTML {
        AsyncContent {
            await Task.yield()
            return ForEach(children) { Node($0) }
        }
    }
}

struct Streamed: HTML {
    let children: [Tree]

    var body: some HTML {
        AsyncForEach(
            AsyncStream<Tree> { continuation in
                for child in children { continuation.yield(child) }
                continuation.finish()
            }
        ) { Node($0) }
    }
}
