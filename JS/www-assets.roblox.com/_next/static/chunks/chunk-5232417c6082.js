;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "13681e4c-94ea-3065-920f-c0e2bfff3764")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 9413, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(809804);
    e.s(["createContext", 0, function(e, r) {
        let o = t.createContext(r),
            i = e => {
                let {
                    children: r,
                    ...i
                } = e, a = t.useMemo(() => i, Object.values(i));
                return (0, n.jsx)(o.Provider, {
                    value: a,
                    children: r
                })
            };
        return i.displayName = e + "Provider", [i, function(n) {
            let i = t.useContext(o);
            if (i) return i;
            if (void 0 !== r) return r;
            throw Error(`\`${n}\` must be used within \`${e}\``)
        }]
    }, "createContextScope", 0, function(e) {
        let r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
            o = [],
            i = () => {
                let n = o.map(e => t.createContext(e));
                return function(r) {
                    let o = r?.[e] || n;
                    return t.useMemo(() => ({
                        [`__scope${e}`]: {
                            ...r,
                            [e]: o
                        }
                    }), [r, o])
                }
            };
        return i.scopeName = e, [function(r, i) {
            let a = t.createContext(i),
                u = o.length;
            o = [...o, i];
            let c = r => {
                let {
                    scope: o,
                    children: i,
                    ...c
                } = r, s = o?.[e]?.[u] || a, l = t.useMemo(() => c, Object.values(c));
                return (0, n.jsx)(s.Provider, {
                    value: l,
                    children: i
                })
            };
            return c.displayName = r + "Provider", [c, function(n, o) {
                let c = o?.[e]?.[u] || a,
                    s = t.useContext(c);
                if (s) return s;
                if (void 0 !== i) return i;
                throw Error(`\`${n}\` must be used within \`${r}\``)
            }]
        }, function() {
            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
            let o = n[0];
            if (1 === n.length) return o;
            let i = () => {
                let e = n.map(e => ({
                    useScope: e(),
                    scopeName: e.scopeName
                }));
                return function(n) {
                    let r = e.reduce((e, t) => {
                        let {
                            useScope: r,
                            scopeName: o
                        } = t, i = r(n)[`__scope${o}`];
                        return {
                            ...e,
                            ...i
                        }
                    }, {});
                    return t.useMemo(() => ({
                        [`__scope${o.scopeName}`]: r
                    }), [r])
                }
            };
            return i.scopeName = o.scopeName, i
        }(i, ...r)]
    }])
}, 158051, 178511, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(652447),
        r = e.i(922353),
        o = e.i(809804);

    function i(e) {
        var n;
        let i, a = (n = e, (i = t.forwardRef((e, n) => {
                let {
                    children: o,
                    ...i
                } = e;
                if (t.isValidElement(o)) {
                    var a;
                    let e, u, c = (a = o, (u = (e = Object.getOwnPropertyDescriptor(a.props, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? a.ref : (u = (e = Object.getOwnPropertyDescriptor(a, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? a.props.ref : a.props.ref || a.ref),
                        s = function(e, t) {
                            let n = {
                                ...t
                            };
                            for (let r in t) {
                                let o = e[r],
                                    i = t[r];
                                /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    i(...t), o(...t)
                                } : o && (n[r] = o) : "style" === r ? n[r] = {
                                    ...o,
                                    ...i
                                } : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                            }
                            return {
                                ...e,
                                ...n
                            }
                        }(i, o.props);
                    return o.type !== t.Fragment && (s.ref = n ? (0, r.composeRefs)(n, c) : c), t.cloneElement(o, s)
                }
                return t.Children.count(o) > 1 ? t.Children.only(null) : null
            })).displayName = `${n}.SlotClone`, i),
            c = t.forwardRef((e, n) => {
                let {
                    children: r,
                    ...i
                } = e, c = t.Children.toArray(r), s = c.find(u);
                if (s) {
                    let e = s.props.children,
                        r = c.map(n => n !== s ? n : t.Children.count(e) > 1 ? t.Children.only(null) : t.isValidElement(e) ? e.props.children : null);
                    return (0, o.jsx)(a, {
                        ...i,
                        ref: n,
                        children: t.isValidElement(e) ? t.cloneElement(e, void 0, r) : null
                    })
                }
                return (0, o.jsx)(a, {
                    ...i,
                    ref: n,
                    children: r
                })
            });
        return c.displayName = `${e}.Slot`, c
    }
    var a = Symbol("radix.slottable");

    function u(e) {
        return t.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === a
    }
    e.s(["createSlot", 0, i], 178511);
    var c = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce((e, n) => {
        let r = i(`Primitive.${n}`),
            a = t.forwardRef((e, t) => {
                let {
                    asChild: i,
                    ...a
                } = e;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, o.jsx)(i ? r : n, {
                    ...a,
                    ref: t
                })
            });
        return a.displayName = `Primitive.${n}`, {
            ...e,
            [n]: a
        }
    }, {});
    e.s(["Primitive", 0, c, "dispatchDiscreteCustomEvent", 0, function(e, t) {
        e && n.flushSync(() => e.dispatchEvent(t))
    }], 158051)
}, 488248, e => {
    "use strict";
    var t = e.i(371847);
    e.s(["useCallbackRef", 0, function(e) {
        let n = t.useRef(e);
        return t.useEffect(() => {
            n.current = e
        }), t.useMemo(() => function() {
            for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
            return n.current?.(...t)
        }, [])
    }])
}, 783660, e => {
    "use strict";
    var t, n = e.i(371847),
        r = e.i(775453),
        o = e.i(158051),
        i = e.i(922353),
        a = e.i(488248),
        u = e.i(809804),
        c = "dismissableLayer.update",
        s = n.createContext({
            layers: new Set,
            layersWithOutsidePointerEventsDisabled: new Set,
            branches: new Set
        }),
        l = n.forwardRef((e, l) => {
            let {
                disableOutsidePointerEvents: m = !1,
                onEscapeKeyDown: v,
                onPointerDownOutside: p,
                onFocusOutside: h,
                onInteractOutside: g,
                onDismiss: y,
                ...E
            } = e, b = n.useContext(s), [w, C] = n.useState(null), R = w?.ownerDocument ?? globalThis?.document, [, N] = n.useState({}), S = (0, i.useComposedRefs)(l, e => C(e)), P = Array.from(b.layers), [L] = [...b.layersWithOutsidePointerEventsDisabled].slice(-1), T = P.indexOf(L), x = w ? P.indexOf(w) : -1, O = b.layersWithOutsidePointerEventsDisabled.size > 0, M = x >= T, _ = function(e) {
                let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : globalThis?.document,
                    r = (0, a.useCallbackRef)(e),
                    o = n.useRef(!1),
                    i = n.useRef(() => {});
                return n.useEffect(() => {
                    let e = e => {
                            if (e.target && !o.current) {
                                let n = function() {
                                        f("dismissableLayer.pointerDownOutside", r, o, {
                                            discrete: !0
                                        })
                                    },
                                    o = {
                                        originalEvent: e
                                    };
                                "touch" === e.pointerType ? (t.removeEventListener("click", i.current), i.current = n, t.addEventListener("click", i.current, {
                                    once: !0
                                })) : n()
                            } else t.removeEventListener("click", i.current);
                            o.current = !1
                        },
                        n = window.setTimeout(() => {
                            t.addEventListener("pointerdown", e)
                        }, 0);
                    return () => {
                        window.clearTimeout(n), t.removeEventListener("pointerdown", e), t.removeEventListener("click", i.current)
                    }
                }, [t, r]), {
                    onPointerDownCapture: () => o.current = !0
                }
            }(e => {
                let t = e.target,
                    n = [...b.branches].some(e => e.contains(t));
                M && !n && (p?.(e), g?.(e), e.defaultPrevented || y?.())
            }, R), k = function(e) {
                let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : globalThis?.document,
                    r = (0, a.useCallbackRef)(e),
                    o = n.useRef(!1);
                return n.useEffect(() => {
                    let e = e => {
                        e.target && !o.current && f("dismissableLayer.focusOutside", r, {
                            originalEvent: e
                        }, {
                            discrete: !1
                        })
                    };
                    return t.addEventListener("focusin", e), () => t.removeEventListener("focusin", e)
                }, [t, r]), {
                    onFocusCapture: () => o.current = !0,
                    onBlurCapture: () => o.current = !1
                }
            }(e => {
                let t = e.target;
                ![...b.branches].some(e => e.contains(t)) && (h?.(e), g?.(e), e.defaultPrevented || y?.())
            }, R);
            return ! function(e) {
                let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : globalThis?.document,
                    r = (0, a.useCallbackRef)(e);
                n.useEffect(() => {
                    let e = e => {
                        "Escape" === e.key && r(e)
                    };
                    return t.addEventListener("keydown", e, {
                        capture: !0
                    }), () => t.removeEventListener("keydown", e, {
                        capture: !0
                    })
                }, [r, t])
            }(e => {
                x === b.layers.size - 1 && (v?.(e), !e.defaultPrevented && y && (e.preventDefault(), y()))
            }, R), n.useEffect(() => {
                if (w) return m && (0 === b.layersWithOutsidePointerEventsDisabled.size && (t = R.body.style.pointerEvents, R.body.style.pointerEvents = "none"), b.layersWithOutsidePointerEventsDisabled.add(w)), b.layers.add(w), d(), () => {
                    m && 1 === b.layersWithOutsidePointerEventsDisabled.size && (R.body.style.pointerEvents = t)
                }
            }, [w, R, m, b]), n.useEffect(() => () => {
                w && (b.layers.delete(w), b.layersWithOutsidePointerEventsDisabled.delete(w), d())
            }, [w, b]), n.useEffect(() => {
                let e = () => N({});
                return document.addEventListener(c, e), () => document.removeEventListener(c, e)
            }, []), (0, u.jsx)(o.Primitive.div, {
                ...E,
                ref: S,
                style: {
                    pointerEvents: O ? M ? "auto" : "none" : void 0,
                    ...e.style
                },
                onFocusCapture: (0, r.composeEventHandlers)(e.onFocusCapture, k.onFocusCapture),
                onBlurCapture: (0, r.composeEventHandlers)(e.onBlurCapture, k.onBlurCapture),
                onPointerDownCapture: (0, r.composeEventHandlers)(e.onPointerDownCapture, _.onPointerDownCapture)
            })
        });

    function d() {
        let e = new CustomEvent(c);
        document.dispatchEvent(e)
    }

    function f(e, t, n, r) {
        let {
            discrete: i
        } = r, a = n.originalEvent.target, u = new CustomEvent(e, {
            bubbles: !1,
            cancelable: !0,
            detail: n
        });
        t && a.addEventListener(e, t, {
            once: !0
        }), i ? (0, o.dispatchDiscreteCustomEvent)(a, u) : a.dispatchEvent(u)
    }
    l.displayName = "DismissableLayer", n.forwardRef((e, t) => {
        let r = n.useContext(s),
            a = n.useRef(null),
            c = (0, i.useComposedRefs)(t, a);
        return n.useEffect(() => {
            let e = a.current;
            if (e) return r.branches.add(e), () => {
                r.branches.delete(e)
            }
        }, [r.branches]), (0, u.jsx)(o.Primitive.div, {
            ...e,
            ref: c
        })
    }).displayName = "DismissableLayerBranch", e.s(["DismissableLayer", 0, l], 783660)
}, 634918, e => {
    "use strict";
    var t = e.i(371847),
        n = 0;

    function r() {
        let e = document.createElement("span");
        return e.setAttribute("data-radix-focus-guard", ""), e.tabIndex = 0, e.style.outline = "none", e.style.opacity = "0", e.style.position = "fixed", e.style.pointerEvents = "none", e
    }
    e.s(["useFocusGuards", 0, function() {
        t.useEffect(() => {
            let e = document.querySelectorAll("[data-radix-focus-guard]");
            return document.body.insertAdjacentElement("afterbegin", e[0] ?? r()), document.body.insertAdjacentElement("beforeend", e[1] ?? r()), n++, () => {
                1 === n && document.querySelectorAll("[data-radix-focus-guard]").forEach(e => e.remove()), n--
            }
        }, [])
    }])
}, 721988, e => {
    "use strict";
    let t;
    var n = e.i(371847),
        r = e.i(922353),
        o = e.i(158051),
        i = e.i(488248),
        a = e.i(809804),
        u = "focusScope.autoFocusOnMount",
        c = "focusScope.autoFocusOnUnmount",
        s = {
            bubbles: !1,
            cancelable: !0
        },
        l = n.forwardRef((e, t) => {
            let {
                loop: l = !1,
                trapped: p = !1,
                onMountAutoFocus: h,
                onUnmountAutoFocus: g,
                ...y
            } = e, [E, b] = n.useState(null), w = (0, i.useCallbackRef)(h), C = (0, i.useCallbackRef)(g), R = n.useRef(null), N = (0, r.useComposedRefs)(t, e => b(e)), S = n.useRef({
                paused: !1,
                pause() {
                    this.paused = !0
                },
                resume() {
                    this.paused = !1
                }
            }).current;
            n.useEffect(() => {
                if (p) {
                    let e = function(e) {
                            if (S.paused || !E) return;
                            let t = e.target;
                            E.contains(t) ? R.current = t : m(R.current, {
                                select: !0
                            })
                        },
                        t = function(e) {
                            if (S.paused || !E) return;
                            let t = e.relatedTarget;
                            null !== t && (E.contains(t) || m(R.current, {
                                select: !0
                            }))
                        };
                    document.addEventListener("focusin", e), document.addEventListener("focusout", t);
                    let n = new MutationObserver(function(e) {
                        if (document.activeElement === document.body)
                            for (let t of e) t.removedNodes.length > 0 && m(E)
                    });
                    return E && n.observe(E, {
                        childList: !0,
                        subtree: !0
                    }), () => {
                        document.removeEventListener("focusin", e), document.removeEventListener("focusout", t), n.disconnect()
                    }
                }
            }, [p, E, S.paused]), n.useEffect(() => {
                if (E) {
                    v.add(S);
                    let e = document.activeElement;
                    if (!E.contains(e)) {
                        let t = new CustomEvent(u, s);
                        E.addEventListener(u, w), E.dispatchEvent(t), t.defaultPrevented || (function(e) {
                            let {
                                select: t = !1
                            } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, n = document.activeElement;
                            for (let r of e)
                                if (m(r, {
                                        select: t
                                    }), document.activeElement !== n) return
                        }(d(E).filter(e => "A" !== e.tagName), {
                            select: !0
                        }), document.activeElement === e && m(E))
                    }
                    return () => {
                        E.removeEventListener(u, w), setTimeout(() => {
                            let t = new CustomEvent(c, s);
                            E.addEventListener(c, C), E.dispatchEvent(t), t.defaultPrevented || m(e ?? document.body, {
                                select: !0
                            }), E.removeEventListener(c, C), v.remove(S)
                        }, 0)
                    }
                }
            }, [E, w, C, S]);
            let P = n.useCallback(e => {
                if (!l && !p || S.paused) return;
                let t = "Tab" === e.key && !e.altKey && !e.ctrlKey && !e.metaKey,
                    n = document.activeElement;
                if (t && n) {
                    var r;
                    let t, o = e.currentTarget,
                        [i, a] = [f(t = d(r = o), r), f(t.reverse(), r)];
                    i && a ? e.shiftKey || n !== a ? e.shiftKey && n === i && (e.preventDefault(), l && m(a, {
                        select: !0
                    })) : (e.preventDefault(), l && m(i, {
                        select: !0
                    })) : n === o && e.preventDefault()
                }
            }, [l, p, S.paused]);
            return (0, a.jsx)(o.Primitive.div, {
                tabIndex: -1,
                ...y,
                ref: N,
                onKeyDown: P
            })
        });

    function d(e) {
        let t = [],
            n = document.createTreeWalker(e, NodeFilter.SHOW_ELEMENT, {
                acceptNode: e => {
                    let t = "INPUT" === e.tagName && "hidden" === e.type;
                    return e.disabled || e.hidden || t ? NodeFilter.FILTER_SKIP : e.tabIndex >= 0 ? NodeFilter.FILTER_ACCEPT : NodeFilter.FILTER_SKIP
                }
            });
        for (; n.nextNode();) t.push(n.currentNode);
        return t
    }

    function f(e, t) {
        for (let n of e)
            if (! function(e, t) {
                    let {
                        upTo: n
                    } = t;
                    if ("hidden" === getComputedStyle(e).visibility) return !0;
                    for (; e && (void 0 === n || e !== n);) {
                        if ("none" === getComputedStyle(e).display) return !0;
                        e = e.parentElement
                    }
                    return !1
                }(n, {
                    upTo: t
                })) return n
    }

    function m(e) {
        let {
            select: t = !1
        } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
        if (e && e.focus) {
            var n;
            let r = document.activeElement;
            e.focus({
                preventScroll: !0
            }), e !== r && (n = e) instanceof HTMLInputElement && "select" in n && t && e.select()
        }
    }
    l.displayName = "FocusScope";
    var v = (t = [], {
        add(e) {
            let n = t[0];
            e !== n && n?.pause(), (t = p(t, e)).unshift(e)
        },
        remove(e) {
            t = p(t, e), t[0]?.resume()
        }
    });

    function p(e, t) {
        let n = [...e],
            r = n.indexOf(t);
        return -1 !== r && n.splice(r, 1), n
    }
    e.s(["FocusScope", 0, l])
}, 411207, 18731, e => {
    "use strict";
    var t = e.i(371847),
        n = globalThis?.document ? t.useLayoutEffect : () => {};
    e.s(["useLayoutEffect", 0, n], 18731);
    var r = t[" useId ".trim().toString()] || (() => void 0),
        o = 0;
    e.s(["useId", 0, function(e) {
        let [i, a] = t.useState(r());
        return n(() => {
            e || a(e => e ?? String(o++))
        }, [e]), e || (i ? `radix-${i}` : "")
    }], 411207)
}, 199794, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(652447),
        r = e.i(158051),
        o = e.i(18731),
        i = e.i(809804),
        a = t.forwardRef((e, a) => {
            let {
                container: u,
                ...c
            } = e, [s, l] = t.useState(!1);
            (0, o.useLayoutEffect)(() => l(!0), []);
            let d = u || s && globalThis?.document?.body;
            return d ? n.default.createPortal((0, i.jsx)(r.Primitive.div, {
                ...c,
                ref: a
            }), d) : null
        });
    a.displayName = "Portal", e.s(["Portal", 0, a])
}, 389784, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(922353),
        r = e.i(18731),
        o = e => {
            var o;
            let a, u, {
                    present: c,
                    children: s
                } = e,
                l = function(e) {
                    var n, o;
                    let [a, u] = t.useState(), c = t.useRef({}), s = t.useRef(e), l = t.useRef("none"), [d, f] = (n = e ? "mounted" : "unmounted", o = {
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
                    }, t.useReducer((e, t) => o[e][t] ?? e, n));
                    return t.useEffect(() => {
                        let e = i(c.current);
                        l.current = "mounted" === d ? e : "none"
                    }, [d]), (0, r.useLayoutEffect)(() => {
                        let t = c.current,
                            n = s.current;
                        if (n !== e) {
                            let r = l.current,
                                o = i(t);
                            e ? f("MOUNT") : "none" === o || t?.display === "none" ? f("UNMOUNT") : n && r !== o ? f("ANIMATION_OUT") : f("UNMOUNT"), s.current = e
                        }
                    }, [e, f]), (0, r.useLayoutEffect)(() => {
                        if (a) {
                            let e, t = a.ownerDocument.defaultView ?? window,
                                n = n => {
                                    let r = i(c.current).includes(n.animationName);
                                    if (n.target === a && r && (f("ANIMATION_END"), !s.current)) {
                                        let n = a.style.animationFillMode;
                                        a.style.animationFillMode = "forwards", e = t.setTimeout(() => {
                                            "forwards" === a.style.animationFillMode && (a.style.animationFillMode = n)
                                        })
                                    }
                                },
                                r = e => {
                                    e.target === a && (l.current = i(c.current))
                                };
                            return a.addEventListener("animationstart", r), a.addEventListener("animationcancel", n), a.addEventListener("animationend", n), () => {
                                t.clearTimeout(e), a.removeEventListener("animationstart", r), a.removeEventListener("animationcancel", n), a.removeEventListener("animationend", n)
                            }
                        }
                        f("ANIMATION_END")
                    }, [a, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: t.useCallback(e => {
                            e && (c.current = getComputedStyle(e)), u(e)
                        }, [])
                    }
                }(c),
                d = "function" == typeof s ? s({
                    present: l.isPresent
                }) : t.Children.only(s),
                f = (0, n.useComposedRefs)(l.ref, (o = d, (u = (a = Object.getOwnPropertyDescriptor(o.props, "ref")?.get) && "isReactWarning" in a && a.isReactWarning) ? o.ref : (u = (a = Object.getOwnPropertyDescriptor(o, "ref")?.get) && "isReactWarning" in a && a.isReactWarning) ? o.props.ref : o.props.ref || o.ref));
            return "function" == typeof s || l.isPresent ? t.cloneElement(d, {
                ref: f
            }) : null
        };

    function i(e) {
        return e?.animationName || "none"
    }
    o.displayName = "Presence", e.s(["Presence", 0, o])
}, 584537, e => {
    "use strict";
    var t = e.i(371847),
        n = e.i(488248);
    e.s(["useControllableState", 0, function(e) {
        let {
            prop: r,
            defaultProp: o,
            onChange: i = () => {}
        } = e, [a, u] = function(e) {
            let {
                defaultProp: r,
                onChange: o
            } = e, i = t.useState(r), [a] = i, u = t.useRef(a), c = (0, n.useCallbackRef)(o);
            return t.useEffect(() => {
                u.current !== a && (c(a), u.current = a)
            }, [a, u, c]), i
        }({
            defaultProp: o,
            onChange: i
        }), c = void 0 !== r, s = c ? r : a, l = (0, n.useCallbackRef)(i);
        return [s, t.useCallback(e => {
            if (c) {
                let t = "function" == typeof e ? e(r) : e;
                t !== r && l(t)
            } else u(e)
        }, [c, r, u, l])]
    }])
}, 700312, e => {
    "use strict";
    var t, n, r, o, i, a, u = e.i(824627),
        c = e.i(371847),
        s = "right-scroll-bar-position",
        l = "width-before-scroll-bar";

    function d(e, t) {
        return "function" == typeof e ? e(t) : e && (e.current = t), e
    }
    var f = "u" > typeof window ? c.useLayoutEffect : c.useEffect,
        m = new WeakMap,
        v = (void 0 === t && (t = {}), (void 0 === n && (n = function(e) {
            return e
        }), r = [], o = !1, i = {
            read: function() {
                if (o) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                return r.length ? r[r.length - 1] : null
            },
            useMedium: function(e) {
                var t = n(e, o);
                return r.push(t),
                    function() {
                        r = r.filter(function(e) {
                            return e !== t
                        })
                    }
            },
            assignSyncMedium: function(e) {
                for (o = !0; r.length;) {
                    var t = r;
                    r = [], t.forEach(e)
                }
                r = {
                    push: function(t) {
                        return e(t)
                    },
                    filter: function() {
                        return r
                    }
                }
            },
            assignMedium: function(e) {
                o = !0;
                var t = [];
                if (r.length) {
                    var n = r;
                    r = [], n.forEach(e), t = r
                }
                var i = function() {
                        var n = t;
                        t = [], n.forEach(e)
                    },
                    a = function() {
                        return Promise.resolve().then(i)
                    };
                a(), r = {
                    push: function(e) {
                        t.push(e), a()
                    },
                    filter: function(e) {
                        return t = t.filter(e), r
                    }
                }
            }
        }).options = (0, u.__assign)({
            async: !0,
            ssr: !1
        }, t), i),
        p = function() {},
        h = c.forwardRef(function(e, t) {
            var n, r, o, i, a = c.useRef(null),
                s = c.useState({
                    onScrollCapture: p,
                    onWheelCapture: p,
                    onTouchMoveCapture: p
                }),
                l = s[0],
                h = s[1],
                g = e.forwardProps,
                y = e.children,
                E = e.className,
                b = e.removeScrollBar,
                w = e.enabled,
                C = e.shards,
                R = e.sideCar,
                N = e.noRelative,
                S = e.noIsolation,
                P = e.inert,
                L = e.allowPinchZoom,
                T = e.as,
                x = e.gapMode,
                O = (0, u.__rest)(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                M = (n = [a, t], r = function(e) {
                    return n.forEach(function(t) {
                        return d(t, e)
                    })
                }, (o = (0, c.useState)(function() {
                    return {
                        value: null,
                        callback: r,
                        facade: {
                            get current() {
                                return o.value
                            },
                            set current(value) {
                                var e = o.value;
                                e !== value && (o.value = value, o.callback(value, e))
                            }
                        }
                    }
                })[0]).callback = r, i = o.facade, f(function() {
                    var e = m.get(i);
                    if (e) {
                        var t = new Set(e),
                            r = new Set(n),
                            o = i.current;
                        t.forEach(function(e) {
                            r.has(e) || d(e, null)
                        }), r.forEach(function(e) {
                            t.has(e) || d(e, o)
                        })
                    }
                    m.set(i, n)
                }, [n]), i),
                _ = (0, u.__assign)((0, u.__assign)({}, O), l);
            return c.createElement(c.Fragment, null, w && c.createElement(R, {
                sideCar: v,
                removeScrollBar: b,
                shards: C,
                noRelative: N,
                noIsolation: S,
                inert: P,
                setCallbacks: h,
                allowPinchZoom: !!L,
                lockRef: a,
                gapMode: x
            }), g ? c.cloneElement(c.Children.only(y), (0, u.__assign)((0, u.__assign)({}, _), {
                ref: M
            })) : c.createElement(void 0 === T ? "div" : T, (0, u.__assign)({}, _, {
                className: E,
                ref: M
            }), y))
        });
    h.defaultProps = {
        enabled: !0,
        removeScrollBar: !0,
        inert: !1
    }, h.classNames = {
        fullWidth: l,
        zeroRight: s
    };
    var g = function(e) {
        var t = e.sideCar,
            n = (0, u.__rest)(e, ["sideCar"]);
        if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
        var r = t.read();
        if (!r) throw Error("Sidecar medium not found");
        return c.createElement(r, (0, u.__assign)({}, n))
    };
    g.isSideCarExport = !0;
    var y = e.i(422197),
        E = function() {
            var e = 0,
                t = null;
            return {
                add: function(n) {
                    if (0 == e && (t = function() {
                            if (!document) return null;
                            var e = document.createElement("style");
                            e.type = "text/css";
                            var t = (0, y.getNonce)();
                            return t && e.setAttribute("nonce", t), e
                        }())) {
                        var r, o;
                        (r = t).styleSheet ? r.styleSheet.cssText = n : r.appendChild(document.createTextNode(n)), o = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(o)
                    }
                    e++
                },
                remove: function() {
                    --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                }
            }
        },
        b = function() {
            var e = E();
            return function(t, n) {
                c.useEffect(function() {
                    return e.add(t),
                        function() {
                            e.remove()
                        }
                }, [t && n])
            }
        },
        w = function() {
            var e = b();
            return function(t) {
                return e(t.styles, t.dynamic), null
            }
        },
        C = {
            left: 0,
            top: 0,
            right: 0,
            gap: 0
        },
        R = function(e) {
            return parseInt(e || "", 10) || 0
        },
        N = function(e) {
            var t = window.getComputedStyle(document.body),
                n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                r = t["padding" === e ? "paddingTop" : "marginTop"],
                o = t["padding" === e ? "paddingRight" : "marginRight"];
            return [R(n), R(r), R(o)]
        },
        S = function(e) {
            if (void 0 === e && (e = "margin"), "u" < typeof window) return C;
            var t = N(e),
                n = document.documentElement.clientWidth,
                r = window.innerWidth;
            return {
                left: t[0],
                top: t[1],
                right: t[2],
                gap: Math.max(0, r - n + t[2] - t[0])
            }
        },
        P = w(),
        L = "data-scroll-locked",
        T = function(e, t, n, r) {
            var o = e.left,
                i = e.top,
                a = e.right,
                u = e.gap;
            return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(u, "px ").concat(r, ";\n  }\n  body[").concat(L, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(o, "px;\n    padding-top: ").concat(i, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(u, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(u, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(s, " {\n    right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(l, " {\n    margin-right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(s, " .").concat(s, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(l, " .").concat(l, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(L, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(u, "px;\n  }\n")
        },
        x = function() {
            var e = parseInt(document.body.getAttribute(L) || "0", 10);
            return isFinite(e) ? e : 0
        },
        O = function() {
            c.useEffect(function() {
                return document.body.setAttribute(L, (x() + 1).toString()),
                    function() {
                        var e = x() - 1;
                        e <= 0 ? document.body.removeAttribute(L) : document.body.setAttribute(L, e.toString())
                    }
            }, [])
        },
        M = function(e) {
            var t = e.noRelative,
                n = e.noImportant,
                r = e.gapMode,
                o = void 0 === r ? "margin" : r;
            O();
            var i = c.useMemo(function() {
                return S(o)
            }, [o]);
            return c.createElement(P, {
                styles: T(i, !t, o, n ? "" : "!important")
            })
        },
        _ = !1;
    if ("u" > typeof window) try {
        var k = Object.defineProperty({}, "passive", {
            get: function() {
                return _ = !0, !0
            }
        });
        window.addEventListener("test", k, k), window.removeEventListener("test", k, k)
    } catch (e) {
        _ = !1
    }
    var A = !!_ && {
            passive: !1
        },
        D = function(e, t) {
            if (!(e instanceof Element)) return !1;
            var n = window.getComputedStyle(e);
            return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
        },
        I = function(e, t) {
            var n = t.ownerDocument,
                r = t;
            do {
                if ("u" > typeof ShadowRoot && r instanceof ShadowRoot && (r = r.host), W(e, r)) {
                    var o = F(e, r);
                    if (o[1] > o[2]) return !0
                }
                r = r.parentNode
            } while (r && r !== n.body) return !1
        },
        W = function(e, t) {
            return "v" === e ? D(t, "overflowY") : D(t, "overflowX")
        },
        F = function(e, t) {
            return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
        },
        j = function(e, t, n, r, o) {
            var i, a = (i = window.getComputedStyle(t).direction, "h" === e && "rtl" === i ? -1 : 1),
                u = a * r,
                c = n.target,
                s = t.contains(c),
                l = !1,
                d = u > 0,
                f = 0,
                m = 0;
            do {
                if (!c) break;
                var v = F(e, c),
                    p = v[0],
                    h = v[1] - v[2] - a * p;
                (p || h) && W(e, c) && (f += h, m += p);
                var g = c.parentNode;
                c = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
            } while (!s && c !== document.body || s && (t.contains(c) || t === c)) return d && (o && 1 > Math.abs(f) || !o && u > f) ? l = !0 : !d && (o && 1 > Math.abs(m) || !o && -u > m) && (l = !0), l
        },
        B = function(e) {
            return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
        },
        U = function(e) {
            return [e.deltaX, e.deltaY]
        },
        $ = function(e) {
            return e && "current" in e ? e.current : e
        },
        K = 0,
        V = [];
    let H = (a = function(e) {
        var t = c.useRef([]),
            n = c.useRef([0, 0]),
            r = c.useRef(),
            o = c.useState(K++)[0],
            i = c.useState(w)[0],
            a = c.useRef(e);
        c.useEffect(function() {
            a.current = e
        }, [e]), c.useEffect(function() {
            if (e.inert) {
                document.body.classList.add("block-interactivity-".concat(o));
                var t = (0, u.__spreadArray)([e.lockRef.current], (e.shards || []).map($), !0).filter(Boolean);
                return t.forEach(function(e) {
                        return e.classList.add("allow-interactivity-".concat(o))
                    }),
                    function() {
                        document.body.classList.remove("block-interactivity-".concat(o)), t.forEach(function(e) {
                            return e.classList.remove("allow-interactivity-".concat(o))
                        })
                    }
            }
        }, [e.inert, e.lockRef.current, e.shards]);
        var s = c.useCallback(function(e, t) {
                if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                var o, i = B(e),
                    u = n.current,
                    c = "deltaX" in e ? e.deltaX : u[0] - i[0],
                    s = "deltaY" in e ? e.deltaY : u[1] - i[1],
                    l = e.target,
                    d = Math.abs(c) > Math.abs(s) ? "h" : "v";
                if ("touches" in e && "h" === d && "range" === l.type) return !1;
                var f = I(d, l);
                if (!f) return !0;
                if (f ? o = d : (o = "v" === d ? "h" : "v", f = I(d, l)), !f) return !1;
                if (!r.current && "changedTouches" in e && (c || s) && (r.current = o), !o) return !0;
                var m = r.current || o;
                return j(m, t, e, "h" === m ? c : s, !0)
            }, []),
            l = c.useCallback(function(e) {
                if (V.length && V[V.length - 1] === i) {
                    var n = "deltaY" in e ? U(e) : B(e),
                        r = t.current.filter(function(t) {
                            var r;
                            return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                        })[0];
                    if (r && r.should) {
                        e.cancelable && e.preventDefault();
                        return
                    }
                    if (!r) {
                        var o = (a.current.shards || []).map($).filter(Boolean).filter(function(t) {
                            return t.contains(e.target)
                        });
                        (o.length > 0 ? s(e, o[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                    }
                }
            }, []),
            d = c.useCallback(function(e, n, r, o) {
                var i = {
                    name: e,
                    delta: n,
                    target: r,
                    should: o,
                    shadowParent: function(e) {
                        for (var t = null; null !== e;) e instanceof ShadowRoot && (t = e.host, e = e.host), e = e.parentNode;
                        return t
                    }(r)
                };
                t.current.push(i), setTimeout(function() {
                    t.current = t.current.filter(function(e) {
                        return e !== i
                    })
                }, 1)
            }, []),
            f = c.useCallback(function(e) {
                n.current = B(e), r.current = void 0
            }, []),
            m = c.useCallback(function(t) {
                d(t.type, U(t), t.target, s(t, e.lockRef.current))
            }, []),
            v = c.useCallback(function(t) {
                d(t.type, B(t), t.target, s(t, e.lockRef.current))
            }, []);
        c.useEffect(function() {
            return V.push(i), e.setCallbacks({
                    onScrollCapture: m,
                    onWheelCapture: m,
                    onTouchMoveCapture: v
                }), document.addEventListener("wheel", l, A), document.addEventListener("touchmove", l, A), document.addEventListener("touchstart", f, A),
                function() {
                    V = V.filter(function(e) {
                        return e !== i
                    }), document.removeEventListener("wheel", l, A), document.removeEventListener("touchmove", l, A), document.removeEventListener("touchstart", f, A)
                }
        }, []);
        var p = e.removeScrollBar,
            h = e.inert;
        return c.createElement(c.Fragment, null, h ? c.createElement(i, {
            styles: "\n  .block-interactivity-".concat(o, " {pointer-events: none;}\n  .allow-interactivity-").concat(o, " {pointer-events: all;}\n")
        }) : null, p ? c.createElement(M, {
            noRelative: e.noRelative,
            gapMode: e.gapMode
        }) : null)
    }, v.useMedium(a), g);
    var X = c.forwardRef(function(e, t) {
        return c.createElement(h, (0, u.__assign)({}, e, {
            ref: t,
            sideCar: H
        }))
    });
    X.classNames = h.classNames, e.s(["RemoveScroll", 0, X], 700312)
}, 285565, 160310, e => {
    "use strict";
    var t = e.i(371847);
    e.i(652447);
    var n = e.i(922353),
        r = e.i(809804);

    function o(e) {
        var o;
        let i, u = (o = e, (i = t.forwardRef((e, r) => {
                let {
                    children: o,
                    ...i
                } = e;
                if (t.isValidElement(o)) {
                    var a;
                    let e, u, c = (a = o, (u = (e = Object.getOwnPropertyDescriptor(a.props, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? a.ref : (u = (e = Object.getOwnPropertyDescriptor(a, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? a.props.ref : a.props.ref || a.ref),
                        s = function(e, t) {
                            let n = {
                                ...t
                            };
                            for (let r in t) {
                                let o = e[r],
                                    i = t[r];
                                /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    let r = i(...t);
                                    return o(...t), r
                                } : o && (n[r] = o) : "style" === r ? n[r] = {
                                    ...o,
                                    ...i
                                } : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                            }
                            return {
                                ...e,
                                ...n
                            }
                        }(i, o.props);
                    return o.type !== t.Fragment && (s.ref = r ? (0, n.composeRefs)(r, c) : c), t.cloneElement(o, s)
                }
                return t.Children.count(o) > 1 ? t.Children.only(null) : null
            })).displayName = `${o}.SlotClone`, i),
            c = t.forwardRef((e, n) => {
                let {
                    children: o,
                    ...i
                } = e, c = t.Children.toArray(o), s = c.find(a);
                if (s) {
                    let e = s.props.children,
                        o = c.map(n => n !== s ? n : t.Children.count(e) > 1 ? t.Children.only(null) : t.isValidElement(e) ? e.props.children : null);
                    return (0, r.jsx)(u, {
                        ...i,
                        ref: n,
                        children: t.isValidElement(e) ? t.cloneElement(e, void 0, o) : null
                    })
                }
                return (0, r.jsx)(u, {
                    ...i,
                    ref: n,
                    children: o
                })
            });
        return c.displayName = `${e}.Slot`, c
    }
    var i = Symbol("radix.slottable");

    function a(e) {
        return t.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === i
    }
    e.s(["createSlot", 0, o], 160310);
    var u = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce((e, n) => {
        let i = o(`Primitive.${n}`),
            a = t.forwardRef((e, t) => {
                let {
                    asChild: o,
                    ...a
                } = e;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, r.jsx)(o ? i : n, {
                    ...a,
                    ref: t
                })
            });
        return a.displayName = `Primitive.${n}`, {
            ...e,
            [n]: a
        }
    }, {});
    e.s(["Primitive", 0, u], 285565)
}]);

//# debugId=13681e4c-94ea-3065-920f-c0e2bfff3764
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/080pu6q4_o-3u.js.map