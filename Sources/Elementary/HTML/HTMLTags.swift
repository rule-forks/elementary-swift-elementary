// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public enum HTMLTag {}

public enum HTMLTrait {
    public enum Attributes {}
    public protocol Paired: HTMLTagDefinition, Attributes.Global {}
    public protocol Unpaired: HTMLTagDefinition, Attributes.Global {}
    public protocol RenderedInline {}
}

extension HTMLTrait.Attributes {
    public protocol Global: MarkupTrait.AllowsAttributes {}
}

extension HTMLTag {
    public enum html: HTMLTrait.Paired { public static let name = "html" }
    public enum head: HTMLTrait.Paired { public static let name = "head" }
    public enum title: HTMLTrait.Paired { public static let name = "title" }
    public enum body: HTMLTrait.Paired { public static let name = "body" }
    public enum h1: HTMLTrait.Paired { public static let name = "h1" }
    public enum h2: HTMLTrait.Paired { public static let name = "h2" }
    public enum h3: HTMLTrait.Paired { public static let name = "h3" }
    public enum h4: HTMLTrait.Paired { public static let name = "h4" }
    public enum h5: HTMLTrait.Paired { public static let name = "h5" }
    public enum h6: HTMLTrait.Paired { public static let name = "h6" }
    public enum p: HTMLTrait.Paired { public static let name = "p" }
    public enum br: HTMLTrait.Unpaired { public static let name = "br" }
    public enum hr: HTMLTrait.Unpaired { public static let name = "hr" }

    public enum abbr: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "abbr" }
    public enum address: HTMLTrait.Paired { public static let name = "address" }
    public enum b: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "b" }
    public enum bdi: HTMLTrait.Paired { public static let name = "bdi" }
    public enum bdo: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "bdo" }
    public enum blockquote: HTMLTrait.Paired { public static let name = "blockquote" }
    public enum cite: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "cite" }
    public enum code: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "code" }
    public enum del: HTMLTrait.Paired { public static let name = "del" }
    public enum dfn: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "dfn" }
    public enum em: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "em" }
    public enum i: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "i" }
    public enum ins: HTMLTrait.Paired { public static let name = "ins" }
    public enum kbd: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "kbd" }
    public enum mark: HTMLTrait.Paired { public static let name = "mark" }
    public enum meter: HTMLTrait.Paired { public static let name = "meter" }
    public enum pre: HTMLTrait.Paired { public static let name = "pre" }
    public enum progress: HTMLTrait.Paired { public static let name = "progress" }
    public enum q: HTMLTrait.Paired { public static let name = "q" }
    public enum rp: HTMLTrait.Paired { public static let name = "rp" }
    public enum rt: HTMLTrait.Paired { public static let name = "rt" }
    public enum ruby: HTMLTrait.Paired { public static let name = "ruby" }
    public enum s: HTMLTrait.Paired { public static let name = "s" }
    public enum samp: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "samp" }
    public enum small: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "small" }
    public enum strong: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "strong" }
    public enum sub: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "sub" }
    public enum sup: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "sup" }
    public enum template: HTMLTrait.Paired { public static let name = "template" }
    public enum slot: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "slot" }
    public enum time: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "time" }
    public enum u: HTMLTrait.Paired { public static let name = "u" }
    public enum wbr: HTMLTrait.Unpaired { public static let name = "wbr" }

    public enum form: HTMLTrait.Paired { public static let name = "form" }
    public enum input: HTMLTrait.Unpaired { public static let name = "input" }
    public enum textarea: HTMLTrait.Paired { public static let name = "textarea" }
    public enum button: HTMLTrait.Paired { public static let name = "button" }
    public enum select: HTMLTrait.Paired { public static let name = "select" }
    public enum optgroup: HTMLTrait.Paired { public static let name = "optgroup" }
    public enum option: HTMLTrait.Paired { public static let name = "option" }
    public enum label: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "label" }
    public enum fieldset: HTMLTrait.Paired { public static let name = "fieldset" }
    public enum legend: HTMLTrait.Paired { public static let name = "legend" }
    public enum datalist: HTMLTrait.Paired { public static let name = "datalist" }
    public enum output: HTMLTrait.Paired { public static let name = "output" }

    public enum iframe: HTMLTrait.Paired { public static let name = "iframe" }

    public enum img: HTMLTrait.Unpaired { public static let name = "img" }
    public enum map: HTMLTrait.Paired { public static let name = "map" }
    public enum area: HTMLTrait.Unpaired { public static let name = "area" }
    public enum canvas: HTMLTrait.Paired { public static let name = "canvas" }
    public enum figcaption: HTMLTrait.Paired { public static let name = "figcaption" }
    public enum figure: HTMLTrait.Paired { public static let name = "figure" }
    public enum picture: HTMLTrait.Paired { public static let name = "picture" }
    @available(*, deprecated)
    public enum svg: HTMLTrait.Paired { public static let name = "svg" }

    public enum audio: HTMLTrait.Paired { public static let name = "audio" }
    public enum source: HTMLTrait.Unpaired { public static let name = "source" }
    public enum track: HTMLTrait.Unpaired { public static let name = "track" }
    public enum video: HTMLTrait.Paired { public static let name = "video" }

    // swift-format-ignore: DontRepeatTypeInStaticProperties
    public enum a: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "a" }
    public enum link: HTMLTrait.Unpaired { public static let name = "link" }
    public enum nav: HTMLTrait.Paired { public static let name = "nav" }

    public enum menu: HTMLTrait.Paired { public static let name = "menu" }
    public enum ul: HTMLTrait.Paired { public static let name = "ul" }
    public enum ol: HTMLTrait.Paired { public static let name = "ol" }
    public enum li: HTMLTrait.Paired { public static let name = "li" }
    public enum dl: HTMLTrait.Paired { public static let name = "dl" }
    public enum dt: HTMLTrait.Paired { public static let name = "dt" }
    public enum dd: HTMLTrait.Paired { public static let name = "dd" }

    public enum table: HTMLTrait.Paired { public static let name = "table" }
    public enum caption: HTMLTrait.Paired { public static let name = "caption" }
    public enum th: HTMLTrait.Paired { public static let name = "th" }
    public enum tr: HTMLTrait.Paired { public static let name = "tr" }
    public enum td: HTMLTrait.Paired { public static let name = "td" }
    public enum thead: HTMLTrait.Paired { public static let name = "thead" }
    public enum tbody: HTMLTrait.Paired { public static let name = "tbody" }
    public enum tfoot: HTMLTrait.Paired { public static let name = "tfoot" }
    public enum col: HTMLTrait.Unpaired { public static let name = "col" }
    public enum colgroup: HTMLTrait.Paired { public static let name = "colgroup" }

    public enum style: HTMLTrait.Paired { public static let name = "style" }
    public enum div: HTMLTrait.Paired { public static let name = "div" }
    public enum span: HTMLTrait.Paired, HTMLTrait.RenderedInline { public static let name = "span" }
    public enum header: HTMLTrait.Paired { public static let name = "header" }
    public enum hgroup: HTMLTrait.Paired { public static let name = "hgroup" }
    public enum footer: HTMLTrait.Paired { public static let name = "footer" }
    public enum main: HTMLTrait.Paired { public static let name = "main" }
    public enum section: HTMLTrait.Paired { public static let name = "section" }
    public enum article: HTMLTrait.Paired { public static let name = "article" }
    public enum aside: HTMLTrait.Paired { public static let name = "aside" }
    public enum details: HTMLTrait.Paired { public static let name = "details" }
    public enum dialog: HTMLTrait.Paired { public static let name = "dialog" }
    public enum summary: HTMLTrait.Paired { public static let name = "summary" }
    public enum data: HTMLTrait.Paired { public static let name = "data" }

    public enum meta: HTMLTrait.Unpaired { public static let name = "meta" }
    public enum base: HTMLTrait.Unpaired { public static let name = "base" }

    public enum script: HTMLTrait.Paired { public static let name = "script" }
    public enum noscript: HTMLTrait.Paired { public static let name = "noscript" }
    public enum embed: HTMLTrait.Unpaired { public static let name = "embed" }
    public enum object: HTMLTrait.Paired { public static let name = "object" }
    public enum param: HTMLTrait.Unpaired { public static let name = "param" }
}
