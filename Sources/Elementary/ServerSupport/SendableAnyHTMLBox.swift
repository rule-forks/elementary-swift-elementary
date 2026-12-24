// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

#if !hasFeature(Embedded)
    import Ownership

    @available(iOS 18, *)
    public struct _SendableAnyHTMLBox: Sendable {
        var storage: Storage

        enum Storage {
            case sendable(any HTML & Sendable)
            case once(Ownership.Slot<any HTML>)
        }

        public init(_ html: any HTML & Sendable) {
            storage = .sendable(html)
        }

        @available(macOS 15, *)
        public init(_ html: sending any HTML) {
            storage = .once(Ownership.Slot(html))
        }

        public consuming func tryTake() -> sending (any HTML)? {
            switch storage {
            case .sendable(let html):
                return html
            case .once(let slot):
                return slot.take()
            }
        }
    }
#endif
