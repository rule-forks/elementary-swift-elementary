import Elementary

struct Paired: HTML {
    let tag: Int
    let first: [Attribute]
    let later: [Attribute]
    let children: [Tree]

    static let count = 16

    var body: some HTML {
        switch tag {
        case 0: made(HTMLTag.div.self)
        case 1: made(HTMLTag.p.self)
        case 2: made(HTMLTag.span.self)
        case 3: made(HTMLTag.ul.self)
        case 4: made(HTMLTag.li.self)
        case 5: made(HTMLTag.pre.self)
        case 6: made(HTMLTag.textarea.self)
        case 7: made(HTMLTag.script.self)
        case 8: made(HTMLTag.style.self)
        case 9: made(HTMLTag.title.self)
        case 10: made(HTMLTag.a.self)
        case 11: made(HTMLTag.em.self)
        case 12: made(HTMLTag.table.self)
        case 13: made(HTMLTag.template.self)
        case 14: made(HTMLTag.noscript.self)
        default: made(HTMLTag.button.self)
        }
    }

    func made<Tag: HTMLTrait.Paired>(_ tag: Tag.Type) -> some HTML<Tag> {
        HTMLElement<Tag, ForEach<[Tree], Node>>(attributes: first.map { $0.made(for: tag) }) {
            ForEach(children) { Node($0) }
        }
        .attributes(contentsOf: later.map { $0.made(for: tag) }, when: !later.isEmpty)
    }
}
