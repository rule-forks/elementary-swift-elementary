import Elementary

Same(
    make: { random in Page(&random) },
    show: { page in page.text },
    causes: [
        ("an empty attribute value", { page in page.mapValues { $0.isEmpty ? "v" : $0 } }),
        (
            "angle brackets in an attribute value",
            { page in page.mapValues { $0.replacing("<", with: "(").replacing(">", with: ")") } }
        ),
    ],
    operations: [
        ("render", { page in page.isAsync ? "async content: not rendered without waiting" : page.render() }),
        ("renderAsync", { page in try waited { try await page.renderAsync() } }),
        ("chunks of 1", { page in try waited { try await page.chunked(1) } }),
        ("chunks of 7", { page in try waited { try await page.chunked(7) } }),
        ("chunks of 64", { page in try waited { try await page.chunked(64) } }),
        ("chunks of 1024", { page in try waited { try await page.chunked(1024) } }),
        ("chunks of 1000000", { page in try waited { try await page.chunked(1_000_000) } }),
    ]
).run()
