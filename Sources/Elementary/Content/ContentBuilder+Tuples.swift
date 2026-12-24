// Changed by rule.codes from elementary 0.9.0 (Apache License 2.0, LICENSE-APACHE).

extension ContentBuilder {
    @inlinable
    public static func buildBlock<V0, V1>(_ v0: consuming V0, _ v1: consuming V1) -> _TupleContent2<V0, V1> {
        _TupleContent2(v0: v0, v1: v1)
    }

    @inlinable
    public static func buildBlock<V0, V1, V2>(_ v0: consuming V0, _ v1: consuming V1, _ v2: consuming V2) -> _TupleContent3<V0, V1, V2> {
        _TupleContent3(v0: v0, v1: v1, v2: v2)
    }

    @inlinable
    public static func buildBlock<V0, V1, V2, V3>(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3
    ) -> _TupleContent4<V0, V1, V2, V3> {
        _TupleContent4(v0: v0, v1: v1, v2: v2, v3: v3)
    }

    @inlinable
    public static func buildBlock<V0, V1, V2, V3, V4>(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3,
        _ v4: consuming V4
    ) -> _TupleContent5<V0, V1, V2, V3, V4> {
        _TupleContent5(v0: v0, v1: v1, v2: v2, v3: v3, v4: v4)
    }

    @inlinable
    public static func buildBlock<V0, V1, V2, V3, V4, V5>(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3,
        _ v4: consuming V4,
        _ v5: consuming V5
    ) -> _TupleContent6<V0, V1, V2, V3, V4, V5> {
        _TupleContent6(v0: v0, v1: v1, v2: v2, v3: v3, v4: v4, v5: v5)
    }

    @inlinable
    public static func buildBlock<V0, V1, V2, V3, V4, V5, V6>(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3,
        _ v4: consuming V4,
        _ v5: consuming V5,
        _ v6: consuming V6
    ) -> _TupleContent2<_TupleContent6<V0, V1, V2, V3, V4, V5>, V6> {
        .init(v0: .init(v0: v0, v1: v1, v2: v2, v3: v3, v4: v4, v5: v5), v1: v6)
    }

    @inlinable
    public static func buildBlock<V0, V1, V2, V3, V4, V5, V6, V7>(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3,
        _ v4: consuming V4,
        _ v5: consuming V5,
        _ v6: consuming V6,
        _ v7: consuming V7
    ) -> _TupleContent2<_TupleContent6<V0, V1, V2, V3, V4, V5>, _TupleContent2<V6, V7>> {
        .init(v0: .init(v0: v0, v1: v1, v2: v2, v3: v3, v4: v4, v5: v5), v1: .init(v0: v6, v1: v7))
    }

    @inlinable
    public static func buildBlock<V0, V1, V2, V3, V4, V5, V6, V7, V8>(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3,
        _ v4: consuming V4,
        _ v5: consuming V5,
        _ v6: consuming V6,
        _ v7: consuming V7,
        _ v8: consuming V8
    ) -> _TupleContent2<_TupleContent6<V0, V1, V2, V3, V4, V5>, _TupleContent3<V6, V7, V8>> {
        .init(v0: .init(v0: v0, v1: v1, v2: v2, v3: v3, v4: v4, v5: v5), v1: .init(v0: v6, v1: v7, v2: v8))
    }

    @inlinable
    public static func buildBlock<V0, V1, V2, V3, V4, V5, V6, V7, V8, V9>(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3,
        _ v4: consuming V4,
        _ v5: consuming V5,
        _ v6: consuming V6,
        _ v7: consuming V7,
        _ v8: consuming V8,
        _ v9: consuming V9
    ) -> _TupleContent2<_TupleContent6<V0, V1, V2, V3, V4, V5>, _TupleContent4<V6, V7, V8, V9>> {
        .init(v0: .init(v0: v0, v1: v1, v2: v2, v3: v3, v4: v4, v5: v5), v1: .init(v0: v6, v1: v7, v2: v8, v3: v9))
    }

    @inlinable
    public static func buildBlock<V0, V1, V2, V3, V4, V5, V6, V7, V8, V9, V10>(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3,
        _ v4: consuming V4,
        _ v5: consuming V5,
        _ v6: consuming V6,
        _ v7: consuming V7,
        _ v8: consuming V8,
        _ v9: consuming V9,
        _ v10: consuming V10
    ) -> _TupleContent2<_TupleContent6<V0, V1, V2, V3, V4, V5>, _TupleContent5<V6, V7, V8, V9, V10>> {
        .init(v0: .init(v0: v0, v1: v1, v2: v2, v3: v3, v4: v4, v5: v5), v1: .init(v0: v6, v1: v7, v2: v8, v3: v9, v4: v10))
    }

    @inlinable
    public static func buildBlock<
        V0,
        V1,
        V2,
        V3,
        V4,
        V5,
        V6,
        V7,
        V8,
        V9,
        V10,
        V11
    >(
        _ v0: consuming V0,
        _ v1: consuming V1,
        _ v2: consuming V2,
        _ v3: consuming V3,
        _ v4: consuming V4,
        _ v5: consuming V5,
        _ v6: consuming V6,
        _ v7: consuming V7,
        _ v8: consuming V8,
        _ v9: consuming V9,
        _ v10: consuming V10,
        _ v11: consuming V11
    ) -> _TupleContent2<_TupleContent6<V0, V1, V2, V3, V4, V5>, _TupleContent6<V6, V7, V8, V9, V10, V11>> {
        .init(v0: .init(v0: v0, v1: v1, v2: v2, v3: v3, v4: v4, v5: v5), v1: .init(v0: v6, v1: v7, v2: v8, v3: v9, v4: v10, v5: v11))
    }

    #if !hasFeature(Embedded)
        @inlinable
        @available(iOS 17, *)
        public static func buildBlock<each Content>(_ content: repeat each Content) -> _TupleContent<repeat each Content> {
            _TupleContent(repeat each content)
        }
    #endif
}

extension _TupleContent2: Sendable where V0: Sendable, V1: Sendable {}
public struct _TupleContent2<V0, V1> {
    public let v0: V0
    public let v1: V1

    @inlinable
    public init(v0: V0, v1: V1) {
        self.v0 = v0
        self.v1 = v1
    }
}

extension _TupleContent3: Sendable where V0: Sendable, V1: Sendable, V2: Sendable {}
public struct _TupleContent3<V0, V1, V2> {
    public let v0: V0
    public let v1: V1
    public let v2: V2

    @inlinable
    public init(v0: V0, v1: V1, v2: V2) {
        self.v0 = v0
        self.v1 = v1
        self.v2 = v2
    }
}

extension _TupleContent4: Sendable where V0: Sendable, V1: Sendable, V2: Sendable, V3: Sendable {}
public struct _TupleContent4<V0, V1, V2, V3> {
    public let v0: V0
    public let v1: V1
    public let v2: V2
    public let v3: V3

    @inlinable
    public init(v0: V0, v1: V1, v2: V2, v3: V3) {
        self.v0 = v0
        self.v1 = v1
        self.v2 = v2
        self.v3 = v3
    }
}

extension _TupleContent5: Sendable where V0: Sendable, V1: Sendable, V2: Sendable, V3: Sendable, V4: Sendable {}
public struct _TupleContent5<V0, V1, V2, V3, V4> {
    public let v0: V0
    public let v1: V1
    public let v2: V2
    public let v3: V3
    public let v4: V4

    @inlinable
    public init(v0: V0, v1: V1, v2: V2, v3: V3, v4: V4) {
        self.v0 = v0
        self.v1 = v1
        self.v2 = v2
        self.v3 = v3
        self.v4 = v4
    }
}

extension _TupleContent6: Sendable where V0: Sendable, V1: Sendable, V2: Sendable, V3: Sendable, V4: Sendable, V5: Sendable {}
public struct _TupleContent6<V0, V1, V2, V3, V4, V5> {
    public let v0: V0
    public let v1: V1
    public let v2: V2
    public let v3: V3
    public let v4: V4
    public let v5: V5

    @inlinable
    public init(v0: V0, v1: V1, v2: V2, v3: V3, v4: V4, v5: V5) {
        self.v0 = v0
        self.v1 = v1
        self.v2 = v2
        self.v3 = v3
        self.v4 = v4
        self.v5 = v5
    }
}

#if !hasFeature(Embedded)
    @available(iOS 17, *)
    extension _TupleContent: Sendable where repeat each Child: Sendable {}

    @available(iOS 17, *)
    public struct _TupleContent<each Child> {
        public let value: (repeat each Child)

        @inlinable
        public init(_ value: repeat each Child) {
            self.value = (repeat each value)
        }
    }

#endif

@available(*, deprecated, renamed: "_TupleContent2")
public typealias _HTMLTuple2<V0, V1> = _TupleContent2<V0, V1>

@available(*, deprecated, renamed: "_TupleContent3")
public typealias _HTMLTuple3<V0, V1, V2> = _TupleContent3<V0, V1, V2>

@available(*, deprecated, renamed: "_TupleContent4")
public typealias _HTMLTuple4<V0, V1, V2, V3> = _TupleContent4<V0, V1, V2, V3>

@available(*, deprecated, renamed: "_TupleContent5")
public typealias _HTMLTuple5<V0, V1, V2, V3, V4> = _TupleContent5<V0, V1, V2, V3, V4>

@available(*, deprecated, renamed: "_TupleContent6")
public typealias _HTMLTuple6<V0, V1, V2, V3, V4, V5> = _TupleContent6<V0, V1, V2, V3, V4, V5>

#if !hasFeature(Embedded)
    @available(iOS 17, *)
    @available(*, deprecated, renamed: "_TupleContent")
    public typealias _HTMLTuple<each Child> = _TupleContent<repeat each Child>
#endif
