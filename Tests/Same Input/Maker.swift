struct Maker {
    var isAsync: Bool

    static let pieces = [
        "a", "B", "0", " ", "  ", "\n", "\t", "\r\n", "<", ">", "&", "\"", "'", "=", "/", "-->", "<!--", "]]>",
        "</script>", "</style>", "&amp;", "é", "e\u{301}", "\u{a0}", "\u{2028}", "\u{0}", "👨‍👩‍👧", "漢",
    ]
    static let names = ["class", "style", "id", "alt", "title", "data-x", "disabled", "href", "value", "aria-label"]

    mutating func text(_ random: inout Random) -> String {
        let length = random.chance(1) ? random.number(500...3000) : random.number(0...8)
        return (0..<length).map { _ in random.pick(Self.pieces) }.joined()
    }

    mutating func attribute(_ random: inout Random) -> Attribute {
        switch random.number(0...6) {
        case 0:
            .custom(
                random.pick(Self.names),
                random.chance(15) ? nil : text(&random),
                random.number(0...2)
            )

        case 1: .id(text(&random))

        case 2: .data(random.pick(["a", "b-c"]), text(&random))

        case 3: .one(text(&random))

        case 4: .classes((0..<random.number(0...3)).map { _ in text(&random) })

        case 5: .style(text(&random))

        default:
            .styles(
                (0..<random.number(0...3)).map { _ in
                    Attribute.Pair(key: random.pick(["color", "top"]), value: text(&random))
                }
            )
        }
    }

    mutating func attributes(_ random: inout Random) -> [Attribute] {
        guard random.chance(45) else { return [] }
        return (0..<random.number(1...4)).map { _ in attribute(&random) }
    }

    mutating func trees(_ random: inout Random, depth: Int, atMost: Int) -> [Tree] {
        (0..<random.number(0...atMost)).map { _ in tree(&random, depth: depth) }
    }

    mutating func tree(_ random: inout Random, depth: Int) -> Tree {
        let choice = depth <= 0 ? random.number(1...4) : random.number(1...13)
        switch choice {
        case 1: return .text(text(&random))
        case 2: return .raw(text(&random))
        case 3: return .comment(text(&random))
        case 4: return .empty(random.number(0...(Unpaired.count - 1)), attributes(&random))
        case 5: return .wrapped(attributes(&random), trees(&random, depth: depth - 1, atMost: 3))
        case 6: return .drawing(attributes(&random), shapes(&random, depth: depth - 1))
        case 7 where isAsync: return .awaited(trees(&random, depth: depth - 1, atMost: 3))
        case 8 where isAsync: return .stream(trees(&random, depth: depth - 1, atMost: 3))
        default:
            return .element(
                random.number(0...(Paired.count - 1)),
                attributes(&random),
                random.chance(20) ? attributes(&random) : [],
                trees(&random, depth: depth - 1, atMost: 4)
            )
        }
    }

    mutating func shapes(_ random: inout Random, depth: Int) -> [Tree] {
        (0..<random.number(0...3)).map { _ in
            if random.chance(15) { return .text(text(&random)) }
            let tag = random.number(0...(depth > 0 ? 3 : 2))
            return .shape(tag, attributes(&random), tag == 3 ? shapes(&random, depth: depth - 1) : [])
        }
    }

    mutating func deep(_ random: inout Random) -> Tree {
        var tree = Tree.text(text(&random))
        for _ in 0..<random.number(50...300) {
            tree = .element(random.number(0...(Paired.count - 1)), attributes(&random), [], [tree])
        }
        return tree
    }
}
