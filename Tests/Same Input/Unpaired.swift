import Elementary

struct Unpaired: HTML {
    let tag: Int
    let attributes: [Attribute]

    static let count = 8

    var body: some HTML {
        switch tag {
        case 0: made(HTMLTag.br.self)
        case 1: made(HTMLTag.hr.self)
        case 2: made(HTMLTag.img.self)
        case 3: made(HTMLTag.input.self)
        case 4: made(HTMLTag.meta.self)
        case 5: made(HTMLTag.wbr.self)
        case 6: made(HTMLTag.source.self)
        default: made(HTMLTag.col.self)
        }
    }

    func made<Tag: HTMLTrait.Unpaired>(_ tag: Tag.Type) -> some HTML<Tag> {
        HTMLVoidElement<Tag>(attributes: attributes.map { $0.made(for: tag) })
    }
}
