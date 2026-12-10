;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "074af364-d012-730f-355a-65eb17ccb0a3")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 630204, e => {
    "use strict";
    var t = e.i(422957),
        r = e.i(371847),
        n = e.i(652447),
        o = "u" > typeof document ? r.useLayoutEffect : function() {};

    function i(e, t) {
        let r, n, o;
        if (e === t) return !0;
        if (typeof e != typeof t) return !1;
        if ("function" == typeof e && e.toString() === t.toString()) return !0;
        if (e && t && "object" == typeof e) {
            if (Array.isArray(e)) {
                if ((r = e.length) !== t.length) return !1;
                for (n = r; 0 != n--;)
                    if (!i(e[n], t[n])) return !1;
                return !0
            }
            if ((r = (o = Object.keys(e)).length) !== Object.keys(t).length) return !1;
            for (n = r; 0 != n--;)
                if (!({}).hasOwnProperty.call(t, o[n])) return !1;
            for (n = r; 0 != n--;) {
                let r = o[n];
                if (("_owner" !== r || !e.$$typeof) && !i(e[r], t[r])) return !1
            }
            return !0
        }
        return e != e && t != t
    }

    function a(e) {
        return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
    }

    function l(e, t) {
        let r = a(e);
        return Math.round(t * r) / r
    }

    function s(e) {
        let t = r.useRef(e);
        return o(() => {
            t.current = e
        }), t
    }
    e.s(["arrow", 0, (e, r) => ({
        name: "arrow",
        options: e,
        fn(r) {
            let {
                element: n,
                padding: o
            } = "function" == typeof e ? e(r) : e;
            return n && ({}).hasOwnProperty.call(n, "current") ? null != n.current ? (0, t.arrow)({
                element: n.current,
                padding: o
            }).fn(r) : {} : n ? (0, t.arrow)({
                element: n,
                padding: o
            }).fn(r) : {}
        },
        options: [e, r]
    }), "flip", 0, (e, r) => ({
        ...(0, t.flip)(e),
        options: [e, r]
    }), "hide", 0, (e, r) => ({
        ...(0, t.hide)(e),
        options: [e, r]
    }), "limitShift", 0, (e, r) => ({
        ...(0, t.limitShift)(e),
        options: [e, r]
    }), "offset", 0, (e, r) => ({
        ...(0, t.offset)(e),
        options: [e, r]
    }), "shift", 0, (e, r) => ({
        ...(0, t.shift)(e),
        options: [e, r]
    }), "size", 0, (e, r) => ({
        ...(0, t.size)(e),
        options: [e, r]
    }), "useFloating", 0, function(e) {
        void 0 === e && (e = {});
        let {
            placement: u = "bottom",
            strategy: c = "absolute",
            middleware: d = [],
            platform: f,
            elements: {
                reference: p,
                floating: m
            } = {},
            transform: h = !0,
            whileElementsMounted: g,
            open: y
        } = e, [x, v] = r.useState({
            x: 0,
            y: 0,
            strategy: c,
            placement: u,
            middlewareData: {},
            isPositioned: !1
        }), [w, b] = r.useState(d);
        i(w, d) || b(d);
        let [E, C] = r.useState(null), [R, A] = r.useState(null), N = r.useCallback(e => {
            e !== j.current && (j.current = e, C(e))
        }, []), T = r.useCallback(e => {
            e !== O.current && (O.current = e, A(e))
        }, []), P = p || E, S = m || R, j = r.useRef(null), O = r.useRef(null), L = r.useRef(x), M = null != g, k = s(g), $ = s(f), I = s(y), H = r.useCallback(() => {
            if (!j.current || !O.current) return;
            let e = {
                placement: u,
                strategy: c,
                middleware: w
            };
            $.current && (e.platform = $.current), (0, t.computePosition)(j.current, O.current, e).then(e => {
                let t = {
                    ...e,
                    isPositioned: !1 !== I.current
                };
                _.current && !i(L.current, t) && (L.current = t, n.flushSync(() => {
                    v(t)
                }))
            })
        }, [w, u, c, $, I]);
        o(() => {
            !1 === y && L.current.isPositioned && (L.current.isPositioned = !1, v(e => ({
                ...e,
                isPositioned: !1
            })))
        }, [y]);
        let _ = r.useRef(!1);
        o(() => (_.current = !0, () => {
            _.current = !1
        }), []), o(() => {
            if (P && (j.current = P), S && (O.current = S), P && S) {
                if (k.current) return k.current(P, S, H);
                H()
            }
        }, [P, S, H, k, M]);
        let D = r.useMemo(() => ({
                reference: j,
                floating: O,
                setReference: N,
                setFloating: T
            }), [N, T]),
            z = r.useMemo(() => ({
                reference: P,
                floating: S
            }), [P, S]),
            B = r.useMemo(() => {
                let e = {
                    position: c,
                    left: 0,
                    top: 0
                };
                if (!z.floating) return e;
                let t = l(z.floating, x.x),
                    r = l(z.floating, x.y);
                return h ? {
                    ...e,
                    transform: "translate(" + t + "px, " + r + "px)",
                    ...a(z.floating) >= 1.5 && {
                        willChange: "transform"
                    }
                } : {
                    position: c,
                    left: t,
                    top: r
                }
            }, [c, h, z.floating, x.x, x.y]);
        return r.useMemo(() => ({
            ...x,
            update: H,
            refs: D,
            elements: z,
            floatingStyles: B
        }), [x, H, D, z, B])
    }])
}, 555876, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(630204),
        n = e.i(422957),
        o = e.i(158051),
        i = e.i(809804),
        a = t.forwardRef((e, t) => {
            let {
                children: r,
                width: n = 10,
                height: a = 5,
                ...l
            } = e;
            return (0, i.jsx)(o.Primitive.svg, {
                ...l,
                ref: t,
                width: n,
                height: a,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? r : (0, i.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            })
        });
    a.displayName = "Arrow";
    var l = e.i(922353),
        s = e.i(9413),
        u = e.i(488248),
        c = e.i(18731),
        d = e.i(570391),
        f = "Popper",
        [p, m] = (0, s.createContextScope)(f),
        [h, g] = p(f),
        y = e => {
            let {
                __scopePopper: r,
                children: n
            } = e, [o, a] = t.useState(null);
            return (0, i.jsx)(h, {
                scope: r,
                anchor: o,
                onAnchorChange: a,
                children: n
            })
        };
    y.displayName = f;
    var x = "PopperAnchor",
        v = t.forwardRef((e, r) => {
            let {
                __scopePopper: n,
                virtualRef: a,
                ...s
            } = e, u = g(x, n), c = t.useRef(null), d = (0, l.useComposedRefs)(r, c);
            return t.useEffect(() => {
                u.onAnchorChange(a?.current || c.current)
            }), a ? null : (0, i.jsx)(o.Primitive.div, {
                ...s,
                ref: d
            })
        });
    v.displayName = x;
    var w = "PopperContent",
        [b, E] = p(w),
        C = t.forwardRef((e, a) => {
            let {
                __scopePopper: s,
                side: f = "bottom",
                sideOffset: p = 0,
                align: m = "center",
                alignOffset: h = 0,
                arrowPadding: y = 0,
                avoidCollisions: x = !0,
                collisionBoundary: v = [],
                collisionPadding: E = 0,
                sticky: C = "partial",
                hideWhenDetached: R = !1,
                updatePositionStrategy: A = "optimized",
                onPlaced: N,
                ...j
            } = e, O = g(w, s), [L, M] = t.useState(null), k = (0, l.useComposedRefs)(a, e => M(e)), [$, I] = t.useState(null), H = (0, d.useSize)($), _ = H?.width ?? 0, D = H?.height ?? 0, z = "number" == typeof E ? E : {
                top: 0,
                right: 0,
                bottom: 0,
                left: 0,
                ...E
            }, B = Array.isArray(v) ? v : [v], F = B.length > 0, U = {
                padding: z,
                boundary: B.filter(T),
                altBoundary: F
            }, {
                refs: W,
                floatingStyles: Y,
                placement: X,
                isPositioned: V,
                middlewareData: K
            } = (0, r.useFloating)({
                strategy: "fixed",
                placement: f + ("center" !== m ? "-" + m : ""),
                whileElementsMounted: function() {
                    for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                    return (0, n.autoUpdate)(...t, {
                        animationFrame: "always" === A
                    })
                },
                elements: {
                    reference: O.anchor
                },
                middleware: [(0, r.offset)({
                    mainAxis: p + D,
                    alignmentAxis: h
                }), x && (0, r.shift)({
                    mainAxis: !0,
                    crossAxis: !1,
                    limiter: "partial" === C ? (0, r.limitShift)() : void 0,
                    ...U
                }), x && (0, r.flip)({
                    ...U
                }), (0, r.size)({
                    ...U,
                    apply: e => {
                        let {
                            elements: t,
                            rects: r,
                            availableWidth: n,
                            availableHeight: o
                        } = e, {
                            width: i,
                            height: a
                        } = r.reference, l = t.floating.style;
                        l.setProperty("--radix-popper-available-width", `${n}px`), l.setProperty("--radix-popper-available-height", `${o}px`), l.setProperty("--radix-popper-anchor-width", `${i}px`), l.setProperty("--radix-popper-anchor-height", `${a}px`)
                    }
                }), $ && (0, r.arrow)({
                    element: $,
                    padding: y
                }), P({
                    arrowWidth: _,
                    arrowHeight: D
                }), R && (0, r.hide)({
                    strategy: "referenceHidden",
                    ...U
                })]
            }), [Z, q] = S(X), G = (0, u.useCallbackRef)(N);
            (0, c.useLayoutEffect)(() => {
                V && G?.()
            }, [V, G]);
            let J = K.arrow?.x,
                Q = K.arrow?.y,
                ee = K.arrow?.centerOffset !== 0,
                [et, er] = t.useState();
            return (0, c.useLayoutEffect)(() => {
                L && er(window.getComputedStyle(L).zIndex)
            }, [L]), (0, i.jsx)("div", {
                ref: W.setFloating,
                "data-radix-popper-content-wrapper": "",
                style: {
                    ...Y,
                    transform: V ? Y.transform : "translate(0, -200%)",
                    minWidth: "max-content",
                    zIndex: et,
                    "--radix-popper-transform-origin": [K.transformOrigin?.x, K.transformOrigin?.y].join(" "),
                    ...K.hide?.referenceHidden && {
                        visibility: "hidden",
                        pointerEvents: "none"
                    }
                },
                dir: e.dir,
                children: (0, i.jsx)(b, {
                    scope: s,
                    placedSide: Z,
                    onArrowChange: I,
                    arrowX: J,
                    arrowY: Q,
                    shouldHideArrow: ee,
                    children: (0, i.jsx)(o.Primitive.div, {
                        "data-side": Z,
                        "data-align": q,
                        ...j,
                        ref: k,
                        style: {
                            ...j.style,
                            animation: V ? void 0 : "none"
                        }
                    })
                })
            })
        });
    C.displayName = w;
    var R = "PopperArrow",
        A = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        N = t.forwardRef(function(e, t) {
            let {
                __scopePopper: r,
                ...n
            } = e, o = E(R, r), l = A[o.placedSide];
            return (0, i.jsx)("span", {
                ref: o.onArrowChange,
                style: {
                    position: "absolute",
                    left: o.arrowX,
                    top: o.arrowY,
                    [l]: 0,
                    transformOrigin: {
                        top: "",
                        right: "0 0",
                        bottom: "center 0",
                        left: "100% 0"
                    } [o.placedSide],
                    transform: {
                        top: "translateY(100%)",
                        right: "translateY(50%) rotate(90deg) translateX(-50%)",
                        bottom: "rotate(180deg)",
                        left: "translateY(50%) rotate(-90deg) translateX(50%)"
                    } [o.placedSide],
                    visibility: o.shouldHideArrow ? "hidden" : void 0
                },
                children: (0, i.jsx)(a, {
                    ...n,
                    ref: t,
                    style: {
                        ...n.style,
                        display: "block"
                    }
                })
            })
        });

    function T(e) {
        return null !== e
    }
    N.displayName = R;
    var P = e => ({
        name: "transformOrigin",
        options: e,
        fn(t) {
            let {
                placement: r,
                rects: n,
                middlewareData: o
            } = t, i = o.arrow?.centerOffset !== 0, a = i ? 0 : e.arrowWidth, l = i ? 0 : e.arrowHeight, [s, u] = S(r), c = {
                start: "0%",
                center: "50%",
                end: "100%"
            } [u], d = (o.arrow?.x ?? 0) + a / 2, f = (o.arrow?.y ?? 0) + l / 2, p = "", m = "";
            return "bottom" === s ? (p = i ? c : `${d}px`, m = `${-l}px`) : "top" === s ? (p = i ? c : `${d}px`, m = `${n.floating.height+l}px`) : "right" === s ? (p = `${-l}px`, m = i ? c : `${f}px`) : "left" === s && (p = `${n.floating.width+l}px`, m = i ? c : `${f}px`), {
                data: {
                    x: p,
                    y: m
                }
            }
        }
    });

    function S(e) {
        let [t, r = "center"] = e.split("-");
        return [t, r]
    }
    e.s(["Anchor", 0, v, "Arrow", 0, N, "Content", 0, C, "Root", 0, y, "createPopperScope", 0, m], 555876)
}, 939302, 596863, 508189, 130659, 185450, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);

    function n(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function o() {
        for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
        return e => {
            let r = !1,
                o = t.map(t => {
                    let o = n(t, e);
                    return r || "function" != typeof o || (r = !0), o
                });
            if (r) return () => {
                for (let e = 0; e < o.length; e++) {
                    let r = o[e];
                    "function" == typeof r ? r() : n(t[e], null)
                }
            }
        }
    }
    e.s(["Beak", 0, function(e) {
        let {
            className: n
        } = e;
        return r.default.createElement("svg", {
            xmlns: "http://www.w3.org/2000/svg",
            width: "13",
            height: "6",
            viewBox: "0 0 13 6",
            fill: "none",
            className: (0, t.default)("block", n),
            style: {
                marginTop: -1
            }
        }, r.default.createElement("path", {
            d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
            fill: "currentColor"
        }))
    }], 939302), e.s(["composeRefs", 0, o, "useComposedRefs", 0, function() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return r.useCallback(o(...t), t)
    }], 596863);
    var i = e.i(809804);
    e.s(["createContextScope", 0, function(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
            n = [],
            o = () => {
                let t = n.map(e => r.createContext(e));
                return function(n) {
                    let o = n?.[e] || t;
                    return r.useMemo(() => ({
                        [`__scope${e}`]: {
                            ...n,
                            [e]: o
                        }
                    }), [n, o])
                }
            };
        return o.scopeName = e, [function(t, o) {
            let a = r.createContext(o),
                l = n.length;
            n = [...n, o];
            let s = t => {
                let {
                    scope: n,
                    children: o,
                    ...s
                } = t, u = n?.[e]?.[l] || a, c = r.useMemo(() => s, Object.values(s));
                return (0, i.jsx)(u.Provider, {
                    value: c,
                    children: o
                })
            };
            return s.displayName = t + "Provider", [s, function(n, i) {
                let s = i?.[e]?.[l] || a,
                    u = r.useContext(s);
                if (u) return u;
                if (void 0 !== o) return o;
                throw Error(`\`${n}\` must be used within \`${t}\``)
            }]
        }, function() {
            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
            let o = t[0];
            if (1 === t.length) return o;
            let i = () => {
                let e = t.map(e => ({
                    useScope: e(),
                    scopeName: e.scopeName
                }));
                return function(t) {
                    let n = e.reduce((e, r) => {
                        let {
                            useScope: n,
                            scopeName: o
                        } = r, i = n(t)[`__scope${o}`];
                        return {
                            ...e,
                            ...i
                        }
                    }, {});
                    return r.useMemo(() => ({
                        [`__scope${o.scopeName}`]: n
                    }), [n])
                }
            };
            return i.scopeName = o.scopeName, i
        }(o, ...t)]
    }], 508189);
    var a = globalThis?.document ? r.useLayoutEffect : () => {};
    e.s(["useLayoutEffect", 0, a], 130659);
    var l = r["useId".toString()] || (() => void 0),
        s = 0;
    e.s(["useId", 0, function(e) {
        let [t, n] = r.useState(l());
        return a(() => {
            e || n(e => e ?? String(s++))
        }, [e]), e || (t ? `radix-${t}` : "")
    }], 185450)
}, 213316, 113302, e => {
    "use strict";
    var t = e.i(254664),
        r = e.i(939302),
        n = e.i(7284),
        o = e.i(371847),
        i = e.i(178896),
        a = e.i(596863),
        l = e.i(508189),
        s = e.i(783660),
        u = e.i(185450),
        c = e.i(630204),
        d = e.i(422957),
        f = e.i(652447),
        p = e.i(809804),
        m = o.forwardRef((e, t) => {
            let {
                children: r,
                ...n
            } = e, i = o.Children.toArray(r), a = i.find(y);
            if (a) {
                let e = a.props.children,
                    r = i.map(t => t !== a ? t : o.Children.count(e) > 1 ? o.Children.only(null) : o.isValidElement(e) ? e.props.children : null);
                return (0, p.jsx)(h, {
                    ...n,
                    ref: t,
                    children: o.isValidElement(e) ? o.cloneElement(e, void 0, r) : null
                })
            }
            return (0, p.jsx)(h, {
                ...n,
                ref: t,
                children: r
            })
        });
    m.displayName = "Slot";
    var h = o.forwardRef((e, t) => {
        let {
            children: r,
            ...n
        } = e;
        if (o.isValidElement(r)) {
            var i;
            let e, l, s = (i = r, (l = (e = Object.getOwnPropertyDescriptor(i.props, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? i.ref : (l = (e = Object.getOwnPropertyDescriptor(i, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? i.props.ref : i.props.ref || i.ref);
            return o.cloneElement(r, {
                ... function(e, t) {
                    let r = {
                        ...t
                    };
                    for (let n in t) {
                        let o = e[n],
                            i = t[n];
                        /^on[A-Z]/.test(n) ? o && i ? r[n] = function() {
                            for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                            i(...t), o(...t)
                        } : o && (r[n] = o) : "style" === n ? r[n] = {
                            ...o,
                            ...i
                        } : "className" === n && (r[n] = [o, i].filter(Boolean).join(" "))
                    }
                    return {
                        ...e,
                        ...r
                    }
                }(n, r.props),
                ref: t ? (0, a.composeRefs)(t, s) : s
            })
        }
        return o.Children.count(r) > 1 ? o.Children.only(null) : null
    });
    h.displayName = "SlotClone";
    var g = e => {
        let {
            children: t
        } = e;
        return (0, p.jsx)(p.Fragment, {
            children: t
        })
    };

    function y(e) {
        return o.isValidElement(e) && e.type === g
    }
    var x = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce((e, t) => {
            let r = o.forwardRef((e, r) => {
                let {
                    asChild: n,
                    ...o
                } = e, i = n ? m : t;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, p.jsx)(i, {
                    ...o,
                    ref: r
                })
            });
            return r.displayName = `Primitive.${t}`, {
                ...e,
                [t]: r
            }
        }, {}),
        v = o.forwardRef((e, t) => {
            let {
                children: r,
                width: n = 10,
                height: o = 5,
                ...i
            } = e;
            return (0, p.jsx)(x.svg, {
                ...i,
                ref: t,
                width: n,
                height: o,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? r : (0, p.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            })
        });

    function w(e) {
        let t = o.useRef(e);
        return o.useEffect(() => {
            t.current = e
        }), o.useMemo(() => function() {
            for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
            return t.current?.(...r)
        }, [])
    }
    v.displayName = "Arrow";
    var b = e.i(130659),
        E = "Popper",
        [C, R] = (0, l.createContextScope)(E),
        [A, N] = C(E),
        T = e => {
            let {
                __scopePopper: t,
                children: r
            } = e, [n, i] = o.useState(null);
            return (0, p.jsx)(A, {
                scope: t,
                anchor: n,
                onAnchorChange: i,
                children: r
            })
        };
    T.displayName = E;
    var P = "PopperAnchor",
        S = o.forwardRef((e, t) => {
            let {
                __scopePopper: r,
                virtualRef: n,
                ...i
            } = e, l = N(P, r), s = o.useRef(null), u = (0, a.useComposedRefs)(t, s);
            return o.useEffect(() => {
                l.onAnchorChange(n?.current || s.current)
            }), n ? null : (0, p.jsx)(x.div, {
                ...i,
                ref: u
            })
        });
    S.displayName = P;
    var j = "PopperContent",
        [O, L] = C(j),
        M = o.forwardRef((e, t) => {
            let {
                __scopePopper: r,
                side: n = "bottom",
                sideOffset: i = 0,
                align: l = "center",
                alignOffset: s = 0,
                arrowPadding: u = 0,
                avoidCollisions: f = !0,
                collisionBoundary: m = [],
                collisionPadding: h = 0,
                sticky: g = "partial",
                hideWhenDetached: y = !1,
                updatePositionStrategy: v = "optimized",
                onPlaced: E,
                ...C
            } = e, R = N(j, r), [A, T] = o.useState(null), P = (0, a.useComposedRefs)(t, e => T(e)), [S, L] = o.useState(null), M = function(e) {
                let [t, r] = o.useState(void 0);
                return (0, b.useLayoutEffect)(() => {
                    if (e) {
                        r({
                            width: e.offsetWidth,
                            height: e.offsetHeight
                        });
                        let t = new ResizeObserver(t => {
                            let n, o;
                            if (!Array.isArray(t) || !t.length) return;
                            let i = t[0];
                            if ("borderBoxSize" in i) {
                                let e = i.borderBoxSize,
                                    t = Array.isArray(e) ? e[0] : e;
                                n = t.inlineSize, o = t.blockSize
                            } else n = e.offsetWidth, o = e.offsetHeight;
                            r({
                                width: n,
                                height: o
                            })
                        });
                        return t.observe(e, {
                            box: "border-box"
                        }), () => t.unobserve(e)
                    }
                    r(void 0)
                }, [e]), t
            }(S), k = M?.width ?? 0, $ = M?.height ?? 0, I = "number" == typeof h ? h : {
                top: 0,
                right: 0,
                bottom: 0,
                left: 0,
                ...h
            }, z = Array.isArray(m) ? m : [m], B = z.length > 0, F = {
                padding: I,
                boundary: z.filter(H),
                altBoundary: B
            }, {
                refs: U,
                floatingStyles: W,
                placement: Y,
                isPositioned: X,
                middlewareData: V
            } = (0, c.useFloating)({
                strategy: "fixed",
                placement: n + ("center" !== l ? "-" + l : ""),
                whileElementsMounted: function() {
                    for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                    return (0, d.autoUpdate)(...t, {
                        animationFrame: "always" === v
                    })
                },
                elements: {
                    reference: R.anchor
                },
                middleware: [(0, c.offset)({
                    mainAxis: i + $,
                    alignmentAxis: s
                }), f && (0, c.shift)({
                    mainAxis: !0,
                    crossAxis: !1,
                    limiter: "partial" === g ? (0, c.limitShift)() : void 0,
                    ...F
                }), f && (0, c.flip)({
                    ...F
                }), (0, c.size)({
                    ...F,
                    apply: e => {
                        let {
                            elements: t,
                            rects: r,
                            availableWidth: n,
                            availableHeight: o
                        } = e, {
                            width: i,
                            height: a
                        } = r.reference, l = t.floating.style;
                        l.setProperty("--radix-popper-available-width", `${n}px`), l.setProperty("--radix-popper-available-height", `${o}px`), l.setProperty("--radix-popper-anchor-width", `${i}px`), l.setProperty("--radix-popper-anchor-height", `${a}px`)
                    }
                }), S && (0, c.arrow)({
                    element: S,
                    padding: u
                }), _({
                    arrowWidth: k,
                    arrowHeight: $
                }), y && (0, c.hide)({
                    strategy: "referenceHidden",
                    ...F
                })]
            }), [K, Z] = D(Y), q = w(E);
            (0, b.useLayoutEffect)(() => {
                X && q?.()
            }, [X, q]);
            let G = V.arrow?.x,
                J = V.arrow?.y,
                Q = V.arrow?.centerOffset !== 0,
                [ee, et] = o.useState();
            return (0, b.useLayoutEffect)(() => {
                A && et(window.getComputedStyle(A).zIndex)
            }, [A]), (0, p.jsx)("div", {
                ref: U.setFloating,
                "data-radix-popper-content-wrapper": "",
                style: {
                    ...W,
                    transform: X ? W.transform : "translate(0, -200%)",
                    minWidth: "max-content",
                    zIndex: ee,
                    "--radix-popper-transform-origin": [V.transformOrigin?.x, V.transformOrigin?.y].join(" "),
                    ...V.hide?.referenceHidden && {
                        visibility: "hidden",
                        pointerEvents: "none"
                    }
                },
                dir: e.dir,
                children: (0, p.jsx)(O, {
                    scope: r,
                    placedSide: K,
                    onArrowChange: L,
                    arrowX: G,
                    arrowY: J,
                    shouldHideArrow: Q,
                    children: (0, p.jsx)(x.div, {
                        "data-side": K,
                        "data-align": Z,
                        ...C,
                        ref: P,
                        style: {
                            ...C.style,
                            animation: X ? void 0 : "none"
                        }
                    })
                })
            })
        });
    M.displayName = j;
    var k = "PopperArrow",
        $ = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        I = o.forwardRef(function(e, t) {
            let {
                __scopePopper: r,
                ...n
            } = e, o = L(k, r), i = $[o.placedSide];
            return (0, p.jsx)("span", {
                ref: o.onArrowChange,
                style: {
                    position: "absolute",
                    left: o.arrowX,
                    top: o.arrowY,
                    [i]: 0,
                    transformOrigin: {
                        top: "",
                        right: "0 0",
                        bottom: "center 0",
                        left: "100% 0"
                    } [o.placedSide],
                    transform: {
                        top: "translateY(100%)",
                        right: "translateY(50%) rotate(90deg) translateX(-50%)",
                        bottom: "rotate(180deg)",
                        left: "translateY(50%) rotate(-90deg) translateX(50%)"
                    } [o.placedSide],
                    visibility: o.shouldHideArrow ? "hidden" : void 0
                },
                children: (0, p.jsx)(v, {
                    ...n,
                    ref: t,
                    style: {
                        ...n.style,
                        display: "block"
                    }
                })
            })
        });

    function H(e) {
        return null !== e
    }
    I.displayName = k;
    var _ = e => ({
        name: "transformOrigin",
        options: e,
        fn(t) {
            let {
                placement: r,
                rects: n,
                middlewareData: o
            } = t, i = o.arrow?.centerOffset !== 0, a = i ? 0 : e.arrowWidth, l = i ? 0 : e.arrowHeight, [s, u] = D(r), c = {
                start: "0%",
                center: "50%",
                end: "100%"
            } [u], d = (o.arrow?.x ?? 0) + a / 2, f = (o.arrow?.y ?? 0) + l / 2, p = "", m = "";
            return "bottom" === s ? (p = i ? c : `${d}px`, m = `${-l}px`) : "top" === s ? (p = i ? c : `${d}px`, m = `${n.floating.height+l}px`) : "right" === s ? (p = `${-l}px`, m = i ? c : `${f}px`) : "left" === s && (p = `${n.floating.width+l}px`, m = i ? c : `${f}px`), {
                data: {
                    x: p,
                    y: m
                }
            }
        }
    });

    function D(e) {
        let [t, r = "center"] = e.split("-");
        return [t, r]
    }
    var z = o.forwardRef((e, t) => {
        let {
            container: r,
            ...n
        } = e, [i, a] = o.useState(!1);
        (0, b.useLayoutEffect)(() => a(!0), []);
        let l = r || i && globalThis?.document?.body;
        return l ? f.default.createPortal((0, p.jsx)(x.div, {
            ...n,
            ref: t
        }), l) : null
    });
    z.displayName = "Portal";
    var B = e => {
        var t;
        let r, n, {
                present: i,
                children: l
            } = e,
            s = function(e) {
                var t, r;
                let [n, i] = o.useState(), a = o.useRef({}), l = o.useRef(e), s = o.useRef("none"), [u, c] = (t = e ? "mounted" : "unmounted", r = {
                    mounted: {
                        UNMOUNT: "unmounted",
                        ANIMATION_OUT: "unmountSuspended"
                    },
                    unmountSuspended: {
                        MOUNT: "mounted",
                        ANIMATION_END: "unmounted"
                    },
                    unmounted: {
                        MOUNT: "mounted"
                    }
                }, o.useReducer((e, t) => r[e][t] ?? e, t));
                return o.useEffect(() => {
                    let e = F(a.current);
                    s.current = "mounted" === u ? e : "none"
                }, [u]), (0, b.useLayoutEffect)(() => {
                    let t = a.current,
                        r = l.current;
                    if (r !== e) {
                        let n = s.current,
                            o = F(t);
                        e ? c("MOUNT") : "none" === o || t?.display === "none" ? c("UNMOUNT") : r && n !== o ? c("ANIMATION_OUT") : c("UNMOUNT"), l.current = e
                    }
                }, [e, c]), (0, b.useLayoutEffect)(() => {
                    if (n) {
                        let e, t = n.ownerDocument.defaultView ?? window,
                            r = r => {
                                let o = F(a.current).includes(r.animationName);
                                if (r.target === n && o && (c("ANIMATION_END"), !l.current)) {
                                    let r = n.style.animationFillMode;
                                    n.style.animationFillMode = "forwards", e = t.setTimeout(() => {
                                        "forwards" === n.style.animationFillMode && (n.style.animationFillMode = r)
                                    })
                                }
                            },
                            o = e => {
                                e.target === n && (s.current = F(a.current))
                            };
                        return n.addEventListener("animationstart", o), n.addEventListener("animationcancel", r), n.addEventListener("animationend", r), () => {
                            t.clearTimeout(e), n.removeEventListener("animationstart", o), n.removeEventListener("animationcancel", r), n.removeEventListener("animationend", r)
                        }
                    }
                    c("ANIMATION_END")
                }, [n, c]), {
                    isPresent: ["mounted", "unmountSuspended"].includes(u),
                    ref: o.useCallback(e => {
                        e && (a.current = getComputedStyle(e)), i(e)
                    }, [])
                }
            }(i),
            u = "function" == typeof l ? l({
                present: s.isPresent
            }) : o.Children.only(l),
            c = (0, a.useComposedRefs)(s.ref, (t = u, (n = (r = Object.getOwnPropertyDescriptor(t.props, "ref")?.get) && "isReactWarning" in r && r.isReactWarning) ? t.ref : (n = (r = Object.getOwnPropertyDescriptor(t, "ref")?.get) && "isReactWarning" in r && r.isReactWarning) ? t.props.ref : t.props.ref || t.ref));
        return "function" == typeof l || s.isPresent ? o.cloneElement(u, {
            ref: c
        }) : null
    };

    function F(e) {
        return e?.animationName || "none"
    }
    B.displayName = "Presence";
    var U = o.forwardRef((e, t) => (0, p.jsx)(x.span, {
        ...e,
        ref: t,
        style: {
            position: "absolute",
            border: 0,
            width: 1,
            height: 1,
            padding: 0,
            margin: -1,
            overflow: "hidden",
            clip: "rect(0, 0, 0, 0)",
            whiteSpace: "nowrap",
            wordWrap: "normal",
            ...e.style
        }
    }));
    U.displayName = "VisuallyHidden";
    var [W, Y] = (0, l.createContextScope)("Tooltip", [R]), X = R(), V = "TooltipProvider", K = "tooltip.open", [Z, q] = W(V), G = e => {
        let {
            __scopeTooltip: t,
            delayDuration: r = 700,
            skipDelayDuration: n = 300,
            disableHoverableContent: i = !1,
            children: a
        } = e, [l, s] = o.useState(!0), u = o.useRef(!1), c = o.useRef(0);
        return o.useEffect(() => {
            let e = c.current;
            return () => window.clearTimeout(e)
        }, []), (0, p.jsx)(Z, {
            scope: t,
            isOpenDelayed: l,
            delayDuration: r,
            onOpen: o.useCallback(() => {
                window.clearTimeout(c.current), s(!1)
            }, []),
            onClose: o.useCallback(() => {
                window.clearTimeout(c.current), c.current = window.setTimeout(() => s(!0), n)
            }, [n]),
            isPointerInTransitRef: u,
            onPointerInTransitChange: o.useCallback(e => {
                u.current = e
            }, []),
            disableHoverableContent: i,
            children: a
        })
    };
    G.displayName = V;
    var J = "Tooltip",
        [Q, ee] = W(J),
        et = e => {
            let {
                __scopeTooltip: t,
                children: r,
                open: n,
                defaultOpen: i = !1,
                onOpenChange: a,
                disableHoverableContent: l,
                delayDuration: s
            } = e, c = q(J, e.__scopeTooltip), d = X(t), [f, m] = o.useState(null), h = (0, u.useId)(), g = o.useRef(0), y = l ?? c.disableHoverableContent, x = s ?? c.delayDuration, v = o.useRef(!1), [b = !1, E] = function(e) {
                let {
                    prop: t,
                    defaultProp: r,
                    onChange: n = () => {}
                } = e, [i, a] = function(e) {
                    let {
                        defaultProp: t,
                        onChange: r
                    } = e, n = o.useState(t), [i] = n, a = o.useRef(i), l = w(r);
                    return o.useEffect(() => {
                        a.current !== i && (l(i), a.current = i)
                    }, [i, a, l]), n
                }({
                    defaultProp: r,
                    onChange: n
                }), l = void 0 !== t, s = l ? t : i, u = w(n);
                return [s, o.useCallback(e => {
                    if (l) {
                        let r = "function" == typeof e ? e(t) : e;
                        r !== t && u(r)
                    } else a(e)
                }, [l, t, a, u])]
            }({
                prop: n,
                defaultProp: i,
                onChange: e => {
                    e ? (c.onOpen(), document.dispatchEvent(new CustomEvent(K))) : c.onClose(), a?.(e)
                }
            }), C = o.useMemo(() => b ? v.current ? "delayed-open" : "instant-open" : "closed", [b]), R = o.useCallback(() => {
                window.clearTimeout(g.current), g.current = 0, v.current = !1, E(!0)
            }, [E]), A = o.useCallback(() => {
                window.clearTimeout(g.current), g.current = 0, E(!1)
            }, [E]), N = o.useCallback(() => {
                window.clearTimeout(g.current), g.current = window.setTimeout(() => {
                    v.current = !0, E(!0), g.current = 0
                }, x)
            }, [x, E]);
            return o.useEffect(() => () => {
                g.current && (window.clearTimeout(g.current), g.current = 0)
            }, []), (0, p.jsx)(T, {
                ...d,
                children: (0, p.jsx)(Q, {
                    scope: t,
                    contentId: h,
                    open: b,
                    stateAttribute: C,
                    trigger: f,
                    onTriggerChange: m,
                    onTriggerEnter: o.useCallback(() => {
                        c.isOpenDelayed ? N() : R()
                    }, [c.isOpenDelayed, N, R]),
                    onTriggerLeave: o.useCallback(() => {
                        y ? A() : (window.clearTimeout(g.current), g.current = 0)
                    }, [A, y]),
                    onOpen: R,
                    onClose: A,
                    disableHoverableContent: y,
                    children: r
                })
            })
        };
    et.displayName = J;
    var er = "TooltipTrigger",
        en = o.forwardRef((e, t) => {
            let {
                __scopeTooltip: r,
                ...n
            } = e, l = ee(er, r), s = q(er, r), u = X(r), c = o.useRef(null), d = (0, a.useComposedRefs)(t, c, l.onTriggerChange), f = o.useRef(!1), m = o.useRef(!1), h = o.useCallback(() => f.current = !1, []);
            return o.useEffect(() => () => document.removeEventListener("pointerup", h), [h]), (0, p.jsx)(S, {
                asChild: !0,
                ...u,
                children: (0, p.jsx)(x.button, {
                    "aria-describedby": l.open ? l.contentId : void 0,
                    "data-state": l.stateAttribute,
                    ...n,
                    ref: d,
                    onPointerMove: (0, i.composeEventHandlers)(e.onPointerMove, e => {
                        "touch" !== e.pointerType && (m.current || s.isPointerInTransitRef.current || (l.onTriggerEnter(), m.current = !0))
                    }),
                    onPointerLeave: (0, i.composeEventHandlers)(e.onPointerLeave, () => {
                        l.onTriggerLeave(), m.current = !1
                    }),
                    onPointerDown: (0, i.composeEventHandlers)(e.onPointerDown, () => {
                        f.current = !0, document.addEventListener("pointerup", h, {
                            once: !0
                        })
                    }),
                    onFocus: (0, i.composeEventHandlers)(e.onFocus, () => {
                        f.current || l.onOpen()
                    }),
                    onBlur: (0, i.composeEventHandlers)(e.onBlur, l.onClose),
                    onClick: (0, i.composeEventHandlers)(e.onClick, l.onClose)
                })
            })
        });
    en.displayName = er;
    var eo = "TooltipPortal",
        [ei, ea] = W(eo, {
            forceMount: void 0
        }),
        el = e => {
            let {
                __scopeTooltip: t,
                forceMount: r,
                children: n,
                container: o
            } = e, i = ee(eo, t);
            return (0, p.jsx)(ei, {
                scope: t,
                forceMount: r,
                children: (0, p.jsx)(B, {
                    present: r || i.open,
                    children: (0, p.jsx)(z, {
                        asChild: !0,
                        container: o,
                        children: n
                    })
                })
            })
        };
    el.displayName = eo;
    var es = "TooltipContent",
        eu = o.forwardRef((e, t) => {
            let r = ea(es, e.__scopeTooltip),
                {
                    forceMount: n = r.forceMount,
                    side: o = "top",
                    ...i
                } = e,
                a = ee(es, e.__scopeTooltip);
            return (0, p.jsx)(B, {
                present: n || a.open,
                children: a.disableHoverableContent ? (0, p.jsx)(ep, {
                    side: o,
                    ...i,
                    ref: t
                }) : (0, p.jsx)(ec, {
                    side: o,
                    ...i,
                    ref: t
                })
            })
        }),
        ec = o.forwardRef((e, t) => {
            let r = ee(es, e.__scopeTooltip),
                n = q(es, e.__scopeTooltip),
                i = o.useRef(null),
                l = (0, a.useComposedRefs)(t, i),
                [s, u] = o.useState(null),
                {
                    trigger: c,
                    onClose: d
                } = r,
                f = i.current,
                {
                    onPointerInTransitChange: m
                } = n,
                h = o.useCallback(() => {
                    u(null), m(!1)
                }, [m]),
                g = o.useCallback((e, t) => {
                    let r, n = e.currentTarget,
                        o = {
                            x: e.clientX,
                            y: e.clientY
                        },
                        i = function(e, t) {
                            let r = Math.abs(t.top - e.y),
                                n = Math.abs(t.bottom - e.y),
                                o = Math.abs(t.right - e.x),
                                i = Math.abs(t.left - e.x);
                            switch (Math.min(r, n, o, i)) {
                                case i:
                                    return "left";
                                case o:
                                    return "right";
                                case r:
                                    return "top";
                                case n:
                                    return "bottom";
                                default:
                                    throw Error("unreachable")
                            }
                        }(o, n.getBoundingClientRect());
                    u(((r = [... function(e, t) {
                        let r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 5,
                            n = [];
                        switch (t) {
                            case "top":
                                n.push({
                                    x: e.x - r,
                                    y: e.y + r
                                }, {
                                    x: e.x + r,
                                    y: e.y + r
                                });
                                break;
                            case "bottom":
                                n.push({
                                    x: e.x - r,
                                    y: e.y - r
                                }, {
                                    x: e.x + r,
                                    y: e.y - r
                                });
                                break;
                            case "left":
                                n.push({
                                    x: e.x + r,
                                    y: e.y - r
                                }, {
                                    x: e.x + r,
                                    y: e.y + r
                                });
                                break;
                            case "right":
                                n.push({
                                    x: e.x - r,
                                    y: e.y - r
                                }, {
                                    x: e.x - r,
                                    y: e.y + r
                                })
                        }
                        return n
                    }(o, i), ... function(e) {
                        let {
                            top: t,
                            right: r,
                            bottom: n,
                            left: o
                        } = e;
                        return [{
                            x: o,
                            y: t
                        }, {
                            x: r,
                            y: t
                        }, {
                            x: r,
                            y: n
                        }, {
                            x: o,
                            y: n
                        }]
                    }(t.getBoundingClientRect())].slice()).sort((e, t) => e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)), function(e) {
                        if (e.length <= 1) return e.slice();
                        let t = [];
                        for (let r = 0; r < e.length; r++) {
                            let n = e[r];
                            for (; t.length >= 2;) {
                                let e = t[t.length - 1],
                                    r = t[t.length - 2];
                                if ((e.x - r.x) * (n.y - r.y) >= (e.y - r.y) * (n.x - r.x)) t.pop();
                                else break
                            }
                            t.push(n)
                        }
                        t.pop();
                        let r = [];
                        for (let t = e.length - 1; t >= 0; t--) {
                            let n = e[t];
                            for (; r.length >= 2;) {
                                let e = r[r.length - 1],
                                    t = r[r.length - 2];
                                if ((e.x - t.x) * (n.y - t.y) >= (e.y - t.y) * (n.x - t.x)) r.pop();
                                else break
                            }
                            r.push(n)
                        }
                        return (r.pop(), 1 === t.length && 1 === r.length && t[0].x === r[0].x && t[0].y === r[0].y) ? t : t.concat(r)
                    }(r))), m(!0)
                }, [m]);
            return o.useEffect(() => () => h(), [h]), o.useEffect(() => {
                if (c && f) {
                    let e = e => g(e, f),
                        t = e => g(e, c);
                    return c.addEventListener("pointerleave", e), f.addEventListener("pointerleave", t), () => {
                        c.removeEventListener("pointerleave", e), f.removeEventListener("pointerleave", t)
                    }
                }
            }, [c, f, g, h]), o.useEffect(() => {
                if (s) {
                    let e = e => {
                        let t = e.target,
                            r = {
                                x: e.clientX,
                                y: e.clientY
                            },
                            n = c?.contains(t) || f?.contains(t),
                            o = ! function(e, t) {
                                let {
                                    x: r,
                                    y: n
                                } = e, o = !1;
                                for (let e = 0, i = t.length - 1; e < t.length; i = e++) {
                                    let a = t[e].x,
                                        l = t[e].y,
                                        s = t[i].x,
                                        u = t[i].y;
                                    l > n != u > n && r < (s - a) * (n - l) / (u - l) + a && (o = !o)
                                }
                                return o
                            }(r, s);
                        n ? h() : o && (h(), d())
                    };
                    return document.addEventListener("pointermove", e), () => document.removeEventListener("pointermove", e)
                }
            }, [c, f, s, d, h]), (0, p.jsx)(ep, {
                ...e,
                ref: l
            })
        }),
        [ed, ef] = W(J, {
            isInside: !1
        }),
        ep = o.forwardRef((e, t) => {
            let {
                __scopeTooltip: r,
                children: n,
                "aria-label": i,
                onEscapeKeyDown: a,
                onPointerDownOutside: l,
                ...u
            } = e, c = ee(es, r), d = X(r), {
                onClose: f
            } = c;
            return o.useEffect(() => (document.addEventListener(K, f), () => document.removeEventListener(K, f)), [f]), o.useEffect(() => {
                if (c.trigger) {
                    let e = e => {
                        let t = e.target;
                        t?.contains(c.trigger) && f()
                    };
                    return window.addEventListener("scroll", e, {
                        capture: !0
                    }), () => window.removeEventListener("scroll", e, {
                        capture: !0
                    })
                }
            }, [c.trigger, f]), (0, p.jsx)(s.DismissableLayer, {
                asChild: !0,
                disableOutsidePointerEvents: !1,
                onEscapeKeyDown: a,
                onPointerDownOutside: l,
                onFocusOutside: e => e.preventDefault(),
                onDismiss: f,
                children: (0, p.jsxs)(M, {
                    "data-state": c.stateAttribute,
                    ...d,
                    ...u,
                    ref: t,
                    style: {
                        ...u.style,
                        "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                        "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                        "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                        "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                        "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                    },
                    children: [(0, p.jsx)(g, {
                        children: n
                    }), (0, p.jsx)(ed, {
                        scope: r,
                        isInside: !0,
                        children: (0, p.jsx)(U, {
                            id: c.contentId,
                            role: "tooltip",
                            children: i || n
                        })
                    })]
                })
            })
        });
    eu.displayName = es;
    var em = "TooltipArrow",
        eh = o.forwardRef((e, t) => {
            let {
                __scopeTooltip: r,
                ...n
            } = e, o = X(r);
            return ef(em, r).isInside ? null : (0, p.jsx)(I, {
                ...o,
                ...n,
                ref: t
            })
        });

    function eg(e) {
        let {
            position: t,
            hasBeak: i = !0,
            title: a,
            description: l,
            ariaLabel: s,
            delayDurationMs: u = 500,
            children: c,
            open: d,
            onOpenChange: f,
            contentClassName: p
        } = e, [m, h] = t.split("-"), g = s ?? ("string" == typeof a && null == l ? a : void 0);
        return o.createElement(G, {
            delayDuration: u
        }, o.createElement(et, {
            open: d,
            onOpenChange: f
        }, c, o.createElement(el, null, o.createElement(eu, {
            side: m,
            align: h,
            "aria-label": g,
            className: (0, n.default)("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", p),
            sideOffset: 5
        }, i && o.createElement(eh, {
            asChild: !0
        }, o.createElement(r.Beak, {
            className: "content-[var(--inverse-surface-0)]"
        })), o.createElement("div", {
            className: "flex flex-col text-truncate-split"
        }, o.createElement("div", {
            className: "text-caption-medium content-inverse-default"
        }, a), l && o.createElement("div", {
            className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
        }, l))))))
    }

    function ey(e) {
        let {
            children: t,
            asChild: r,
            className: n
        } = e;
        return o.createElement(en, {
            asChild: r,
            className: n
        }, t)
    }
    eh.displayName = em, e.s(["Tooltip", 0, eg, "TooltipTrigger", 0, ey], 113302), e.s(["LabelTooltip", 0, e => {
        let {
            title: r,
            description: n,
            position: i = "top-center"
        } = e;
        return o.default.createElement(eg, {
            position: i,
            title: r,
            description: n
        }, o.default.createElement(ey, {
            asChild: !0
        }, o.default.createElement("span", {
            role: "button",
            tabIndex: 0,
            "aria-label": r,
            className: "flex items-center content-muted",
            "data-testid": "label-tooltip-trigger"
        }, o.default.createElement(t.Icon, {
            name: "icon-regular-circle-i",
            size: "Small"
        }))))
    }], 213316)
}]);

//# debugId=074af364-d012-730f-355a-65eb17ccb0a3
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/03l9lpx~4my7y.js.map