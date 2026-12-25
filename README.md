# elementary-swift-elementary

Building this package gives a work under the AGPL 3.0 (`LICENSE`) or under rule.codes' commercial licence, sold at https://rule.codes.

A fork of `elementary-swift/elementary`. Not affiliated with `elementary-swift`.

The API of [elementary](https://github.com/elementary-swift/elementary) 0.9.0, a library for writing HTML pages in Swift, over the writer of rule.codes' [html](https://github.com/rule-codes/html).

Code that is written against elementary builds against this package when its manifest changes the lines below. The module is still `Elementary`, and its public API is the original's. The text it writes differs in the few places listed under *What differs*.

| elementary's name | What gives it here |
|---|---|
| `render()`, `renderAsync()`, `render(into:chunkSize:)` and `renderFormatted()`: tags, escaping, indentation | `HTML.Context` of rule.codes' [html](https://github.com/rule-codes/html) |
| `_SendableAnyHTMLBox`, for a page that is not `Sendable` | `Ownership.Slot` of rule.codes' [ownership](https://github.com/rule-codes/ownership) |
| `HTML`, `HTMLDocument`, `ContentBuilder`, the elements, the attributes and how they merge, `SVG`, `ForEach`, `AsyncContent`, `AsyncForEach` and `TaskLocalValue` | elementary's code: its views, tags and attributes are types of its own, which its users name |

```swift
// elementary's package
.package(url: "https://github.com/elementary-swift/elementary", from: "0.9.0")
.product(name: "Elementary", package: "elementary")

// This fork
.package(url: "https://github.com/rule-forks/elementary-swift-elementary", branch: "main")
.product(name: "Elementary", package: "elementary-swift-elementary")
```

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, so the `package:` name changes in every product the manifest takes from it. Where another dependency still takes `https://github.com/elementary-swift/elementary`, the root package also sets a mirror, and SwiftPM fetches this fork in its place:

```sh
swift package config set-mirror --original https://github.com/elementary-swift/elementary --mirror https://github.com/rule-forks/elementary-swift-elementary
```

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for Linux and for macOS, iOS, tvOS, watchOS and visionOS 27.

No rule.codes package depends on this one.

## How the output differs

A browser reads the compact text of both the same way. A test that compares text can see the differences listed below.

An attribute whose value is empty is written as its name alone: `<img alt>` where elementary writes `<img alt="">`. HTML gives both the same empty value.

The indented text of `renderFormatted()` is written in one pass, and whitespace is added only beside a block. So the first text or inline element of a block stays on the line of the block's tag, where elementary moves it to a line of its own once a block follows. Lines inside a text are not indented again, so the text in a `pre` stays as it was written; elementary indents it.

The test `Tests/Same Input` gives both libraries the same pages from a stated seed (`rule codes fork input`) and compares the text of `render()`, `renderAsync()` and chunks of several sizes byte for byte.

## What differs from elementary

- input `an empty attribute value`: written as the name alone, the same value to a parser and shorter.
- input `angle brackets in an attribute value`: written as `&lt;` and `&gt;`, as the HTML standard writes them.
- test `ElementaryTests.AttributeRenderingTests.testEscapesAttributeValues()`: `<` and `>` in an attribute value are written as `&lt;` and `&gt;`, as the HTML standard now writes them, so that a value cannot be read as a tag when a page is parsed twice. elementary leaves them as they are.
- test `ElementaryTests.FormatedRenderingTests.testFormatsAttributes()`: the first text stays beside the tag.
- test `ElementaryTests.FormatedRenderingTests.testFormatsLineBreaks()`: the lines of a text are not indented.
- test `ElementaryTests.FormatedRenderingTests.testFormatsMixed()`: the first text stays beside the tag.
- test `ElementaryTests.FormatedRenderingTests.testFormatsMixedContextInBlock()`: the first comment stays beside the tag.
- test `ElementaryTests.FormatedRenderingTests.testFormatsUnpairedTags()`: the first text stays beside the tag.
- test `ElementaryTests.FormatedRenderingTests.testManyUnpairedTags()`: the first inline element stays beside the tag.

## License

This package's own code is under AGPL 3.0 only, in `LICENSE`. rule.codes sells a commercial licence for it at https://rule.codes. The names, the tests in `Tests/ElementaryTests` and the code marked above as elementary's are elementary's, under the Apache License 2.0 in `LICENSE-APACHE`. Each file that comes from elementary says that it was changed.
