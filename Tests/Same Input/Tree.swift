indirect enum Tree: Sendable {
    case element(Int, [Attribute], [Attribute], [Tree])
    case empty(Int, [Attribute])
    case wrapped([Attribute], [Tree])
    case drawing([Attribute], [Tree])
    case shape(Int, [Attribute], [Tree])
    case text(String)
    case raw(String)
    case comment(String)
    case awaited([Tree])
    case stream([Tree])

    func mapValues(_ change: (String) -> String) -> Tree {
        func each(_ attributes: [Attribute]) -> [Attribute] { attributes.map { $0.mapValues(change) } }
        func all(_ trees: [Tree]) -> [Tree] { trees.map { $0.mapValues(change) } }
        return switch self {
        case .element(let tag, let first, let later, let children): .element(tag, each(first), each(later), all(children))
        case .empty(let tag, let attributes): .empty(tag, each(attributes))
        case .wrapped(let attributes, let children): .wrapped(each(attributes), all(children))
        case .drawing(let attributes, let children): .drawing(each(attributes), all(children))
        case .shape(let tag, let attributes, let children): .shape(tag, each(attributes), all(children))
        case .text, .raw, .comment: self
        case .awaited(let children): .awaited(all(children))
        case .stream(let children): .stream(all(children))
        }
    }
}
