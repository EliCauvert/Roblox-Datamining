;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "deebe4d4-9ed5-e824-a584-210db9279e88")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 335020, a => {
        function b() {
            for (var a, b, c = 0, d = "", e = arguments.length; c < e; c++)(a = arguments[c]) && (b = function a(b) {
                var c, d, e = "";
                if ("string" == typeof b || "number" == typeof b) e += b;
                else if ("object" == typeof b)
                    if (Array.isArray(b)) {
                        var f = b.length;
                        for (c = 0; c < f; c++) b[c] && (d = a(b[c])) && (e && (e += " "), e += d)
                    } else
                        for (d in b) b[d] && (e && (e += " "), e += d);
                return e
            }(a)) && (d && (d += " "), d += b);
            return d
        }
        a.s(["U", 0, b, "q", 0, b])
    }, 460423, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }, 120297, a => {
        var b = a.i(643766);

        function c(a, b) {
            if ("function" == typeof a) return a(b);
            null != a && (a.current = b)
        }

        function d() {
            for (var a = arguments.length, b = Array(a), d = 0; d < a; d++) b[d] = arguments[d];
            return a => {
                let d = !1,
                    e = b.map(b => {
                        let e = c(b, a);
                        return d || "function" != typeof e || (d = !0), e
                    });
                if (d) return () => {
                    for (let a = 0; a < e.length; a++) {
                        let d = e[a];
                        "function" == typeof d ? d() : c(b[a], null)
                    }
                }
            }
        }
        a.s(["Q", 0, d, "j", 0, function() {
            for (var a = arguments.length, c = Array(a), e = 0; e < a; e++) c[e] = arguments[e];
            return b.useCallback(d(...c), c)
        }])
    }, 257872, 225419, a => {
        var b = a.i(643766),
            c = a.i(7724),
            d = a.i(120297),
            e = a.i(859726),
            f = a.i(257165),
            g = a.i(493430),
            h = a.i(434378),
            i = a.i(615951),
            j = a.i(517365),
            k = a.i(644227),
            l = a.i(760869),
            m = a.i(505953),
            n = a.i(633089),
            o = a.i(714724),
            p = a.i(393225),
            q = a.i(785517),
            r = "Dialog",
            [s, t] = (0, e.c)(r),
            [u, v] = s(r),
            w = a => {
                let {
                    __scopeDialog: c,
                    children: d,
                    open: e,
                    defaultOpen: h,
                    onOpenChange: i,
                    modal: j = !0
                } = a, k = b.useRef(null), l = b.useRef(null), [m = !1, n] = (0, g.f)({
                    prop: e,
                    defaultProp: h,
                    onChange: i
                });
                return (0, q.jsx)(u, {
                    scope: c,
                    triggerRef: k,
                    contentRef: l,
                    contentId: (0, f.f)(),
                    titleId: (0, f.f)(),
                    descriptionId: (0, f.f)(),
                    open: m,
                    onOpenChange: n,
                    onOpenToggle: b.useCallback(() => n(a => !a), [n]),
                    modal: j,
                    children: d
                })
            };
        w.displayName = r;
        var x = "DialogTrigger",
            y = b.forwardRef((a, b) => {
                let {
                    __scopeDialog: e,
                    ...f
                } = a, g = v(x, e), h = (0, d.j)(b, g.triggerRef);
                return (0, q.jsx)(l.V.button, {
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": g.open,
                    "aria-controls": g.contentId,
                    "data-state": S(g.open),
                    ...f,
                    ref: h,
                    onClick: (0, c.f)(a.onClick, g.onOpenToggle)
                })
            });
        y.displayName = x;
        var z = "DialogPortal",
            [A, B] = s(z, {
                forceMount: void 0
            }),
            C = a => {
                let {
                    __scopeDialog: c,
                    forceMount: d,
                    children: e,
                    container: f
                } = a, g = v(z, c);
                return (0, q.jsx)(A, {
                    scope: c,
                    forceMount: d,
                    children: b.Children.map(e, a => (0, q.jsx)(k.f, {
                        present: d || g.open,
                        children: (0, q.jsx)(j.f, {
                            asChild: !0,
                            container: f,
                            children: a
                        })
                    }))
                })
            };
        C.displayName = z;
        var D = "DialogOverlay",
            E = b.forwardRef((a, b) => {
                let c = B(D, a.__scopeDialog),
                    {
                        forceMount: d = c.forceMount,
                        ...e
                    } = a,
                    f = v(D, a.__scopeDialog);
                return f.modal ? (0, q.jsx)(k.f, {
                    present: d || f.open,
                    children: (0, q.jsx)(G, {
                        ...e,
                        ref: b
                    })
                }) : null
            });
        E.displayName = D;
        var F = (0, p.f)("DialogOverlay.RemoveScroll"),
            G = b.forwardRef((a, b) => {
                let {
                    __scopeDialog: c,
                    ...d
                } = a, e = v(D, c);
                return (0, q.jsx)(n.f, {
                    as: F,
                    allowPinchZoom: !0,
                    shards: [e.contentRef],
                    children: (0, q.jsx)(l.V.div, {
                        "data-state": S(e.open),
                        ...d,
                        ref: b,
                        style: {
                            pointerEvents: "auto",
                            ...d.style
                        }
                    })
                })
            }),
            H = "DialogContent",
            I = b.forwardRef((a, b) => {
                let c = B(H, a.__scopeDialog),
                    {
                        forceMount: d = c.forceMount,
                        ...e
                    } = a,
                    f = v(H, a.__scopeDialog);
                return (0, q.jsx)(k.f, {
                    present: d || f.open,
                    children: f.modal ? (0, q.jsx)(J, {
                        ...e,
                        ref: b
                    }) : (0, q.jsx)(K, {
                        ...e,
                        ref: b
                    })
                })
            });
        I.displayName = H;
        var J = b.forwardRef((a, e) => {
                let f = v(H, a.__scopeDialog),
                    g = b.useRef(null),
                    h = (0, d.j)(e, f.contentRef, g);
                return b.useEffect(() => {
                    let a = g.current;
                    if (a) return (0, o.f)(a)
                }, []), (0, q.jsx)(L, {
                    ...a,
                    ref: h,
                    trapFocus: f.open,
                    disableOutsidePointerEvents: !0,
                    onCloseAutoFocus: (0, c.f)(a.onCloseAutoFocus, a => {
                        var b;
                        a.preventDefault(), null == (b = f.triggerRef.current) || b.focus()
                    }),
                    onPointerDownOutside: (0, c.f)(a.onPointerDownOutside, a => {
                        let b = a.detail.originalEvent,
                            c = 0 === b.button && !0 === b.ctrlKey;
                        (2 === b.button || c) && a.preventDefault()
                    }),
                    onFocusOutside: (0, c.f)(a.onFocusOutside, a => a.preventDefault())
                })
            }),
            K = b.forwardRef((a, c) => {
                let d = v(H, a.__scopeDialog),
                    e = b.useRef(!1),
                    f = b.useRef(!1);
                return (0, q.jsx)(L, {
                    ...a,
                    ref: c,
                    trapFocus: !1,
                    disableOutsidePointerEvents: !1,
                    onCloseAutoFocus: b => {
                        var c, g;
                        null == (c = a.onCloseAutoFocus) || c.call(a, b), b.defaultPrevented || (e.current || null == (g = d.triggerRef.current) || g.focus(), b.preventDefault()), e.current = !1, f.current = !1
                    },
                    onInteractOutside: b => {
                        var c, g;
                        null == (c = a.onInteractOutside) || c.call(a, b), b.defaultPrevented || (e.current = !0, "pointerdown" === b.detail.originalEvent.type && (f.current = !0));
                        let h = b.target;
                        (null == (g = d.triggerRef.current) ? void 0 : g.contains(h)) && b.preventDefault(), "focusin" === b.detail.originalEvent.type && f.current && b.preventDefault()
                    }
                })
            }),
            L = b.forwardRef((a, c) => {
                let {
                    __scopeDialog: e,
                    trapFocus: f,
                    onOpenAutoFocus: g,
                    onCloseAutoFocus: j,
                    ...k
                } = a, l = v(H, e), n = b.useRef(null), o = (0, d.j)(c, n);
                return (0, m.f)(), (0, q.jsxs)(q.Fragment, {
                    children: [(0, q.jsx)(i.f, {
                        asChild: !0,
                        loop: !0,
                        trapped: f,
                        onMountAutoFocus: g,
                        onUnmountAutoFocus: j,
                        children: (0, q.jsx)(h.f, {
                            role: "dialog",
                            id: l.contentId,
                            "aria-describedby": l.descriptionId,
                            "aria-labelledby": l.titleId,
                            "data-state": S(l.open),
                            ...k,
                            ref: o,
                            onDismiss: () => l.onOpenChange(!1)
                        })
                    }), (0, q.jsxs)(q.Fragment, {
                        children: [(0, q.jsx)(W, {
                            titleId: l.titleId
                        }), (0, q.jsx)(X, {
                            contentRef: n,
                            descriptionId: l.descriptionId
                        })]
                    })]
                })
            }),
            M = "DialogTitle",
            N = b.forwardRef((a, b) => {
                let {
                    __scopeDialog: c,
                    ...d
                } = a, e = v(M, c);
                return (0, q.jsx)(l.V.h2, {
                    id: e.titleId,
                    ...d,
                    ref: b
                })
            });
        N.displayName = M;
        var O = "DialogDescription",
            P = b.forwardRef((a, b) => {
                let {
                    __scopeDialog: c,
                    ...d
                } = a, e = v(O, c);
                return (0, q.jsx)(l.V.p, {
                    id: e.descriptionId,
                    ...d,
                    ref: b
                })
            });
        P.displayName = O;
        var Q = "DialogClose",
            R = b.forwardRef((a, b) => {
                let {
                    __scopeDialog: d,
                    ...e
                } = a, f = v(Q, d);
                return (0, q.jsx)(l.V.button, {
                    type: "button",
                    ...e,
                    ref: b,
                    onClick: (0, c.f)(a.onClick, () => f.onOpenChange(!1))
                })
            });

        function S(a) {
            return a ? "open" : "closed"
        }
        R.displayName = Q;
        var T = "DialogTitleWarning",
            [U, V] = (0, e.e)(T, {
                contentName: H,
                titleName: M,
                docsSlug: "dialog"
            }),
            W = a => {
                let {
                    titleId: c
                } = a, d = V(T), e = "`".concat(d.contentName, "` requires a `").concat(d.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(d.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(d.docsSlug);
                return b.useEffect(() => {
                    c && (document.getElementById(c) || console.error(e))
                }, [e, c]), null
            },
            X = a => {
                let {
                    contentRef: c,
                    descriptionId: d
                } = a, e = V("DialogDescriptionWarning"), f = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(e.contentName, "}.");
                return b.useEffect(() => {
                    var a;
                    let b = null == (a = c.current) ? void 0 : a.getAttribute("aria-describedby");
                    d && b && (document.getElementById(d) || console.warn(f))
                }, [f, c, d]), null
            };
        a.s(["F", 0, w, "K", 0, R, "Z", 0, N, "c", 0, I, "d", 0, y, "k", 0, E, "u", 0, P, "z", 0, C], 257872), a.i(860663);
        var Y = a.i(637068),
            Z = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce((a, c) => {
                let d = (0, Y.B)("Primitive.".concat(c)),
                    e = b.forwardRef((a, b) => {
                        let {
                            asChild: e,
                            ...f
                        } = a;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, q.jsx)(e ? d : c, {
                            ...f,
                            ref: b
                        })
                    });
                return e.displayName = "Primitive.".concat(c), {
                    ...a,
                    [c]: e
                }
            }, {}),
            $ = Object.freeze({
                position: "absolute",
                border: 0,
                width: 1,
                height: 1,
                padding: 0,
                margin: -1,
                overflow: "hidden",
                clip: "rect(0, 0, 0, 0)",
                whiteSpace: "nowrap",
                wordWrap: "normal"
            }),
            _ = b.forwardRef((a, b) => (0, q.jsx)(Z.span, {
                ...a,
                ref: b,
                style: {
                    ...$,
                    ...a.style
                }
            }));
        _.displayName = "VisuallyHidden", a.s(["f", 0, _], 225419)
    }, 637068, a => {
        var b = a.i(643766),
            c = a.i(120297),
            d = a.i(785517),
            e = Symbol.for("react.lazy"),
            f = b[" use ".trim().toString()];

        function g(a) {
            var b;
            return null != a && "object" == typeof a && "$$typeof" in a && a.$$typeof === e && "_payload" in a && "object" == typeof(b = a._payload) && null !== b && "then" in b
        }

        function h(a) {
            var e;
            let h, i = (e = a, (h = b.forwardRef((a, d) => {
                    let {
                        children: e,
                        ...h
                    } = a;
                    if (g(e) && "function" == typeof f && (e = f(e._payload)), b.isValidElement(e)) {
                        var i, j, k;
                        let a, f, g = (f = (a = null == (j = Object.getOwnPropertyDescriptor((i = e).props, "ref")) ? void 0 : j.get) && "isReactWarning" in a && a.isReactWarning) ? i.ref : (f = (a = null == (k = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : k.get) && "isReactWarning" in a && a.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            l = function(a, b) {
                                let c = {
                                    ...b
                                };
                                for (let d in b) {
                                    let e = a[d],
                                        f = b[d];
                                    /^on[A-Z]/.test(d) ? e && f ? c[d] = function() {
                                        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                                        let d = f(...b);
                                        return e(...b), d
                                    } : e && (c[d] = e) : "style" === d ? c[d] = {
                                        ...e,
                                        ...f
                                    } : "className" === d && (c[d] = [e, f].filter(Boolean).join(" "))
                                }
                                return {
                                    ...a,
                                    ...c
                                }
                            }(h, e.props);
                        return e.type !== b.Fragment && (l.ref = d ? (0, c.Q)(d, g) : g), b.cloneElement(e, l)
                    }
                    return b.Children.count(e) > 1 ? b.Children.only(null) : null
                })).displayName = "".concat(e, ".SlotClone"), h),
                j = b.forwardRef((a, c) => {
                    let {
                        children: e,
                        ...h
                    } = a;
                    g(e) && "function" == typeof f && (e = f(e._payload));
                    let j = b.Children.toArray(e),
                        l = j.find(k);
                    if (l) {
                        let a = l.props.children,
                            e = j.map(c => c !== l ? c : b.Children.count(a) > 1 ? b.Children.only(null) : b.isValidElement(a) ? a.props.children : null);
                        return (0, d.jsx)(i, {
                            ...h,
                            ref: c,
                            children: b.isValidElement(a) ? b.cloneElement(a, void 0, e) : null
                        })
                    }
                    return (0, d.jsx)(i, {
                        ...h,
                        ref: c,
                        children: e
                    })
                });
            return j.displayName = "".concat(a, ".Slot"), j
        }
        var i = h("Slot"),
            j = Symbol("radix.slottable");

        function k(a) {
            return b.isValidElement(a) && "function" == typeof a.type && "__radixId" in a.type && a.type.__radixId === j
        }
        a.s(["B", 0, h, "M", 0, i])
    }, 903351, a => {
        var b = a.i(368999),
            c = a.i(613175),
            d = a.i(643766);
        let e = a => {
            let {
                width: b,
                height: c
            } = a;
            return d.default.createElement("svg", {
                className: "foundation-web-loading-spinner",
                width: b,
                height: c,
                viewBox: "0 0 20 20",
                fill: "none",
                xmlns: "http://www.w3.org/2000/svg"
            }, d.default.createElement("path", {
                fillRule: "evenodd",
                clipRule: "evenodd",
                fill: "currentColor",
                d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
            }))
        };
        var f = a.i(249024),
            g = a.i(323056),
            h = a.i(335020),
            i = a.i(637068);
        let j = {
                Large: 24,
                Medium: 20,
                Small: 16,
                XSmall: 12
            },
            k = {
                Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
            },
            l = {
                Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                Standard: ["bg-action-standard", "content-action-standard"],
                SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                Utility: ["bg-action-subtle", "content-action-standard"],
                Link: ["bg-action-link", "content-system-emphasis"],
                Alert: ["bg-action-alert", "content-action-alert"],
                ActionUtility: ["bg-action-subtle", "content-action-standard"]
            },
            m = {
                Emphasis: ["bg-action-standard", "content-action-standard"],
                Standard: ["bg-action-standard", "content-action-standard"],
                SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                Utility: ["bg-action-subtle", "content-action-standard"],
                Link: ["bg-action-link", "content-system-emphasis"],
                Alert: ["bg-action-standard", "content-action-standard"],
                ActionUtility: ["bg-action-subtle", "content-action-standard"]
            },
            n = (0, d.forwardRef)((a, n) => {
                var o, p;
                let {
                    children: q,
                    className: r,
                    style: s,
                    isDisabled: t = !1,
                    isLoading: u = !1,
                    icon: v,
                    size: w,
                    variant: x = "Emphasis",
                    asChild: y,
                    ...z
                } = a, A = (0, d.useContext)(g.f), B = null != (o = null != (p = null == A ? void 0 : A.size) ? p : w) ? o : "Large", C = (0, h.U)("foundation-web-button", t ? c.f : [b.Y, "cursor-pointer"], "relative clip flex items-center justify-center stroke-none padding-y-none select-none", k[B], t ? m[x] : l[x], (null == A ? void 0 : A.fill) ? "fill basis-0" : null, r), D = {
                    textDecoration: "none",
                    ...s
                }, E = a => d.default.createElement(d.default.Fragment, null, d.default.createElement(b.v, null), u && d.default.createElement("div", {
                    "aria-hidden": "true",
                    className: "absolute flex"
                }, d.default.createElement(e, {
                    width: j[B],
                    height: j[B]
                })), d.default.createElement("span", {
                    className: (0, h.U)("flex items-center min-width-0", "Large" === B || "Medium" === B ? "gap-small" : "gap-xsmall", u && "invisible")
                }, v && d.default.createElement(f.f, {
                    name: v,
                    size: B
                }), d.default.createElement("span", {
                    className: "padding-y-xsmall text-truncate-end text-no-wrap"
                }, a)));
                if (y) {
                    let {
                        as: a,
                        ...b
                    } = z, c = d.default.Children.only(q);
                    return d.default.createElement(i.M, {
                        ref: n,
                        ...b,
                        className: C,
                        style: D,
                        "aria-disabled": t || void 0
                    }, d.default.cloneElement(c, {}, E(c.props.children)))
                }
                if ("a" === z.as) {
                    let {
                        as: a,
                        href: b,
                        ...c
                    } = z;
                    return d.default.createElement("a", {
                        ref: n,
                        ...c,
                        "aria-disabled": t,
                        href: t ? void 0 : b,
                        className: C,
                        style: D
                    }, E(q))
                }
                let {
                    as: F,
                    ...G
                } = z;
                return d.default.createElement("button", {
                    ref: n,
                    type: "button",
                    ...G,
                    disabled: t,
                    className: C,
                    style: D
                }, E(q))
            });
        a.s(["f", 0, n], 903351)
    }, 323056, a => {
        var b = a.i(335020),
            c = a.i(643766);
        let d = (0, c.createContext)(null);
        (0, c.forwardRef)((a, e) => {
            let {
                size: f = "Medium",
                orientation: g = "Horizontal",
                fillBehavior: h = "Hug",
                className: i,
                children: j,
                ...k
            } = a, l = "Vertical" === g, m = !l && "Fill" === h, n = (0, c.useMemo)(() => ({
                size: f,
                fill: m
            }), [f, m]);
            return c.default.createElement("div", {
                ...k,
                ref: e,
                role: "group",
                className: (0, b.U)("foundation-web-button-group flex gap-small min-width-0 max-width-full", l || "Fill" === h ? "width-full" : null, l ? "flex-col items-stretch" : null, i)
            }, c.default.createElement(d.Provider, {
                value: n
            }, j))
        }).displayName = "ButtonGroup", a.s(["f", 0, d])
    }, 437987, a => {
        var b = a.i(335020),
            c = a.i(643766);
        let d = (0, c.forwardRef)((a, d) => {
            let {
                className: e,
                style: f,
                orientation: g = "horizontal",
                variant: h = "Standard",
                ...i
            } = a, j = "vertical" === g, k = {};
            return j || "Inset" !== h ? j || "InsetLeft" !== h ? j || "InsetRight" !== h || (k = {
                marginRight: "var(--padding-xlarge)"
            }) : k = {
                marginLeft: "var(--padding-xlarge)"
            } : k = {
                marginLeft: "var(--padding-xlarge)",
                marginRight: "var(--padding-xlarge)"
            }, c.default.createElement("div", {
                ref: d,
                ...i,
                role: "separator",
                "data-orientation": g,
                "aria-orientation": g,
                style: {
                    borderRightWidth: 0,
                    borderBottomWidth: 0,
                    boxSizing: "border-box",
                    borderStyle: "solid",
                    ...j ? {
                        height: "100%",
                        width: 0,
                        borderLeftWidth: "var(--stroke-standard)",
                        borderTopWidth: 0
                    } : "Thick" === h ? {
                        height: "var(--size-250)",
                        borderTop: "var(--stroke-standard)",
                        borderLeftWidth: 0,
                        background: "var(--color-common-heavydivider, rgba(0, 0, 0, 0.50))"
                    } : {
                        height: 0,
                        borderTopWidth: "var(--stroke-standard)",
                        borderLeftWidth: 0
                    },
                    ...k,
                    ...f
                },
                className: (0, b.U)("stroke-default self-stretch", e)
            })
        });
        d.displayName = "Divider", a.s(["f", 0, d])
    }, 249024, a => {
        var b = a.i(335020),
            c = a.i(643766);
        let d = {
                XSmall: "size-[var(--icon-size-xsmall)]",
                Small: "size-[var(--icon-size-small)]",
                Medium: "size-[var(--icon-size-medium)]",
                Large: "size-[var(--icon-size-large)]",
                XLarge: "size-[var(--icon-size-xlarge)]",
                XXLarge: "size-[var(--icon-size-xxlarge)]"
            },
            e = c.default.forwardRef((a, e) => {
                let {
                    name: f,
                    size: g = "Medium",
                    className: h,
                    children: i,
                    ...j
                } = a;
                return c.default.createElement("span", {
                    ref: e,
                    "aria-hidden": !0,
                    "data-testid": "foundation-web-icon",
                    className: (0, b.U)("grow-0 shrink-0 basis-auto icon", f, d[g], h),
                    ...j
                })
            });
        e.displayName = "Icon", a.s(["f", 0, e])
    }, 368999, a => {
        var b = a.i(335020),
            c = a.i(643766);
        a.s(["Y", 0, "relative clip group/interactable focus-visible:outline-focus disabled:outline-none", "v", 0, a => {
            let {
                className: d
            } = a;
            return c.default.createElement("div", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-state-layer",
                className: (0, b.U)("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", d)
            })
        }])
    }, 613175, a => {
        a.s(["f", 0, "opacity-[0.5]"])
    }, 828200, 377007, a => {
        var b = a.i(785517),
            c = (0, a.i(266062).c)((0, b.jsx)("path", {
                d: "M19 6.41 17.59 5 12 10.59 6.41 5 5 6.41 10.59 12 5 17.59 6.41 19 12 13.41 17.59 19 19 17.59 13.41 12z"
            }), "Close");
        a.s(["C", 0, c], 377007), a.s(["f", 0, c], 828200)
    }, 676061, 759815, a => {
        let b, c, d, e, f, g;
        var h = a.i(225226),
            i = a.i(643766),
            j = a.i(231543),
            k = a.i(130933),
            l = a.i(527100),
            m = a.i(433659),
            n = a.i(179183),
            o = a.i(365434),
            p = a.i(415014),
            q = a.i(677484),
            r = a.i(785517),
            s = a.i(268953),
            t = a.i(397439);

        function u() {
            let a = (0, l._)(["\n  0% {\n    left: -35%;\n    right: 100%;\n  }\n\n  60% {\n    left: 100%;\n    right: -90%;\n  }\n\n  100% {\n    left: 100%;\n    right: -90%;\n  }\n"]);
            return u = function() {
                return a
            }, a
        }

        function v() {
            let a = (0, l._)(["\n  0% {\n    left: -200%;\n    right: 100%;\n  }\n\n  60% {\n    left: 107%;\n    right: -8%;\n  }\n\n  100% {\n    left: 107%;\n    right: -8%;\n  }\n"]);
            return v = function() {
                return a
            }, a
        }

        function w() {
            let a = (0, l._)(["\n  0% {\n    opacity: 1;\n    background-position: 0 -23px;\n  }\n\n  60% {\n    opacity: 0;\n    background-position: 0 -23px;\n  }\n\n  100% {\n    opacity: 1;\n    background-position: -200px -23px;\n  }\n"]);
            return w = function() {
                return a
            }, a
        }

        function x() {
            let a = (0, l._)(["\n    animation: ", " 3s infinite linear;\n  "]);
            return x = function() {
                return a
            }, a
        }

        function y() {
            let a = (0, l._)(["\n      width: auto;\n      animation: ", " 2.1s cubic-bezier(0.65, 0.815, 0.735, 0.395) infinite;\n    "]);
            return y = function() {
                return a
            }, a
        }

        function z() {
            let a = (0, l._)(["\n      width: auto;\n      animation: ", " 2.1s cubic-bezier(0.165, 0.84, 0.44, 1) 1.15s infinite;\n    "]);
            return z = function() {
                return a
            }, a
        }

        function A(a) {
            return (0, m.g)("MuiLinearProgress", a)
        }(0, q.g)("MuiLinearProgress", ["root", "colorPrimary", "colorSecondary", "determinate", "indeterminate", "buffer", "query", "dashed", "dashedColorPrimary", "dashedColorSecondary", "bar", "barColorPrimary", "barColorSecondary", "bar1Indeterminate", "bar1Determinate", "bar1Buffer", "bar2Indeterminate", "bar2Buffer"]);
        let B = ["className", "color", "value", "valueBuffer", "variant"],
            C = (0, t.q)(b || (b = u())),
            D = (0, t.q)(c || (c = v())),
            E = (0, t.q)(d || (d = w())),
            F = (a, b) => "inherit" === b ? "currentColor" : a.vars ? a.vars.palette.LinearProgress["".concat(b, "Bg")] : "light" === a.palette.mode ? (0, m.l)(a.palette[b].main, .62) : (0, m.j)(a.palette[b].main, .5),
            G = (0, o.s)("span", {
                name: "MuiLinearProgress",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, b["color".concat((0, m.a)(c.color))], b[c.variant]]
                }
            })(a => {
                let {
                    ownerState: b,
                    theme: c
                } = a;
                return (0, n._)({
                    position: "relative",
                    overflow: "hidden",
                    display: "block",
                    height: 4,
                    zIndex: 0,
                    "@media print": {
                        colorAdjust: "exact"
                    },
                    backgroundColor: F(c, b.color)
                }, "inherit" === b.color && "buffer" !== b.variant && {
                    backgroundColor: "none",
                    "&::before": {
                        content: '""',
                        position: "absolute",
                        left: 0,
                        top: 0,
                        right: 0,
                        bottom: 0,
                        backgroundColor: "currentColor",
                        opacity: .3
                    }
                }, "buffer" === b.variant && {
                    backgroundColor: "transparent"
                }, "query" === b.variant && {
                    transform: "rotate(180deg)"
                })
            }),
            H = (0, o.s)("span", {
                name: "MuiLinearProgress",
                slot: "Dashed",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.dashed, b["dashedColor".concat((0, m.a)(c.color))]]
                }
            })(a => {
                let {
                    ownerState: b,
                    theme: c
                } = a, d = F(c, b.color);
                return (0, n._)({
                    position: "absolute",
                    marginTop: 0,
                    height: "100%",
                    width: "100%"
                }, "inherit" === b.color && {
                    opacity: .3
                }, {
                    backgroundImage: "radial-gradient(".concat(d, " 0%, ").concat(d, " 16%, transparent 42%)"),
                    backgroundSize: "10px 10px",
                    backgroundPosition: "0 -23px"
                })
            }, (0, t.m)(e || (e = x()), E)),
            I = (0, o.s)("span", {
                name: "MuiLinearProgress",
                slot: "Bar1",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.bar, b["barColor".concat((0, m.a)(c.color))], ("indeterminate" === c.variant || "query" === c.variant) && b.bar1Indeterminate, "determinate" === c.variant && b.bar1Determinate, "buffer" === c.variant && b.bar1Buffer]
                }
            })(a => {
                let {
                    ownerState: b,
                    theme: c
                } = a;
                return (0, n._)({
                    width: "100%",
                    position: "absolute",
                    left: 0,
                    bottom: 0,
                    top: 0,
                    transition: "transform 0.2s linear",
                    transformOrigin: "left",
                    backgroundColor: "inherit" === b.color ? "currentColor" : (c.vars || c).palette[b.color].main
                }, "determinate" === b.variant && {
                    transition: "transform .4s linear"
                }, "buffer" === b.variant && {
                    zIndex: 1,
                    transition: "transform .4s linear"
                })
            }, a => {
                let {
                    ownerState: b
                } = a;
                return ("indeterminate" === b.variant || "query" === b.variant) && (0, t.m)(f || (f = y()), C)
            }),
            J = (0, o.s)("span", {
                name: "MuiLinearProgress",
                slot: "Bar2",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.bar, b["barColor".concat((0, m.a)(c.color))], ("indeterminate" === c.variant || "query" === c.variant) && b.bar2Indeterminate, "buffer" === c.variant && b.bar2Buffer]
                }
            })(a => {
                let {
                    ownerState: b,
                    theme: c
                } = a;
                return (0, n._)({
                    width: "100%",
                    position: "absolute",
                    left: 0,
                    bottom: 0,
                    top: 0,
                    transition: "transform 0.2s linear",
                    transformOrigin: "left"
                }, "buffer" !== b.variant && {
                    backgroundColor: "inherit" === b.color ? "currentColor" : (c.vars || c).palette[b.color].main
                }, "inherit" === b.color && {
                    opacity: .3
                }, "buffer" === b.variant && {
                    backgroundColor: F(c, b.color),
                    transition: "transform .4s linear"
                })
            }, a => {
                let {
                    ownerState: b
                } = a;
                return ("indeterminate" === b.variant || "query" === b.variant) && (0, t.m)(g || (g = z()), D)
            }),
            K = i.forwardRef(function(a, b) {
                let c = (0, s.u)({
                        props: a,
                        name: "MuiLinearProgress"
                    }),
                    {
                        className: d,
                        color: e = "primary",
                        value: f,
                        valueBuffer: g,
                        variant: h = "indeterminate"
                    } = c,
                    i = (0, m._)(c, B),
                    j = (0, n._)({}, c, {
                        color: e,
                        variant: h
                    }),
                    k = (a => {
                        let {
                            classes: b,
                            variant: c,
                            color: d
                        } = a, e = {
                            root: ["root", "color".concat((0, m.a)(d)), c],
                            dashed: ["dashed", "dashedColor".concat((0, m.a)(d))],
                            bar1: ["bar", "barColor".concat((0, m.a)(d)), ("indeterminate" === c || "query" === c) && "bar1Indeterminate", "determinate" === c && "bar1Determinate", "buffer" === c && "bar1Buffer"],
                            bar2: ["bar", "buffer" !== c && "barColor".concat((0, m.a)(d)), "buffer" === c && "color".concat((0, m.a)(d)), ("indeterminate" === c || "query" === c) && "bar2Indeterminate", "buffer" === c && "bar2Buffer"]
                        };
                        return (0, o.a)(e, A, b)
                    })(j),
                    l = (0, p.u)(),
                    q = {},
                    t = {},
                    u = {};
                if (("determinate" === h || "buffer" === h) && void 0 !== f) {
                    q["aria-valuenow"] = Math.round(f), q["aria-valuemin"] = 0, q["aria-valuemax"] = 100;
                    let a = f - 100;
                    l && (a = -a), t.transform = "translateX(".concat(a, "%)")
                }
                if ("buffer" === h && void 0 !== g) {
                    let a = (g || 0) - 100;
                    l && (a = -a), u.transform = "translateX(".concat(a, "%)")
                }
                return (0, r.jsxs)(G, (0, n._)({
                    className: (0, o.c)(k.root, d),
                    ownerState: j,
                    role: "progressbar"
                }, q, {
                    ref: b
                }, i, {
                    children: ["buffer" === h ? (0, r.jsx)(H, {
                        className: k.dashed,
                        ownerState: j
                    }) : null, (0, r.jsx)(I, {
                        className: k.bar1,
                        ownerState: j,
                        style: t
                    }), "determinate" === h ? null : (0, r.jsx)(J, {
                        className: k.bar2,
                        ownerState: j,
                        style: u
                    })]
                }))
            });
        a.s(["M", 0, K], 759815);
        var L = (0, j.f)({
                name: "LinearProgress"
            })(function(a) {
                var b = a.palette.components.divider;
                return {
                    colorSecondary: {
                        backgroundColor: b
                    },
                    buffer: {
                        backgroundColor: "transparent"
                    },
                    dashedColorSecondary: {
                        backgroundImage: "linear-gradient(to right, ".concat(b, ", ").concat(b, " 50%, transparent 50%, transparent 100%)")
                    },
                    dashedColorPrimary: {
                        backgroundImage: "linear-gradient(to right, ".concat(a.palette.actionV2.primaryBrand.fill, ", ").concat(a.palette.actionV2.primaryBrand.fill, " 50%, transparent 50%, transparent 100%)")
                    },
                    colorPrimary: {
                        backgroundColor: a.palette.components.linearProgress.backgroundSecondary
                    }
                }
            }),
            M = (0, i.forwardRef)(function(a, b) {
                var c = a.classes,
                    d = a.className,
                    e = (0, h.a)(a, ["classes", "className"]),
                    f = L(void 0, {
                        props: {
                            classes: (0, k.f)(c, d)
                        }
                    });
                return i.default.createElement(K, (0, h._)({}, e, {
                    classes: f.classes,
                    ref: b
                }))
            });
        a.s(["f", 0, M], 676061)
    }, 775444, a => {
        var b = a.i(869702);
        a.s(["f", () => b.pE])
    }, 215680, 386877, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(927828),
            g = a.i(190663);
        a.i(785517);
        var h = (0, d.f)({
                name: "IconButton"
            })(function(a, c) {
                var d, e, h, i, j, k, l, m, n, o, p = c.color,
                    q = c.variant,
                    r = {
                        color: a.palette.actionV2.primaryBrand.fill
                    },
                    s = {
                        color: a.palette.content.standard
                    },
                    t = {
                        color: a.palette.content.alert.important
                    };
                return "contained" === q && (Object.assign(r, ((d = {
                    color: a.palette.content.static.light,
                    backgroundColor: a.palette.actionV2.primaryBrand.fill
                })["&:hover, &.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    backgroundColor: a.palette.actionV2.primaryBrand.containedHoverFocus
                }, d)), Object.assign(s, ((e = {
                    color: a.palette.content.inverse,
                    backgroundColor: a.palette.actionV2.primary.fill
                })["&:hover, &.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    backgroundColor: a.palette.actionV2.primary.containedHoverFocus
                }, e)), Object.assign(t, ((h = {
                    color: a.palette.content.static.light,
                    backgroundColor: a.palette.actionV2.important.fill
                })["&:hover, &.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    backgroundColor: a.palette.actionV2.important.containedHoverFocus
                }, h))), "onMediaLight" === p || "onMediaDark" === p ? ((i = {
                    backdropFilter: "blur(5px)",
                    "-webkit-backdrop-filter": "blur(5px)",
                    color: a.palette.content.static.light,
                    backgroundColor: "transparent",
                    "&:hover": {
                        backgroundColor: a.palette.components.mediaButtons[p].hover
                    }
                })["&.".concat(f.b.focusVisible)] = {
                    zIndex: 0,
                    backgroundColor: a.palette.components.mediaButtons[p].focus
                }, i["&.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    zIndex: -1,
                    color: a.palette.components.mediaButtons[p].focus
                }, i["&.".concat(g.i.disabled)] = {
                    color: a.palette.states.disabled
                }, o = i, "contained" === q && Object.assign(o, ((j = {
                    backgroundColor: a.palette.components.mediaButtons[p].fill
                })["&.".concat(g.i.disabled)] = (0, b._)((0, b._)({}, o["&.".concat(g.i.disabled)]), {
                    backgroundColor: a.palette.components.mediaButtons[p].fill
                }), j))) : ((k = {})["&.".concat(f.b.focusVisible)] = {
                    zIndex: 0
                }, k["&.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    zIndex: -1
                }, k["&.".concat(g.i.disabled)] = {
                    color: a.palette.states.disabled
                }, o = k, "default" === p && Object.assign(o, ((l = {
                    color: a.palette.states.active,
                    "&:hover": {
                        color: a.palette.content.standard,
                        backgroundColor: a.palette.states.hover
                    }
                })["&.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    color: a.palette.content.standard,
                    backgroundColor: a.palette.states.focus
                }, l)), "contained" === q && Object.assign(o, ((m = {
                    backgroundColor: a.palette.actionV2.secondary.fill,
                    "&:hover": (0, b._)((0, b._)({}, o["&:hover"]), {
                        backgroundColor: a.palette.actionV2.secondary.containedHoverFocus
                    })
                })["&.".concat(g.i.disabled)] = (0, b._)((0, b._)({}, o["&.".concat(g.i.disabled)]), {
                    backgroundColor: a.palette.states.disabledBackground
                }), m)), "outlined" === q && Object.assign(o, (0, b._)((0, b._)({}, a.border.radius.circle), ((n = {
                    border: "1px solid ".concat(a.palette.surface.outline),
                    "&:hover": (0, b._)((0, b._)({}, o["&:hover"]), {
                        backgroundColor: a.palette.states.hover
                    })
                })["&.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    backgroundColor: a.palette.states.focus
                }, n)))), {
                    root: o,
                    colorPrimary: r,
                    colorSecondary: s,
                    colorError: t,
                    sizeSmall: {
                        padding: 4
                    }
                }
            }),
            i = (0, c.forwardRef)(function(a, d) {
                var f = a.children,
                    i = a.classes,
                    j = a.className,
                    k = a.color,
                    l = void 0 === k ? "primary" : k,
                    m = a.variant,
                    n = (0, b.a)(a, ["children", "classes", "className", "color", "variant"]),
                    o = h({
                        color: l,
                        variant: void 0 === m ? "default" : m
                    }, {
                        props: {
                            classes: (0, e.f)(i, j)
                        }
                    }),
                    p = "onMediaLight" === l || "onMediaDark" === l ? "default" : l;
                return c.default.createElement(g.I, (0, b._)({}, n, {
                    classes: o.classes,
                    color: p,
                    ref: d
                }), f)
            });
        a.s(["f", 0, i], 386877), a.s(["f", 0, i], 215680)
    }, 814975, 458451, a => {
        var b = a.i(643766);
        let c = a => a;

        function d(a) {
            let d = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : c,
                e = b.default.useSyncExternalStore(a.subscribe, b.default.useCallback(() => d(a.getState()), [a, d]), b.default.useCallback(() => d(a.getInitialState()), [a, d]));
            return b.default.useDebugValue(e), e
        }
        let e = (0, b.createContext)({
                user: null,
                status: "initial",
                isFetched: !1,
                login: () => {
                    throw Error("useRobloxAuthentication must be used within a RobloxAuthenticationProvider")
                },
                logout: () => {
                    throw Error("useRobloxAuthentication must be used within a RobloxAuthenticationProvider")
                }
            }),
            f = () => (0, b.useContext)(e);
        a.s(["R", 0, a => {
            let {
                clientId: c,
                authenticationClient: f,
                discoveryClient: g,
                usersClient: h,
                store: i,
                children: j
            } = a, [k, l] = (0, b.useState)(!1), [m, n] = (0, b.useState)("initial"), o = (0, b.useCallback)(async function() {
                let {
                    redirectUri: a,
                    ...b
                } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {}, d = "string" == typeof a ? a : window.location.href.replace(/#.*$/, ""), {
                    authorizationEndpoint: e
                } = await g.discoveryGetDiscoveryConfiguration(), f = new URL(e);
                f.search = new URLSearchParams({
                    client_id: c,
                    redirect_uri: d,
                    scope: "openid",
                    response_type: "none",
                    prompt: "none",
                    ...b
                }).toString(), window.location.assign(f.href)
            }, [c, g]), {
                user: p,
                setUser: q
            } = {
                user: d(i, a => a.user),
                setUser: d(i, a => a.setUser)
            }, r = (0, b.useCallback)(async () => {
                await f.v1LogoutPost(), null !== p && (q(null), n("logged-out"))
            }, [f, p, q]);
            (0, b.useEffect)(() => {
                (async () => {
                    try {
                        n("loading");
                        let {
                            id: a,
                            name: b,
                            displayName: c
                        } = await h.v1UsersAuthenticatedGet();
                        void 0 !== a && void 0 !== b ? (q({
                            id: a,
                            name: b,
                            displayName: c
                        }), n("success")) : n("error")
                    } catch (c) {
                        let a = c.response,
                            b = a ? await (async a => {
                                try {
                                    let b = await a.json();
                                    if (b.errors.length > 0) {
                                        let a = b.errors[0];
                                        if (a) return {
                                            code: a.code,
                                            message: a.message
                                        }
                                    }
                                    return null
                                } catch (a) {
                                    return null
                                }
                            })(a) : null;
                        (null == b ? void 0 : b.message) === "User is moderated" ? n("moderated"): (null == b ? void 0 : b.code) === 9002 || (null == a ? void 0 : a.status) === 401 || (null == a ? void 0 : a.status) === 403 && (null == b ? void 0 : b.message) === "Invalid authentication data provided" ? n("unauthenticated") : n("error")
                    } finally {
                        l(!0)
                    }
                })()
            }, []);
            let s = (0, b.useMemo)(() => ({
                user: p,
                isFetched: k,
                status: m,
                login: o,
                logout: r
            }), [p, k, m, o, r]);
            return b.default.createElement(e.Provider, {
                value: s
            }, j)
        }, "s", 0, f, "x", 0, function() {
            var a;
            let b, c, d, e, f;
            return a = a => ({
                user: null,
                setUser: b => a({
                    user: b
                })
            }), c = new Set, e = {
                setState: d = (a, d) => {
                    let e = "function" == typeof a ? a(b) : a;
                    if (!Object.is(e, b)) {
                        let a = b;
                        b = (null != d ? d : "object" != typeof e || null === e) ? e : Object.assign({}, b, e), c.forEach(c => c(b, a))
                    }
                },
                getState: () => b,
                getInitialState: () => f,
                subscribe: a => (c.add(a), () => c.delete(a))
            }, f = b = a(d), e
        }], 458451), a.s(["f", 0, f], 814975)
    }, 581577, 532308, a => {
        let b;
        var c = a.i(643766),
            d = a.i(252842),
            e = a.i(67243),
            f = a.i(870999),
            g = a.i(47277),
            h = a.i(676061),
            i = a.i(215680),
            j = a.i(828200),
            k = a.i(433285),
            l = a.i(148792),
            m = a.i(415858),
            n = function(a, b) {
                return (n = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function o(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            n(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }

        function p(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function q(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function r(a, b) {
            return null == a ? a : {
                id: a.id,
                type: a.type
            }
        }

        function s(a) {
            var b;
            return null == (b = a) ? b : {
                ids: b.ids
            }
        }

        function t(a) {
            if (void 0 !== a) return null === a ? null : {
                ids: a.ids
            }
        }

        function u(a) {
            var b;
            return null == (b = a) ? b : {
                owner: r(b.owner),
                resources: (0, m.A)(b.resources, s)
            }
        }

        function v(a) {
            if (void 0 !== a) return null === a ? null : {
                owner: function(a) {
                    if (void 0 !== a) return null === a ? null : {
                        id: a.id,
                        type: a.type
                    }
                }(a.owner),
                resources: (0, m.A)(a.resources, t)
            }
        }

        function w(a) {
            return a
        }

        function x(a) {
            return a
        }

        function y(a) {
            return a
        }

        function z(a) {
            return a
        }

        function A(a) {
            var b;
            return null == (b = a) ? b : {
                scopeType: b.scopeType,
                operations: b.operations
            }
        }

        function B(a) {
            if (void 0 !== a) return null === a ? null : {
                scopeType: a.scopeType,
                operations: a.operations
            }
        }

        function C(a, b) {
            return null == a ? a : {
                requestedCategory: (0, m.u)(a, "requestedCategory") ? a.requestedCategory : void 0,
                videoUri: (0, m.u)(a, "videoUri") ? a.videoUri : void 0,
                categoryJustification: (0, m.u)(a, "categoryJustification") ? a.categoryJustification : void 0
            }
        }

        function D(a, b) {
            return null == a ? a : {
                lastApprovedVersionNumber: (0, m.u)(a, "lastApprovedVersionNumber") ? a.lastApprovedVersionNumber : void 0,
                versionNumber: a.versionNumber,
                isInReview: a.isInReview
            }
        }

        function E(a) {
            var b;
            return null == (b = a) ? b : {
                redirectUris: b.redirectUris,
                allowedScopes: b.allowedScopes.map(A),
                versionInfo: D(b.versionInfo),
                isBanned: b.isBanned,
                createdUtc: new Date(b.createdUtc),
                updatedUtc: new Date(b.updatedUtc),
                reviewSubmission: (0, m.u)(b, "reviewSubmission") ? C(b.reviewSubmission) : void 0,
                applicationId: b.applicationId,
                owner: r(b.owner),
                name: b.name,
                summary: b.summary,
                tosUri: (0, m.u)(b, "tosUri") ? b.tosUri : void 0,
                privacyUri: (0, m.u)(b, "privacyUri") ? b.privacyUri : void 0,
                entryPointUri: (0, m.u)(b, "entryPointUri") ? b.entryPointUri : void 0,
                imageAssetId: (0, m.u)(b, "imageAssetId") ? b.imageAssetId : void 0,
                isFirstParty: (0, m.u)(b, "isFirstParty") ? b.isFirstParty : void 0
            }
        }

        function F(a, b) {
            return null == a ? a : {
                applications: a.applications.map(E),
                nextPageCursor: (0, m.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0
            }
        }

        function G(a) {
            var b, c;
            return null == (b = a) ? b : {
                authorizationId: b.authorizationId,
                application: null == (c = b.application) ? c : {
                    applicationId: c.applicationId,
                    owner: r(c.owner),
                    name: c.name,
                    summary: c.summary,
                    tosUri: (0, m.u)(c, "tosUri") ? c.tosUri : void 0,
                    privacyUri: (0, m.u)(c, "privacyUri") ? c.privacyUri : void 0,
                    entryPointUri: (0, m.u)(c, "entryPointUri") ? c.entryPointUri : void 0,
                    imageAssetId: (0, m.u)(c, "imageAssetId") ? c.imageAssetId : void 0,
                    isFirstParty: (0, m.u)(c, "isFirstParty") ? c.isFirstParty : void 0
                },
                scopes: b.scopes.map(A),
                resourceInfo: b.resourceInfo.map(u),
                createdUtc: new Date(b.createdUtc),
                refreshedUtc: new Date(b.refreshedUtc)
            }
        }

        function H(a, b) {
            return null == a ? a : {
                applicationSecret: a.applicationSecret,
                redirectUris: a.redirectUris,
                allowedScopes: a.allowedScopes.map(A),
                versionInfo: D(a.versionInfo),
                isBanned: a.isBanned,
                createdUtc: new Date(a.createdUtc),
                updatedUtc: new Date(a.updatedUtc),
                reviewSubmission: (0, m.u)(a, "reviewSubmission") ? C(a.reviewSubmission) : void 0,
                applicationId: a.applicationId,
                owner: r(a.owner),
                name: a.name,
                summary: a.summary,
                tosUri: (0, m.u)(a, "tosUri") ? a.tosUri : void 0,
                privacyUri: (0, m.u)(a, "privacyUri") ? a.privacyUri : void 0,
                entryPointUri: (0, m.u)(a, "entryPointUri") ? a.entryPointUri : void 0,
                imageAssetId: (0, m.u)(a, "imageAssetId") ? a.imageAssetId : void 0,
                isFirstParty: (0, m.u)(a, "isFirstParty") ? a.isFirstParty : void 0
            }
        }

        function I(a, b) {
            return null == a ? a : {
                resourceInfos: a.resource_infos.map(u)
            }
        }

        function J(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function K(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function L(a) {
            var b;
            return null == (b = a) ? b : {
                scopeType: b.scopeType,
                operation: b.operation,
                targetType: (0, m.u)(b, "targetType") ? b.targetType : void 0,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0,
                riskLevel: (0, m.u)(b, "riskLevel") ? b.riskLevel : void 0,
                groupAllowed: (0, m.u)(b, "groupAllowed") ? b.groupAllowed : void 0,
                firstPartyOAuthOnly: (0, m.u)(b, "firstPartyOAuthOnly") ? b.firstPartyOAuthOnly : void 0,
                categories: (0, m.u)(b, "categories") ? b.categories : void 0
            }
        }

        function M(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function N(a) {
            return a
        }

        function O(a) {
            return a
        }

        function P(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0,
                descriptionTranslationKey: (0, m.u)(b, "descriptionTranslationKey") ? b.descriptionTranslationKey : void 0,
                riskLevel: (0, m.u)(b, "riskLevel") ? b.riskLevel : void 0
            }
        }

        function Q(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                environments: (0, m.u)(b, "environments") ? null === b.environments ? null : b.environments.map(O) : void 0,
                targetType: (0, m.u)(b, "targetType") ? b.targetType : void 0,
                operations: b.operations,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0,
                product: (0, m.u)(b, "product") ? b.product : void 0,
                operationOverrides: b.operationOverrides.map(P),
                authenticationSystems: b.authenticationSystems.map(N),
                groupAllowedOperations: (0, m.u)(b, "groupAllowedOperations") ? b.groupAllowedOperations : void 0
            }
        }

        function R(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                type: b.type,
                constraints: b.constraints,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function S(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                requiredParts: b.requiredParts,
                optionalParts: b.optionalParts,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function T(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0,
                product: (0, m.u)(b, "product") ? b.product : void 0
            }
        }

        function U(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                type: (0, m.u)(b, "type") ? b.type : void 0,
                constraints: (0, m.u)(b, "constraints") ? b.constraints : void 0,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function V(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                requiredParts: (0, m.u)(b, "requiredParts") ? b.requiredParts : void 0,
                optionalParts: (0, m.u)(b, "optionalParts") ? b.optionalParts : void 0,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function W(a) {
            var b;
            return null == (b = a) ? b : {
                id: b.id,
                agreementType: b.agreementType,
                clientType: b.clientType,
                regulationType: b.regulationType,
                displayUrl: b.displayUrl
            }
        }

        function X(a) {
            if (void 0 !== a) return null === a ? null : {
                name: a.name,
                summary: a.summary,
                redirectUris: a.redirectUris,
                allowedScopes: void 0 === a.allowedScopes ? void 0 : null === a.allowedScopes ? null : a.allowedScopes.map(B),
                tosUri: a.tosUri,
                privacyUri: a.privacyUri,
                entryPointUri: a.entryPointUri
            }
        }

        function Y(a) {
            var b;
            return null == (b = a) ? b : {
                alg: b.alg,
                enc: (0, m.u)(b, "enc") ? b.enc : void 0,
                kty: b.kty,
                kid: b.kid,
                use: b.use,
                n: (0, m.u)(b, "n") ? b.n : void 0,
                e: (0, m.u)(b, "e") ? b.e : void 0,
                d: (0, m.u)(b, "d") ? b.d : void 0,
                p: (0, m.u)(b, "p") ? b.p : void 0,
                q: (0, m.u)(b, "q") ? b.q : void 0,
                dp: (0, m.u)(b, "dp") ? b.dp : void 0,
                dq: (0, m.u)(b, "dq") ? b.dq : void 0,
                qi: (0, m.u)(b, "qi") ? b.qi : void 0,
                crv: (0, m.u)(b, "crv") ? b.crv : void 0,
                x: (0, m.u)(b, "x") ? b.x : void 0,
                y: (0, m.u)(b, "y") ? b.y : void 0,
                k: (0, m.u)(b, "k") ? b.k : void 0
            }
        }

        function Z(a, b) {
            return null == a ? a : {
                keys: a.keys.map(Y)
            }
        }
        var $ = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.applicationCreateApplicationForGroupRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new m.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling applicationCreateApplicationForGroup.");
                                    if (null === a.applicationCreateApplicationForUserRequest || void 0 === a.applicationCreateApplicationForUserRequest) throw new m.w("applicationCreateApplicationForUserRequest", "Required parameter requestParameters.applicationCreateApplicationForUserRequest was null or undefined when calling applicationCreateApplicationForGroup.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/groups/{groupId}/applications".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/applications",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: X(a.applicationCreateApplicationForUserRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return H(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationCreateApplicationForGroup = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationCreateApplicationForGroupRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationCreateApplicationForUserRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new m.w("userId", "Required parameter requestParameters.userId was null or undefined when calling applicationCreateApplicationForUser.");
                                    if (null === a.applicationCreateApplicationForUserRequest || void 0 === a.applicationCreateApplicationForUserRequest) throw new m.w("applicationCreateApplicationForUserRequest", "Required parameter requestParameters.applicationCreateApplicationForUserRequest was null or undefined when calling applicationCreateApplicationForUser.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/users/{userId}/applications".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/applications",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: X(a.applicationCreateApplicationForUserRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return H(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationCreateApplicationForUser = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationCreateApplicationForUserRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationDeleteApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationDeleteApplication.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}",
                                        method: "DELETE",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationDeleteApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationDeleteApplicationRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.applicationGetApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationGetApplication.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return E(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationGetApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationGetApplicationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationGetApplicationManagementMetadataRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/metadata",
                                        schemaPath: "/v1/applications/metadata",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            isCreateUserApplicationsAllowed: a.isCreateUserApplicationsAllowed,
                                            isViewUserApplicationsAllowed: a.isViewUserApplicationsAllowed,
                                            isUpdateUserApplicationsAllowed: a.isUpdateUserApplicationsAllowed,
                                            isDeleteUserApplicationsAllowed: a.isDeleteUserApplicationsAllowed,
                                            actions: a.actions.map(w),
                                            minNameLength: a.minNameLength,
                                            maxNameLength: a.maxNameLength,
                                            maxSummaryLength: a.maxSummaryLength,
                                            maxRedirectUriCount: a.maxRedirectUriCount,
                                            maxRedirectUriLength: a.maxRedirectUriLength,
                                            maxActiveApplications: a.maxActiveApplications,
                                            maxVideoUriLength: a.maxVideoUriLength,
                                            maxCategoryJustificationLength: a.maxCategoryJustificationLength
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationGetApplicationManagementMetadata = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationGetApplicationManagementMetadataRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationListApplicationsForGroupRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new m.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling applicationListApplicationsForGroup.");
                                    return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/groups/{groupId}/applications".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/applications",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return F(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationListApplicationsForGroup = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationListApplicationsForGroupRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationListApplicationsForUserRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new m.w("userId", "Required parameter requestParameters.userId was null or undefined when calling applicationListApplicationsForUser.");
                                    return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/users/{userId}/applications".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/applications",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return F(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationListApplicationsForUser = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationListApplicationsForUserRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationPrivatizeApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationPrivatizeApplication.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}/privatize".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}/privatize",
                                        method: "PATCH",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationPrivatizeApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationPrivatizeApplicationRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.applicationPublishApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationPublishApplication.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}/publish".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}/publish",
                                        method: "PATCH",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationPublishApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationPublishApplicationRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.applicationRegenerateApplicationSecretRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationRegenerateApplicationSecret.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}/secret".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}/secret",
                                        method: "POST",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            applicationSecret: a.applicationSecret
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationRegenerateApplicationSecret = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationRegenerateApplicationSecretRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationUpdateApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationUpdateApplication.");
                                    if (null === a.applicationUpdateApplicationRequest || void 0 === a.applicationUpdateApplicationRequest) throw new m.w("applicationUpdateApplicationRequest", "Required parameter requestParameters.applicationUpdateApplicationRequest was null or undefined when calling applicationUpdateApplication.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}",
                                        method: "PATCH",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                name: a.name,
                                                summary: a.summary,
                                                redirectUris: a.redirectUris,
                                                allowedScopes: void 0 === a.allowedScopes ? void 0 : null === a.allowedScopes ? null : a.allowedScopes.map(B),
                                                tosUri: a.tosUri,
                                                privacyUri: a.privacyUri,
                                                entryPointUri: a.entryPointUri,
                                                reviewSubmission: function(a) {
                                                    if (void 0 !== a) return null === a ? null : {
                                                        requestedCategory: a.requestedCategory,
                                                        videoUri: a.videoUri,
                                                        categoryJustification: a.categoryJustification
                                                    }
                                                }(a.reviewSubmission)
                                            }
                                        }(a.applicationUpdateApplicationRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return E(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationUpdateApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationUpdateApplicationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationUploadApplicationImageRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e, f;
                        return q(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationUploadApplicationImage.");
                                    if (null === a.imageFile || void 0 === a.imageFile) throw new m.w("imageFile", "Required parameter requestParameters.imageFile was null or undefined when calling applicationUploadApplicationImage.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), e = (0, m.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.imageFile && e.append("imageFile", a.imageFile), [4, this.request({
                                        path: "/v1/applications/{applicationId}/image".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}/image",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: e
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new m.H(f, function(a) {
                                        return null == a ? a : {
                                            imageAssetId: (0, m.u)(a, "imageAssetId") ? a.imageAssetId : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationUploadApplicationImage = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationUploadApplicationImageRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationValidateApplicationNameRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.name || void 0 === a.name) throw new m.w("name", "Required parameter requestParameters.name was null or undefined when calling applicationValidateApplicationName.");
                                    return c = {}, void 0 !== a.name && (c.name = a.name), void 0 !== a.applicationId && (c.applicationId = a.applicationId), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/names/validate",
                                        schemaPath: "/v1/applications/names/validate",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationValidateApplicationName = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationValidateApplicationNameRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.applicationValidateApplicationSummaryRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.summary || void 0 === a.summary) throw new m.w("summary", "Required parameter requestParameters.summary was null or undefined when calling applicationValidateApplicationSummary.");
                                    return c = {}, void 0 !== a.summary && (c.summary = a.summary), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/summary/validate",
                                        schemaPath: "/v1/applications/summary/validate",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationValidateApplicationSummary = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationValidateApplicationSummaryRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b
            }(m._),
            _ = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.authorizationDeleteAuthorizationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.authorizationId || void 0 === a.authorizationId) throw new m.w("authorizationId", "Required parameter requestParameters.authorizationId was null or undefined when calling authorizationDeleteAuthorization.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations/{authorizationId}".replace("{".concat("authorizationId", "}"), encodeURIComponent(String(a.authorizationId))),
                                        schemaPath: "/v1/authorizations/{authorizationId}",
                                        method: "DELETE",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.authorizationDeleteAuthorization = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.authorizationDeleteAuthorizationRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.authorizationGetAuthorizationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.authorizationId || void 0 === a.authorizationId) throw new m.w("authorizationId", "Required parameter requestParameters.authorizationId was null or undefined when calling authorizationGetAuthorization.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations/{authorizationId}".replace("{".concat("authorizationId", "}"), encodeURIComponent(String(a.authorizationId))),
                                        schemaPath: "/v1/authorizations/{authorizationId}",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return G(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.authorizationGetAuthorization = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.authorizationGetAuthorizationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.authorizationGetAuthorizationResourcesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling authorizationGetAuthorizationResources.");
                                    if (null === a.partialScopes || void 0 === a.partialScopes) throw new m.w("partialScopes", "Required parameter requestParameters.partialScopes was null or undefined when calling authorizationGetAuthorizationResources.");
                                    return c = {}, void 0 !== a.applicationId && (c.applicationId = a.applicationId), void 0 !== a.partialScopes && (c.partialScopes = a.partialScopes), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations/resources",
                                        schemaPath: "/v1/authorizations/resources",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return I(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.authorizationGetAuthorizationResources = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.authorizationGetAuthorizationResourcesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.authorizationListAuthorizationsRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations",
                                        schemaPath: "/v1/authorizations",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            authorizations: a.authorizations.map(G),
                                            nextPageCursor: (0, m.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.authorizationListAuthorizations = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.authorizationListAuthorizationsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(m._),
            aa = (function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                o(b, a), b.prototype.certificateGetAccessTokenCertificatesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/certificates/access-tokens",
                                        schemaPath: "/v1/certificates/access-tokens",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return Z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.certificateGetAccessTokenCertificates = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.certificateGetAccessTokenCertificatesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.certificateGetDefaultCertificatesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/certs",
                                        schemaPath: "/v1/certs",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return Z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.certificateGetDefaultCertificates = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.certificateGetDefaultCertificatesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.certificateGetIdentityTokenCertificatesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/certificates/identity-tokens",
                                        schemaPath: "/v1/certificates/identity-tokens",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return Z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.certificateGetIdentityTokenCertificates = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.certificateGetIdentityTokenCertificatesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }
            }(m._), function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.discoveryGetDiscoveryConfigurationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/.well-known/openid-configuration",
                                        schemaPath: "/.well-known/openid-configuration",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            issuer: a.issuer,
                                            authorizationEndpoint: a.authorization_endpoint,
                                            tokenEndpoint: a.token_endpoint,
                                            introspectionEndpoint: a.introspection_endpoint,
                                            revocationEndpoint: a.revocation_endpoint,
                                            resourcesEndpoint: a.resources_endpoint,
                                            userinfoEndpoint: a.userinfo_endpoint,
                                            jwksUri: a.jwks_uri,
                                            registrationEndpoint: a.registration_endpoint,
                                            serviceDocumentation: a.service_documentation,
                                            scopesSupported: a.scopes_supported,
                                            responseTypesSupported: a.response_types_supported,
                                            subjectTypesSupported: a.subject_types_supported,
                                            idTokenSigningAlgValuesSupported: a.id_token_signing_alg_values_supported,
                                            claimsSupported: a.claims_supported,
                                            tokenEndpointAuthMethodsSupported: a.token_endpoint_auth_methods_supported
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.discoveryGetDiscoveryConfiguration = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.discoveryGetDiscoveryConfigurationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(m._)),
            ab = (function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                o(b, a), b.prototype.externalVerificationSetExternalVerificationTypesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.externalVerificationSetExternalVerificationTypesRequest || void 0 === a.externalVerificationSetExternalVerificationTypesRequest) throw new m.w("externalVerificationSetExternalVerificationTypesRequest", "Required parameter requestParameters.externalVerificationSetExternalVerificationTypesRequest was null or undefined when calling externalVerificationSetExternalVerificationTypes.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/verification-types",
                                        schemaPath: "/v1/verification-types",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                token: a.token
                                            }
                                        }(a.externalVerificationSetExternalVerificationTypesRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.externalVerificationSetExternalVerificationTypes = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.externalVerificationSetExternalVerificationTypesRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }
            }(m._), function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.permissionRequestCreateAuthorizationGrantRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.permissionRequestCreateAuthorizationGrantRequest || void 0 === a.permissionRequestCreateAuthorizationGrantRequest) throw new m.w("permissionRequestCreateAuthorizationGrantRequest", "Required parameter requestParameters.permissionRequestCreateAuthorizationGrantRequest was null or undefined when calling permissionRequestCreateAuthorizationGrant.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations",
                                        schemaPath: "/v1/authorizations",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                clientId: a.clientId,
                                                responseTypes: a.responseTypes.map(z),
                                                redirectUri: a.redirectUri,
                                                scopes: a.scopes.map(B),
                                                state: a.state,
                                                nonce: a.nonce,
                                                codeChallenge: a.codeChallenge,
                                                codeChallengeMethod: a.codeChallengeMethod,
                                                resourceInfos: void 0 === a.resourceInfos ? void 0 : null === a.resourceInfos ? null : a.resourceInfos.map(v)
                                            }
                                        }(a.permissionRequestCreateAuthorizationGrantRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            location: a.location
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.permissionRequestCreateAuthorizationGrant = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.permissionRequestCreateAuthorizationGrantRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.permissionRequestCreateMagicAuthorizationGrantRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.permissionRequestCreateMagicAuthorizationGrantRequest || void 0 === a.permissionRequestCreateMagicAuthorizationGrantRequest) throw new m.w("permissionRequestCreateMagicAuthorizationGrantRequest", "Required parameter requestParameters.permissionRequestCreateMagicAuthorizationGrantRequest was null or undefined when calling permissionRequestCreateMagicAuthorizationGrant.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations/magic",
                                        schemaPath: "/v1/authorizations/magic",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                clientId: a.clientId,
                                                scopes: a.scopes.map(B),
                                                nonce: a.nonce
                                            }
                                        }(a.permissionRequestCreateMagicAuthorizationGrantRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            code: a.code
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.permissionRequestCreateMagicAuthorizationGrant = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.permissionRequestCreateMagicAuthorizationGrantRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.permissionRequestGetAuthorizationEndpointRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, void 0 !== a.clientId && (c.client_id = a.clientId), void 0 !== a.responseType && (c.response_type = a.responseType), void 0 !== a.redirectUri && (c.redirect_uri = a.redirectUri), void 0 !== a.scope && (c.scope = a.scope), void 0 !== a.state && (c.state = a.state), void 0 !== a.nonce && (c.nonce = a.nonce), void 0 !== a.prompt && (c.prompt = a.prompt), void 0 !== a.codeChallenge && (c.code_challenge = a.codeChallenge), void 0 !== a.codeChallengeMethod && (c.code_challenge_method = a.codeChallengeMethod), void 0 !== a.rlt && (c.rlt = a.rlt), void 0 !== a.studioTraceId && (c.studio_trace_id = a.studioTraceId), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorize",
                                        schemaPath: "/v1/authorize",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.permissionRequestGetAuthorizationEndpoint = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.permissionRequestGetAuthorizationEndpointRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.permissionRequestValidatePermissionRequestRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.clientId || void 0 === a.clientId) throw new m.w("clientId", "Required parameter requestParameters.clientId was null or undefined when calling permissionRequestValidatePermissionRequest.");
                                    if (null === a.redirectUri || void 0 === a.redirectUri) throw new m.w("redirectUri", "Required parameter requestParameters.redirectUri was null or undefined when calling permissionRequestValidatePermissionRequest.");
                                    if (null === a.scopes || void 0 === a.scopes) throw new m.w("scopes", "Required parameter requestParameters.scopes was null or undefined when calling permissionRequestValidatePermissionRequest.");
                                    if (null === a.responseTypes || void 0 === a.responseTypes) throw new m.w("responseTypes", "Required parameter requestParameters.responseTypes was null or undefined when calling permissionRequestValidatePermissionRequest.");
                                    return c = {}, void 0 !== a.clientId && (c.clientId = a.clientId), void 0 !== a.redirectUri && (c.redirectUri = a.redirectUri), void 0 !== a.scopes && (c.scopes = a.scopes), void 0 !== a.responseTypes && (c.responseTypes = a.responseTypes), void 0 !== a.prompts && (c.prompts = a.prompts), void 0 !== a.rlt && (c.rlt = a.rlt), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/permission-request",
                                        schemaPath: "/v1/permission-request",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            scopes: a.scopes.map(A),
                                            responseTypes: a.responseTypes.map(y),
                                            promptTypes: a.promptTypes.map(x),
                                            userAgreements: a.userAgreements.map(W),
                                            applicationId: a.applicationId,
                                            owner: r(a.owner),
                                            name: a.name,
                                            summary: a.summary,
                                            tosUri: (0, m.u)(a, "tosUri") ? a.tosUri : void 0,
                                            privacyUri: (0, m.u)(a, "privacyUri") ? a.privacyUri : void 0,
                                            entryPointUri: (0, m.u)(a, "entryPointUri") ? a.entryPointUri : void 0,
                                            imageAssetId: (0, m.u)(a, "imageAssetId") ? a.imageAssetId : void 0,
                                            isFirstParty: (0, m.u)(a, "isFirstParty") ? a.isFirstParty : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.permissionRequestValidatePermissionRequest = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.permissionRequestValidatePermissionRequestRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(m._)),
            ac = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.scopeGetScopeConfigurationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, void 0 !== a.returnBetaScopes && (c.returnBetaScopes = a.returnBetaScopes), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/scope-configuration",
                                        schemaPath: "/v1/scope-configuration",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            scopeTypes: a.scopeTypes.map(Q),
                                            targetTypes: a.targetTypes.map(S),
                                            targetParts: a.targetParts.map(R),
                                            products: a.products.map(M),
                                            oidcScopes: a.oidcScopes
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.scopeGetScopeConfiguration = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.scopeGetScopeConfigurationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.scopeGetScopesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/scopes",
                                        schemaPath: "/v1/scopes",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            scopes: a.scopes.map(L),
                                            scopeTypes: a.scopeTypes.map(T),
                                            targetTypes: a.targetTypes.map(V),
                                            targetParts: a.targetParts.map(U),
                                            products: a.products.map(K),
                                            operations: a.operations.map(J),
                                            oidcScopes: a.oidcScopes
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.scopeGetScopes = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.scopeGetScopesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(m._);
        (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            o(b, a), b.prototype.tokenGetTokenAuthorizationResourcesRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return q(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.token || void 0 === a.token) throw new m.w("token", "Required parameter requestParameters.token was null or undefined when calling tokenGetTokenAuthorizationResources.");
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), (0, m.I)([{
                                    contentType: "application/x-www-form-urlencoded"
                                }]), e = new URLSearchParams, void 0 !== a.token && e.append("token", a.token), void 0 !== a.clientId && e.append("client_id", a.clientId), void 0 !== a.clientSecret && e.append("client_secret", a.clientSecret), [4, this.request({
                                    path: "/v1/token/resources",
                                    schemaPath: "/v1/token/resources",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new m.H(f, function(a) {
                                    return I(a)
                                })]
                        }
                    })
                })
            }, b.prototype.tokenGetTokenAuthorizationResources = function(a, b) {
                return p(this, void 0, void 0, function() {
                    return q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.tokenGetTokenAuthorizationResourcesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.tokenIntrospectTokenRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return q(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.token || void 0 === a.token) throw new m.w("token", "Required parameter requestParameters.token was null or undefined when calling tokenIntrospectToken.");
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), (0, m.I)([{
                                    contentType: "application/x-www-form-urlencoded"
                                }]), e = new URLSearchParams, void 0 !== a.token && e.append("token", a.token), void 0 !== a.clientId && e.append("client_id", a.clientId), void 0 !== a.clientSecret && e.append("client_secret", a.clientSecret), [4, this.request({
                                    path: "/v1/token/introspect",
                                    schemaPath: "/v1/token/introspect",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new m.H(f, function(a) {
                                    return null == a ? a : {
                                        active: a.active,
                                        jti: (0, m.u)(a, "jti") ? a.jti : void 0,
                                        iss: (0, m.u)(a, "iss") ? a.iss : void 0,
                                        tokenType: (0, m.u)(a, "token_type") ? a.token_type : void 0,
                                        clientId: (0, m.u)(a, "client_id") ? a.client_id : void 0,
                                        aud: (0, m.u)(a, "aud") ? a.aud : void 0,
                                        sub: (0, m.u)(a, "sub") ? a.sub : void 0,
                                        scope: (0, m.u)(a, "scope") ? a.scope : void 0,
                                        exp: (0, m.u)(a, "exp") ? a.exp : void 0,
                                        iat: (0, m.u)(a, "iat") ? a.iat : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.tokenIntrospectToken = function(a, b) {
                return p(this, void 0, void 0, function() {
                    return q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.tokenIntrospectTokenRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.tokenRevokeTokenRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return q(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.token || void 0 === a.token) throw new m.w("token", "Required parameter requestParameters.token was null or undefined when calling tokenRevokeToken.");
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), (0, m.I)([{
                                    contentType: "application/x-www-form-urlencoded"
                                }]), e = new URLSearchParams, void 0 !== a.token && e.append("token", a.token), void 0 !== a.clientId && e.append("client_id", a.clientId), void 0 !== a.clientSecret && e.append("client_secret", a.clientSecret), [4, this.request({
                                    path: "/v1/token/revoke",
                                    schemaPath: "/v1/token/revoke",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new m.V(f)]
                        }
                    })
                })
            }, b.prototype.tokenRevokeToken = function(a, b) {
                return p(this, void 0, void 0, function() {
                    return q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.tokenRevokeTokenRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.tokenUseAuthorizationGrantRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return q(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.grantType || void 0 === a.grantType) throw new m.w("grantType", "Required parameter requestParameters.grantType was null or undefined when calling tokenUseAuthorizationGrant.");
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), (0, m.I)([{
                                    contentType: "application/x-www-form-urlencoded"
                                }]), e = new URLSearchParams, void 0 !== a.grantType && e.append("grant_type", a.grantType), void 0 !== a.code && e.append("code", a.code), void 0 !== a.codeVerifier && e.append("code_verifier", a.codeVerifier), void 0 !== a.refreshToken && e.append("refresh_token", a.refreshToken), void 0 !== a.clientId && e.append("client_id", a.clientId), void 0 !== a.clientSecret && e.append("client_secret", a.clientSecret), [4, this.request({
                                    path: "/v1/token",
                                    schemaPath: "/v1/token",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new m.H(f, function(a) {
                                    return null == a ? a : {
                                        accessToken: a.access_token,
                                        refreshToken: (0, m.u)(a, "refresh_token") ? a.refresh_token : void 0,
                                        tokenType: a.token_type,
                                        expiresIn: a.expires_in,
                                        idToken: (0, m.u)(a, "id_token") ? a.id_token : void 0,
                                        scope: (0, m.u)(a, "scope") ? a.scope : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.tokenUseAuthorizationGrant = function(a, b) {
                return p(this, void 0, void 0, function() {
                    return q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.tokenUseAuthorizationGrantRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        })(m._),
        function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            o(b, a), b.prototype.userInfoGetUserInfoRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e;
                    return q(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/userinfo",
                                    schemaPath: "/v1/userinfo",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new m.H(e, function(a) {
                                    return null == a ? a : {
                                        sub: a.sub,
                                        name: (0, m.u)(a, "name") ? a.name : void 0,
                                        nickname: (0, m.u)(a, "nickname") ? a.nickname : void 0,
                                        preferredUsername: (0, m.u)(a, "preferred_username") ? a.preferred_username : void 0,
                                        createdAt: (0, m.u)(a, "created_at") ? a.created_at : void 0,
                                        profile: (0, m.u)(a, "profile") ? a.profile : void 0,
                                        picture: (0, m.u)(a, "picture") ? a.picture : void 0,
                                        email: (0, m.u)(a, "email") ? a.email : void 0,
                                        emailVerified: (0, m.u)(a, "email_verified") ? a.email_verified : void 0,
                                        verified: (0, m.u)(a, "verified") ? a.verified : void 0,
                                        ageChecked: (0, m.u)(a, "age_checked") ? a.age_checked : void 0,
                                        ageBracket: (0, m.u)(a, "age_bracket") ? a.age_bracket : void 0,
                                        premium: (0, m.u)(a, "premium") ? a.premium : void 0,
                                        roles: (0, m.u)(a, "roles") ? a.roles : void 0,
                                        internalUser: (0, m.u)(a, "internal_user") ? a.internal_user : void 0,
                                        attributes: (0, m.u)(a, "attributes") ? a.attributes : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.userInfoGetUserInfo = function() {
                return p(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userInfoGetUserInfoRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(m._), a.s(["E", 0, $, "I", 0, aa, "d", 0, _, "f", 0, ab, "l", 0, ac, "o", 0, {
            InternalError: "InternalError",
            NotAuthenticated: "NotAuthenticated",
            MissingArgument: "MissingArgument",
            DuplicateValuesArgument: "DuplicateValuesArgument",
            InvalidArgument: "InvalidArgument",
            InvalidRequest: "InvalidRequest",
            ArgumentExceedsLimit: "ArgumentExceedsLimit",
            AuthorizationUnauthorizedAccess: "AuthorizationUnauthorizedAccess",
            AuthorizationNotFound: "AuthorizationNotFound",
            ApplicationUnauthorizedAccess: "ApplicationUnauthorizedAccess",
            ApplicationNotFound: "ApplicationNotFound",
            TargetUnauthorizedAccess: "TargetUnauthorizedAccess",
            TargetNotFound: "TargetNotFound",
            ApplicationNameTaken: "ApplicationNameTaken",
            TextInappropriate: "TextInappropriate",
            InvalidScope: "InvalidScope",
            MalformedRedirectUri: "MalformedRedirectUri",
            IllegalSchemeRedirectUri: "IllegalSchemeRedirectUri",
            RedirectUriMismatch: "RedirectUriMismatch",
            ScopeMismatch: "ScopeMismatch",
            AccessDenied: "AccessDenied",
            SettingsChangeRequired: "SettingsChangeRequired",
            LuobuCreatorMobileBindingMissing: "LuobuCreatorMobileBindingMissing",
            AgeCheckRequired: "AgeCheckRequired",
            EmailVerificationRequired: "EmailVerificationRequired",
            InvalidPromptValue: "InvalidPromptValue",
            InvalidResponseTypeValue: "InvalidResponseTypeValue",
            IllegalPrompt: "IllegalPrompt",
            InteractionRequired: "InteractionRequired",
            LoginRequired: "LoginRequired",
            AccountSelectionRequired: "AccountSelectionRequired",
            ConsentRequired: "ConsentRequired",
            GroupNotFound: "GroupNotFound",
            Conflict: "Conflict",
            UnauthorizedAccess: "UnauthorizedAccess",
            ActiveApplicationLimitExceeded: "ActiveApplicationLimitExceeded",
            AuthorizationLimitExceeded: "AuthorizationLimitExceeded",
            InvalidImageFile: "InvalidImageFile",
            ApplicationStatusConflict: "ApplicationStatusConflict",
            InvalidOrigin: "InvalidOrigin",
            InvalidVerificationToken: "InvalidVerificationToken",
            PublishLimitExceeded: "PublishLimitExceeded",
            ApplicationModerated: "ApplicationModerated",
            ReviewSubmissionRequired: "ReviewSubmissionRequired"
        }], 532308);
        let ad = (0, c.createContext)(null);
        ad.displayName = "StudioResources";
        let ae = (0, e.f)()(() => ({
            closeIcon: {
                position: "absolute",
                right: 8,
                top: 8
            },
            studioIcon: {
                width: 80
            },
            dialogText: {
                marginTop: 20,
                marginBottom: 20,
                textAlign: "center"
            }
        }));
        var af, ag = a => {
                let {
                    logoSrc: b,
                    translations: d
                } = a, {
                    classes: {
                        studioIcon: e,
                        dialogText: i
                    }
                } = ae();
                return c.default.createElement(c.default.Fragment, null, c.default.createElement(f.f, {
                    container: !0,
                    "data-testid": "studio-dialog-loading",
                    direction: "column",
                    alignItems: "center"
                }, c.default.createElement("img", {
                    width: 64,
                    className: e,
                    src: b,
                    alt: "studio logo"
                }), c.default.createElement(g.f, {
                    classes: {
                        root: i
                    },
                    variant: "body1",
                    color: "secondary"
                }, d["Message.CheckingStudio"])), c.default.createElement(h.f, {
                    title: "progress bar"
                }))
            },
            ah = a => {
                let {
                    logoSrc: b,
                    translations: d,
                    onClose: e
                } = a, {
                    classes: {
                        closeIcon: h,
                        studioIcon: k,
                        dialogText: l
                    }
                } = ae();
                return c.default.createElement(f.f, {
                    container: !0,
                    "data-testid": "studio-dialog-error",
                    direction: "column",
                    alignItems: "center"
                }, c.default.createElement(i.f, {
                    className: h,
                    color: "secondary",
                    "aria-label": "close",
                    onClick: e,
                    size: "large"
                }, c.default.createElement(j.f, null)), c.default.createElement("img", {
                    width: 64,
                    className: k,
                    src: b,
                    alt: "studio logo"
                }), c.default.createElement(g.f, {
                    classes: {
                        root: l
                    },
                    variant: "body1",
                    color: "secondary"
                }, d["Message.OpenStudioError"]))
            },
            ai = a => {
                let {
                    downloadUrl: b,
                    logoSrc: d,
                    translations: e,
                    onClose: h,
                    onDownload: l
                } = a, {
                    classes: {
                        closeIcon: m,
                        studioIcon: n,
                        dialogText: o
                    }
                } = ae();
                return c.default.createElement(f.f, {
                    container: !0,
                    "data-testid": "studio-dialog-download",
                    direction: "column",
                    alignItems: "center"
                }, c.default.createElement(i.f, {
                    className: m,
                    color: "secondary",
                    "aria-label": "close",
                    onClick: h,
                    size: "large"
                }, c.default.createElement(j.f, null)), c.default.createElement("img", {
                    width: 64,
                    className: n,
                    src: d,
                    alt: "studio logo"
                }), c.default.createElement(g.f, {
                    classes: {
                        root: o
                    },
                    variant: "body1",
                    color: "secondary"
                }, e["Message.StartYourCreation"]), c.default.createElement(k.f, {
                    "data-testid": "cancel-studio-dialog-button",
                    variant: "contained",
                    onClick: () => {
                        l(), window.open(b, "_blank")
                    },
                    "aria-label": e["Action.DownloadStudio"]
                }, e["Action.DownloadStudio"]))
            };
        let aj = "sitetest1",
            ak = "sitetest2",
            al = "sitetest3",
            am = "production",
            an = "luobu";
        var ao = ((af = {}).Default = "Default", af.ReturnFromLogin = "ReturnFromLogin", af.EditPlace = "EditPlace", af.EditPlaceRevision = "EditPlaceRevision", af.ViewAsset = "ViewAsset", af);
        let ap = async (a, b, c) => {
            let d = "".concat(a, "/product-experimentation-platform/v1/projects/1/layers/").concat(b, "/values?parameters=").concat(c);
            return (await fetch(d, {
                headers: {
                    "Content-Type": "application/json"
                },
                credentials: "include"
            })).json()
        }, aq = async a => null != b ? b : b = (async a => {
            var b, c, e, f, g;
            let h = (0, d.W)();
            if (h === d.o.macOS) {
                let d = await ap(a, "CreatorHubStudioInMac", "enablePersonalizedInstallerInMac,enablePersonalizedStudioLaunchInMac");
                return {
                    enablePersonalizedInstaller: !1,
                    enableDummyCodeInInstaller: !1,
                    enablePersonalizedInstallerInMac: null != (b = d.enablePersonalizedInstallerInMac) && b,
                    enablePersonalizedStudioLaunch: !1,
                    enablePersonalizedStudioLaunchInMac: null != (c = d.enablePersonalizedStudioLaunchInMac) && c
                }
            }
            if (h === d.o.Windows) {
                let b = await ap(a, "CreatorHubStudio", "enableDummyCodeInInstaller,enablePersonalizedInstaller,enablePersonalizedStudioLaunch");
                return {
                    enablePersonalizedInstaller: null != (e = b.enablePersonalizedInstaller) && e,
                    enableDummyCodeInInstaller: null != (f = b.enableDummyCodeInInstaller) && f,
                    enablePersonalizedInstallerInMac: !1,
                    enablePersonalizedStudioLaunch: null != (g = b.enablePersonalizedStudioLaunch) && g,
                    enablePersonalizedStudioLaunchInMac: !1
                }
            }
            return {
                enablePersonalizedInstaller: !1,
                enableDummyCodeInInstaller: !1,
                enablePersonalizedInstallerInMac: !1,
                enablePersonalizedStudioLaunch: !1,
                enablePersonalizedStudioLaunchInMac: !1
            }
        })(a), ar = [{
            scopeType: "openid",
            operations: ["read"]
        }, {
            scopeType: "credentials",
            operations: ["read"]
        }, {
            scopeType: "profile",
            operations: ["read"]
        }, {
            scopeType: "age",
            operations: ["read"]
        }, {
            scopeType: "roles",
            operations: ["read"]
        }, {
            scopeType: "premium",
            operations: ["read"]
        }, {
            scopeType: "verification",
            operations: ["read"]
        }];

        function as(a) {
            let b = new Uint8Array(a);
            globalThis.crypto.getRandomValues(b);
            let c = "";
            return b.forEach(a => {
                c += String.fromCharCode(a)
            }), btoa(c)
        }
        let at = async a => {
            let {
                clientId: b,
                bedev2BasePath: c
            } = a, d = new ab(new m.x({
                basePath: "".concat(c, "/oauth"),
                credentials: "include",
                enableMrRouter: !0
            })), e = as(64);
            try {
                let a = await aq(c);
                if (null == a ? void 0 : a.enableDummyCodeInInstaller) return as(33).replaceAll("+", "-").replaceAll("/", "_").replace(/=+$/, "");
                if (!a || !a.enablePersonalizedInstaller && !a.enablePersonalizedInstallerInMac || "function" != typeof d.permissionRequestCreateMagicAuthorizationGrant) return;
                return (await d.permissionRequestCreateMagicAuthorizationGrant({
                    permissionRequestCreateMagicAuthorizationGrantRequest: {
                        clientId: b,
                        scopes: ar,
                        nonce: e
                    }
                })).code
            } catch (a) {
                return
            }
        }, au = [{
            scopeType: "openid",
            operations: ["read"]
        }, {
            scopeType: "credentials",
            operations: ["read"]
        }, {
            scopeType: "profile",
            operations: ["read"]
        }, {
            scopeType: "age",
            operations: ["read"]
        }, {
            scopeType: "roles",
            operations: ["read"]
        }, {
            scopeType: "premium",
            operations: ["read"]
        }, {
            scopeType: "verification",
            operations: ["read"]
        }], av = a => {
            let b = ["".concat(a.protocolScheme, ":1"), "launchtime:".concat(Date.now()), "avatar", "browsertrackerid:".concat((() => {
                let a = (0, d.M)("RBXEventTrackerV2") || (0, d.M)("RBXEventTracker");
                if (a) {
                    let b = a.match(/browserid=([^&]*)/i);
                    if (b) return b[1] || ""
                }
                return ""
            })()), "robloxLocale:".concat(a.locale), "gameLocale:".concat(a.locale), "channel:".concat(a.channel), "browser:".concat(d.E.getCurrentBrowser()), "userId:".concat(a.userId), "distributorType:".concat(a.distributorType)];
            return void 0 !== a.authCode && "" !== a.authCode && b.push("authCode:".concat(a.authCode), "authCodeType:magic"), void 0 !== a.baseUrl && b.push("baseUrl:".concat(encodeURIComponent(a.baseUrl))), a.task === ao.ViewAsset ? (b.push("launchmode:asset"), b.push("assetid:".concat(a.assetId))) : (b.push("launchmode:edit"), a.task === ao.EditPlace && (b.push("task:".concat(a.task), "placeId:".concat(a.placeId), "universeId:".concat(a.universeId)), a.adPlacementId && (b.push("adPlacementId:".concat(a.adPlacementId)), a.referrerId && b.push("referrerId:".concat(a.referrerId)))), a.task === ao.EditPlaceRevision && (b.push("task:".concat(a.task), "placeId:".concat(a.placeId), "universeId:".concat(a.universeId), "placeversion:".concat(a.placeVersion)), a.scriptUniqueId && b.push("openscriptfromid:".concat(a.scriptUniqueId)), a.scriptPath && b.push("openscriptpath:".concat(a.scriptPath)), null != a.startLine && null != a.endLine && b.push("startline:".concat(a.startLine), "endline:".concat(a.endLine)), null != a.startCharacter && null != a.endCharacter && b.push("startcharacter:".concat(a.startCharacter), "endcharacter:".concat(a.endCharacter))), (a.task === ao.Default || a.task === ao.ReturnFromLogin) && b.push("task:".concat(a.task))), b.join("+")
        }, aw = (0, e.f)()(a => ({
            dialog: {
                backgroundColor: a.palette.background.media,
                padding: "40px 20px 30px 20px",
                minWidth: 400
            }
        }));
        async function ax(a) {
            return Array.from(new Uint8Array(await crypto.subtle.digest("SHA-1", new TextEncoder().encode(a)))).map(a => a.toString(16).padStart(2, "0")).join("")
        }
        let ay = {
                [aj]: "5248896133416875863",
                [ak]: "3992715735343249042",
                [al]: "5462362171564719537",
                [am]: "7968549422692352298"
            },
            az = {
                [aj]: "6593031293946509533",
                [ak]: "6280195288255344888",
                [al]: "5437780827214302073",
                [am]: "6154550030602747221"
            },
            aA = "https://setup.c.robloxdev.cn",
            aB = "".concat(aA, "/cjv/RobloxStudioInstallerCJV.exe"),
            aC = "".concat(aA, "/mac/cjv/RobloxStudioCJV.dmg");
        a.s(["S", 0, a => {
            let {
                resources: b,
                children: d
            } = a;
            return c.default.createElement(ad.Provider, {
                value: b
            }, d)
        }, "T", 0, (a, b) => {
            let e = (0, d.W)(),
                f = function() {
                    let a = (0, c.useContext)(ad);
                    if (null === a) throw Error("Cannot load required studio resources, please make sure the provider has been properly set up");
                    return a
                }(),
                {
                    classes: {
                        dialog: g
                    }
                } = aw(),
                [h, i] = (0, c.useState)(),
                [j, k] = (0, c.useState)(),
                n = (0, c.useRef)(h),
                o = (0, c.useRef)(void 0),
                p = (0, c.useCallback)(async () => {
                    let a = await at(f);
                    return void 0 === a ? f.downloadURL : "".concat(f.downloadURL, "?code=").concat(a)
                }, [f]),
                q = (0, c.useCallback)(async () => void 0 === j ? void 0 : ax(j), [j]),
                r = (0, c.useCallback)(a => {
                    o.current = a
                }, []),
                s = (0, c.useCallback)(a => {
                    n.current = a, i(a)
                }, []),
                t = (0, c.useRef)(b);
            (0, c.useEffect)(() => {
                t.current = b
            }, [b]);
            let u = (0, c.useCallback)(() => {
                    var a, b;
                    let c = o.current;
                    r(void 0), s(void 0), void 0 !== c && (null == (b = t.current) || null == (a = b.close) || a.call(b, c))
                }, [r, s]),
                v = (0, c.useCallback)(() => {
                    "Download" === n.current && u()
                }, [u]);
            (0, c.useEffect)(() => (window.addEventListener("blur", v), () => {
                window.removeEventListener("blur", v)
            }), [v]);
            let w = (0, c.useCallback)(async (a, c) => {
                    let {
                        userId: d,
                        locale: e,
                        protocolScheme: g,
                        distributorType: h,
                        baseUrl: i
                    } = c;
                    try {
                        var j, l, n, o;
                        let c, p;
                        r(a), s("Loading"), null == b || null == (l = b.startAttempt) || l.call(b, a);
                        let [q, t, u] = await Promise.all([f.fetchUserChannel(), at(f), (async (a, b) => {
                            let {
                                clientId: c,
                                bedev2BasePath: d
                            } = a, e, f, g, h = new ab(new m.x({
                                basePath: "".concat(d, "/oauth"),
                                credentials: "include",
                                enableMrRouter: !0
                            })), i = (f = new Uint8Array(64), globalThis.crypto.getRandomValues(f), g = "", f.forEach(a => {
                                g += String.fromCharCode(a)
                            }), btoa(g));
                            try {
                                e = await aq(d)
                            } catch (a) {
                                return
                            }
                            if (e && (e.enablePersonalizedStudioLaunch || e.enablePersonalizedStudioLaunchInMac) && "permissionRequestCreateMagicAuthorizationGrant" in h && "function" == typeof h.permissionRequestCreateMagicAuthorizationGrant) try {
                                return (await h.permissionRequestCreateMagicAuthorizationGrant({
                                    permissionRequestCreateMagicAuthorizationGrantRequest: {
                                        clientId: c,
                                        scopes: au,
                                        nonce: i
                                    }
                                })).code
                            } catch (a) {
                                try {
                                    null == b || b(a instanceof Error ? a : Error(String(a)))
                                } catch (a) {}
                                return
                            }
                        })(f, b => f.onError(b, a))]);
                        k(t);
                        let v = {
                                userId: null != (j = null == d ? void 0 : d.toString()) ? j : "",
                                locale: e,
                                protocolScheme: g,
                                distributorType: h,
                                baseUrl: i,
                                channel: q,
                                authCode: u
                            },
                            w = "";
                        switch (a.task) {
                            case ao.EditPlace:
                                w = av({
                                    ...v,
                                    task: a.task,
                                    universeId: a.universeId,
                                    placeId: a.placeId,
                                    adPlacementId: a.adPlacementId,
                                    referrerId: a.referrerId
                                });
                                break;
                            case ao.EditPlaceRevision:
                                w = av({
                                    ...v,
                                    task: a.task,
                                    universeId: a.universeId,
                                    placeId: a.placeId,
                                    placeVersion: a.placeVersion,
                                    scriptUniqueId: a.scriptUniqueId,
                                    scriptPath: a.scriptPath,
                                    startLine: a.startLine,
                                    endLine: a.endLine,
                                    startCharacter: a.startCharacter,
                                    endCharacter: a.endCharacter
                                });
                                break;
                            case ao.ViewAsset:
                                w = av({
                                    ...v,
                                    task: a.task,
                                    assetId: a.assetId
                                });
                                break;
                            case ao.Default:
                            case ao.ReturnFromLogin:
                                w = av({
                                    ...v,
                                    task: a.task
                                })
                        }
                        o = w, (c = document.querySelector('[data-testid="studio-protocol-iframe"]')) && c.remove(), (p = document.createElement("iframe")).style.display = "none", p.src = o, p.setAttribute("data-testid", "studio-protocol-iframe"), document.body.appendChild(p);
                        let x = void 0 !== u && "" !== u,
                            y = x ? await ax(u).catch(() => "hash_failed") : void 0;
                        null == b || null == (n = b.startSuccess) || n.call(b, a, {
                            hasAuthCode: x,
                            authCodeHash: y
                        }), await new Promise(a => {
                            setTimeout(a, 3e3)
                        }), s("Download")
                    } catch (b) {
                        s("Error"), f.onError(b instanceof Error ? b : Error(String(b)), a)
                    }
                }, [b, r, s, f]),
                x = void 0 === j ? f.downloadURL : "".concat(f.downloadURL, "?code=").concat(j);
            return {
                open: w,
                dialog: (0, c.useMemo)(() => c.default.createElement(l.f, {
                    classes: {
                        paper: g
                    },
                    maxWidth: "XSmall",
                    open: void 0 !== h
                }, "Loading" === h && c.default.createElement(ag, {
                    logoSrc: f.logoSrc,
                    translations: a
                }), "Error" === h && c.default.createElement(ah, {
                    onClose: u,
                    logoSrc: f.logoSrc,
                    translations: a
                }), "Download" === h && c.default.createElement(ai, {
                    onClose: u,
                    onDownload: () => {
                        var a;
                        void 0 !== o.current && (null == b || null == (a = b.download) || a.call(b, o.current, {
                            getDownloadCode: q
                        }))
                    },
                    downloadUrl: x,
                    logoSrc: f.logoSrc,
                    translations: a
                })), [u, g, h, q, x, b, f.logoSrc, a]),
                isCompatible: e === d.o.Windows || e === d.o.macOS,
                getStudioDownloadUrlAsync: p
            }
        }, "e", 0, ao, "q", 0, function(a) {
            let {
                logoSrc: b,
                environment: c,
                target: e,
                fetchers: f,
                errorHandler: g
            } = a, h, i = e === an ? az[c] : ay[c];
            return {
                logoSrc: b,
                downloadURL: (h = (0, d.W)(), e === an ? h === d.o.macOS ? aC : aB : c === am ? "https://www.roblox.com/download/studio" : "https://www.".concat(c, ".robloxlabs.com/download/studio")),
                bedev2BasePath: c === am ? "https://apis.roblox.com" : "https://apis.".concat(c, ".robloxlabs.com"),
                clientId: i,
                async fetchUserChannel() {
                    let a = await f.userChannel();
                    return void 0 === a || "LIVE" === a.toUpperCase() ? "" : a
                },
                onError(a, b) {
                    null == g || g(a, b)
                }
            }
        }], 581577)
    }]);
})()

//# debugId=deebe4d4-9ed5-e824-a584-210db9279e88
//# sourceMappingURL=1v3-st7n1qolw.js.map