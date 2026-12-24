// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public enum HTMLAttributeValue {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.Global {
    public static func title(_ value: String) -> Self {
        HTMLAttribute(name: "title", value: value)
    }

    public static func lang(_ value: String) -> Self {
        HTMLAttribute(name: "lang", value: value)
    }

    public static var hidden: Self {
        HTMLAttribute(name: "hidden", value: nil)
    }

    public static func tabindex(_ index: Int) -> Self {
        HTMLAttribute(name: "tabindex", value: "\(index)")
    }

    public static var popover: Self {
        HTMLAttribute(name: "popover", value: nil)
    }

    public static func popover(_ popover: HTMLAttributeValue.Popover) -> Self {
        HTMLAttribute(name: "popover", value: popover.value)
    }

    public static var inert: Self {
        HTMLAttribute(name: "inert", value: nil)
    }

    public static func contenteditable(_ value: HTMLAttributeValue.ContentEditable) -> Self {
        HTMLAttribute(name: "contenteditable", value: value.value)
    }

    public static func draggable(_ value: HTMLAttributeValue.Draggable) -> Self {
        HTMLAttribute(name: "draggable", value: value.value)
    }

    public static func `is`(_ value: String) -> Self {
        HTMLAttribute(name: "is", value: value)
    }

    public static func slot(_ value: String) -> Self {
        HTMLAttribute(name: "slot", value: value)
    }

    public static var autofocus: Self {
        HTMLAttribute(name: "autofocus", value: nil)
    }

    public static func dir(_ value: HTMLAttributeValue.Direction) -> Self {
        HTMLAttribute(name: "dir", value: value.value)
    }
}

extension HTMLAttributeValue {
    public struct Direction: Sendable {
        let value: String

        public static var ltr: Self { .init(value: "ltr") }
        public static var rtl: Self { .init(value: "rtl") }
        public static var auto: Self { .init(value: "auto") }
    }
}

extension HTMLAttributeValue {
    public struct ContentEditable: Sendable {
        let value: String

        public static var `true`: Self { .init(value: "true") }
        public static var `false`: Self { .init(value: "false") }
        public static var plaintextOnly: Self { .init(value: "plaintext-only") }
    }
}

extension HTMLAttributeValue {
    public struct Popover: Sendable {
        let value: String

        public static var auto: Self { .init(value: "auto") }
        public static var hint: Self { .init(value: "hint") }
        public static var manual: Self { .init(value: "manual") }
    }
}

extension HTMLAttributeValue {
    public struct Draggable: Sendable {
        let value: String

        public static var `true`: Self { .init(value: "true") }
        public static var `false`: Self { .init(value: "false") }
    }
}

extension HTMLAttributeValue {
    public typealias Role = MarkupAttributeValue.Role
}
