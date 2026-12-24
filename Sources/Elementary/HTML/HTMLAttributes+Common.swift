// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

extension HTMLAttribute where Tag == HTMLTag.meta {
    public struct Name: Sendable, ExpressibleByStringLiteral {
        let value: String

        init(value: String) {
            self.value = value
        }

        public init(stringLiteral value: String) {
            self.value = value
        }

        public static let author = Name(value: "author")
        public static let description = Name(value: "description")
        public static let keywords = Name(value: "keywords")
        public static let viewport = Name(value: "viewport")
    }

    public static func name(_ name: Name) -> Self {
        HTMLAttribute(name: "name", value: name.value)
    }

    public static func content(_ value: String) -> Self {
        HTMLAttribute(name: "content", value: value)
    }

    public static func property(_ value: String) -> Self {
        HTMLAttribute(name: "property", value: value)
    }
}

extension HTMLAttribute where Tag == HTMLTag.link {
    public struct As: Sendable, ExpressibleByStringLiteral {
        let value: String

        init(value: String) {
            self.value = value
        }

        public init(stringLiteral value: String) {
            self.value = value
        }

        public static let audio = As(value: "audio")
        public static let document = As(value: "document")
        public static let embed = As(value: "embed")
        public static let fetch = As(value: "fetch")
        public static let font = As(value: "font")
        public static let image = As(value: "image")
        public static let object = As(value: "object")
        public static let script = As(value: "script")
        public static let style = As(value: "style")
        public static let track = As(value: "track")
        public static let video = As(value: "video")
        public static let worker = As(value: "worker")
        public static let author = As(value: "author")
    }

    public static func `as`(_ value: As) -> Self {
        HTMLAttribute(name: "as", value: value.value)
    }
}

extension HTMLAttribute where Tag == HTMLTag.button {
    public struct ButtonType: Sendable {
        let value: String

        public static let submit = ButtonType(value: "submit")
        public static let reset = ButtonType(value: "reset")
        public static let button = ButtonType(value: "button")
    }

    public static func type(_ value: ButtonType) -> Self {
        HTMLAttribute(name: "type", value: value.value)
    }
}

extension HTMLTrait.Attributes {
    public protocol href {}
}

extension HTMLTag.a: HTMLTrait.Attributes.href {}
extension HTMLTag.area: HTMLTrait.Attributes.href {}
extension HTMLTag.base: HTMLTrait.Attributes.href {}
extension HTMLTag.link: HTMLTrait.Attributes.href {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.href {
    public static func href(_ value: String) -> Self {
        HTMLAttribute(name: "href", value: value)
    }
}

extension HTMLTrait.Attributes {
    public protocol src {}
}

extension HTMLTag.audio: HTMLTrait.Attributes.src {}
extension HTMLTag.embed: HTMLTrait.Attributes.src {}
extension HTMLTag.iframe: HTMLTrait.Attributes.src {}
extension HTMLTag.img: HTMLTrait.Attributes.src {}
extension HTMLTag.input: HTMLTrait.Attributes.src {}
extension HTMLTag.script: HTMLTrait.Attributes.src {}
extension HTMLTag.source: HTMLTrait.Attributes.src {}
extension HTMLTag.track: HTMLTrait.Attributes.src {}
extension HTMLTag.video: HTMLTrait.Attributes.src {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.src {
    public static func src(_ url: String) -> Self {
        HTMLAttribute(name: "src", value: url)
    }
}

extension HTMLTrait.Attributes {
    public protocol target {}
}

extension HTMLTag.a: HTMLTrait.Attributes.target {}
extension HTMLTag.area: HTMLTrait.Attributes.target {}
extension HTMLTag.base: HTMLTrait.Attributes.target {}
extension HTMLTag.form: HTMLTrait.Attributes.target {}

extension HTMLAttributeValue {
    public struct Target: ExpressibleByStringLiteral, RawRepresentable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var blank: Self { "_blank" }
        public static var parent: Self { "_parent" }
        public static var `self`: Self { "_self" }
        public static var top: Self { "_top" }
    }
}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.target {
    public static func target(_ target: HTMLAttributeValue.Target) -> Self {
        HTMLAttribute(name: "target", value: target)
    }
}

extension HTMLTrait.Attributes {
    public protocol charset {}
}

extension HTMLTag.meta: HTMLTrait.Attributes.charset {}
extension HTMLTag.script: HTMLTrait.Attributes.charset {}

extension HTMLAttributeValue {
    public struct CharacterSet: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var utf8: Self { "UTF-8" }
    }
}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.charset {
    public static func charset(_ value: HTMLAttributeValue.CharacterSet) -> Self {
        HTMLAttribute(name: "charset", value: value)
    }
}

extension HTMLTrait.Attributes {
    public protocol rel {}
}

extension HTMLTag.a: HTMLTrait.Attributes.rel {}
extension HTMLTag.area: HTMLTrait.Attributes.rel {}
extension HTMLTag.link: HTMLTrait.Attributes.rel {}
extension HTMLTag.form: HTMLTrait.Attributes.rel {}

extension HTMLAttributeValue {
    public struct Relationship: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var icon: Self { "icon" }
        public static var stylesheet: Self { "stylesheet" }
        public static var preload: Self { "preload" }
        public static var canonical: Self { "canonical" }
    }
}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.rel {
    public static func rel(_ value: HTMLAttributeValue.Relationship) -> Self {
        HTMLAttribute(name: "rel", value: value)
    }
}

extension HTMLTrait.Attributes {
    public protocol required {}
}

extension HTMLTag.input: HTMLTrait.Attributes.required {}
extension HTMLTag.select: HTMLTrait.Attributes.required {}
extension HTMLTag.textarea: HTMLTrait.Attributes.required {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.required {
    public static var required: Self {
        HTMLAttribute(name: "required", value: nil)
    }
}

extension HTMLTrait.Attributes {
    public protocol disabled {}
}

extension HTMLTag.button: HTMLTrait.Attributes.disabled {}
extension HTMLTag.fieldset: HTMLTrait.Attributes.disabled {}
extension HTMLTag.input: HTMLTrait.Attributes.disabled {}
extension HTMLTag.optgroup: HTMLTrait.Attributes.disabled {}
extension HTMLTag.option: HTMLTrait.Attributes.disabled {}
extension HTMLTag.select: HTMLTrait.Attributes.disabled {}
extension HTMLTag.textarea: HTMLTrait.Attributes.disabled {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.disabled {
    public static var disabled: Self {
        HTMLAttribute(name: "disabled", value: nil)
    }
}

extension HTMLTrait.Attributes {
    public protocol autocomplete {}
}

extension HTMLTag.form: HTMLTrait.Attributes.autocomplete {}
extension HTMLTag.input: HTMLTrait.Attributes.autocomplete {}
extension HTMLTag.select: HTMLTrait.Attributes.autocomplete {}
extension HTMLTag.textarea: HTMLTrait.Attributes.autocomplete {}

extension HTMLAttributeValue {
    public struct AutoComplete: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var on: Self { "on" }
        public static var off: Self { "off" }
    }
}

extension HTMLAttribute where Tag == HTMLTag.img {
    public static func alt(_ value: String) -> Self {
        HTMLAttribute(name: "alt", value: value)
    }
}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.autocomplete {
    public static func autocomplete(_ value: HTMLAttributeValue.AutoComplete) -> Self {
        HTMLAttribute(name: "autocomplete", value: value)
    }
}

extension HTMLTrait.Attributes {
    public protocol label {}
}

extension HTMLTag.optgroup: HTMLTrait.Attributes.label {}
extension HTMLTag.option: HTMLTrait.Attributes.label {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.label {
    public static func label(_ value: String) -> Self {
        HTMLAttribute(name: "label", value: value)
    }
}

extension HTMLTrait.Attributes {
    public protocol form {}
}

extension HTMLTag.button: HTMLTrait.Attributes.form {}
extension HTMLTag.fieldset: HTMLTrait.Attributes.form {}
extension HTMLTag.input: HTMLTrait.Attributes.form {}
extension HTMLTag.label: HTMLTrait.Attributes.form {}
extension HTMLTag.option: HTMLTrait.Attributes.form {}
extension HTMLTag.select: HTMLTrait.Attributes.form {}
extension HTMLTag.textarea: HTMLTrait.Attributes.form {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.form {
    public static func form(_ id: String) -> Self {
        HTMLAttribute(name: "form", value: id)
    }
}

extension HTMLTrait.Attributes {
    public protocol name {}
}

extension HTMLTag.button: HTMLTrait.Attributes.name {}
extension HTMLTag.fieldset: HTMLTrait.Attributes.name {}
extension HTMLTag.form: HTMLTrait.Attributes.name {}
extension HTMLTag.iframe: HTMLTrait.Attributes.name {}
extension HTMLTag.input: HTMLTrait.Attributes.name {}
extension HTMLTag.select: HTMLTrait.Attributes.name {}
extension HTMLTag.slot: HTMLTrait.Attributes.name {}
extension HTMLTag.textarea: HTMLTrait.Attributes.name {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.name {
    public static func name(_ value: String) -> Self {
        HTMLAttribute(name: "name", value: value)
    }
}

extension HTMLTrait.Attributes {
    public protocol crossorigin {}
}

extension HTMLTag.script: HTMLTrait.Attributes.crossorigin {}
extension HTMLTag.link: HTMLTrait.Attributes.crossorigin {}

extension HTMLAttributeValue {
    public struct CrossOrigin: Sendable, Equatable {
        let value: String

        public static var anonymous: Self { .init(value: "anonymous") }
        public static var useCredentials: Self { .init(value: "use-credentials") }
    }
}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.crossorigin {
    public static func crossorigin(_ type: HTMLAttributeValue.CrossOrigin) -> Self {
        HTMLAttribute(name: "crossorigin", value: type.value)
    }
}

extension HTMLTrait.Attributes {
    public protocol integrity {}
}

extension HTMLTag.script: HTMLTrait.Attributes.integrity {}
extension HTMLTag.link: HTMLTrait.Attributes.integrity {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.integrity {
    public static func integrity(_ value: String) -> Self {
        HTMLAttribute(name: "integrity", value: value)
    }
}

extension HTMLTrait.Attributes {
    public protocol referrerpolicy {}
}

extension HTMLTag.script: HTMLTrait.Attributes.referrerpolicy {}
extension HTMLTag.link: HTMLTrait.Attributes.referrerpolicy {}

extension HTMLAttributeValue {
    public struct ReferrerPolicy: Sendable, Equatable {
        let value: String

        public static var noReferrer: Self { .init(value: "no-referrer") }
        public static var noReferrerWhenDowngrade: Self { .init(value: "no-referrer-when-downgrade") }
        public static var origin: Self { .init(value: "origin") }
        public static var originWhenCrossOrigin: Self { .init(value: "origin-when-cross-origin") }
        public static var sameOrigin: Self { .init(value: "same-origin") }
        public static var strictOrigin: Self { .init(value: "strict-origin") }
        public static var strictOriginWhenCrossOrigin: Self { .init(value: "strict-origin-when-cross-origin") }
        public static var unsafeUrl: Self { .init(value: "unsafe-url") }
    }
}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.referrerpolicy {
    public static func referrerPolicy(_ type: HTMLAttributeValue.ReferrerPolicy) -> Self {
        HTMLAttribute(name: "referrerpolicy", value: type.value)
    }
}

extension HTMLTrait.Attributes {
    public protocol dimensions {}
}

extension HTMLTag.canvas: HTMLTrait.Attributes.dimensions {}
extension HTMLTag.embed: HTMLTrait.Attributes.dimensions {}
extension HTMLTag.iframe: HTMLTrait.Attributes.dimensions {}
extension HTMLTag.img: HTMLTrait.Attributes.dimensions {}
extension HTMLTag.input: HTMLTrait.Attributes.dimensions {}
extension HTMLTag.object: HTMLTrait.Attributes.dimensions {}
extension HTMLTag.video: HTMLTrait.Attributes.dimensions {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.dimensions {
    public static func width(_ value: Int) -> Self {
        HTMLAttribute(name: "width", value: "\(value)")
    }

    public static func height(_ value: Int) -> Self {
        HTMLAttribute(name: "height", value: "\(value)")
    }
}

extension HTMLAttribute where Tag == HTMLTag.form {
    public struct Method: Sendable, Equatable {
        let value: String

        public static var get: Self { .init(value: "get") }
        public static var post: Self { .init(value: "post") }
    }

    public static func action(_ url: String) -> Self {
        HTMLAttribute(name: "action", value: url)
    }

    public struct EncodingType: Sendable, Equatable {
        let value: String

        public static var urlEncoded: Self { .init(value: "application/x-www-form-urlencoded") }
        public static var multipartFormData: Self { .init(value: "multipart/form-data") }
        public static var textPlain: Self { .init(value: "text/plain") }
    }

    public static func method(_ method: Method) -> Self {
        HTMLAttribute(name: "method", value: method.value)
    }

    public static func enctype(_ type: EncodingType) -> Self {
        HTMLAttribute(name: "enctype", value: type.value)
    }

    public static var novalidate: Self {
        HTMLAttribute(name: "novalidate", value: nil)
    }
}

extension HTMLAttribute where Tag == HTMLTag.input {
    public struct InputType: Sendable, Equatable {
        let value: String

        public static var button: Self { .init(value: "button") }
        public static var checkbox: Self { .init(value: "checkbox") }
        public static var color: Self { .init(value: "color") }
        public static var date: Self { .init(value: "date") }
        public static var datetimeLocal: Self { .init(value: "datetime-local") }
        public static var email: Self { .init(value: "email") }
        public static var file: Self { .init(value: "file") }
        public static var hidden: Self { .init(value: "hidden") }
        public static var image: Self { .init(value: "image") }
        public static var month: Self { .init(value: "month") }
        public static var number: Self { .init(value: "number") }
        public static var password: Self { .init(value: "password") }
        public static var radio: Self { .init(value: "radio") }
        public static var range: Self { .init(value: "range") }
        public static var reset: Self { .init(value: "reset") }
        public static var search: Self { .init(value: "search") }
        public static var submit: Self { .init(value: "submit") }
        public static var tel: Self { .init(value: "tel") }
        public static var text: Self { .init(value: "text") }
        public static var time: Self { .init(value: "time") }
        public static var url: Self { .init(value: "url") }
        public static var week: Self { .init(value: "week") }
    }

    public struct Accept: Sendable, Equatable, ExpressibleByStringLiteral {
        let value: String

        public init(stringLiteral value: String) {
            self.value = value
        }
    }

    public struct Step: Sendable, Equatable {
        let value: String

        public static var any: Self { .init(value: "any") }
    }

    public static func type(_ type: InputType) -> Self {
        HTMLAttribute(name: "type", value: type.value)
    }

    public static func value(_ value: String) -> Self {
        HTMLAttribute(name: "value", value: value)
    }

    public static var checked: Self {
        HTMLAttribute(name: "checked", value: nil)
    }

    public static func accept(_ type: Accept) -> Self {
        HTMLAttribute(name: "accept", value: type.value)
    }

    public static func min(_ value: Int) -> Self {
        HTMLAttribute(name: "min", value: "\(value)")
    }

    public static func min(_ value: Double) -> Self {
        HTMLAttribute(name: "min", value: "\(value)")
    }

    public static func min(_ value: String) -> Self {
        HTMLAttribute(name: "min", value: value)
    }

    public static func max(_ value: Int) -> Self {
        HTMLAttribute(name: "max", value: "\(value)")
    }

    public static func max(_ value: Double) -> Self {
        HTMLAttribute(name: "max", value: "\(value)")
    }

    public static func max(_ value: String) -> Self {
        HTMLAttribute(name: "max", value: value)
    }

    public static func step(_ value: Int) -> Self {
        HTMLAttribute(name: "step", value: "\(value)")
    }

    public static func step(_ value: Double) -> Self {
        HTMLAttribute(name: "step", value: "\(value)")
    }

    public static func step(_ value: Step) -> Self {
        HTMLAttribute(name: "step", value: value.value)
    }

    public static func pattern(_ value: String) -> Self {
        HTMLAttribute(name: "pattern", value: value)
    }

    public static func list(_ id: String) -> Self {
        HTMLAttribute(name: "list", value: id)
    }
}

extension HTMLAttribute where Tag == HTMLTag.label {
    public static func `for`(_ id: String) -> Self {
        HTMLAttribute(name: "for", value: id)
    }
}

extension HTMLAttribute where Tag == HTMLTag.option {
    public static func value(_ value: String) -> Self {
        HTMLAttribute(name: "value", value: value)
    }

    public static var selected: Self {
        HTMLAttribute(name: "selected", value: nil)
    }
}

extension HTMLAttribute where Tag == HTMLTag.script {
    public struct ScriptType: Sendable, ExpressibleByStringLiteral {
        let value: String

        init(value: String) {
            self.value = value
        }

        public init(stringLiteral value: String) {
            self.value = value
        }

        public static var importmap: Self { .init(value: "importmap") }
        public static var module: Self { .init(value: "module") }
        public static var speculationrules: Self { .init(value: "speculationrules") }
    }

    public static func type(_ type: ScriptType) -> Self {
        HTMLAttribute(name: "type", value: type.value)
    }

    public static var async: Self {
        HTMLAttribute(name: "async", value: nil)
    }

    public static var `defer`: Self {
        HTMLAttribute(name: "defer", value: nil)
    }

    public static var nomodule: Self {
        HTMLAttribute(name: "nomodule", value: nil)
    }
}

extension HTMLTrait.Attributes {
    public protocol placeholder {}
}

extension HTMLTag.input: HTMLTrait.Attributes.placeholder {}
extension HTMLTag.textarea: HTMLTrait.Attributes.placeholder {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.placeholder {
    public static func placeholder(_ value: String) -> Self {
        HTMLAttribute(name: "placeholder", value: value)
    }
}

extension HTMLTrait.Attributes {
    public protocol readonly {}
}

extension HTMLTag.input: HTMLTrait.Attributes.readonly {}
extension HTMLTag.textarea: HTMLTrait.Attributes.readonly {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.readonly {
    public static var readonly: Self {
        HTMLAttribute(name: "readonly", value: nil)
    }
}

extension HTMLTrait.Attributes {
    public protocol multiple {}
}

extension HTMLTag.input: HTMLTrait.Attributes.multiple {}
extension HTMLTag.select: HTMLTrait.Attributes.multiple {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.multiple {
    public static var multiple: Self {
        HTMLAttribute(name: "multiple", value: nil)
    }
}

extension HTMLTrait.Attributes {
    public protocol size {}
}

extension HTMLTag.input: HTMLTrait.Attributes.size {}
extension HTMLTag.select: HTMLTrait.Attributes.size {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.size {
    public static func size(_ value: Int) -> Self {
        HTMLAttribute(name: "size", value: "\(value)")
    }
}

extension HTMLTrait.Attributes {
    public protocol textLength {}
}

extension HTMLTag.input: HTMLTrait.Attributes.textLength {}
extension HTMLTag.textarea: HTMLTrait.Attributes.textLength {}

extension HTMLAttribute where Tag: HTMLTrait.Attributes.textLength {
    public static func minlength(_ value: Int) -> Self {
        HTMLAttribute(name: "minlength", value: "\(value)")
    }

    public static func maxlength(_ value: Int) -> Self {
        HTMLAttribute(name: "maxlength", value: "\(value)")
    }
}

extension HTMLAttribute where Tag == HTMLTag.textarea {
    public struct Wrap: Sendable, Equatable {
        let value: String

        public static var hard: Self { .init(value: "hard") }
        public static var soft: Self { .init(value: "soft") }
    }

    public static func rows(_ value: Int) -> Self {
        HTMLAttribute(name: "rows", value: "\(value)")
    }

    public static func cols(_ value: Int) -> Self {
        HTMLAttribute(name: "cols", value: "\(value)")
    }

    public static func wrap(_ wrap: Wrap) -> Self {
        HTMLAttribute(name: "wrap", value: wrap.value)
    }
}

extension HTMLAttribute where Tag == HTMLTag.meter {
    public static func value(_ value: Int) -> Self {
        HTMLAttribute(name: "value", value: "\(value)")
    }

    public static func value(_ value: Double) -> Self {
        HTMLAttribute(name: "value", value: "\(value)")
    }

    public static func min(_ value: Int) -> Self {
        HTMLAttribute(name: "min", value: "\(value)")
    }

    public static func min(_ value: Double) -> Self {
        HTMLAttribute(name: "min", value: "\(value)")
    }

    public static func max(_ value: Int) -> Self {
        HTMLAttribute(name: "max", value: "\(value)")
    }

    public static func max(_ value: Double) -> Self {
        HTMLAttribute(name: "max", value: "\(value)")
    }

    public static func low(_ value: Int) -> Self {
        HTMLAttribute(name: "low", value: "\(value)")
    }

    public static func low(_ value: Double) -> Self {
        HTMLAttribute(name: "low", value: "\(value)")
    }

    public static func high(_ value: Int) -> Self {
        HTMLAttribute(name: "high", value: "\(value)")
    }

    public static func high(_ value: Double) -> Self {
        HTMLAttribute(name: "high", value: "\(value)")
    }

    public static func optimum(_ value: Int) -> Self {
        HTMLAttribute(name: "optimum", value: "\(value)")
    }

    public static func optimum(_ value: Double) -> Self {
        HTMLAttribute(name: "optimum", value: "\(value)")
    }
}

extension HTMLAttribute where Tag == HTMLTag.progress {
    public static func value(_ value: Int) -> Self {
        HTMLAttribute(name: "value", value: "\(value)")
    }

    public static func value(_ value: Double) -> Self {
        HTMLAttribute(name: "value", value: "\(value)")
    }

    public static func max(_ value: Int) -> Self {
        HTMLAttribute(name: "max", value: "\(value)")
    }

    public static func max(_ value: Double) -> Self {
        HTMLAttribute(name: "max", value: "\(value)")
    }
}

extension HTMLAttribute where Tag == HTMLTag.th {
    public struct Scope: Sendable, Equatable {
        let value: String

        public static var col: Self { .init(value: "col") }
        public static var row: Self { .init(value: "row") }
        public static var colgroup: Self { .init(value: "colgroup") }
        public static var rowgroup: Self { .init(value: "rowgroup") }
    }

    public static func scope(_ scope: Scope) -> Self {
        HTMLAttribute(name: "scope", value: scope.value)
    }
}
