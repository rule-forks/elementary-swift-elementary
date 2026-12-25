/// Pages written by hand, for the cases a random page reaches seldom.
enum ByHand {
    static let pages: [[Tree]] = [
        [],
        [.element(0, [], [], [])],
        [.text("")],
        [.element(0, [.id("")], [], [.text("")]), .empty(2, [.custom("alt", "", 0), .custom("title", nil, 0)])],
        [.element(7, [], [], [.text("a < b && c > d </script>"), .raw("x = \"</div>\";")])],
        [.element(8, [], [], [.text("a > b { content: \"&\" }"), .raw("</style>")])],
        [.element(5, [], [], [.text("\n\n  a\n  b\n"), .element(2, [], [], [.text("c\r\nd")])])],
        [.element(6, [], [], [.text("\n</textarea>&amp;")])],
        [.comment("-->"), .comment(""), .comment("<!-- a -- b")],
        (0..<8).map { .empty($0, [.one("a"), .one("b"), .classes(["c", "d"])]) },
        [
            .element(
                0,
                [.style("a:b"), .styles([Attribute.Pair(key: "color", value: "red")]), .style("c:d")],
                [.classes([]), .one("z"), .custom("class", "y", 1), .custom("id", "1", 2), .custom("id", "2", 2)],
                []
            )
        ],
        [.drawing([.id("s")], [.shape(0, [], []), .shape(3, [], [.shape(1, [.id("c")], []), .text("<&>\"'")])])],
        [.text(String(repeating: "é👨‍👩‍👧 & ", count: 5000))],
        (0..<5000).map { .element(4, [.data("n", String($0))], [], [.text(String($0))]) },
        [(0..<500).reduce(Tree.text("deepest")) { tree, _ in .element(0, [], [], [tree]) }],
        [.awaited([.awaited([.text("a"), .stream([.text("b"), .stream([])])]), .element(1, [], [], [.awaited([])])])],
    ]
}
