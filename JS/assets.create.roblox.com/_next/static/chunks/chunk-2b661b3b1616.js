;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "fdd7d5fb-0eb4-b09c-07b4-19a889537502")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 790067, 292123, e => {
    "use strict";
    e.s(["f", 0, function(e, t) {
        let [a, l] = t;
        return Math.min(l, Math.max(a, e))
    }], 790067);
    var t = e.i(643766),
        a = e.i(859726),
        l = e.i(120297),
        n = e.i(393225),
        r = e.i(785517);
    e.s(["f", 0, function(e) {
        let i = e + "CollectionProvider",
            [o, s] = (0, a.c)(i),
            [d, u] = o(i, {
                collectionRef: {
                    current: null
                },
                itemMap: new Map
            }),
            c = e => {
                let {
                    scope: a,
                    children: l
                } = e, n = t.default.useRef(null), i = t.default.useRef(new Map).current;
                return (0, r.jsx)(d, {
                    scope: a,
                    itemMap: i,
                    collectionRef: n,
                    children: l
                })
            };
        c.displayName = i;
        let m = e + "CollectionSlot",
            f = (0, n.f)(m),
            p = t.default.forwardRef((e, t) => {
                let {
                    scope: a,
                    children: n
                } = e, i = u(m, a), o = (0, l.j)(t, i.collectionRef);
                return (0, r.jsx)(f, {
                    ref: o,
                    children: n
                })
            });
        p.displayName = m;
        let v = e + "CollectionItemSlot",
            h = "data-radix-collection-item",
            g = (0, n.f)(v),
            x = t.default.forwardRef((e, a) => {
                let {
                    scope: n,
                    children: i,
                    ...o
                } = e, s = t.default.useRef(null), d = (0, l.j)(a, s), c = u(v, n);
                return t.default.useEffect(() => (c.itemMap.set(s, {
                    ref: s,
                    ...o
                }), () => void c.itemMap.delete(s))), (0, r.jsx)(g, {
                    ...{
                        [h]: ""
                    },
                    ref: d,
                    children: i
                })
            });
        return x.displayName = v, [{
            Provider: c,
            Slot: p,
            ItemSlot: x
        }, function(a) {
            let l = u(e + "CollectionConsumer", a);
            return t.default.useCallback(() => {
                let e = l.collectionRef.current;
                if (!e) return [];
                let t = Array.from(e.querySelectorAll("[".concat(h, "]")));
                return Array.from(l.itemMap.values()).sort((e, a) => t.indexOf(e.ref.current) - t.indexOf(a.ref.current))
            }, [l.collectionRef, l.itemMap])
        }, s]
    }], 292123)
}, 692178, e => {
    "use strict";
    e.i(540949), e.i(28232), e.i(562442);
    var t = e.i(643766),
        a = e.i(859726),
        l = e.i(120297),
        n = e.i(831153),
        r = e.i(785517);
    e.s(["f", 0, function(e) {
        let i = e + "CollectionProvider",
            [o, s] = (0, a.c)(i),
            [d, u] = o(i, {
                collectionRef: {
                    current: null
                },
                itemMap: new Map
            }),
            c = e => {
                let {
                    scope: a,
                    children: l
                } = e, n = t.default.useRef(null), i = t.default.useRef(new Map).current;
                return (0, r.jsx)(d, {
                    scope: a,
                    itemMap: i,
                    collectionRef: n,
                    children: l
                })
            };
        c.displayName = i;
        let m = e + "CollectionSlot",
            f = (0, n.f)(m),
            p = t.default.forwardRef((e, t) => {
                let {
                    scope: a,
                    children: n
                } = e, i = u(m, a), o = (0, l.j)(t, i.collectionRef);
                return (0, r.jsx)(f, {
                    ref: o,
                    children: n
                })
            });
        p.displayName = m;
        let v = e + "CollectionItemSlot",
            h = "data-radix-collection-item",
            g = (0, n.f)(v),
            x = t.default.forwardRef((e, a) => {
                let {
                    scope: n,
                    children: i,
                    ...o
                } = e, s = t.default.useRef(null), d = (0, l.j)(a, s), c = u(v, n);
                return t.default.useEffect(() => (c.itemMap.set(s, {
                    ref: s,
                    ...o
                }), () => void c.itemMap.delete(s))), (0, r.jsx)(g, {
                    ...{
                        [h]: ""
                    },
                    ref: d,
                    children: i
                })
            });
        return x.displayName = v, [{
            Provider: c,
            Slot: p,
            ItemSlot: x
        }, function(a) {
            let l = u(e + "CollectionConsumer", a);
            return t.default.useCallback(() => {
                let e = l.collectionRef.current;
                if (!e) return [];
                let t = Array.from(e.querySelectorAll("[".concat(h, "]")));
                return Array.from(l.itemMap.values()).sort((e, a) => t.indexOf(e.ref.current) - t.indexOf(a.ref.current))
            }, [l.collectionRef, l.itemMap])
        }, s]
    }])
}, 981896, e => {
    "use strict";
    var t = e.i(643766);
    e.i(785517);
    var a = t.createContext(void 0);
    e.s(["f", 0, function(e) {
        let l = t.useContext(a);
        return e || l || "ltr"
    }])
}, 539377, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(7724),
        l = e.i(120297),
        n = e.i(859726),
        r = e.i(434378),
        i = e.i(505953),
        o = e.i(615951),
        s = e.i(257165),
        d = e.i(718810),
        u = e.i(517365),
        c = e.i(644227),
        m = e.i(760869),
        f = e.i(393225),
        p = e.i(493430),
        v = e.i(714724),
        h = e.i(633089),
        g = e.i(785517),
        x = "Popover",
        [w, b] = (0, n.c)(x, [d.y]),
        y = (0, d.y)(),
        [S, E] = w(x),
        C = e => {
            let {
                __scopePopover: a,
                children: l,
                open: n,
                defaultOpen: r,
                onOpenChange: i,
                modal: o = !1
            } = e, u = y(a), c = t.useRef(null), [m, f] = t.useState(!1), [v = !1, h] = (0, p.f)({
                prop: n,
                defaultProp: r,
                onChange: i
            });
            return (0, g.jsx)(d.F, {
                ...u,
                children: (0, g.jsx)(S, {
                    scope: a,
                    contentId: (0, s.f)(),
                    triggerRef: c,
                    open: v,
                    onOpenChange: h,
                    onOpenToggle: t.useCallback(() => h(e => !e), [h]),
                    hasCustomAnchor: m,
                    onCustomAnchorAdd: t.useCallback(() => f(!0), []),
                    onCustomAnchorRemove: t.useCallback(() => f(!1), []),
                    modal: o,
                    children: l
                })
            })
        };
    C.displayName = x;
    var j = "PopoverAnchor",
        M = t.forwardRef((e, a) => {
            let {
                __scopePopover: l,
                ...n
            } = e, r = E(j, l), i = y(l), {
                onCustomAnchorAdd: o,
                onCustomAnchorRemove: s
            } = r;
            return t.useEffect(() => (o(), () => s()), [o, s]), (0, g.jsx)(d.g, {
                ...i,
                ...n,
                ref: a
            })
        });
    M.displayName = j;
    var R = "PopoverTrigger",
        k = t.forwardRef((e, t) => {
            let {
                __scopePopover: n,
                ...r
            } = e, i = E(R, n), o = y(n), s = (0, l.j)(t, i.triggerRef), u = (0, g.jsx)(m.V.button, {
                type: "button",
                "aria-haspopup": "dialog",
                "aria-expanded": i.open,
                "aria-controls": i.contentId,
                "data-state": K(i.open),
                ...r,
                ref: s,
                onClick: (0, a.f)(e.onClick, i.onOpenToggle)
            });
            return i.hasCustomAnchor ? u : (0, g.jsx)(d.g, {
                asChild: !0,
                ...o,
                children: u
            })
        });
    k.displayName = R;
    var N = "PopoverPortal",
        [P, L] = w(N, {
            forceMount: void 0
        }),
        A = e => {
            let {
                __scopePopover: t,
                forceMount: a,
                children: l,
                container: n
            } = e, r = E(N, t);
            return (0, g.jsx)(P, {
                scope: t,
                forceMount: a,
                children: (0, g.jsx)(c.f, {
                    present: a || r.open,
                    children: (0, g.jsx)(u.f, {
                        asChild: !0,
                        container: n,
                        children: l
                    })
                })
            })
        };
    A.displayName = N;
    var D = "PopoverContent",
        I = t.forwardRef((e, t) => {
            let a = L(D, e.__scopePopover),
                {
                    forceMount: l = a.forceMount,
                    ...n
                } = e,
                r = E(D, e.__scopePopover);
            return (0, g.jsx)(c.f, {
                present: l || r.open,
                children: r.modal ? (0, g.jsx)(T, {
                    ...n,
                    ref: t
                }) : (0, g.jsx)(U, {
                    ...n,
                    ref: t
                })
            })
        });
    I.displayName = D;
    var z = (0, f.f)("PopoverContent.RemoveScroll"),
        T = t.forwardRef((e, n) => {
            let r = E(D, e.__scopePopover),
                i = t.useRef(null),
                o = (0, l.j)(n, i),
                s = t.useRef(!1);
            return t.useEffect(() => {
                let e = i.current;
                if (e) return (0, v.f)(e)
            }, []), (0, g.jsx)(h.f, {
                as: z,
                allowPinchZoom: !0,
                children: (0, g.jsx)(F, {
                    ...e,
                    ref: o,
                    trapFocus: r.open,
                    disableOutsidePointerEvents: !0,
                    onCloseAutoFocus: (0, a.f)(e.onCloseAutoFocus, e => {
                        var t;
                        e.preventDefault(), s.current || null == (t = r.triggerRef.current) || t.focus()
                    }),
                    onPointerDownOutside: (0, a.f)(e.onPointerDownOutside, e => {
                        let t = e.detail.originalEvent,
                            a = 0 === t.button && !0 === t.ctrlKey;
                        s.current = 2 === t.button || a
                    }, {
                        checkForDefaultPrevented: !1
                    }),
                    onFocusOutside: (0, a.f)(e.onFocusOutside, e => e.preventDefault(), {
                        checkForDefaultPrevented: !1
                    })
                })
            })
        }),
        U = t.forwardRef((e, a) => {
            let l = E(D, e.__scopePopover),
                n = t.useRef(!1),
                r = t.useRef(!1);
            return (0, g.jsx)(F, {
                ...e,
                ref: a,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: t => {
                    var a, i;
                    null == (a = e.onCloseAutoFocus) || a.call(e, t), t.defaultPrevented || (n.current || null == (i = l.triggerRef.current) || i.focus(), t.preventDefault()), n.current = !1, r.current = !1
                },
                onInteractOutside: t => {
                    var a, i;
                    null == (a = e.onInteractOutside) || a.call(e, t), t.defaultPrevented || (n.current = !0, "pointerdown" === t.detail.originalEvent.type && (r.current = !0));
                    let o = t.target;
                    (null == (i = l.triggerRef.current) ? void 0 : i.contains(o)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && r.current && t.preventDefault()
                }
            })
        }),
        F = t.forwardRef((e, t) => {
            let {
                __scopePopover: a,
                trapFocus: l,
                onOpenAutoFocus: n,
                onCloseAutoFocus: s,
                disableOutsidePointerEvents: u,
                onEscapeKeyDown: c,
                onPointerDownOutside: m,
                onFocusOutside: f,
                onInteractOutside: p,
                ...v
            } = e, h = E(D, a), x = y(a);
            return (0, i.f)(), (0, g.jsx)(o.f, {
                asChild: !0,
                loop: !0,
                trapped: l,
                onMountAutoFocus: n,
                onUnmountAutoFocus: s,
                children: (0, g.jsx)(r.f, {
                    asChild: !0,
                    disableOutsidePointerEvents: u,
                    onInteractOutside: p,
                    onEscapeKeyDown: c,
                    onPointerDownOutside: m,
                    onFocusOutside: f,
                    onDismiss: () => h.onOpenChange(!1),
                    children: (0, g.jsx)(d.c, {
                        "data-state": K(h.open),
                        role: "dialog",
                        id: h.contentId,
                        ...x,
                        ...v,
                        ref: t,
                        style: {
                            ...v.style,
                            "--radix-popover-content-transform-origin": "var(--radix-popper-transform-origin)",
                            "--radix-popover-content-available-width": "var(--radix-popper-available-width)",
                            "--radix-popover-content-available-height": "var(--radix-popper-available-height)",
                            "--radix-popover-trigger-width": "var(--radix-popper-anchor-width)",
                            "--radix-popover-trigger-height": "var(--radix-popper-anchor-height)"
                        }
                    })
                })
            })
        }),
        O = "PopoverClose",
        X = t.forwardRef((e, t) => {
            let {
                __scopePopover: l,
                ...n
            } = e, r = E(O, l);
            return (0, g.jsx)(m.V.button, {
                type: "button",
                ...n,
                ref: t,
                onClick: (0, a.f)(e.onClick, () => r.onOpenChange(!1))
            })
        });
    X.displayName = O;
    var V = t.forwardRef((e, t) => {
        let {
            __scopePopover: a,
            ...l
        } = e, n = y(a);
        return (0, g.jsx)(d.j, {
            ...n,
            ...l,
            ref: t
        })
    });

    function K(e) {
        return e ? "open" : "closed"
    }
    V.displayName = "PopoverArrow", e.s(["g", 0, M, "j", 0, V, "K", 0, X, "c", 0, I, "z", 0, A, "F", 0, C, "d", 0, k])
}, 718810, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(980891),
        l = e.i(350303),
        n = e.i(760869),
        r = e.i(785517),
        i = t.forwardRef((e, t) => {
            let {
                children: a,
                width: l = 10,
                height: i = 5,
                ...o
            } = e;
            return (0, r.jsx)(n.V.svg, {
                ...o,
                ref: t,
                width: l,
                height: i,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? a : (0, r.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            })
        });
    i.displayName = "Arrow";
    var o = e.i(120297),
        s = e.i(859726),
        d = e.i(103649),
        u = e.i(206350),
        c = e.i(842769),
        m = "Popper",
        [f, p] = (0, s.c)(m),
        [v, h] = f(m),
        g = e => {
            let {
                __scopePopper: a,
                children: l
            } = e, [n, i] = t.useState(null);
            return (0, r.jsx)(v, {
                scope: a,
                anchor: n,
                onAnchorChange: i,
                children: l
            })
        };
    g.displayName = m;
    var x = "PopperAnchor",
        w = t.forwardRef((e, a) => {
            let {
                __scopePopper: l,
                virtualRef: i,
                ...s
            } = e, d = h(x, l), u = t.useRef(null), c = (0, o.j)(a, u);
            return t.useEffect(() => {
                d.onAnchorChange((null == i ? void 0 : i.current) || u.current)
            }), i ? null : (0, r.jsx)(n.V.div, {
                ...s,
                ref: c
            })
        });
    w.displayName = x;
    var b = "PopperContent",
        [y, S] = f(b),
        E = t.forwardRef((e, i) => {
            var s, m, f, p, v, g, x, w;
            let {
                __scopePopper: S,
                side: E = "bottom",
                sideOffset: C = 0,
                align: j = "center",
                alignOffset: M = 0,
                arrowPadding: P = 0,
                avoidCollisions: L = !0,
                collisionBoundary: A = [],
                collisionPadding: D = 0,
                sticky: I = "partial",
                hideWhenDetached: z = !1,
                updatePositionStrategy: T = "optimized",
                onPlaced: U,
                ...F
            } = e, O = h(b, S), [X, V] = t.useState(null), K = (0, o.j)(i, e => V(e)), [_, H] = t.useState(null), B = (0, c.f)(_), W = null != (s = null == B ? void 0 : B.width) ? s : 0, q = null != (m = null == B ? void 0 : B.height) ? m : 0, Y = "number" == typeof D ? D : {
                top: 0,
                right: 0,
                bottom: 0,
                left: 0,
                ...D
            }, G = Array.isArray(A) ? A : [A], Z = G.length > 0, J = {
                padding: Y,
                boundary: G.filter(R),
                altBoundary: Z
            }, {
                refs: Q,
                floatingStyles: $,
                placement: ee,
                isPositioned: et,
                middlewareData: ea
            } = (0, a.E)({
                strategy: "fixed",
                placement: E + ("center" !== j ? "-" + j : ""),
                whileElementsMounted: function() {
                    for (var e = arguments.length, t = Array(e), a = 0; a < e; a++) t[a] = arguments[a];
                    return (0, l.n)(...t, {
                        animationFrame: "always" === T
                    })
                },
                elements: {
                    reference: O.anchor
                },
                middleware: [(0, a.T)({
                    mainAxis: C + q,
                    alignmentAxis: M
                }), L && (0, a.e)({
                    mainAxis: !0,
                    crossAxis: !1,
                    limiter: "partial" === I ? (0, a.n)() : void 0,
                    ...J
                }), L && (0, a.x)({
                    ...J
                }), (0, a.o)({
                    ...J,
                    apply: e => {
                        let {
                            elements: t,
                            rects: a,
                            availableWidth: l,
                            availableHeight: n
                        } = e, {
                            width: r,
                            height: i
                        } = a.reference, o = t.floating.style;
                        o.setProperty("--radix-popper-available-width", "".concat(l, "px")), o.setProperty("--radix-popper-available-height", "".concat(n, "px")), o.setProperty("--radix-popper-anchor-width", "".concat(r, "px")), o.setProperty("--radix-popper-anchor-height", "".concat(i, "px"))
                    }
                }), _ && (0, a.P)({
                    element: _,
                    padding: P
                }), k({
                    arrowWidth: W,
                    arrowHeight: q
                }), z && (0, a.c)({
                    strategy: "referenceHidden",
                    ...J
                })]
            }), [el, en] = N(ee), er = (0, d.f)(U);
            (0, u.f)(() => {
                et && (null == er || er())
            }, [et, er]);
            let ei = null == (f = ea.arrow) ? void 0 : f.x,
                eo = null == (p = ea.arrow) ? void 0 : p.y,
                es = (null == (v = ea.arrow) ? void 0 : v.centerOffset) !== 0,
                [ed, eu] = t.useState();
            return (0, u.f)(() => {
                X && eu(window.getComputedStyle(X).zIndex)
            }, [X]), (0, r.jsx)("div", {
                ref: Q.setFloating,
                "data-radix-popper-content-wrapper": "",
                style: {
                    ...$,
                    transform: et ? $.transform : "translate(0, -200%)",
                    minWidth: "max-content",
                    zIndex: ed,
                    "--radix-popper-transform-origin": [null == (g = ea.transformOrigin) ? void 0 : g.x, null == (x = ea.transformOrigin) ? void 0 : x.y].join(" "),
                    ...(null == (w = ea.hide) ? void 0 : w.referenceHidden) && {
                        visibility: "hidden",
                        pointerEvents: "none"
                    }
                },
                dir: e.dir,
                children: (0, r.jsx)(y, {
                    scope: S,
                    placedSide: el,
                    onArrowChange: H,
                    arrowX: ei,
                    arrowY: eo,
                    shouldHideArrow: es,
                    children: (0, r.jsx)(n.V.div, {
                        "data-side": el,
                        "data-align": en,
                        ...F,
                        ref: K,
                        style: {
                            ...F.style,
                            animation: et ? void 0 : "none"
                        }
                    })
                })
            })
        });
    E.displayName = b;
    var C = "PopperArrow",
        j = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        M = t.forwardRef(function(e, t) {
            let {
                __scopePopper: a,
                ...l
            } = e, n = S(C, a), o = j[n.placedSide];
            return (0, r.jsx)("span", {
                ref: n.onArrowChange,
                style: {
                    position: "absolute",
                    left: n.arrowX,
                    top: n.arrowY,
                    [o]: 0,
                    transformOrigin: {
                        top: "",
                        right: "0 0",
                        bottom: "center 0",
                        left: "100% 0"
                    } [n.placedSide],
                    transform: {
                        top: "translateY(100%)",
                        right: "translateY(50%) rotate(90deg) translateX(-50%)",
                        bottom: "rotate(180deg)",
                        left: "translateY(50%) rotate(-90deg) translateX(50%)"
                    } [n.placedSide],
                    visibility: n.shouldHideArrow ? "hidden" : void 0
                },
                children: (0, r.jsx)(i, {
                    ...l,
                    ref: t,
                    style: {
                        ...l.style,
                        display: "block"
                    }
                })
            })
        });

    function R(e) {
        return null !== e
    }
    M.displayName = C;
    var k = e => ({
        name: "transformOrigin",
        options: e,
        fn(t) {
            var a, l, n, r, i;
            let {
                placement: o,
                rects: s,
                middlewareData: d
            } = t, u = (null == (n = d.arrow) ? void 0 : n.centerOffset) !== 0, c = u ? 0 : e.arrowWidth, m = u ? 0 : e.arrowHeight, [f, p] = N(o), v = {
                start: "0%",
                center: "50%",
                end: "100%"
            } [p], h = (null != (a = null == (r = d.arrow) ? void 0 : r.x) ? a : 0) + c / 2, g = (null != (l = null == (i = d.arrow) ? void 0 : i.y) ? l : 0) + m / 2, x = "", w = "";
            return "bottom" === f ? (x = u ? v : "".concat(h, "px"), w = "".concat(-m, "px")) : "top" === f ? (x = u ? v : "".concat(h, "px"), w = "".concat(s.floating.height + m, "px")) : "right" === f ? (x = "".concat(-m, "px"), w = u ? v : "".concat(g, "px")) : "left" === f && (x = "".concat(s.floating.width + m, "px"), w = u ? v : "".concat(g, "px")), {
                data: {
                    x,
                    y: w
                }
            }
        }
    });

    function N(e) {
        let [t, a = "center"] = e.split("-");
        return [t, a]
    }
    e.s(["g", 0, w, "j", 0, M, "c", 0, E, "F", 0, g, "y", 0, p], 718810)
}, 114903, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(950020),
        l = e.i(692178),
        n = e.i(120297),
        r = e.i(859726),
        i = e.i(257165),
        o = e.i(546633),
        s = e.i(103649),
        d = e.i(517952),
        u = e.i(981896),
        c = e.i(785517),
        m = "rovingFocusGroup.onEntryFocus",
        f = {
            bubbles: !1,
            cancelable: !0
        },
        p = "RovingFocusGroup",
        [v, h, g] = (0, l.f)(p),
        [x, w] = (0, r.c)(p, [g]),
        [b, y] = x(p),
        S = t.forwardRef((e, t) => (0, c.jsx)(v.Provider, {
            scope: e.__scopeRovingFocusGroup,
            children: (0, c.jsx)(v.Slot, {
                scope: e.__scopeRovingFocusGroup,
                children: (0, c.jsx)(E, {
                    ...e,
                    ref: t
                })
            })
        }));
    S.displayName = p;
    var E = t.forwardRef((e, l) => {
            let {
                __scopeRovingFocusGroup: r,
                orientation: i,
                loop: v = !1,
                dir: g,
                currentTabStopId: x,
                defaultCurrentTabStopId: w,
                onCurrentTabStopIdChange: y,
                onEntryFocus: S,
                preventScrollOnEntryFocus: E = !1,
                ...C
            } = e, j = t.useRef(null), M = (0, n.j)(l, j), k = (0, u.f)(g), [N, P] = (0, d.f)({
                prop: x,
                defaultProp: null != w ? w : null,
                onChange: y,
                caller: p
            }), [L, A] = t.useState(!1), D = (0, s.f)(S), I = h(r), z = t.useRef(!1), [T, U] = t.useState(0);
            return t.useEffect(() => {
                let e = j.current;
                if (e) return e.addEventListener(m, D), () => e.removeEventListener(m, D)
            }, [D]), (0, c.jsx)(b, {
                scope: r,
                orientation: i,
                dir: k,
                loop: v,
                currentTabStopId: N,
                onItemFocus: t.useCallback(e => P(e), [P]),
                onItemShiftTab: t.useCallback(() => A(!0), []),
                onFocusableItemAdd: t.useCallback(() => U(e => e + 1), []),
                onFocusableItemRemove: t.useCallback(() => U(e => e - 1), []),
                children: (0, c.jsx)(o.f.div, {
                    tabIndex: L || 0 === T ? -1 : 0,
                    "data-orientation": i,
                    ...C,
                    ref: M,
                    style: {
                        outline: "none",
                        ...e.style
                    },
                    onMouseDown: (0, a.f)(e.onMouseDown, () => {
                        z.current = !0
                    }),
                    onFocus: (0, a.f)(e.onFocus, e => {
                        let t = !z.current;
                        if (e.target === e.currentTarget && t && !L) {
                            let t = new CustomEvent(m, f);
                            if (e.currentTarget.dispatchEvent(t), !t.defaultPrevented) {
                                let e = I().filter(e => e.focusable);
                                R([e.find(e => e.active), e.find(e => e.id === N), ...e].filter(Boolean).map(e => e.ref.current), E)
                            }
                        }
                        z.current = !1
                    }),
                    onBlur: (0, a.f)(e.onBlur, () => A(!1))
                })
            })
        }),
        C = "RovingFocusGroupItem",
        j = t.forwardRef((e, l) => {
            let {
                __scopeRovingFocusGroup: n,
                focusable: r = !0,
                active: s = !1,
                tabStopId: d,
                children: u,
                ...m
            } = e, f = (0, i.f)(), p = d || f, g = y(C, n), x = g.currentTabStopId === p, w = h(n), {
                onFocusableItemAdd: b,
                onFocusableItemRemove: S,
                currentTabStopId: E
            } = g;
            return t.useEffect(() => {
                if (r) return b(), () => S()
            }, [r, b, S]), (0, c.jsx)(v.ItemSlot, {
                scope: n,
                id: p,
                focusable: r,
                active: s,
                children: (0, c.jsx)(o.f.span, {
                    tabIndex: x ? 0 : -1,
                    "data-orientation": g.orientation,
                    ...m,
                    ref: l,
                    onMouseDown: (0, a.f)(e.onMouseDown, e => {
                        r ? g.onItemFocus(p) : e.preventDefault()
                    }),
                    onFocus: (0, a.f)(e.onFocus, () => g.onItemFocus(p)),
                    onKeyDown: (0, a.f)(e.onKeyDown, e => {
                        if ("Tab" === e.key && e.shiftKey) return void g.onItemShiftTab();
                        if (e.target !== e.currentTarget) return;
                        let t = function(e, t, a) {
                            var l;
                            let n = (l = e.key, "rtl" !== a ? l : "ArrowLeft" === l ? "ArrowRight" : "ArrowRight" === l ? "ArrowLeft" : l);
                            if (!("vertical" === t && ["ArrowLeft", "ArrowRight"].includes(n)) && !("horizontal" === t && ["ArrowUp", "ArrowDown"].includes(n))) return M[n]
                        }(e, g.orientation, g.dir);
                        if (void 0 !== t) {
                            if (e.metaKey || e.ctrlKey || e.altKey || e.shiftKey) return;
                            e.preventDefault();
                            let n = w().filter(e => e.focusable).map(e => e.ref.current);
                            if ("last" === t) n.reverse();
                            else if ("prev" === t || "next" === t) {
                                var a, l;
                                "prev" === t && n.reverse();
                                let r = n.indexOf(e.currentTarget);
                                n = g.loop ? (a = n, l = r + 1, a.map((e, t) => a[(l + t) % a.length])) : n.slice(r + 1)
                            }
                            setTimeout(() => R(n))
                        }
                    }),
                    children: "function" == typeof u ? u({
                        isCurrentTabStop: x,
                        hasTabStop: null != E
                    }) : u
                })
            })
        });
    j.displayName = C;
    var M = {
        ArrowLeft: "prev",
        ArrowUp: "prev",
        ArrowRight: "next",
        ArrowDown: "next",
        PageUp: "first",
        Home: "first",
        PageDown: "last",
        End: "last"
    };

    function R(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
            a = document.activeElement;
        for (let l of e)
            if (l === a || (l.focus({
                    preventScroll: t
                }), document.activeElement !== a)) return
    }
    e.s(["M", 0, j, "F", 0, S, "B", 0, w])
}, 548223, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(860663),
        l = e.i(790067),
        n = e.i(7724),
        r = e.i(292123),
        i = e.i(120297),
        o = e.i(859726),
        s = e.i(981896),
        d = e.i(434378),
        u = e.i(505953),
        c = e.i(615951),
        m = e.i(257165),
        f = e.i(718810),
        p = e.i(517365),
        v = e.i(760869),
        h = e.i(393225),
        g = e.i(103649),
        x = e.i(493430),
        w = e.i(206350),
        b = e.i(179510),
        y = e.i(785517),
        S = t.forwardRef((e, t) => (0, y.jsx)(v.V.span, {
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
    S.displayName = "VisuallyHidden";
    var E = e.i(714724),
        C = e.i(633089),
        j = [" ", "Enter", "ArrowUp", "ArrowDown"],
        M = [" ", "Enter"],
        R = "Select",
        [k, N, P] = (0, r.f)(R),
        [L, A] = (0, o.c)(R, [P, f.y]),
        D = (0, f.y)(),
        [I, z] = L(R),
        [T, U] = L(R),
        F = e => {
            let {
                __scopeSelect: a,
                children: l,
                open: n,
                defaultOpen: r,
                onOpenChange: i,
                value: o,
                defaultValue: d,
                onValueChange: u,
                dir: c,
                name: p,
                autoComplete: v,
                disabled: h,
                required: g,
                form: w
            } = e, b = D(a), [S, E] = t.useState(null), [C, j] = t.useState(null), [M, R] = t.useState(!1), N = (0, s.f)(c), [P = !1, L] = (0, x.f)({
                prop: n,
                defaultProp: r,
                onChange: i
            }), [A, z] = (0, x.f)({
                prop: o,
                defaultProp: d,
                onChange: u
            }), U = t.useRef(null), F = !S || w || !!S.closest("form"), [O, X] = t.useState(new Set), V = Array.from(O).map(e => e.props.value).join(";");
            return (0, y.jsx)(f.F, {
                ...b,
                children: (0, y.jsxs)(I, {
                    required: g,
                    scope: a,
                    trigger: S,
                    onTriggerChange: E,
                    valueNode: C,
                    onValueNodeChange: j,
                    valueNodeHasChildren: M,
                    onValueNodeHasChildrenChange: R,
                    contentId: (0, m.f)(),
                    value: A,
                    onValueChange: z,
                    open: P,
                    onOpenChange: L,
                    dir: N,
                    triggerPointerDownPosRef: U,
                    disabled: h,
                    children: [(0, y.jsx)(k.Provider, {
                        scope: a,
                        children: (0, y.jsx)(T, {
                            scope: e.__scopeSelect,
                            onNativeOptionAdd: t.useCallback(e => {
                                X(t => new Set(t).add(e))
                            }, []),
                            onNativeOptionRemove: t.useCallback(e => {
                                X(t => {
                                    let a = new Set(t);
                                    return a.delete(e), a
                                })
                            }, []),
                            children: l
                        })
                    }), F ? (0, y.jsxs)(eb, {
                        "aria-hidden": !0,
                        required: g,
                        tabIndex: -1,
                        name: p,
                        autoComplete: v,
                        value: A,
                        onChange: e => z(e.target.value),
                        disabled: h,
                        form: w,
                        children: [void 0 === A ? (0, y.jsx)("option", {
                            value: ""
                        }) : null, Array.from(O)]
                    }, V) : null]
                })
            })
        };
    F.displayName = R;
    var O = "SelectTrigger",
        X = t.forwardRef((e, a) => {
            let {
                __scopeSelect: l,
                disabled: r = !1,
                ...o
            } = e, s = D(l), d = z(O, l), u = d.disabled || r, c = (0, i.j)(a, d.onTriggerChange), m = N(l), p = t.useRef("touch"), [h, g, x] = ey(e => {
                let t = m().filter(e => !e.disabled),
                    a = t.find(e => e.value === d.value),
                    l = eS(t, e, a);
                void 0 !== l && d.onValueChange(l.value)
            }), w = e => {
                u || (d.onOpenChange(!0), x()), e && (d.triggerPointerDownPosRef.current = {
                    x: Math.round(e.pageX),
                    y: Math.round(e.pageY)
                })
            };
            return (0, y.jsx)(f.g, {
                asChild: !0,
                ...s,
                children: (0, y.jsx)(v.V.button, {
                    type: "button",
                    role: "combobox",
                    "aria-controls": d.contentId,
                    "aria-expanded": d.open,
                    "aria-required": d.required,
                    "aria-autocomplete": "none",
                    dir: d.dir,
                    "data-state": d.open ? "open" : "closed",
                    disabled: u,
                    "data-disabled": u ? "" : void 0,
                    "data-placeholder": ew(d.value) ? "" : void 0,
                    ...o,
                    ref: c,
                    onClick: (0, n.f)(o.onClick, e => {
                        e.currentTarget.focus(), "mouse" !== p.current && w(e)
                    }),
                    onPointerDown: (0, n.f)(o.onPointerDown, e => {
                        p.current = e.pointerType;
                        let t = e.target;
                        t.hasPointerCapture(e.pointerId) && t.releasePointerCapture(e.pointerId), 0 === e.button && !1 === e.ctrlKey && "mouse" === e.pointerType && (w(e), e.preventDefault())
                    }),
                    onKeyDown: (0, n.f)(o.onKeyDown, e => {
                        let t = "" !== h.current;
                        e.ctrlKey || e.altKey || e.metaKey || 1 !== e.key.length || g(e.key), (!t || " " !== e.key) && j.includes(e.key) && (w(), e.preventDefault())
                    })
                })
            })
        });
    X.displayName = O;
    var V = "SelectValue",
        K = t.forwardRef((e, t) => {
            let {
                __scopeSelect: a,
                className: l,
                style: n,
                children: r,
                placeholder: o = "",
                ...s
            } = e, d = z(V, a), {
                onValueNodeHasChildrenChange: u
            } = d, c = void 0 !== r, m = (0, i.j)(t, d.onValueNodeChange);
            return (0, w.f)(() => {
                u(c)
            }, [u, c]), (0, y.jsx)(v.V.span, {
                ...s,
                ref: m,
                style: {
                    pointerEvents: "none"
                },
                children: ew(d.value) ? (0, y.jsx)(y.Fragment, {
                    children: o
                }) : r
            })
        });
    K.displayName = V;
    var _ = t.forwardRef((e, t) => {
        let {
            __scopeSelect: a,
            children: l,
            ...n
        } = e;
        return (0, y.jsx)(v.V.span, {
            "aria-hidden": !0,
            ...n,
            ref: t,
            children: l || "▼"
        })
    });
    _.displayName = "SelectIcon";
    var H = e => (0, y.jsx)(p.f, {
        asChild: !0,
        ...e
    });
    H.displayName = "SelectPortal";
    var B = "SelectContent",
        W = t.forwardRef((e, l) => {
            let n = z(B, e.__scopeSelect),
                [r, i] = t.useState();
            return ((0, w.f)(() => {
                i(new DocumentFragment)
            }, []), n.open) ? (0, y.jsx)(Z, {
                ...e,
                ref: l
            }) : r ? a.createPortal((0, y.jsx)(q, {
                scope: e.__scopeSelect,
                children: (0, y.jsx)(k.Slot, {
                    scope: e.__scopeSelect,
                    children: (0, y.jsx)("div", {
                        children: e.children
                    })
                })
            }), r) : null
        });
    W.displayName = B;
    var [q, Y] = L(B), G = (0, h.f)("SelectContent.RemoveScroll"), Z = t.forwardRef((e, a) => {
        let {
            __scopeSelect: l,
            position: r = "item-aligned",
            onCloseAutoFocus: o,
            onEscapeKeyDown: s,
            onPointerDownOutside: m,
            side: f,
            sideOffset: p,
            align: v,
            alignOffset: h,
            arrowPadding: g,
            collisionBoundary: x,
            collisionPadding: w,
            sticky: b,
            hideWhenDetached: S,
            avoidCollisions: j,
            ...M
        } = e, R = z(B, l), [k, P] = t.useState(null), [L, A] = t.useState(null), D = (0, i.j)(a, e => P(e)), [I, T] = t.useState(null), [U, F] = t.useState(null), O = N(l), [X, V] = t.useState(!1), K = t.useRef(!1);
        t.useEffect(() => {
            if (k) return (0, E.f)(k)
        }, [k]), (0, u.f)();
        let _ = t.useCallback(e => {
                let [t, ...a] = O().map(e => e.ref.current), [l] = a.slice(-1), n = document.activeElement;
                for (let a of e)
                    if (a === n || (null == a || a.scrollIntoView({
                            block: "nearest"
                        }), a === t && L && (L.scrollTop = 0), a === l && L && (L.scrollTop = L.scrollHeight), null == a || a.focus(), document.activeElement !== n)) return
            }, [O, L]),
            H = t.useCallback(() => _([I, k]), [_, I, k]);
        t.useEffect(() => {
            X && H()
        }, [X, H]);
        let {
            onOpenChange: W,
            triggerPointerDownPosRef: Y
        } = R;
        t.useEffect(() => {
            if (k) {
                let e = {
                        x: 0,
                        y: 0
                    },
                    t = t => {
                        var a, l, n, r;
                        e = {
                            x: Math.abs(Math.round(t.pageX) - (null != (a = null == (n = Y.current) ? void 0 : n.x) ? a : 0)),
                            y: Math.abs(Math.round(t.pageY) - (null != (l = null == (r = Y.current) ? void 0 : r.y) ? l : 0))
                        }
                    },
                    a = a => {
                        e.x <= 10 && e.y <= 10 ? a.preventDefault() : k.contains(a.target) || W(!1), document.removeEventListener("pointermove", t), Y.current = null
                    };
                return null !== Y.current && (document.addEventListener("pointermove", t), document.addEventListener("pointerup", a, {
                    capture: !0,
                    once: !0
                })), () => {
                    document.removeEventListener("pointermove", t), document.removeEventListener("pointerup", a, {
                        capture: !0
                    })
                }
            }
        }, [k, W, Y]), t.useEffect(() => {
            let e = () => W(!1);
            return window.addEventListener("blur", e), window.addEventListener("resize", e), () => {
                window.removeEventListener("blur", e), window.removeEventListener("resize", e)
            }
        }, [W]);
        let [Z, $] = ey(e => {
            let t = O().filter(e => !e.disabled),
                a = t.find(e => e.ref.current === document.activeElement),
                l = eS(t, e, a);
            l && setTimeout(() => l.ref.current.focus())
        }), ee = t.useCallback((e, t, a) => {
            let l = !K.current && !a;
            (void 0 !== R.value && R.value === t || l) && (T(e), l && (K.current = !0))
        }, [R.value]), et = t.useCallback(() => null == k ? void 0 : k.focus(), [k]), ea = t.useCallback((e, t, a) => {
            let l = !K.current && !a;
            (void 0 !== R.value && R.value === t || l) && F(e)
        }, [R.value]), el = "popper" === r ? Q : J, en = el === Q ? {
            side: f,
            sideOffset: p,
            align: v,
            alignOffset: h,
            arrowPadding: g,
            collisionBoundary: x,
            collisionPadding: w,
            sticky: b,
            hideWhenDetached: S,
            avoidCollisions: j
        } : {};
        return (0, y.jsx)(q, {
            scope: l,
            content: k,
            viewport: L,
            onViewportChange: A,
            itemRefCallback: ee,
            selectedItem: I,
            onItemLeave: et,
            itemTextRefCallback: ea,
            focusSelectedItem: H,
            selectedItemText: U,
            position: r,
            isPositioned: X,
            searchRef: Z,
            children: (0, y.jsx)(C.f, {
                as: G,
                allowPinchZoom: !0,
                children: (0, y.jsx)(c.f, {
                    asChild: !0,
                    trapped: R.open,
                    onMountAutoFocus: e => {
                        e.preventDefault()
                    },
                    onUnmountAutoFocus: (0, n.f)(o, e => {
                        var t;
                        null == (t = R.trigger) || t.focus({
                            preventScroll: !0
                        }), e.preventDefault()
                    }),
                    children: (0, y.jsx)(d.f, {
                        asChild: !0,
                        disableOutsidePointerEvents: !0,
                        onEscapeKeyDown: s,
                        onPointerDownOutside: m,
                        onFocusOutside: e => e.preventDefault(),
                        onDismiss: () => R.onOpenChange(!1),
                        children: (0, y.jsx)(el, {
                            role: "listbox",
                            id: R.contentId,
                            "data-state": R.open ? "open" : "closed",
                            dir: R.dir,
                            onContextMenu: e => e.preventDefault(),
                            ...M,
                            ...en,
                            onPlaced: () => V(!0),
                            ref: D,
                            style: {
                                display: "flex",
                                flexDirection: "column",
                                outline: "none",
                                ...M.style
                            },
                            onKeyDown: (0, n.f)(M.onKeyDown, e => {
                                let t = e.ctrlKey || e.altKey || e.metaKey;
                                if ("Tab" === e.key && e.preventDefault(), t || 1 !== e.key.length || $(e.key), ["ArrowUp", "ArrowDown", "Home", "End"].includes(e.key)) {
                                    let t = O().filter(e => !e.disabled).map(e => e.ref.current);
                                    if (["ArrowUp", "End"].includes(e.key) && (t = t.slice().reverse()), ["ArrowUp", "ArrowDown"].includes(e.key)) {
                                        let a = e.target,
                                            l = t.indexOf(a);
                                        t = t.slice(l + 1)
                                    }
                                    setTimeout(() => _(t)), e.preventDefault()
                                }
                            })
                        })
                    })
                })
            })
        })
    });
    Z.displayName = "SelectContentImpl";
    var J = t.forwardRef((e, a) => {
        let {
            __scopeSelect: n,
            onPlaced: r,
            ...o
        } = e, s = z(B, n), d = Y(B, n), [u, c] = t.useState(null), [m, f] = t.useState(null), p = (0, i.j)(a, e => f(e)), h = N(n), g = t.useRef(!1), x = t.useRef(!0), {
            viewport: b,
            selectedItem: S,
            selectedItemText: E,
            focusSelectedItem: C
        } = d, j = t.useCallback(() => {
            if (s.trigger && s.valueNode && u && m && b && S && E) {
                let e = s.trigger.getBoundingClientRect(),
                    t = m.getBoundingClientRect(),
                    a = s.valueNode.getBoundingClientRect(),
                    n = E.getBoundingClientRect();
                if ("rtl" !== s.dir) {
                    let r = n.left - t.left,
                        i = a.left - r,
                        o = e.left - i,
                        s = e.width + o,
                        d = Math.max(s, t.width),
                        c = window.innerWidth - 10,
                        m = (0, l.f)(i, [10, Math.max(10, c - d)]);
                    u.style.minWidth = s + "px", u.style.left = m + "px"
                } else {
                    let r = t.right - n.right,
                        i = window.innerWidth - a.right - r,
                        o = window.innerWidth - e.right - i,
                        s = e.width + o,
                        d = Math.max(s, t.width),
                        c = window.innerWidth - 10,
                        m = (0, l.f)(i, [10, Math.max(10, c - d)]);
                    u.style.minWidth = s + "px", u.style.right = m + "px"
                }
                let i = h(),
                    o = window.innerHeight - 20,
                    d = b.scrollHeight,
                    c = window.getComputedStyle(m),
                    f = parseInt(c.borderTopWidth, 10),
                    p = parseInt(c.paddingTop, 10),
                    v = parseInt(c.borderBottomWidth, 10),
                    x = f + p + d + parseInt(c.paddingBottom, 10) + v,
                    w = Math.min(5 * S.offsetHeight, x),
                    y = window.getComputedStyle(b),
                    C = parseInt(y.paddingTop, 10),
                    j = parseInt(y.paddingBottom, 10),
                    M = e.top + e.height / 2 - 10,
                    R = S.offsetHeight / 2,
                    k = f + p + (S.offsetTop + R);
                if (k <= M) {
                    let e = i.length > 0 && S === i[i.length - 1].ref.current;
                    u.style.bottom = "0px";
                    let t = Math.max(o - M, R + (e ? j : 0) + (m.clientHeight - b.offsetTop - b.offsetHeight) + v);
                    u.style.height = k + t + "px"
                } else {
                    let e = i.length > 0 && S === i[0].ref.current;
                    u.style.top = "0px";
                    let t = Math.max(M, f + b.offsetTop + (e ? C : 0) + R);
                    u.style.height = t + (x - k) + "px", b.scrollTop = k - M + b.offsetTop
                }
                u.style.margin = "".concat(10, "px 0"), u.style.minHeight = w + "px", u.style.maxHeight = o + "px", null == r || r(), requestAnimationFrame(() => g.current = !0)
            }
        }, [h, s.trigger, s.valueNode, u, m, b, S, E, s.dir, r]);
        (0, w.f)(() => j(), [j]);
        let [M, R] = t.useState();
        (0, w.f)(() => {
            m && R(window.getComputedStyle(m).zIndex)
        }, [m]);
        let k = t.useCallback(e => {
            e && !0 === x.current && (j(), null == C || C(), x.current = !1)
        }, [j, C]);
        return (0, y.jsx)($, {
            scope: n,
            contentWrapper: u,
            shouldExpandOnScrollRef: g,
            onScrollButtonChange: k,
            children: (0, y.jsx)("div", {
                ref: c,
                style: {
                    display: "flex",
                    flexDirection: "column",
                    position: "fixed",
                    zIndex: M
                },
                children: (0, y.jsx)(v.V.div, {
                    ...o,
                    ref: p,
                    style: {
                        boxSizing: "border-box",
                        maxHeight: "100%",
                        ...o.style
                    }
                })
            })
        })
    });
    J.displayName = "SelectItemAlignedPosition";
    var Q = t.forwardRef((e, t) => {
        let {
            __scopeSelect: a,
            align: l = "start",
            collisionPadding: n = 10,
            ...r
        } = e, i = D(a);
        return (0, y.jsx)(f.c, {
            ...i,
            ...r,
            ref: t,
            align: l,
            collisionPadding: n,
            style: {
                boxSizing: "border-box",
                ...r.style,
                "--radix-select-content-transform-origin": "var(--radix-popper-transform-origin)",
                "--radix-select-content-available-width": "var(--radix-popper-available-width)",
                "--radix-select-content-available-height": "var(--radix-popper-available-height)",
                "--radix-select-trigger-width": "var(--radix-popper-anchor-width)",
                "--radix-select-trigger-height": "var(--radix-popper-anchor-height)"
            }
        })
    });
    Q.displayName = "SelectPopperPosition";
    var [$, ee] = L(B, {}), et = "SelectViewport", ea = t.forwardRef((e, a) => {
        let {
            __scopeSelect: l,
            nonce: r,
            ...o
        } = e, s = Y(et, l), d = ee(et, l), u = (0, i.j)(a, s.onViewportChange), c = t.useRef(0);
        return (0, y.jsxs)(y.Fragment, {
            children: [(0, y.jsx)("style", {
                dangerouslySetInnerHTML: {
                    __html: "[data-radix-select-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-select-viewport]::-webkit-scrollbar{display:none}"
                },
                nonce: r
            }), (0, y.jsx)(k.Slot, {
                scope: l,
                children: (0, y.jsx)(v.V.div, {
                    "data-radix-select-viewport": "",
                    role: "presentation",
                    ...o,
                    ref: u,
                    style: {
                        position: "relative",
                        flex: 1,
                        overflow: "hidden auto",
                        ...o.style
                    },
                    onScroll: (0, n.f)(o.onScroll, e => {
                        let t = e.currentTarget,
                            {
                                contentWrapper: a,
                                shouldExpandOnScrollRef: l
                            } = d;
                        if ((null == l ? void 0 : l.current) && a) {
                            let e = Math.abs(c.current - t.scrollTop);
                            if (e > 0) {
                                let l = window.innerHeight - 20,
                                    n = Math.max(parseFloat(a.style.minHeight), parseFloat(a.style.height));
                                if (n < l) {
                                    let r = n + e,
                                        i = Math.min(l, r),
                                        o = r - i;
                                    a.style.height = i + "px", "0px" === a.style.bottom && (t.scrollTop = o > 0 ? o : 0, a.style.justifyContent = "flex-end")
                                }
                            }
                        }
                        c.current = t.scrollTop
                    })
                })
            })]
        })
    });
    ea.displayName = et;
    var el = "SelectGroup",
        [en, er] = L(el);
    t.forwardRef((e, t) => {
        let {
            __scopeSelect: a,
            ...l
        } = e, n = (0, m.f)();
        return (0, y.jsx)(en, {
            scope: a,
            id: n,
            children: (0, y.jsx)(v.V.div, {
                role: "group",
                "aria-labelledby": n,
                ...l,
                ref: t
            })
        })
    }).displayName = el;
    var ei = "SelectLabel";
    t.forwardRef((e, t) => {
        let {
            __scopeSelect: a,
            ...l
        } = e, n = er(ei, a);
        return (0, y.jsx)(v.V.div, {
            id: n.id,
            ...l,
            ref: t
        })
    }).displayName = ei;
    var eo = "SelectItem",
        [es, ed] = L(eo),
        eu = t.forwardRef((e, a) => {
            let {
                __scopeSelect: l,
                value: r,
                disabled: o = !1,
                textValue: s,
                ...d
            } = e, u = z(eo, l), c = Y(eo, l), f = u.value === r, [p, h] = t.useState(null != s ? s : ""), [g, x] = t.useState(!1), w = (0, i.j)(a, e => {
                var t;
                return null == (t = c.itemRefCallback) ? void 0 : t.call(c, e, r, o)
            }), b = (0, m.f)(), S = t.useRef("touch"), E = () => {
                o || (u.onValueChange(r), u.onOpenChange(!1))
            };
            if ("" === r) throw Error("A <Select.Item /> must have a value prop that is not an empty string. This is because the Select value can be set to an empty string to clear the selection and show the placeholder.");
            return (0, y.jsx)(es, {
                scope: l,
                value: r,
                disabled: o,
                textId: b,
                isSelected: f,
                onItemTextChange: t.useCallback(e => {
                    h(t => {
                        var a;
                        return t || (null != (a = null == e ? void 0 : e.textContent) ? a : "").trim()
                    })
                }, []),
                children: (0, y.jsx)(k.ItemSlot, {
                    scope: l,
                    value: r,
                    disabled: o,
                    textValue: p,
                    children: (0, y.jsx)(v.V.div, {
                        role: "option",
                        "aria-labelledby": b,
                        "data-highlighted": g ? "" : void 0,
                        "aria-selected": f && g,
                        "data-state": f ? "checked" : "unchecked",
                        "aria-disabled": o || void 0,
                        "data-disabled": o ? "" : void 0,
                        tabIndex: o ? void 0 : -1,
                        ...d,
                        ref: w,
                        onFocus: (0, n.f)(d.onFocus, () => x(!0)),
                        onBlur: (0, n.f)(d.onBlur, () => x(!1)),
                        onClick: (0, n.f)(d.onClick, () => {
                            "mouse" !== S.current && E()
                        }),
                        onPointerUp: (0, n.f)(d.onPointerUp, () => {
                            "mouse" === S.current && E()
                        }),
                        onPointerDown: (0, n.f)(d.onPointerDown, e => {
                            S.current = e.pointerType
                        }),
                        onPointerMove: (0, n.f)(d.onPointerMove, e => {
                            if (S.current = e.pointerType, o) {
                                var t;
                                null == (t = c.onItemLeave) || t.call(c)
                            } else "mouse" === S.current && e.currentTarget.focus({
                                preventScroll: !0
                            })
                        }),
                        onPointerLeave: (0, n.f)(d.onPointerLeave, e => {
                            if (e.currentTarget === document.activeElement) {
                                var t;
                                null == (t = c.onItemLeave) || t.call(c)
                            }
                        }),
                        onKeyDown: (0, n.f)(d.onKeyDown, e => {
                            var t;
                            ((null == (t = c.searchRef) ? void 0 : t.current) === "" || " " !== e.key) && (M.includes(e.key) && E(), " " === e.key && e.preventDefault())
                        })
                    })
                })
            })
        });
    eu.displayName = eo;
    var ec = "SelectItemText",
        em = t.forwardRef((e, l) => {
            let {
                __scopeSelect: n,
                className: r,
                style: o,
                ...s
            } = e, d = z(ec, n), u = Y(ec, n), c = ed(ec, n), m = U(ec, n), [f, p] = t.useState(null), h = (0, i.j)(l, e => p(e), c.onItemTextChange, e => {
                var t;
                return null == (t = u.itemTextRefCallback) ? void 0 : t.call(u, e, c.value, c.disabled)
            }), g = null == f ? void 0 : f.textContent, x = t.useMemo(() => (0, y.jsx)("option", {
                value: c.value,
                disabled: c.disabled,
                children: g
            }, c.value), [c.disabled, c.value, g]), {
                onNativeOptionAdd: b,
                onNativeOptionRemove: S
            } = m;
            return (0, w.f)(() => (b(x), () => S(x)), [b, S, x]), (0, y.jsxs)(y.Fragment, {
                children: [(0, y.jsx)(v.V.span, {
                    id: c.textId,
                    ...s,
                    ref: h
                }), c.isSelected && d.valueNode && !d.valueNodeHasChildren ? a.createPortal(s.children, d.valueNode) : null]
            })
        });
    em.displayName = ec;
    var ef = "SelectItemIndicator",
        ep = t.forwardRef((e, t) => {
            let {
                __scopeSelect: a,
                ...l
            } = e;
            return ed(ef, a).isSelected ? (0, y.jsx)(v.V.span, {
                "aria-hidden": !0,
                ...l,
                ref: t
            }) : null
        });
    ep.displayName = ef;
    var ev = "SelectScrollUpButton";
    t.forwardRef((e, a) => {
        let l = Y(ev, e.__scopeSelect),
            n = ee(ev, e.__scopeSelect),
            [r, o] = t.useState(!1),
            s = (0, i.j)(a, n.onScrollButtonChange);
        return (0, w.f)(() => {
            if (l.viewport && l.isPositioned) {
                let e = function() {
                        o(t.scrollTop > 0)
                    },
                    t = l.viewport;
                return e(), t.addEventListener("scroll", e), () => t.removeEventListener("scroll", e)
            }
        }, [l.viewport, l.isPositioned]), r ? (0, y.jsx)(eg, {
            ...e,
            ref: s,
            onAutoScroll: () => {
                let {
                    viewport: e,
                    selectedItem: t
                } = l;
                e && t && (e.scrollTop = e.scrollTop - t.offsetHeight)
            }
        }) : null
    }).displayName = ev;
    var eh = "SelectScrollDownButton";
    t.forwardRef((e, a) => {
        let l = Y(eh, e.__scopeSelect),
            n = ee(eh, e.__scopeSelect),
            [r, o] = t.useState(!1),
            s = (0, i.j)(a, n.onScrollButtonChange);
        return (0, w.f)(() => {
            if (l.viewport && l.isPositioned) {
                let e = function() {
                        let e = t.scrollHeight - t.clientHeight;
                        o(Math.ceil(t.scrollTop) < e)
                    },
                    t = l.viewport;
                return e(), t.addEventListener("scroll", e), () => t.removeEventListener("scroll", e)
            }
        }, [l.viewport, l.isPositioned]), r ? (0, y.jsx)(eg, {
            ...e,
            ref: s,
            onAutoScroll: () => {
                let {
                    viewport: e,
                    selectedItem: t
                } = l;
                e && t && (e.scrollTop = e.scrollTop + t.offsetHeight)
            }
        }) : null
    }).displayName = eh;
    var eg = t.forwardRef((e, a) => {
        let {
            __scopeSelect: l,
            onAutoScroll: r,
            ...i
        } = e, o = Y("SelectScrollButton", l), s = t.useRef(null), d = N(l), u = t.useCallback(() => {
            null !== s.current && (window.clearInterval(s.current), s.current = null)
        }, []);
        return t.useEffect(() => () => u(), [u]), (0, w.f)(() => {
            var e;
            let t = d().find(e => e.ref.current === document.activeElement);
            null == t || null == (e = t.ref.current) || e.scrollIntoView({
                block: "nearest"
            })
        }, [d]), (0, y.jsx)(v.V.div, {
            "aria-hidden": !0,
            ...i,
            ref: a,
            style: {
                flexShrink: 0,
                ...i.style
            },
            onPointerDown: (0, n.f)(i.onPointerDown, () => {
                null === s.current && (s.current = window.setInterval(r, 50))
            }),
            onPointerMove: (0, n.f)(i.onPointerMove, () => {
                var e;
                null == (e = o.onItemLeave) || e.call(o), null === s.current && (s.current = window.setInterval(r, 50))
            }),
            onPointerLeave: (0, n.f)(i.onPointerLeave, () => {
                u()
            })
        })
    });
    t.forwardRef((e, t) => {
        let {
            __scopeSelect: a,
            ...l
        } = e;
        return (0, y.jsx)(v.V.div, {
            "aria-hidden": !0,
            ...l,
            ref: t
        })
    }).displayName = "SelectSeparator";
    var ex = "SelectArrow";

    function ew(e) {
        return "" === e || void 0 === e
    }
    t.forwardRef((e, t) => {
        let {
            __scopeSelect: a,
            ...l
        } = e, n = D(a), r = z(ex, a), i = Y(ex, a);
        return r.open && "popper" === i.position ? (0, y.jsx)(f.j, {
            ...n,
            ...l,
            ref: t
        }) : null
    }).displayName = ex;
    var eb = t.forwardRef((e, a) => {
        let {
            value: l,
            ...n
        } = e, r = t.useRef(null), o = (0, i.j)(a, r), s = (0, b.f)(l);
        return t.useEffect(() => {
            let e = r.current,
                t = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, "value").set;
            if (s !== l && t) {
                let a = new Event("change", {
                    bubbles: !0
                });
                t.call(e, l), e.dispatchEvent(a)
            }
        }, [s, l]), (0, y.jsx)(S, {
            asChild: !0,
            children: (0, y.jsx)("select", {
                ...n,
                ref: o,
                defaultValue: l
            })
        })
    });

    function ey(e) {
        let a = (0, g.f)(e),
            l = t.useRef(""),
            n = t.useRef(0),
            r = t.useCallback(e => {
                let t = l.current + e;
                a(t),
                    function e(t) {
                        l.current = t, window.clearTimeout(n.current), "" !== t && (n.current = window.setTimeout(() => e(""), 1e3))
                    }(t)
            }, [a]),
            i = t.useCallback(() => {
                l.current = "", window.clearTimeout(n.current)
            }, []);
        return t.useEffect(() => () => window.clearTimeout(n.current), []), [l, r, i]
    }

    function eS(e, t, a) {
        var l, n;
        let r = t.length > 1 && Array.from(t).every(e => e === t[0]) ? t[0] : t,
            i = a ? e.indexOf(a) : -1,
            o = (l = e, n = Math.max(i, 0), l.map((e, t) => l[(n + t) % l.length]));
        1 === r.length && (o = o.filter(e => e !== a));
        let s = o.find(e => e.textValue.toLowerCase().startsWith(r.toLowerCase()));
        return s !== a ? s : void 0
    }
    eb.displayName = "BubbleSelect", e.s(["c", 0, W, "W", 0, _, "M", 0, eu, "j", 0, ep, "s", 0, em, "z", 0, H, "F", 0, F, "d", 0, X, "A", 0, K, "n", 0, ea], 548223)
}, 430308, e => {
    "use strict";
    var t = e.i(249024),
        a = e.i(335020),
        l = e.i(643766);
    let n = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600",
            XLarge: "size-700"
        },
        r = (0, l.forwardRef)((e, r) => {
            let {
                src: i,
                alt: o,
                initials: s,
                icon: d = "icon-filled-person",
                size: u = "Medium",
                className: c,
                ...m
            } = e, [f, p] = (0, l.useState)(), v = !!i && i !== f;
            return l.default.createElement("span", {
                ref: r,
                role: o ? "img" : void 0,
                "aria-label": o || void 0,
                "aria-hidden": !o || void 0,
                ...m,
                className: (0, a.U)("foundation-web-avatar-icon inline-flex items-center justify-center shrink-0 [overflow:hidden] radius-circle select-none bg-shift-200 content-emphasis", n[u], c)
            }, v ? l.default.createElement("img", {
                src: i,
                alt: "",
                className: "size-full [object-fit:cover]",
                onError: () => p(i)
            }) : l.default.createElement("span", {
                "aria-hidden": !0,
                className: "inline-flex items-center justify-center size-full"
            }, s ? l.default.createElement("span", {
                className: "text-caption-small text-no-wrap"
            }, s) : l.default.createElement(t.f, {
                name: d,
                className: "!size-[75%]"
            })))
        });
    r.displayName = "AvatarIcon", e.s(["f", 0, r])
}, 92578, e => {
    "use strict";
    var t = e.i(368999),
        a = e.i(975421),
        l = e.i(634753),
        n = e.i(713670),
        r = e.i(200921),
        i = e.i(335020),
        o = e.i(643766),
        s = e.i(548223);
    let d = (0, o.createContext)(null),
        u = {
            XSmall: "size-300",
            Small: "size-400",
            Medium: "size-500",
            Large: "size-600"
        },
        c = {
            XSmall: "padding-x-medium",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-large"
        },
        m = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        f = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        p = {
            XSmall: "gap-xsmall",
            Small: "gap-small",
            Medium: "gap-small",
            Large: "gap-small"
        },
        v = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        h = {
            XSmall: "height-600",
            Small: "height-800",
            Medium: "height-1000",
            Large: "height-1200"
        },
        g = (0, o.forwardRef)((e, g) => {
            let {
                label: x,
                labelTooltip: w,
                ariaLabelledBy: b,
                ariaLabel: y,
                className: S,
                size: E,
                variant: C = "Standard",
                value: j,
                placeholder: M,
                isDisabled: R,
                hasError: k,
                hint: N,
                onValueChange: P,
                onOpenChange: L,
                children: A
            } = e, D = (0, a.f)(), [I, z] = (0, o.useState)(!1), [T, U] = (0, o.useState)(!1), F = void 0 !== j && "" !== j || I;
            (0, o.useEffect)(() => {
                let e = e => {
                        (0, n.f)(e) && U(!0)
                    },
                    t = () => U(!1);
                return window.addEventListener("keydown", e, !0), window.addEventListener("pointerdown", t, !0), () => {
                    window.removeEventListener("keydown", e, !0), window.removeEventListener("pointerdown", t, !0)
                }
            }, []);
            let O = (0, o.useMemo)(() => ({
                    size: E,
                    hasSelection: F,
                    isKeyboardNavigation: T
                }), [E, F, T]),
                X = x ? o.default.createElement("span", {
                    id: D,
                    className: (0, i.U)(m[E], "content-emphasis")
                }, x) : null;
            return o.default.createElement(d.Provider, {
                value: O
            }, o.default.createElement("div", {
                className: (0, i.U)("flex flex-col", R && ["opacity-[0.5]", "pointer-events-none"], p[E], S)
            }, X && (w ? o.default.createElement("div", {
                className: "flex items-center gap-xsmall"
            }, X, o.default.createElement(l.f, w)) : X), o.default.createElement(s.F, {
                value: j,
                disabled: R,
                onValueChange: e => {
                    void 0 === j && z(!0), null == P || P(e)
                },
                onOpenChange: L
            }, o.default.createElement(s.d, {
                onPointerDownCapture: () => U(!1),
                className: (0, i.U)("relative clip group/interactable outline-none", "foundation-web-input flex items-center justify-between width-full cursor-pointer", r.L[C], r.U[C], v[E], h[E], c[E], f[E], k ? "stroke-system-alert" : "stroke-contrast-alpha", T && (k ? "focus-visible:stroke-system-alert" : "focus-visible:stroke-system-emphasis"), F ? "content-emphasis" : "content-default"),
                ref: g,
                "aria-labelledby": x ? D : b,
                "aria-label": y
            }, o.default.createElement(t.v, null), o.default.createElement("div", {
                className: "grow-1 text-truncate-split text-align-x-left"
            }, o.default.createElement(s.A, {
                placeholder: M
            })), o.default.createElement(s.W, {
                className: (0, i.U)(u[E], "icon icon-regular-chevron-large-down")
            })), o.default.createElement(s.z, null, o.default.createElement(s.c, {
                position: "popper",
                onPointerMoveCapture: () => U(!1),
                className: "padding-y-small foundation-web-portal-zindex",
                style: {
                    maxHeight: "var(--radix-select-content-available-height)"
                }
            }, A))), N && o.default.createElement("span", {
                className: (0, i.U)("text-caption-small", {
                    "content-system-alert": k,
                    "content-default": !k
                })
            }, N)))
        });
    g.displayName = "Dropdown", e.s(["x", 0, g, "d", 0, d])
}, 307640, e => {
    "use strict";
    var t = e.i(368999),
        a = e.i(613175),
        l = e.i(323056),
        n = e.i(335020),
        r = e.i(643766),
        i = e.i(637068);
    let o = {
            Large: "size-1200",
            Medium: "size-1000",
            Small: "size-800",
            XSmall: "size-600"
        },
        s = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-700"
        },
        d = {
            Large: {
                circular: "radius-circle",
                square: "radius-medium"
            },
            Medium: {
                circular: "radius-circle",
                square: "radius-medium"
            },
            Small: {
                circular: "radius-circle",
                square: "radius-medium"
            },
            XSmall: {
                circular: "radius-circle",
                square: "radius-small"
            }
        },
        u = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-alert",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        c = {
            Emphasis: "bg-action-standard",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        m = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-shift-300",
            OverMedia: "bg-over-media-0"
        },
        f = {
            Default: {
                Emphasis: "content-action-emphasis",
                Standard: "content-action-standard",
                Alert: "content-action-alert",
                Utility: "content-emphasis",
                OverMedia: "content-emphasis"
            },
            Inverse: {
                Emphasis: "content-inverse-action-emphasis",
                Standard: "content-inverse-action-standard",
                Alert: "content-inverse-action-alert",
                Utility: "content-inverse-emphasis",
                OverMedia: "content-inverse-emphasis"
            }
        },
        p = {
            Default: {
                Emphasis: "content-action-standard",
                Standard: "content-action-standard",
                Alert: "content-action-standard",
                Utility: "content-emphasis",
                OverMedia: "content-emphasis"
            },
            Inverse: {
                Emphasis: "content-inverse-action-standard",
                Standard: "content-inverse-action-standard",
                Alert: "content-inverse-action-standard",
                Utility: "content-inverse-emphasis",
                OverMedia: "content-inverse-emphasis"
            }
        },
        v = (0, r.forwardRef)((e, v) => {
            var h, g, x;
            let w, {
                    className: b,
                    icon: y,
                    ariaLabel: S,
                    isDisabled: E = !1,
                    isCircular: C = !1,
                    isSelected: j = !1,
                    size: M,
                    variant: R = "Emphasis",
                    iconColor: k = "Default",
                    asChild: N,
                    children: P,
                    ...L
                } = e,
                A = null != (h = null != (g = null == (x = (0, r.useContext)(l.f)) ? void 0 : x.size) ? g : M) ? h : "Large";
            w = E ? c[R] : j ? m[R] : u[R];
            let D = (0, n.U)("foundation-web-icon-button", E ? a.f : [t.Y, "cursor-pointer"], "relative grow-0 shrink-0 basis-auto flex items-center justify-center padding-none stroke-none select-none", o[A], d[A][C ? "circular" : "square"], w, b),
                I = r.default.createElement(r.default.Fragment, null, r.default.createElement(t.v, null), r.default.createElement("span", {
                    className: (0, n.U)("icon", y, s[A], E ? p[k][R] : f[k][R])
                }));
            if (N) {
                let {
                    as: e,
                    ...t
                } = L, a = r.default.Children.only(P);
                return r.default.createElement(i.M, {
                    ref: v,
                    ...t,
                    className: D,
                    "aria-label": S,
                    "aria-disabled": E || void 0
                }, r.default.cloneElement(a, {}, I))
            }
            if ("a" === L.as) {
                let {
                    as: e,
                    href: t,
                    ...a
                } = L;
                return r.default.createElement("a", {
                    ref: v,
                    ...a,
                    "aria-label": S,
                    "aria-disabled": E,
                    href: E ? void 0 : t,
                    className: D
                }, I)
            }
            let {
                as: z,
                ...T
            } = L;
            return r.default.createElement("button", {
                ref: v,
                type: "button",
                ...T,
                "aria-label": S,
                disabled: E,
                className: D
            }, I)
        });
    e.s(["f", 0, v])
}, 296699, e => {
    "use strict";
    var t = e.i(368999),
        a = e.i(249024),
        l = e.i(962310),
        n = e.i(652316),
        r = e.i(430308),
        i = e.i(92578),
        o = e.i(335020),
        s = e.i(643766),
        d = e.i(637068),
        u = e.i(548223),
        c = e.i(114903);
    let m = {
            XSmall: "radius-medium",
            Small: "radius-large",
            Medium: "radius-large",
            Large: "radius-large"
        },
        f = {
            XSmall: "padding-xsmall",
            Small: "padding-small",
            Medium: "padding-small",
            Large: "padding-small"
        },
        p = {
            XSmall: "[.foundation-web-menu-section+&]:[margin-block-start:calc(var(--padding-xsmall)*2)]",
            Small: "[.foundation-web-menu-section+&]:[margin-block-start:calc(var(--padding-small)*2)]",
            Medium: "[.foundation-web-menu-section+&]:[margin-block-start:calc(var(--padding-small)*2)]",
            Large: "[.foundation-web-menu-section+&]:[margin-block-start:calc(var(--padding-small)*2)]"
        },
        v = {
            XSmall: "[margin-inline:calc(var(--padding-xsmall)*-1)] [margin-block:var(--padding-xsmall)]",
            Small: "[margin-inline:calc(var(--padding-small)*-1)] [margin-block:var(--padding-small)]",
            Medium: "[margin-inline:calc(var(--padding-small)*-1)] [margin-block:var(--padding-small)]",
            Large: "[margin-inline:calc(var(--padding-small)*-1)] [margin-block:var(--padding-small)]"
        },
        h = {
            XSmall: "padding-x-small",
            Small: "padding-x-small",
            Medium: "padding-x-[var(--size-250)]",
            Large: "padding-x-[var(--size-350)]"
        },
        g = {
            XSmall: "padding-right-small",
            Small: "padding-right-small",
            Medium: "padding-right-[var(--size-250)]",
            Large: "padding-right-[var(--size-350)]"
        },
        x = {
            XSmall: "padding-y-xsmall",
            Small: "padding-y-small",
            Medium: "padding-y-small",
            Large: "padding-y-medium"
        },
        w = {
            XSmall: "gap-x-[var(--size-150)]",
            Small: "gap-x-[var(--size-150)]",
            Medium: "gap-x-[var(--size-150)]",
            Large: "gap-x-small"
        },
        b = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-500",
            Large: "size-600"
        },
        y = {
            XSmall: "Small",
            Small: "Medium",
            Medium: "Medium",
            Large: "Large"
        },
        S = {
            XSmall: "Small",
            Small: "Medium",
            Medium: "Medium",
            Large: "Large"
        },
        E = {
            XSmall: "XSmall",
            Small: "Small",
            Medium: "Medium",
            Large: "Large"
        },
        C = {
            XSmall: "Small",
            Small: "Small",
            Medium: "Medium",
            Large: "Large"
        },
        j = {
            XSmall: "XSmall",
            Small: "XSmall",
            Medium: "XSmall",
            Large: "Small"
        },
        M = {
            XSmall: "min-height-600",
            Small: "min-height-800",
            Medium: "min-height-1000",
            Large: "min-height-1200"
        },
        R = {
            XSmall: "gap-y-xxsmall",
            Small: "gap-y-xxsmall",
            Medium: "gap-y-xsmall",
            Large: "gap-y-xsmall"
        },
        k = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        N = {
            XSmall: "text-caption-small",
            Small: "text-caption-small",
            Medium: "text-caption-medium",
            Large: "text-caption-large"
        },
        P = {
            XSmall: "padding-left-[var(--size-500)]",
            Small: "padding-left-[var(--size-600)]",
            Medium: "padding-left-[var(--size-700)]",
            Large: "padding-left-[var(--size-800)]"
        },
        L = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-small",
            Large: "text-body-medium"
        },
        A = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        D = {
            XSmall: "width-500",
            Small: "width-600",
            Medium: "width-700",
            Large: "width-800"
        },
        I = {
            XSmall: "height-400",
            Small: "height-400",
            Medium: "height-500",
            Large: "height-600"
        },
        z = "height-[1lh]",
        T = (e, t) => (0, o.U)(D[e], t ? z : I[e]),
        U = e => {
            let {
                children: t
            } = e;
            return s.default.createElement("span", {
                className: (0, o.U)("flex items-center shrink-0", z)
            }, t)
        },
        F = (e, t) => t && null != e ? s.default.createElement(U, null, e) : e,
        O = (e, t, l) => {
            if (null == e || !1 === e) return null;
            let n = s.default.isValidElement(e) && (e.type === q || e.type === a.f),
                r = s.default.isValidElement(e) && e.type === a.f ? s.default.cloneElement(e, {
                    size: S[t]
                }) : e,
                i = s.default.createElement("span", {
                    "data-testid": "foundation-web-menu-leading",
                    className: (0, o.U)("inline-flex shrink-0 items-center justify-center", n && b[t])
                }, r);
            return l ? s.default.createElement(U, null, i) : i
        },
        X = {
            XSmall: "Small",
            Small: "Small",
            Medium: "Medium",
            Large: "Large"
        },
        V = s.default.forwardRef((e, t) => {
            let {
                size: l,
                className: n,
                ...r
            } = e;
            return s.default.createElement(a.f, {
                ref: t,
                name: "icon-regular-check",
                size: X[l],
                className: (0, o.U)("content-emphasis", n),
                ...r
            })
        });
    V.displayName = "CheckIcon";
    let K = e => {
            let {
                size: t,
                mode: a,
                checked: l,
                hasDescription: n
            } = e;
            return s.default.createElement("span", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-menu-item-check",
                className: (0, o.U)("flex items-center justify-center shrink-0", T(t, n))
            }, "dropdown" === a ? s.default.createElement(u.j, {
                asChild: !0
            }, s.default.createElement(V, {
                size: t
            })) : l && s.default.createElement(V, {
                size: t
            }))
        },
        _ = (0, s.createContext)(null),
        H = (0, s.createContext)(null),
        B = (0, s.createContext)(!1),
        W = () => {
            let e = (0, s.useContext)(_);
            if (!e) throw Error("Menu components must be used within a Menu");
            return e
        },
        q = e => {
            let {
                type: t,
                src: a,
                alt: l
            } = e, {
                size: n
            } = W(), [i, d] = (0, s.useState)();
            if ("Media" === t) {
                let e = !!a && a !== i;
                return s.default.createElement("span", {
                    "data-testid": "foundation-web-menu-leading-media",
                    className: (0, o.U)("inline-flex shrink-0 [overflow:hidden] radius-xsmall bg-shift-200", b[n])
                }, e ? s.default.createElement("img", {
                    alt: null != l ? l : "",
                    className: "size-full [object-fit:cover]",
                    src: a,
                    onError: () => d(a)
                }) : null)
            }
            return s.default.createElement(r.f, {
                alt: l,
                size: y[n],
                src: a
            })
        };
    e.s(["k", 0, e => {
        var t;
        let {
            children: a,
            className: l,
            size: n
        } = e, r = (0, s.useContext)(i.d), d = r ? "dropdown" : "standalone", p = null != (t = null != n ? n : null == r ? void 0 : r.size) ? t : "Medium", [v, h] = (0, s.useState)(0), g = (0, s.useCallback)(() => (h(e => e + 1), () => h(e => e - 1)), []), x = "standalone" === d && v > 0, w = (0, s.useContext)(B), b = (0, s.useMemo)(() => ({
            size: p,
            mode: d,
            hasCheckedItem: x,
            registerCheckedItem: g
        }), [p, d, x, g]), y = (0, o.U)("foundation-web-menu bg-surface-200 stroke-standard stroke-default shadow-transient-high", m[p], f[p], "[box-sizing:border-box]", l), S = "standalone" === d ? s.default.createElement(c.F, {
            asChild: !0,
            orientation: "vertical",
            loop: !0
        }, s.default.createElement("div", {
            role: w ? "none" : "menu",
            tabIndex: -1,
            className: y
        }, a)) : s.default.createElement("div", {
            className: y
        }, a);
        return s.default.createElement(_.Provider, {
            value: b
        }, "dropdown" === d ? s.default.createElement(u.n, {
            asChild: !0,
            style: {
                width: "var(--radix-popper-anchor-width)"
            }
        }, S) : S)
    }, "d", 0, e => {
        let n, r, {
                value: m,
                leading: f,
                title: p,
                description: v,
                submenu: b,
                trailing: y,
                isChecked: S = !1,
                disabled: E,
                className: j,
                onSelect: N,
                asChild: P,
                children: D,
                ...I
            } = e,
            {
                size: z,
                mode: T,
                hasCheckedItem: U,
                registerCheckedItem: X
            } = W(),
            V = (0, s.useContext)(i.d);
        (0, s.useLayoutEffect)(() => {
            if ("standalone" === T && S) return X()
        }, [T, S, X]);
        let _ = void 0 !== b,
            q = "standalone" === T && _,
            Y = (0, s.useContext)(H),
            [G, Z] = (0, s.useState)(!1),
            J = (0, s.useCallback)(() => {
                Z(!1), null == Y || Y()
            }, [Y]);
        if ("dropdown" === T && _) throw Error("MenuItem `submenu` is only supported in a standalone Menu.");
        let Q = "dropdown" === T && (null == V ? void 0 : V.hasSelection) === !0 || "standalone" === T && U,
            $ = (0, o.U)(t.Y, "foundation-web-menu-item flex content-default text-truncate-split focus-visible:hover:outline-none cursor-pointer stroke-none bg-none text-align-x-left width-full [box-sizing:border-box]", v ? "items-start" : "items-center", "dropdown" === T && !(null == V ? void 0 : V.isKeyboardNavigation) && "focus-visible:outline-none", k[z], M[z], Q ? "padding-left-none" : h[z], Q && g[z], x[z], Q ? void 0 : w[z], A[z], E && "opacity-[0.5]", E && "pointer-events-none", j),
            ee = "dropdown" === T ? "group-data-[highlighted]/interactable:bg-[var(--color-state-hover)]" : void 0,
            et = s.default.createElement("span", {
                className: "foundation-web-menu-item-title min-width-0 text-no-wrap text-truncate-split content-emphasis"
            }, p);
        switch (T) {
            case "dropdown":
                et = s.default.createElement(u.s, {
                    asChild: !0
                }, et);
                break;
            case "standalone":
                break;
            default:
                console.error("Invalid menu mode:", T)
        }
        let ea = s.default.createElement(s.default.Fragment, null, O(f, z, !!v), s.default.createElement("div", {
                className: (0, o.U)("grow-1 min-width-0 flex flex-col", R[z])
            }, et, v && s.default.createElement("div", {
                className: (0, o.U)("foundation-web-menu-item-description content-muted min-width-0", L[z])
            }, v)), F(q ? s.default.createElement(a.f, {
                className: "content-emphasis",
                "data-testid": "foundation-web-menu-item-chevron",
                name: "icon-regular-chevron-small-right",
                size: C[z]
            }) : y, !!v)),
            el = e => s.default.createElement(s.default.Fragment, null, !E && s.default.createElement(t.v, {
                className: ee
            }), Q && s.default.createElement(K, {
                size: z,
                mode: T,
                checked: S,
                hasDescription: !!v
            }), Q ? s.default.createElement("div", {
                "data-testid": "foundation-web-menu-item-row",
                className: (0, o.U)("flex grow-1 min-width-0", v ? "items-start" : "items-center", w[z])
            }, e) : e),
            en = el(ea);
        "standalone" === T && (n = U ? "menuitemcheckbox" : "menuitem");
        let er = "standalone" === T && U ? S : void 0,
            ei = e => {
                if (!E) {
                    if (q) {
                        e.preventDefault(), Z(e => !e);
                        return
                    }
                    null == N || N(), null == Y || Y()
                }
            },
            eo = e => {
                var t;
                null == (t = I.onKeyDown) || t.call(I, e), e.defaultPrevented || E || !q || "ArrowRight" !== e.key || (e.preventDefault(), Z(!0))
            };
        if (P) {
            let {
                as: e,
                ...t
            } = I, a = s.default.Children.only(D), l = void 0 === p && a.props.children;
            r = s.default.createElement(d.M, {
                ...t,
                role: n,
                "aria-checked": er,
                "aria-disabled": E || void 0,
                "aria-haspopup": q ? "menu" : void 0,
                className: $,
                style: {
                    outlineOffset: 0
                },
                onClick: E ? void 0 : ei,
                onKeyDown: eo
            }, l ? s.default.cloneElement(a, {}, el(a.props.children)) : s.default.cloneElement(a, {}, en))
        } else if ("a" === I.as) {
            let {
                as: e,
                href: t,
                ...a
            } = I;
            r = s.default.createElement("a", {
                ...a,
                role: n,
                "aria-checked": er,
                "aria-disabled": E,
                "aria-haspopup": q ? "menu" : void 0,
                href: E || q ? void 0 : t,
                className: $,
                style: {
                    outlineOffset: 0,
                    textDecoration: "none"
                },
                onClick: E ? void 0 : ei,
                onKeyDown: eo
            }, en)
        } else {
            let {
                as: e,
                ...t
            } = I;
            r = s.default.createElement("button", {
                type: "button",
                ...t,
                role: n,
                "aria-checked": er,
                "aria-disabled": E,
                "aria-haspopup": q ? "menu" : void 0,
                className: $,
                style: {
                    outlineOffset: 0
                },
                onClick: E ? void 0 : ei,
                onKeyDown: eo
            }, en)
        }
        if ("dropdown" === T) return s.default.createElement(u.M, {
            value: m,
            disabled: E,
            asChild: !0
        }, r);
        let es = s.default.createElement(c.M, {
            asChild: !0,
            focusable: !E,
            tabStopId: m
        }, r);
        return q && !E ? s.default.createElement(l.V, {
            open: G,
            onOpenChange: Z
        }, s.default.createElement(l.J, {
            asChild: !0
        }, es), s.default.createElement(l.T, {
            side: "right",
            align: "start",
            role: "menu",
            "aria-label": null != p ? p : m,
            onKeyDown: e => {
                "ArrowLeft" === e.key && (e.preventDefault(), e.stopPropagation(), Z(!1))
            }
        }, s.default.createElement(B.Provider, {
            value: !0
        }, s.default.createElement(H.Provider, {
            value: J
        }, b)))) : es
    }, "U", 0, e => {
        let {
            title: t,
            description: a,
            leading: l,
            trailing: n,
            disabled: r,
            className: d
        } = e, {
            size: u,
            mode: c,
            hasCheckedItem: m
        } = W(), f = (0, s.useContext)(i.d), p = "dropdown" === c && (null == f ? void 0 : f.hasSelection) === !0 || "standalone" === c && m, v = (0, o.U)("foundation-web-menu-label flex content-default text-truncate-split text-align-x-left width-full [box-sizing:border-box]", a ? "items-start" : "items-center", k[u], M[u], p ? "padding-left-none" : h[u], p && g[u], x[u], p ? void 0 : w[u], r && "opacity-[0.5]", d), b = s.default.createElement(s.default.Fragment, null, O(l, u, !!a), s.default.createElement("div", {
            className: (0, o.U)("grow-1 min-width-0 flex flex-col", R[u])
        }, s.default.createElement("span", {
            className: "foundation-web-menu-label-title min-width-0 text-no-wrap text-truncate-split content-emphasis"
        }, t), a && s.default.createElement("div", {
            className: (0, o.U)("foundation-web-menu-label-description content-muted min-width-0", L[u])
        }, a)), F(n, !!a));
        return s.default.createElement("div", {
            role: "none",
            "data-testid": "foundation-web-menu-label",
            className: v
        }, p && s.default.createElement("span", {
            "aria-hidden": !0,
            "data-testid": "foundation-web-menu-label-check-spacer",
            className: (0, o.U)("shrink-0", T(u, !!a))
        }), p ? s.default.createElement("div", {
            className: (0, o.U)("flex grow-1 min-width-0", a ? "items-start" : "items-center", w[u])
        }, b) : b)
    }, "E", 0, q, "T", 0, e => {
        let {
            children: t,
            className: a,
            title: l
        } = e, {
            size: n,
            mode: r,
            hasCheckedItem: d
        } = W(), u = (0, s.useContext)(i.d), c = "dropdown" === r && (null == u ? void 0 : u.hasSelection) === !0 || "standalone" === r && d;
        return s.default.createElement("div", {
            role: "group",
            "aria-label": l || void 0,
            className: (0, o.U)("foundation-web-menu-section", p[n], a)
        }, l ? s.default.createElement("div", {
            "aria-hidden": !0,
            "data-testid": "foundation-web-menu-section-title",
            className: (0, o.U)("foundation-web-menu-section-title content-default width-full [box-sizing:border-box] margin-bottom-[var(--gap-xxsmall)]", N[n], c ? [P[n], g[n]] : h[n])
        }, l) : null, t)
    }, "Z", 0, e => {
        let {
            className: t
        } = e, {
            size: a
        } = W();
        return s.default.createElement("div", {
            role: "separator",
            className: (0, o.U)("foundation-web-menu-separator", v[a], t)
        })
    }, "K", 0, e => {
        let {
            size: t
        } = W(), {
            type: l
        } = e;
        if ("Hint" === l) {
            let {
                text: t
            } = e;
            return s.default.createElement("span", {
                "data-testid": "foundation-web-menu-trailing-hint",
                className: "inline-flex items-center shrink-0 padding-x-xsmall radius-small bg-shift-200 text-caption-medium content-muted"
            }, t)
        }
        if ("Badge" === l) {
            let {
                icon: a,
                label: l,
                variant: r = "Contrast"
            } = e;
            return s.default.createElement(n.t, {
                className: "shrink-0",
                "data-testid": "foundation-web-menu-trailing-badge",
                icon: a,
                label: l,
                size: j[t],
                variant: r
            })
        }
        let {
            name: r
        } = e;
        return s.default.createElement("span", {
            "data-testid": "foundation-web-menu-trailing",
            className: (0, o.U)("inline-flex shrink-0 items-center justify-center", b[t])
        }, s.default.createElement(a.f, {
            className: "content-emphasis",
            name: r,
            size: E[t]
        }))
    }])
}, 962310, e => {
    "use strict";
    var t = e.i(323056),
        a = e.i(335020),
        l = e.i(643766),
        n = e.i(539377);
    let r = e => {
        var t, a, l, n, r, i;
        let o = null != (t = null == (l = (n = window).matchMedia) || null == (a = l.call(n, "(pointer: coarse)")) ? void 0 : a.matches) && t,
            s = null == (r = document.activeElement) ? void 0 : r.matches(":focus-visible");
        if (o && !s) return void e.preventDefault();
        let d = null == (i = e.currentTarget) ? void 0 : i.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
        d && (e.preventDefault(), d.focus())
    };
    e.s(["V", 0, function(e) {
        let {
            open: t,
            defaultOpen: a,
            onOpenChange: r,
            children: i
        } = e;
        return l.createElement(n.F, {
            open: t,
            defaultOpen: a,
            onOpenChange: r
        }, i)
    }, "r", 0, function(e) {
        let {
            asChild: t,
            className: a,
            children: r
        } = e;
        return l.createElement(n.g, {
            asChild: t,
            className: a
        }, r)
    }, "I", 0, function(e) {
        let {
            children: t,
            ...a
        } = e;
        return l.createElement(n.K, a, t)
    }, "T", 0, function(e) {
        let {
            side: i = "bottom",
            align: o = "center",
            sideOffset: s = 4,
            hasBeak: d = !1,
            className: u,
            children: c,
            ariaLabel: m,
            onOpenAutoFocus: f,
            ...p
        } = e, [v, h] = l.useState(0), g = l.useCallback(e => {
            let t;
            e && h(Math.max(...[(t = window.getComputedStyle(e)).borderTopLeftRadius, t.borderTopRightRadius, t.borderBottomRightRadius, t.borderBottomLeftRadius].map(e => Number.parseFloat(e) || 0)))
        }, []);
        return l.createElement(t.f.Provider, {
            value: null
        }, l.createElement(n.z, null, l.createElement(n.c, {
            ref: d ? g : void 0,
            side: i,
            align: o,
            sideOffset: s,
            arrowPadding: d ? v : void 0,
            ...p,
            "aria-label": null != m ? m : p["aria-label"],
            onOpenAutoFocus: null != f ? f : r,
            className: (0, a.U)("foundation-web-portal-zindex", u)
        }, d && l.createElement(n.j, {
            asChild: !0
        }, l.createElement("span", {
            className: "foundation-web-popover-beak"
        })), c)))
    }, "J", 0, function(e) {
        let {
            asChild: t,
            disabled: a,
            className: r,
            children: i
        } = e;
        return l.createElement(n.d, {
            asChild: t,
            disabled: a,
            className: r
        }, i)
    }])
}, 590404, 605365, e => {
    "use strict";
    var t = e.i(335020),
        a = e.i(643766);

    function l(e) {
        let {
            className: l
        } = e;
        return a.default.createElement("svg", {
            xmlns: "http://www.w3.org/2000/svg",
            width: "13",
            height: "6",
            viewBox: "0 0 13 6",
            fill: "none",
            className: (0, t.U)("block", l),
            style: {
                marginTop: -1
            }
        }, a.default.createElement("path", {
            d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
            fill: "currentColor"
        }))
    }
    e.s(["f", 0, l], 605365);
    var n = e.i(866491);
    e.s(["W", 0, function(e) {
        let {
            position: r,
            hasBeak: i = !0,
            title: o,
            description: s,
            ariaLabel: d,
            delayDurationMs: u = 500,
            children: c,
            open: m,
            onOpenChange: f,
            contentClassName: p
        } = e, [v, h] = r.split("-"), g = null != d ? d : "string" == typeof o && null == s ? o : void 0;
        return a.createElement(n.g, {
            delayDuration: u
        }, a.createElement(n.F, {
            open: m,
            onOpenChange: f
        }, c, a.createElement(n.z, null, a.createElement(n.c, {
            side: v,
            align: h,
            "aria-label": g,
            className: (0, t.U)("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", p),
            sideOffset: 5
        }, i && a.createElement(n.j, {
            asChild: !0
        }, a.createElement(l, {
            className: "content-[var(--inverse-surface-0)]"
        })), a.createElement("div", {
            className: "flex flex-col text-truncate-split"
        }, a.createElement("div", {
            className: "text-caption-medium content-inverse-default"
        }, o), s && a.createElement("div", {
            className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
        }, s))))))
    }, "y", 0, function(e) {
        let {
            children: t,
            asChild: l,
            className: r
        } = e;
        return a.createElement(n.d, {
            asChild: l,
            className: r
        }, t)
    }], 590404)
}, 634753, e => {
    "use strict";
    var t = e.i(249024),
        a = e.i(590404),
        l = e.i(643766);
    e.s(["f", 0, e => {
        let {
            title: n,
            description: r,
            position: i = "top-center"
        } = e;
        return l.default.createElement(a.W, {
            position: i,
            title: n,
            description: r
        }, l.default.createElement(a.y, {
            asChild: !0
        }, l.default.createElement("span", {
            role: "button",
            tabIndex: 0,
            "aria-label": n,
            className: "flex items-center content-muted",
            "data-testid": "label-tooltip-trigger"
        }, l.default.createElement(t.f, {
            name: "icon-regular-circle-i",
            size: "Small"
        }))))
    }])
}, 200921, e => {
    "use strict";
    e.s(["L", 0, {
        Standard: "bg-none",
        Contrast: "bg-shift-200",
        Utility: "bg-none"
    }, "U", 0, {
        Standard: "stroke-standard",
        Contrast: "stroke-none",
        Utility: "stroke-none"
    }, "_", 0, ["Standard", "Contrast", "Utility"]])
}, 713670, e => {
    "use strict";
    let t = ["Alt", "Control", "Meta", "Shift"];
    e.s(["f", 0, e => !(e.metaKey || e.ctrlKey || e.altKey || t.includes(e.key))])
}, 975421, e => {
    "use strict";
    var t = e.i(643766);
    let a = 0;
    e.s(["f", 0, function() {
        let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "«r",
            l = (0, t.useRef)();
        return l.current || (a += 1, l.current = "".concat(e).concat(a)), l.current
    }])
}]);

//# debugId=fdd7d5fb-0eb4-b09c-07b4-19a889537502
//# sourceMappingURL=1gux37s41gcc8.js.map