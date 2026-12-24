// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

public enum SVGAttributeValue {}

extension SVGAttributeValue {
    public static let xmlNamespace = "http://www.w3.org/2000/svg"

    public struct Length: ExpressibleByStringLiteral, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral, Sendable, Equatable {
        public let value: String

        public init(_ value: String) {
            self.value = value
        }

        public init(_ value: Int) {
            self.value = "\(value)"
        }

        public init(_ value: Double) {
            self.value = "\(value)"
        }

        public init(stringLiteral value: String) {
            self.value = value
        }

        public init(integerLiteral value: Int) {
            self.value = "\(value)"
        }

        public init(floatLiteral value: Double) {
            self.value = "\(value)"
        }

        public static func px(_ value: Int) -> Self {
            .init("\(value)px")
        }

        public static func px(_ value: Double) -> Self {
            .init("\(value)px")
        }

        public static func percent(_ value: Int) -> Self {
            .init("\(value)%")
        }

        public static func percent(_ value: Double) -> Self {
            .init("\(value)%")
        }
    }
}

extension SVGAttributeValue {
    public struct Number: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral, Sendable, Equatable {
        public let value: String

        public init(_ value: Int) {
            self.value = "\(value)"
        }

        public init(_ value: Double) {
            self.value = "\(value)"
        }

        public init(integerLiteral value: Int) {
            self.value = "\(value)"
        }

        public init(floatLiteral value: Double) {
            self.value = "\(value)"
        }
    }
}

extension SVGAttributeValue {
    public struct Paint: ExpressibleByStringLiteral, Sendable, Equatable {
        public let value: String

        public init(_ value: String) {
            self.value = value
        }

        public init(stringLiteral value: String) {
            self.value = value
        }

        public static var none: Self { .init("none") }
    }
}

extension SVGAttributeValue {
    public struct FillRule: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var nonzero: Self { "nonzero" }
        public static var evenodd: Self { "evenodd" }
    }
}

extension SVGAttributeValue {
    public struct LineCap: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var butt: Self { "butt" }
        public static var round: Self { "round" }
        public static var square: Self { "square" }
    }
}

extension SVGAttributeValue {
    public struct LineJoin: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var miter: Self { "miter" }
        public static var round: Self { "round" }
        public static var bevel: Self { "bevel" }
        public static var arcs: Self { "arcs" }
        public static var miterClip: Self { "miter-clip" }
    }
}

extension SVGAttributeValue {
    public struct CoordinateSystem: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var userSpaceOnUse: Self { "userSpaceOnUse" }
        public static var objectBoundingBox: Self { "objectBoundingBox" }
    }
}

extension SVGAttributeValue {
    public struct SpreadMethod: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var pad: Self { "pad" }
        public static var reflect: Self { "reflect" }
        public static var `repeat`: Self { "repeat" }
    }
}

extension SVGAttributeValue {
    public struct MaskType: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var alpha: Self { "alpha" }
        public static var luminance: Self { "luminance" }
    }
}

extension SVGAttributeValue {
    public struct MarkerUnits: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var strokeWidth: Self { "strokeWidth" }
        public static var userSpaceOnUse: Self { "userSpaceOnUse" }
    }
}

extension SVGAttributeValue {
    public struct Orient: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var auto: Self { "auto" }
        public static var autoStartReverse: Self { "auto-start-reverse" }
    }
}

extension SVGAttributeValue {
    public struct Target: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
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

extension SVGAttributeValue {
    public struct TextPathMethod: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var align: Self { "align" }
        public static var stretch: Self { "stretch" }
    }
}

extension SVGAttributeValue {
    public struct TextPathSpacing: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var auto: Self { "auto" }
        public static var exact: Self { "exact" }
    }
}

extension SVGAttributeValue {
    public struct PreserveAspectRatio: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
        public struct MeetOrSlice: ExpressibleByStringLiteral, RawRepresentable, Sendable, Equatable {
            public let rawValue: String

            public init(rawValue: String) {
                self.rawValue = rawValue
            }

            public init(stringLiteral value: String) {
                rawValue = value
            }

            public static var meet: Self { "meet" }
            public static var slice: Self { "slice" }
        }

        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            rawValue = value
        }

        public static var none: Self { "none" }

        public static func xMinYMin(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMinYMin", meetOrSlice) }
        public static func xMidYMin(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMidYMin", meetOrSlice) }
        public static func xMaxYMin(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMaxYMin", meetOrSlice) }
        public static func xMinYMid(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMinYMid", meetOrSlice) }
        public static func xMidYMid(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMidYMid", meetOrSlice) }
        public static func xMaxYMid(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMaxYMid", meetOrSlice) }
        public static func xMinYMax(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMinYMax", meetOrSlice) }
        public static func xMidYMax(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMidYMax", meetOrSlice) }
        public static func xMaxYMax(_ meetOrSlice: MeetOrSlice? = nil) -> Self { .alignment("xMaxYMax", meetOrSlice) }

        private static func alignment(_ alignment: String, _ meetOrSlice: MeetOrSlice?) -> Self {
            guard let meetOrSlice else { return .init(rawValue: alignment) }
            return meetOrSlice.after(alignment)
        }
    }
}

extension SVGAttributeValue.PreserveAspectRatio.MeetOrSlice {
    fileprivate func after(_ alignment: String) -> SVGAttributeValue.PreserveAspectRatio {
        .init(rawValue: "\(alignment) \(rawValue)")
    }
}
