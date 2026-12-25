import Elementary

enum Attribute: Sendable {
    case custom(String, String?, Int)
    case id(String)
    case data(String, String)
    case one(String)
    case classes([String])
    case style(String)
    case styles([Pair])

    struct Pair: Sendable {
        var key: String
        var value: String
    }

    func mapValues(_ change: (String) -> String) -> Attribute {
        switch self {
        case .custom(let name, let value, let merge): .custom(name, value.map(change), merge)
        case .id(let value): .id(change(value))
        case .data(let name, let value): .data(name, change(value))
        case .one(let value): .one(change(value))
        case .classes(let values): .classes(values.isEmpty ? [change("")] : values.map(change))
        case .style(let value): .style(change(value))
        case .styles(let pairs):
            .styles(
                (pairs.isEmpty ? [Pair(key: "k", value: "")] : pairs).map {
                    Pair(key: change($0.key), value: change($0.value))
                }
            )
        }
    }

    func made<Tag: HTMLTrait.Attributes.Global>(for tag: Tag.Type) -> HTMLAttribute<Tag> {
        switch self {
        case .custom(let name, let value, let merge):
            HTMLAttribute(
                name: name,
                value: value,
                mergedBy: merge == 0 ? .replacing : merge == 1 ? .ignoring : .appending(separatedBy: ", ")
            )

        case .id(let value): .id(value)

        case .data(let name, let value): .data(name, value: value)

        case .one(let value): .class(value)

        case .classes(let values): .class(values)

        case .style(let value): .style(value)

        case .styles(let pairs): .style(pairs.map { (key: $0.key, value: $0.value) })
        }
    }

    var named: (name: String, value: String?) {
        switch self {
        case .custom(let name, let value, _): (name, value)
        case .id(let value), .one(let value), .style(let value): ("d", value)
        case .data(let name, let value): ("data-\(name)", value)
        case .classes(let values): ("class", values.joined(separator: " "))
        case .styles(let pairs): ("style", pairs.map(\.value).joined())
        }
    }

    func drawn<Tag: SVGTagDefinition>(for tag: Tag.Type) -> SVGAttribute<Tag> {
        SVGAttribute(name: named.name, value: named.value)
    }
}
