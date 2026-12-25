import Elementary

struct Drawing: HTML {
    let attributes: [Attribute]
    let children: [Tree]

    var body: some HTML {
        SVGElement<SVGTag.svg, ForEach<[Tree], Shape>>(attributes: attributes.map { $0.drawn(for: SVGTag.svg.self) }) {
            ForEach(children) { Shape(tree: $0) }
        }
    }
}

struct Shape: SVGContent {
    let tree: Tree

    var body: some SVGContent {
        switch tree {
        case .shape(let tag, let attributes, let children):
            switch tag {
            case 0: SVG.path(attributes: attributes.map { $0.drawn(for: SVGTag.path.self) })
            case 1: SVG.circle(attributes: attributes.map { $0.drawn(for: SVGTag.circle.self) })
            case 2: SVG.rect(attributes: attributes.map { $0.drawn(for: SVGTag.rect.self) })
            default:
                SVG.g(attributes: attributes.map { $0.drawn(for: SVGTag.g.self) }) {
                    ForEach(children) { Shape(tree: $0) }
                }
            }

        case .text(let text), .raw(let text), .comment(let text): SVG.text { text }

        default: SVG.title { "other" }
        }
    }
}
