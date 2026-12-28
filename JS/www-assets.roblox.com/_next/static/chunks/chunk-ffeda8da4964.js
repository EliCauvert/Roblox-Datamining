;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "813dbba1-bfd3-d572-c5fe-8d24d54a4fd5")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 126864, e => {
    "use strict";
    var t = e.i(371847);
    e.s(["Beak", 0, function() {
        return t.default.createElement("span", {
            className: "foundation-web-beak"
        })
    }, "useBeakContentProps", 0, function(e) {
        let [r, n] = t.default.useState(0), o = t.default.useCallback(e => {
            let t;
            e && n(Math.max(...[(t = window.getComputedStyle(e)).borderTopLeftRadius, t.borderTopRightRadius, t.borderBottomRightRadius, t.borderBottomLeftRadius].map(e => Number.parseFloat(e) || 0)))
        }, []);
        return e ? {
            ref: o,
            arrowPadding: r
        } : {}
    }])
}, 630204, e => {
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
            platform: p,
            elements: {
                reference: f,
                floating: m
            } = {},
            transform: h = !0,
            whileElementsMounted: g,
            open: v
        } = e, [y, x] = r.useState({
            x: 0,
            y: 0,
            strategy: c,
            placement: u,
            middlewareData: {},
            isPositioned: !1
        }), [w, b] = r.useState(d);
        i(w, d) || b(d);
        let [C, E] = r.useState(null), [R, P] = r.useState(null), A = r.useCallback(e => {
            e !== O.current && (O.current = e, E(e))
        }, []), j = r.useCallback(e => {
            e !== T.current && (T.current = e, P(e))
        }, []), N = f || C, S = m || R, O = r.useRef(null), T = r.useRef(null), k = r.useRef(y), M = null != g, L = s(g), D = s(p), $ = s(v), I = r.useCallback(() => {
            if (!O.current || !T.current) return;
            let e = {
                placement: u,
                strategy: c,
                middleware: w
            };
            D.current && (e.platform = D.current), (0, t.computePosition)(O.current, T.current, e).then(e => {
                let t = {
                    ...e,
                    isPositioned: !1 !== $.current
                };
                F.current && !i(k.current, t) && (k.current = t, n.flushSync(() => {
                    x(t)
                }))
            })
        }, [w, u, c, D, $]);
        o(() => {
            !1 === v && k.current.isPositioned && (k.current.isPositioned = !1, x(e => ({
                ...e,
                isPositioned: !1
            })))
        }, [v]);
        let F = r.useRef(!1);
        o(() => (F.current = !0, () => {
            F.current = !1
        }), []), o(() => {
            if (N && (O.current = N), S && (T.current = S), N && S) {
                if (L.current) return L.current(N, S, I);
                I()
            }
        }, [N, S, I, L, M]);
        let _ = r.useMemo(() => ({
                reference: O,
                floating: T,
                setReference: A,
                setFloating: j
            }), [A, j]),
            H = r.useMemo(() => ({
                reference: N,
                floating: S
            }), [N, S]),
            B = r.useMemo(() => {
                let e = {
                    position: c,
                    left: 0,
                    top: 0
                };
                if (!H.floating) return e;
                let t = l(H.floating, y.x),
                    r = l(H.floating, y.y);
                return h ? {
                    ...e,
                    transform: "translate(" + t + "px, " + r + "px)",
                    ...a(H.floating) >= 1.5 && {
                        willChange: "transform"
                    }
                } : {
                    position: c,
                    left: t,
                    top: r
                }
            }, [c, h, H.floating, y.x, y.y]);
        return r.useMemo(() => ({
            ...y,
            update: I,
            refs: _,
            elements: H,
            floatingStyles: B
        }), [y, I, _, H, B])
    }])
}, 495479, 555876, e => {
    "use strict";
    var t = e.i(982097),
        r = e.i(126864),
        n = e.i(7284),
        o = e.i(371847),
        i = e.i(775453),
        a = e.i(922353),
        l = e.i(9413),
        s = e.i(783660),
        u = e.i(634918),
        c = e.i(721988),
        d = e.i(411207),
        p = e.i(630204),
        f = e.i(422957),
        m = e.i(158051),
        h = e.i(809804),
        g = o.forwardRef((e, t) => {
            let {
                children: r,
                width: n = 10,
                height: o = 5,
                ...i
            } = e;
            return (0, h.jsx)(m.Primitive.svg, {
                ...i,
                ref: t,
                width: n,
                height: o,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? r : (0, h.jsx)("polygon", {
                    points: "0,0 30,0 15,10"
                })
            })
        });
    g.displayName = "Arrow";
    var v = e.i(488248),
        y = e.i(18731),
        x = e.i(570391),
        w = "Popper",
        [b, C] = (0, l.createContextScope)(w),
        [E, R] = b(w),
        P = e => {
            let {
                __scopePopper: t,
                children: r
            } = e, [n, i] = o.useState(null);
            return (0, h.jsx)(E, {
                scope: t,
                anchor: n,
                onAnchorChange: i,
                children: r
            })
        };
    P.displayName = w;
    var A = "PopperAnchor",
        j = o.forwardRef((e, t) => {
            let {
                __scopePopper: r,
                virtualRef: n,
                ...i
            } = e, l = R(A, r), s = o.useRef(null), u = (0, a.useComposedRefs)(t, s);
            return o.useEffect(() => {
                l.onAnchorChange(n?.current || s.current)
            }), n ? null : (0, h.jsx)(m.Primitive.div, {
                ...i,
                ref: u
            })
        });
    j.displayName = A;
    var N = "PopperContent",
        [S, O] = b(N),
        T = o.forwardRef((e, t) => {
            let {
                __scopePopper: r,
                side: n = "bottom",
                sideOffset: i = 0,
                align: l = "center",
                alignOffset: s = 0,
                arrowPadding: u = 0,
                avoidCollisions: c = !0,
                collisionBoundary: d = [],
                collisionPadding: g = 0,
                sticky: w = "partial",
                hideWhenDetached: b = !1,
                updatePositionStrategy: C = "optimized",
                onPlaced: E,
                ...P
            } = e, A = R(N, r), [j, O] = o.useState(null), T = (0, a.useComposedRefs)(t, e => O(e)), [k, M] = o.useState(null), L = (0, x.useSize)(k), F = L?.width ?? 0, _ = L?.height ?? 0, H = "number" == typeof g ? g : {
                top: 0,
                right: 0,
                bottom: 0,
                left: 0,
                ...g
            }, B = Array.isArray(d) ? d : [d], z = B.length > 0, U = {
                padding: H,
                boundary: B.filter(D),
                altBoundary: z
            }, {
                refs: W,
                floatingStyles: Y,
                placement: X,
                isPositioned: V,
                middlewareData: K
            } = (0, p.useFloating)({
                strategy: "fixed",
                placement: n + ("center" !== l ? "-" + l : ""),
                whileElementsMounted: function() {
                    for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                    return (0, f.autoUpdate)(...t, {
                        animationFrame: "always" === C
                    })
                },
                elements: {
                    reference: A.anchor
                },
                middleware: [(0, p.offset)({
                    mainAxis: i + _,
                    alignmentAxis: s
                }), c && (0, p.shift)({
                    mainAxis: !0,
                    crossAxis: !1,
                    limiter: "partial" === w ? (0, p.limitShift)() : void 0,
                    ...U
                }), c && (0, p.flip)({
                    ...U
                }), (0, p.size)({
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
                }), k && (0, p.arrow)({
                    element: k,
                    padding: u
                }), $({
                    arrowWidth: F,
                    arrowHeight: _
                }), b && (0, p.hide)({
                    strategy: "referenceHidden",
                    ...U
                })]
            }), [G, Z] = I(X), q = (0, v.useCallbackRef)(E);
            (0, y.useLayoutEffect)(() => {
                V && q?.()
            }, [V, q]);
            let J = K.arrow?.x,
                Q = K.arrow?.y,
                ee = K.arrow?.centerOffset !== 0,
                [et, er] = o.useState();
            return (0, y.useLayoutEffect)(() => {
                j && er(window.getComputedStyle(j).zIndex)
            }, [j]), (0, h.jsx)("div", {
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
                children: (0, h.jsx)(S, {
                    scope: r,
                    placedSide: G,
                    onArrowChange: M,
                    arrowX: J,
                    arrowY: Q,
                    shouldHideArrow: ee,
                    children: (0, h.jsx)(m.Primitive.div, {
                        "data-side": G,
                        "data-align": Z,
                        ...P,
                        ref: T,
                        style: {
                            ...P.style,
                            animation: V ? void 0 : "none"
                        }
                    })
                })
            })
        });
    T.displayName = N;
    var k = "PopperArrow",
        M = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        L = o.forwardRef(function(e, t) {
            let {
                __scopePopper: r,
                ...n
            } = e, o = O(k, r), i = M[o.placedSide];
            return (0, h.jsx)("span", {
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
                children: (0, h.jsx)(g, {
                    ...n,
                    ref: t,
                    style: {
                        ...n.style,
                        display: "block"
                    }
                })
            })
        });

    function D(e) {
        return null !== e
    }
    L.displayName = k;
    var $ = e => ({
        name: "transformOrigin",
        options: e,
        fn(t) {
            let {
                placement: r,
                rects: n,
                middlewareData: o
            } = t, i = o.arrow?.centerOffset !== 0, a = i ? 0 : e.arrowWidth, l = i ? 0 : e.arrowHeight, [s, u] = I(r), c = {
                start: "0%",
                center: "50%",
                end: "100%"
            } [u], d = (o.arrow?.x ?? 0) + a / 2, p = (o.arrow?.y ?? 0) + l / 2, f = "", m = "";
            return "bottom" === s ? (f = i ? c : `${d}px`, m = `${-l}px`) : "top" === s ? (f = i ? c : `${d}px`, m = `${n.floating.height+l}px`) : "right" === s ? (f = `${-l}px`, m = i ? c : `${p}px`) : "left" === s && (f = `${n.floating.width+l}px`, m = i ? c : `${p}px`), {
                data: {
                    x: f,
                    y: m
                }
            }
        }
    });

    function I(e) {
        let [t, r = "center"] = e.split("-");
        return [t, r]
    }
    e.s(["Anchor", 0, j, "Arrow", 0, L, "Content", 0, T, "Root", 0, P, "createPopperScope", 0, C], 555876);
    var F = e.i(199794),
        _ = e.i(389784),
        H = e.i(178511),
        B = e.i(584537),
        z = e.i(73772),
        U = e.i(700312),
        W = "Popover",
        [Y, X] = (0, l.createContextScope)(W, [C]),
        V = C(),
        [K, G] = Y(W),
        Z = e => {
            let {
                __scopePopover: t,
                children: r,
                open: n,
                defaultOpen: i,
                onOpenChange: a,
                modal: l = !1
            } = e, s = V(t), u = o.useRef(null), [c, p] = o.useState(!1), [f = !1, m] = (0, B.useControllableState)({
                prop: n,
                defaultProp: i,
                onChange: a
            });
            return (0, h.jsx)(P, {
                ...s,
                children: (0, h.jsx)(K, {
                    scope: t,
                    contentId: (0, d.useId)(),
                    triggerRef: u,
                    open: f,
                    onOpenChange: m,
                    onOpenToggle: o.useCallback(() => m(e => !e), [m]),
                    hasCustomAnchor: c,
                    onCustomAnchorAdd: o.useCallback(() => p(!0), []),
                    onCustomAnchorRemove: o.useCallback(() => p(!1), []),
                    modal: l,
                    children: r
                })
            })
        };
    Z.displayName = W;
    var q = "PopoverAnchor";
    o.forwardRef((e, t) => {
        let {
            __scopePopover: r,
            ...n
        } = e, i = G(q, r), a = V(r), {
            onCustomAnchorAdd: l,
            onCustomAnchorRemove: s
        } = i;
        return o.useEffect(() => (l(), () => s()), [l, s]), (0, h.jsx)(j, {
            ...a,
            ...n,
            ref: t
        })
    }).displayName = q;
    var J = "PopoverTrigger",
        Q = o.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                ...n
            } = e, o = G(J, r), l = V(r), s = (0, a.useComposedRefs)(t, o.triggerRef), u = (0, h.jsx)(m.Primitive.button, {
                type: "button",
                "aria-haspopup": "dialog",
                "aria-expanded": o.open,
                "aria-controls": o.contentId,
                "data-state": ef(o.open),
                ...n,
                ref: s,
                onClick: (0, i.composeEventHandlers)(e.onClick, o.onOpenToggle)
            });
            return o.hasCustomAnchor ? u : (0, h.jsx)(j, {
                asChild: !0,
                ...l,
                children: u
            })
        });
    Q.displayName = J;
    var ee = "PopoverPortal",
        [et, er] = Y(ee, {
            forceMount: void 0
        }),
        en = e => {
            let {
                __scopePopover: t,
                forceMount: r,
                children: n,
                container: o
            } = e, i = G(ee, t);
            return (0, h.jsx)(et, {
                scope: t,
                forceMount: r,
                children: (0, h.jsx)(_.Presence, {
                    present: r || i.open,
                    children: (0, h.jsx)(F.Portal, {
                        asChild: !0,
                        container: o,
                        children: n
                    })
                })
            })
        };
    en.displayName = ee;
    var eo = "PopoverContent",
        ei = o.forwardRef((e, t) => {
            let r = er(eo, e.__scopePopover),
                {
                    forceMount: n = r.forceMount,
                    ...o
                } = e,
                i = G(eo, e.__scopePopover);
            return (0, h.jsx)(_.Presence, {
                present: n || i.open,
                children: i.modal ? (0, h.jsx)(el, {
                    ...o,
                    ref: t
                }) : (0, h.jsx)(es, {
                    ...o,
                    ref: t
                })
            })
        });
    ei.displayName = eo;
    var ea = (0, H.createSlot)("PopoverContent.RemoveScroll"),
        el = o.forwardRef((e, t) => {
            let r = G(eo, e.__scopePopover),
                n = o.useRef(null),
                l = (0, a.useComposedRefs)(t, n),
                s = o.useRef(!1);
            return o.useEffect(() => {
                let e = n.current;
                if (e) return (0, z.hideOthers)(e)
            }, []), (0, h.jsx)(U.RemoveScroll, {
                as: ea,
                allowPinchZoom: !0,
                children: (0, h.jsx)(eu, {
                    ...e,
                    ref: l,
                    trapFocus: r.open,
                    disableOutsidePointerEvents: !0,
                    onCloseAutoFocus: (0, i.composeEventHandlers)(e.onCloseAutoFocus, e => {
                        e.preventDefault(), s.current || r.triggerRef.current?.focus()
                    }),
                    onPointerDownOutside: (0, i.composeEventHandlers)(e.onPointerDownOutside, e => {
                        let t = e.detail.originalEvent,
                            r = 0 === t.button && !0 === t.ctrlKey;
                        s.current = 2 === t.button || r
                    }, {
                        checkForDefaultPrevented: !1
                    }),
                    onFocusOutside: (0, i.composeEventHandlers)(e.onFocusOutside, e => e.preventDefault(), {
                        checkForDefaultPrevented: !1
                    })
                })
            })
        }),
        es = o.forwardRef((e, t) => {
            let r = G(eo, e.__scopePopover),
                n = o.useRef(!1),
                i = o.useRef(!1);
            return (0, h.jsx)(eu, {
                ...e,
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: t => {
                    e.onCloseAutoFocus?.(t), t.defaultPrevented || (n.current || r.triggerRef.current?.focus(), t.preventDefault()), n.current = !1, i.current = !1
                },
                onInteractOutside: t => {
                    e.onInteractOutside?.(t), t.defaultPrevented || (n.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                    let o = t.target;
                    r.triggerRef.current?.contains(o) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                }
            })
        }),
        eu = o.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                trapFocus: n,
                onOpenAutoFocus: o,
                onCloseAutoFocus: i,
                disableOutsidePointerEvents: a,
                onEscapeKeyDown: l,
                onPointerDownOutside: d,
                onFocusOutside: p,
                onInteractOutside: f,
                ...m
            } = e, g = G(eo, r), v = V(r);
            return (0, u.useFocusGuards)(), (0, h.jsx)(c.FocusScope, {
                asChild: !0,
                loop: !0,
                trapped: n,
                onMountAutoFocus: o,
                onUnmountAutoFocus: i,
                children: (0, h.jsx)(s.DismissableLayer, {
                    asChild: !0,
                    disableOutsidePointerEvents: a,
                    onInteractOutside: f,
                    onEscapeKeyDown: l,
                    onPointerDownOutside: d,
                    onFocusOutside: p,
                    onDismiss: () => g.onOpenChange(!1),
                    children: (0, h.jsx)(T, {
                        "data-state": ef(g.open),
                        role: "dialog",
                        id: g.contentId,
                        ...v,
                        ...m,
                        ref: t,
                        style: {
                            ...m.style,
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
        ec = "PopoverClose",
        ed = o.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                ...n
            } = e, o = G(ec, r);
            return (0, h.jsx)(m.Primitive.button, {
                type: "button",
                ...n,
                ref: t,
                onClick: (0, i.composeEventHandlers)(e.onClick, () => o.onOpenChange(!1))
            })
        });
    ed.displayName = ec;
    var ep = o.forwardRef((e, t) => {
        let {
            __scopePopover: r,
            ...n
        } = e, o = V(r);
        return (0, h.jsx)(L, {
            ...o,
            ...n,
            ref: t
        })
    });

    function ef(e) {
        return e ? "open" : "closed"
    }
    ep.displayName = "PopoverArrow";
    let em = e => {
        let t = window.matchMedia?.("(pointer: coarse)")?.matches ?? !1,
            r = document.activeElement?.matches(":focus-visible");
        if (t && !r) return void e.preventDefault();
        let n = e.currentTarget?.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
        n && (e.preventDefault(), n.focus())
    };
    e.s(["Popover", 0, function(e) {
        let {
            open: t,
            defaultOpen: r,
            onOpenChange: n,
            children: i
        } = e;
        return o.createElement(Z, {
            open: t,
            defaultOpen: r,
            onOpenChange: n
        }, i)
    }, "PopoverClose", 0, function(e) {
        let {
            children: t,
            ...r
        } = e;
        return o.createElement(ed, r, t)
    }, "PopoverContent", 0, function(e) {
        let {
            side: i = "bottom",
            align: a = "center",
            sideOffset: l = 4,
            hasBeak: s = !1,
            className: u,
            children: c,
            ariaLabel: d,
            onOpenAutoFocus: p,
            ...f
        } = e, m = (0, r.useBeakContentProps)(s);
        return o.createElement(t.ButtonGroupContext.Provider, {
            value: null
        }, o.createElement(en, null, o.createElement(ei, {
            side: i,
            align: a,
            sideOffset: l,
            ...m,
            ...f,
            "aria-label": d ?? f["aria-label"],
            onOpenAutoFocus: p ?? em,
            className: (0, n.default)("foundation-web-portal-zindex", u)
        }, s && o.createElement(ep, {
            asChild: !0
        }, o.createElement(r.Beak, null)), c)))
    }, "PopoverTrigger", 0, function(e) {
        let {
            asChild: t,
            disabled: r,
            className: n,
            children: i
        } = e;
        return o.createElement(Q, {
            asChild: t,
            disabled: r,
            className: n
        }, i)
    }], 495479)
}, 596863, 508189, 130659, 185450, e => {
    "use strict";
    var t = e.i(371847);

    function r(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function n() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return e => {
            let n = !1,
                o = t.map(t => {
                    let o = r(t, e);
                    return n || "function" != typeof o || (n = !0), o
                });
            if (n) return () => {
                for (let e = 0; e < o.length; e++) {
                    let n = o[e];
                    "function" == typeof n ? n() : r(t[e], null)
                }
            }
        }
    }
    e.s(["composeRefs", 0, n, "useComposedRefs", 0, function() {
        for (var e = arguments.length, r = Array(e), o = 0; o < e; o++) r[o] = arguments[o];
        return t.useCallback(n(...r), r)
    }], 596863);
    var o = e.i(809804);
    e.s(["createContextScope", 0, function(e) {
        let r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
            n = [],
            i = () => {
                let r = n.map(e => t.createContext(e));
                return function(n) {
                    let o = n?.[e] || r;
                    return t.useMemo(() => ({
                        [`__scope${e}`]: {
                            ...n,
                            [e]: o
                        }
                    }), [n, o])
                }
            };
        return i.scopeName = e, [function(r, i) {
            let a = t.createContext(i),
                l = n.length;
            n = [...n, i];
            let s = r => {
                let {
                    scope: n,
                    children: i,
                    ...s
                } = r, u = n?.[e]?.[l] || a, c = t.useMemo(() => s, Object.values(s));
                return (0, o.jsx)(u.Provider, {
                    value: c,
                    children: i
                })
            };
            return s.displayName = r + "Provider", [s, function(n, o) {
                let s = o?.[e]?.[l] || a,
                    u = t.useContext(s);
                if (u) return u;
                if (void 0 !== i) return i;
                throw Error(`\`${n}\` must be used within \`${r}\``)
            }]
        }, function() {
            for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
            let o = r[0];
            if (1 === r.length) return o;
            let i = () => {
                let e = r.map(e => ({
                    useScope: e(),
                    scopeName: e.scopeName
                }));
                return function(r) {
                    let n = e.reduce((e, t) => {
                        let {
                            useScope: n,
                            scopeName: o
                        } = t, i = n(r)[`__scope${o}`];
                        return {
                            ...e,
                            ...i
                        }
                    }, {});
                    return t.useMemo(() => ({
                        [`__scope${o.scopeName}`]: n
                    }), [n])
                }
            };
            return i.scopeName = o.scopeName, i
        }(i, ...r)]
    }], 508189);
    var i = globalThis?.document ? t.useLayoutEffect : () => {};
    e.s(["useLayoutEffect", 0, i], 130659);
    var a = t["useId".toString()] || (() => void 0),
        l = 0;
    e.s(["useId", 0, function(e) {
        let [r, n] = t.useState(a());
        return i(() => {
            e || n(e => e ?? String(l++))
        }, [e]), e || (r ? `radix-${r}` : "")
    }], 185450)
}, 883066, 418251, e => {
    "use strict";
    var t = e.i(644476),
        r = e.i(126864),
        n = e.i(7284),
        o = e.i(371847),
        i = e.i(178896),
        a = e.i(596863),
        l = e.i(508189),
        s = e.i(783660),
        u = e.i(185450),
        c = e.i(630204),
        d = e.i(422957),
        p = e.i(652447),
        f = e.i(809804),
        m = o.forwardRef((e, t) => {
            let {
                children: r,
                ...n
            } = e, i = o.Children.toArray(r), a = i.find(v);
            if (a) {
                let e = a.props.children,
                    r = i.map(t => t !== a ? t : o.Children.count(e) > 1 ? o.Children.only(null) : o.isValidElement(e) ? e.props.children : null);
                return (0, f.jsx)(h, {
                    ...n,
                    ref: t,
                    children: o.isValidElement(e) ? o.cloneElement(e, void 0, r) : null
                })
            }
            return (0, f.jsx)(h, {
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
        return (0, f.jsx)(f.Fragment, {
            children: t
        })
    };

    function v(e) {
        return o.isValidElement(e) && e.type === g
    }
    var y = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce((e, t) => {
            let r = o.forwardRef((e, r) => {
                let {
                    asChild: n,
                    ...o
                } = e, i = n ? m : t;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, f.jsx)(i, {
                    ...o,
                    ref: r
                })
            });
            return r.displayName = `Primitive.${t}`, {
                ...e,
                [t]: r
            }
        }, {}),
        x = o.forwardRef((e, t) => {
            let {
                children: r,
                width: n = 10,
                height: o = 5,
                ...i
            } = e;
            return (0, f.jsx)(y.svg, {
                ...i,
                ref: t,
                width: n,
                height: o,
                viewBox: "0 0 30 10",
                preserveAspectRatio: "none",
                children: e.asChild ? r : (0, f.jsx)("polygon", {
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
    x.displayName = "Arrow";
    var b = e.i(130659),
        C = "Popper",
        [E, R] = (0, l.createContextScope)(C),
        [P, A] = E(C),
        j = e => {
            let {
                __scopePopper: t,
                children: r
            } = e, [n, i] = o.useState(null);
            return (0, f.jsx)(P, {
                scope: t,
                anchor: n,
                onAnchorChange: i,
                children: r
            })
        };
    j.displayName = C;
    var N = "PopperAnchor",
        S = o.forwardRef((e, t) => {
            let {
                __scopePopper: r,
                virtualRef: n,
                ...i
            } = e, l = A(N, r), s = o.useRef(null), u = (0, a.useComposedRefs)(t, s);
            return o.useEffect(() => {
                l.onAnchorChange(n?.current || s.current)
            }), n ? null : (0, f.jsx)(y.div, {
                ...i,
                ref: u
            })
        });
    S.displayName = N;
    var O = "PopperContent",
        [T, k] = E(O),
        M = o.forwardRef((e, t) => {
            let {
                __scopePopper: r,
                side: n = "bottom",
                sideOffset: i = 0,
                align: l = "center",
                alignOffset: s = 0,
                arrowPadding: u = 0,
                avoidCollisions: p = !0,
                collisionBoundary: m = [],
                collisionPadding: h = 0,
                sticky: g = "partial",
                hideWhenDetached: v = !1,
                updatePositionStrategy: x = "optimized",
                onPlaced: C,
                ...E
            } = e, R = A(O, r), [P, j] = o.useState(null), N = (0, a.useComposedRefs)(t, e => j(e)), [S, k] = o.useState(null), M = function(e) {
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
            }(S), L = M?.width ?? 0, D = M?.height ?? 0, $ = "number" == typeof h ? h : {
                top: 0,
                right: 0,
                bottom: 0,
                left: 0,
                ...h
            }, H = Array.isArray(m) ? m : [m], B = H.length > 0, z = {
                padding: $,
                boundary: H.filter(I),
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
                        animationFrame: "always" === x
                    })
                },
                elements: {
                    reference: R.anchor
                },
                middleware: [(0, c.offset)({
                    mainAxis: i + D,
                    alignmentAxis: s
                }), p && (0, c.shift)({
                    mainAxis: !0,
                    crossAxis: !1,
                    limiter: "partial" === g ? (0, c.limitShift)() : void 0,
                    ...z
                }), p && (0, c.flip)({
                    ...z
                }), (0, c.size)({
                    ...z,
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
                }), F({
                    arrowWidth: L,
                    arrowHeight: D
                }), v && (0, c.hide)({
                    strategy: "referenceHidden",
                    ...z
                })]
            }), [K, G] = _(Y), Z = w(C);
            (0, b.useLayoutEffect)(() => {
                X && Z?.()
            }, [X, Z]);
            let q = V.arrow?.x,
                J = V.arrow?.y,
                Q = V.arrow?.centerOffset !== 0,
                [ee, et] = o.useState();
            return (0, b.useLayoutEffect)(() => {
                P && et(window.getComputedStyle(P).zIndex)
            }, [P]), (0, f.jsx)("div", {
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
                children: (0, f.jsx)(T, {
                    scope: r,
                    placedSide: K,
                    onArrowChange: k,
                    arrowX: q,
                    arrowY: J,
                    shouldHideArrow: Q,
                    children: (0, f.jsx)(y.div, {
                        "data-side": K,
                        "data-align": G,
                        ...E,
                        ref: N,
                        style: {
                            ...E.style,
                            animation: X ? void 0 : "none"
                        }
                    })
                })
            })
        });
    M.displayName = O;
    var L = "PopperArrow",
        D = {
            top: "bottom",
            right: "left",
            bottom: "top",
            left: "right"
        },
        $ = o.forwardRef(function(e, t) {
            let {
                __scopePopper: r,
                ...n
            } = e, o = k(L, r), i = D[o.placedSide];
            return (0, f.jsx)("span", {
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
                children: (0, f.jsx)(x, {
                    ...n,
                    ref: t,
                    style: {
                        ...n.style,
                        display: "block"
                    }
                })
            })
        });

    function I(e) {
        return null !== e
    }
    $.displayName = L;
    var F = e => ({
        name: "transformOrigin",
        options: e,
        fn(t) {
            let {
                placement: r,
                rects: n,
                middlewareData: o
            } = t, i = o.arrow?.centerOffset !== 0, a = i ? 0 : e.arrowWidth, l = i ? 0 : e.arrowHeight, [s, u] = _(r), c = {
                start: "0%",
                center: "50%",
                end: "100%"
            } [u], d = (o.arrow?.x ?? 0) + a / 2, p = (o.arrow?.y ?? 0) + l / 2, f = "", m = "";
            return "bottom" === s ? (f = i ? c : `${d}px`, m = `${-l}px`) : "top" === s ? (f = i ? c : `${d}px`, m = `${n.floating.height+l}px`) : "right" === s ? (f = `${-l}px`, m = i ? c : `${p}px`) : "left" === s && (f = `${n.floating.width+l}px`, m = i ? c : `${p}px`), {
                data: {
                    x: f,
                    y: m
                }
            }
        }
    });

    function _(e) {
        let [t, r = "center"] = e.split("-");
        return [t, r]
    }
    var H = o.forwardRef((e, t) => {
        let {
            container: r,
            ...n
        } = e, [i, a] = o.useState(!1);
        (0, b.useLayoutEffect)(() => a(!0), []);
        let l = r || i && globalThis?.document?.body;
        return l ? p.default.createPortal((0, f.jsx)(y.div, {
            ...n,
            ref: t
        }), l) : null
    });
    H.displayName = "Portal";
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
                    let e = z(a.current);
                    s.current = "mounted" === u ? e : "none"
                }, [u]), (0, b.useLayoutEffect)(() => {
                    let t = a.current,
                        r = l.current;
                    if (r !== e) {
                        let n = s.current,
                            o = z(t);
                        e ? c("MOUNT") : "none" === o || t?.display === "none" ? c("UNMOUNT") : r && n !== o ? c("ANIMATION_OUT") : c("UNMOUNT"), l.current = e
                    }
                }, [e, c]), (0, b.useLayoutEffect)(() => {
                    if (n) {
                        let e, t = n.ownerDocument.defaultView ?? window,
                            r = r => {
                                let o = z(a.current).includes(r.animationName);
                                if (r.target === n && o && (c("ANIMATION_END"), !l.current)) {
                                    let r = n.style.animationFillMode;
                                    n.style.animationFillMode = "forwards", e = t.setTimeout(() => {
                                        "forwards" === n.style.animationFillMode && (n.style.animationFillMode = r)
                                    })
                                }
                            },
                            o = e => {
                                e.target === n && (s.current = z(a.current))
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

    function z(e) {
        return e?.animationName || "none"
    }
    B.displayName = "Presence";
    var U = o.forwardRef((e, t) => (0, f.jsx)(y.span, {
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
    var [W, Y] = (0, l.createContextScope)("Tooltip", [R]), X = R(), V = "TooltipProvider", K = "tooltip.open", [G, Z] = W(V), q = e => {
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
        }, []), (0, f.jsx)(G, {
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
    q.displayName = V;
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
            } = e, c = Z(J, e.__scopeTooltip), d = X(t), [p, m] = o.useState(null), h = (0, u.useId)(), g = o.useRef(0), v = l ?? c.disableHoverableContent, y = s ?? c.delayDuration, x = o.useRef(!1), [b = !1, C] = function(e) {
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
            }), E = o.useMemo(() => b ? x.current ? "delayed-open" : "instant-open" : "closed", [b]), R = o.useCallback(() => {
                window.clearTimeout(g.current), g.current = 0, x.current = !1, C(!0)
            }, [C]), P = o.useCallback(() => {
                window.clearTimeout(g.current), g.current = 0, C(!1)
            }, [C]), A = o.useCallback(() => {
                window.clearTimeout(g.current), g.current = window.setTimeout(() => {
                    x.current = !0, C(!0), g.current = 0
                }, y)
            }, [y, C]);
            return o.useEffect(() => () => {
                g.current && (window.clearTimeout(g.current), g.current = 0)
            }, []), (0, f.jsx)(j, {
                ...d,
                children: (0, f.jsx)(Q, {
                    scope: t,
                    contentId: h,
                    open: b,
                    stateAttribute: E,
                    trigger: p,
                    onTriggerChange: m,
                    onTriggerEnter: o.useCallback(() => {
                        c.isOpenDelayed ? A() : R()
                    }, [c.isOpenDelayed, A, R]),
                    onTriggerLeave: o.useCallback(() => {
                        v ? P() : (window.clearTimeout(g.current), g.current = 0)
                    }, [P, v]),
                    onOpen: R,
                    onClose: P,
                    disableHoverableContent: v,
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
            } = e, l = ee(er, r), s = Z(er, r), u = X(r), c = o.useRef(null), d = (0, a.useComposedRefs)(t, c, l.onTriggerChange), p = o.useRef(!1), m = o.useRef(!1), h = o.useCallback(() => p.current = !1, []);
            return o.useEffect(() => () => document.removeEventListener("pointerup", h), [h]), (0, f.jsx)(S, {
                asChild: !0,
                ...u,
                children: (0, f.jsx)(y.button, {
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
                        p.current = !0, document.addEventListener("pointerup", h, {
                            once: !0
                        })
                    }),
                    onFocus: (0, i.composeEventHandlers)(e.onFocus, () => {
                        p.current || l.onOpen()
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
            return (0, f.jsx)(ei, {
                scope: t,
                forceMount: r,
                children: (0, f.jsx)(B, {
                    present: r || i.open,
                    children: (0, f.jsx)(H, {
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
            return (0, f.jsx)(B, {
                present: n || a.open,
                children: a.disableHoverableContent ? (0, f.jsx)(ef, {
                    side: o,
                    ...i,
                    ref: t
                }) : (0, f.jsx)(ec, {
                    side: o,
                    ...i,
                    ref: t
                })
            })
        }),
        ec = o.forwardRef((e, t) => {
            let r = ee(es, e.__scopeTooltip),
                n = Z(es, e.__scopeTooltip),
                i = o.useRef(null),
                l = (0, a.useComposedRefs)(t, i),
                [s, u] = o.useState(null),
                {
                    trigger: c,
                    onClose: d
                } = r,
                p = i.current,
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
                if (c && p) {
                    let e = e => g(e, p),
                        t = e => g(e, c);
                    return c.addEventListener("pointerleave", e), p.addEventListener("pointerleave", t), () => {
                        c.removeEventListener("pointerleave", e), p.removeEventListener("pointerleave", t)
                    }
                }
            }, [c, p, g, h]), o.useEffect(() => {
                if (s) {
                    let e = e => {
                        let t = e.target,
                            r = {
                                x: e.clientX,
                                y: e.clientY
                            },
                            n = c?.contains(t) || p?.contains(t),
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
            }, [c, p, s, d, h]), (0, f.jsx)(ef, {
                ...e,
                ref: l
            })
        }),
        [ed, ep] = W(J, {
            isInside: !1
        }),
        ef = o.forwardRef((e, t) => {
            let {
                __scopeTooltip: r,
                children: n,
                "aria-label": i,
                onEscapeKeyDown: a,
                onPointerDownOutside: l,
                ...u
            } = e, c = ee(es, r), d = X(r), {
                onClose: p
            } = c;
            return o.useEffect(() => (document.addEventListener(K, p), () => document.removeEventListener(K, p)), [p]), o.useEffect(() => {
                if (c.trigger) {
                    let e = e => {
                        let t = e.target;
                        t?.contains(c.trigger) && p()
                    };
                    return window.addEventListener("scroll", e, {
                        capture: !0
                    }), () => window.removeEventListener("scroll", e, {
                        capture: !0
                    })
                }
            }, [c.trigger, p]), (0, f.jsx)(s.DismissableLayer, {
                asChild: !0,
                disableOutsidePointerEvents: !1,
                onEscapeKeyDown: a,
                onPointerDownOutside: l,
                onFocusOutside: e => e.preventDefault(),
                onDismiss: p,
                children: (0, f.jsxs)(M, {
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
                    children: [(0, f.jsx)(g, {
                        children: n
                    }), (0, f.jsx)(ed, {
                        scope: r,
                        isInside: !0,
                        children: (0, f.jsx)(U, {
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
            return ep(em, r).isInside ? null : (0, f.jsx)($, {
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
            onOpenChange: p,
            contentClassName: f
        } = e, [m, h] = t.split("-"), g = s ?? ("string" == typeof a && null == l ? a : void 0), v = (0, r.useBeakContentProps)(i);
        return o.createElement(q, {
            delayDuration: u
        }, o.createElement(et, {
            open: d,
            onOpenChange: p
        }, c, o.createElement(el, null, o.createElement(eu, {
            side: m,
            align: h,
            "aria-label": g,
            className: (0, n.default)("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", f),
            sideOffset: 5,
            ...v
        }, i && o.createElement(eh, {
            asChild: !0
        }, o.createElement(r.Beak, null)), o.createElement("div", {
            className: "flex flex-col text-truncate-split"
        }, o.createElement("div", {
            className: "text-caption-medium content-inverse-default"
        }, a), l && o.createElement("div", {
            className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
        }, l))))))
    }

    function ev(e) {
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
    eh.displayName = em, e.s(["Tooltip", 0, eg, "TooltipTrigger", 0, ev], 418251), e.s(["LabelTooltip", 0, e => {
        let {
            title: r,
            description: n,
            position: i = "top-center"
        } = e;
        return o.default.createElement(eg, {
            position: i,
            title: r,
            description: n
        }, o.default.createElement(ev, {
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
    }], 883066)
}]);

//# debugId=813dbba1-bfd3-d572-c5fe-8d24d54a4fd5
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0g.b5b4lk5-ad.js.map