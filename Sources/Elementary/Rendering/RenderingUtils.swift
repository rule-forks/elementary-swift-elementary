// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

#if !hasFeature(Embedded)
    extension _RenderingContext {
        @inline(__always)
        @usableFromInline
        func assertNoAttributes(_ type: (some _Renderable).Type) {
            #if hasFeature(Embedded)
                assert(attributes.isEmpty, "Attributes are not supported")
            #else
                assert(attributes.isEmpty, "Attributes are not supported on \(type)")
            #endif
        }

        @inline(__always)
        @usableFromInline
        func assertionFailureNoAsyncContext(_ type: (some _Renderable).Type) {
            #if hasFeature(Embedded)
                assertionFailure("Cannot render async content in a synchronous context, please use .render(into:) or .renderAsync() instead.")
            #else
                let message = "Cannot render \(type) in a synchronous context, please use .render(into:) or .renderAsync() instead."
                print("Elementary rendering error: \(message)")

                assertionFailure(message)
            #endif
        }
    }
#endif
