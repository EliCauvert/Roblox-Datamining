;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "c8286536-23e8-1874-6e07-0e1fe0665822")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 407175, e => {
    e.q("https://www-assets.roblox.com/_next/static/media/privacyChoices.107knwhsvo2xp.webp")
}, 559659, e => {
    "use strict";
    var t = e.i(160963),
        r = e.i(214147);
    let n = [],
        a = !1,
        i = !1;

    function o() {
        let e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
        for (let t of n) t(e)
    }
    e.s(["createFireTelemetryHistogram", 0, function(e, l) {
        let s, u = l.flushIntervalMs ?? 5e3;

        function d(e, t) {
            l.onError ? l.onError(e, t) : console.error(e, t)
        }
        if (!(0, r.isValidIdentifier)(e)) return d(`@rbx/web-telemetry: invalid featureName "${e}"`, {
            name: e
        }), () => {};
        let c = new Map;

        function f() {
            let e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
            if (0 === c.size) return;
            let r = c;
            c = new Map;
            let n = BigInt(Date.now()),
                a = Array.from(r.values(), e => {
                    let {
                        bucketIndices: t,
                        countsInBuckets: r
                    } = function(e) {
                        let t = [],
                            r = [];
                        for (let [n, a] of e) a > 0 && (t.push(n), r.push(BigInt(a)));
                        return {
                            bucketIndices: t,
                            countsInBuckets: r
                        }
                    }(e.bucketCounts);
                    return {
                        name: e.name,
                        sum: e.sum,
                        count: BigInt(e.count),
                        bucketIndices: t,
                        countsInBuckets: r,
                        timestampMs: n,
                        attributes: e.attributes
                    }
                }),
                o = BigInt(1),
                l = "u" > typeof crypto && "function" == typeof crypto.randomUUID ? crypto.randomUUID() : `web-telemetry-${Date.now()}-${Math.random().toString(16).slice(2)}`;
            e || i || "u" > typeof document && "hidden" === document.visibilityState ? (0, t.sendHistogramBatchSync)(a, n, o, l) : (0, t.sendHistogramBatch)(a, n, o, l)
        }
        return n.push(f), a || ("u" > typeof document && document.addEventListener("visibilitychange", () => {
                "hidden" === document.visibilityState && o()
            }), window.addEventListener("beforeunload", () => {
                i = !0, o()
            }), a = !0),
            function(t, n, a) {
                let i = `${e}_${t}`;
                if (! function(e, t) {
                        if (!(0, r.isValidIdentifier)(e)) return !1;
                        if (t) {
                            for (let e of Object.keys(t))
                                if (!(0, r.isValidIdentifier)(e)) return !1
                        }
                        return !0
                    }(i, n)) return void d("@rbx/web-telemetry: invalid event name or attribute key", {
                    name: t
                });
                let o = a ?? 0;
                if (!Number.isFinite(o)) return void d("@rbx/web-telemetry: value must be a finite number", {
                    name: t
                });
                let l = n && Object.keys(n).length > 0 ? n : void 0,
                    m = function(e, t) {
                        if (!t || 0 === Object.keys(t).length) return e;
                        let r = Object.keys(t).sort().map(e => `${e}=${t[e]}`).join("&");
                        return `${e}|${r}`
                    }(i, l),
                    p = c.get(m);
                p || (p = {
                    name: i,
                    attributes: l,
                    sum: 0,
                    count: 0,
                    bucketCounts: new Map
                }, c.set(m, p)), p.sum += o, p.count += 1;
                let g = function(e) {
                    if (e <= 0) return -1;
                    if (e < 1e-4) return 1;
                    if (e > 1e11) return 272;
                    let t = Math.log10(e),
                        r = Math.floor((t - -4) * 18);
                    return 1e-9 > Math.abs((t - -4) * 18 - r) && r > 0 && (r -= 1), r + 2
                }(o);
                p.bucketCounts.set(g, (p.bucketCounts.get(g) ?? 0) + 1),
                    function e() {
                        void 0 === s && (s = setTimeout(() => {
                            s = void 0, f(), c.size > 0 && e()
                        }, u))
                    }()
            }
    }, "flushTelemetryHistograms", 0, function() {
        o(!0)
    }])
}, 887524, e => {
    "use strict";
    var t = e.i(491965),
        r = e.i(982249),
        n = e.i(964433),
        a = e.i(7284),
        i = e.i(371847);
    let o = (0, i.forwardRef)((e, o) => {
        let {
            title: l,
            icon: s,
            actionLabel: u,
            onAction: d,
            actions: c,
            onClose: f,
            closeIconAriaLabel: m = "Dismiss snackbar",
            shouldAutoDismiss: p,
            autoDismissDurationMs: g,
            className: h,
            ...v
        } = e, [b, y] = (0, i.useState)("enter"), w = (0, i.useRef)(void 0), x = (0, i.useRef)(void 0), E = (0, i.useRef)(void 0), S = (0, i.useRef)(null), P = c ?? (u && d && i.default.createElement(r.Button, {
            size: "Small",
            variant: "Utility",
            className: "content-inverse-emphasis",
            onClick: d,
            ref: S
        }, u)), C = !!P, O = l.length > 80, R = p ?? !0, j = 4e3;
        C && (j = O ? 1e4 : 7e3);
        let M = g ?? j,
            _ = (0, i.useCallback)(() => {
                "exit" !== b && (y("exit"), void 0 !== x.current && (window.clearTimeout(x.current), x.current = void 0), E.current = window.setTimeout(() => {
                    f?.()
                }, 150))
            }, [f, b]);
        (0, i.useEffect)(() => (w.current = window.requestAnimationFrame(() => {
            y("idle")
        }), () => {
            void 0 !== w.current && window.cancelAnimationFrame(w.current)
        }), []), (0, i.useEffect)(() => {
            void 0 !== x.current && (window.clearTimeout(x.current), x.current = void 0), R && "exit" !== b && (x.current = window.setTimeout(() => {
                _()
            }, M))
        }, [M, R, b, _]), (0, i.useEffect)(() => {
            C && S.current?.focus()
        }, [C]), (0, i.useEffect)(() => () => {
            void 0 !== x.current && window.clearTimeout(x.current), void 0 !== E.current && window.clearTimeout(E.current), void 0 !== w.current && window.cancelAnimationFrame(w.current)
        }, []);
        let N = {
                position: "fixed",
                left: "50%",
                bottom: "max(var(--padding-xxlarge, 32px), env(safe-area-inset-bottom))",
                transform: `translate(-50%, ${"idle"===b?"0":"120%"})`,
                zIndex: "var(--foundation-portal-zindex, 9999)"
            },
            D = v.style ? {
                ...N,
                ...v.style
            } : N;
        return i.default.createElement("div", {
            ref: o,
            role: "status",
            "aria-live": "polite",
            className: (0, a.default)("flex items-center gap-xxlarge radius-medium shadow-transient-low bg-inverse-surface-0 padding-x-medium padding-y-medium stroke-standard shrink-0", "max-width-[480px] min-height-[48px]", "min-width-[min(100%-max(2_*_var(--margin-small),env(safe-area-inset-left)+env(safe-area-inset-right)),393px)]", "foundation-web-portal-zindex pointer-events-auto", "exit" === b ? "ease-standard-in" : "ease-standard-out", h),
            style: {
                ...D,
                transitionDuration: `${"exit"===b?150:200}ms`,
                transitionProperty: "transform"
            },
            ...v
        }, i.default.createElement("div", {
            className: "flex items-center gap-medium grow-1 basis-0 min-h-[40px]"
        }, s && i.default.createElement(t.Icon, {
            name: s,
            size: "Small",
            className: "shrink-0 content-inverse-emphasis"
        }), i.default.createElement("div", {
            className: "grow-1 basis-0 text-caption-large content-inverse-emphasis text-truncate-end"
        }, l)), i.default.createElement("div", {
            className: "flex items-center justify-end gap-small shrink-0"
        }, P, f && i.default.createElement(n.CloseAffordance, {
            variant: "Utility",
            size: "Small",
            isCircular: !0,
            className: "content-inverse-emphasis",
            "aria-label": m,
            onClick: _
        })))
    });
    e.s(["Snackbar", 0, o])
}, 713639, e => {
    "use strict";
    var t = e.i(745911);

    function r(e, t) {
        return function() {
            for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
            try {
                return t(...r)
            } catch {
                throw Error(void 0)
            }
        }
    }
    let n = r(0, t.useTranslations),
        a = r(0, t.useFormatter);
    e.s(["useFormatter", 0, a, "useTranslations", 0, n])
}, 801827, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(713639),
        n = e.i(682877),
        a = e.i(61907);
    e.s(["useTranslations", 0, e => {
        let i = (0, r.useTranslations)((0, a.fromPeriodToColonDelimited)(e));
        return (0, t.useMemo)(() => (0, n.adaptTranslator)(i, e), [i, e])
    }, "useTranslationsInternal", 0, () => (0, r.useTranslations)()])
}, 959491, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    let n = {
            XSmall: "size-[var(--icon-size-xsmall)]",
            Small: "size-[var(--icon-size-small)]",
            Medium: "size-[var(--icon-size-medium)]",
            Large: "size-[var(--icon-size-large)]",
            XLarge: "size-[var(--icon-size-xlarge)]",
            XXLarge: "size-[var(--icon-size-xxlarge)]"
        },
        a = r.default.forwardRef((e, a) => {
            let {
                name: i,
                size: o = "Medium",
                className: l,
                children: s,
                ...u
            } = e;
            return r.default.createElement("span", {
                ref: a,
                "aria-hidden": !0,
                "data-testid": "foundation-web-icon",
                className: (0, t.default)("grow-0 shrink-0 basis-auto icon", i, n[o], l),
                ...u
            })
        });
    a.displayName = "Icon", e.s(["Icon", 0, a])
}, 808558, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    e.s(["StateLayer", 0, e => {
        let {
            className: n
        } = e;
        return r.default.createElement("div", {
            "aria-hidden": !0,
            "data-testid": "foundation-web-state-layer",
            className: (0, t.default)("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", n)
        })
    }, "interactable", 0, "relative clip group/interactable focus-visible:outline-focus disabled:outline-none"])
}, 493739, 922353, e => {
    "use strict";
    let t, r, n;
    var a = e.i(371847);

    function i(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function o() {
        for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
        return e => {
            let r = !1,
                n = t.map(t => {
                    let n = i(t, e);
                    return r || "function" != typeof n || (r = !0), n
                });
            if (r) return () => {
                for (let e = 0; e < n.length; e++) {
                    let r = n[e];
                    "function" == typeof r ? r() : i(t[e], null)
                }
            }
        }
    }
    e.s(["composeRefs", 0, o, "useComposedRefs", 0, function() {
        for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
        return a.useCallback(o(...t), t)
    }], 922353);
    var l = e.i(809804),
        s = Symbol.for("react.lazy"),
        u = a[" use ".trim().toString()];

    function d(e) {
        var t;
        return null != e && "object" == typeof e && "$$typeof" in e && e.$$typeof === s && "_payload" in e && "object" == typeof(t = e._payload) && null !== t && "then" in t
    }
    var c = ((n = a.forwardRef((e, t) => {
            let {
                children: r,
                ...n
            } = e;
            if (d(r) && "function" == typeof u && (r = u(r._payload)), a.isValidElement(r)) {
                var i;
                let e, l, s = (i = r, (l = (e = Object.getOwnPropertyDescriptor(i.props, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? i.ref : (l = (e = Object.getOwnPropertyDescriptor(i, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? i.props.ref : i.props.ref || i.ref),
                    u = function(e, t) {
                        let r = {
                            ...t
                        };
                        for (let n in t) {
                            let a = e[n],
                                i = t[n];
                            /^on[A-Z]/.test(n) ? a && i ? r[n] = function() {
                                for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                                let n = i(...t);
                                return a(...t), n
                            } : a && (r[n] = a) : "style" === n ? r[n] = {
                                ...a,
                                ...i
                            } : "className" === n && (r[n] = [a, i].filter(Boolean).join(" "))
                        }
                        return {
                            ...e,
                            ...r
                        }
                    }(n, r.props);
                return r.type !== a.Fragment && (u.ref = t ? o(t, s) : s), a.cloneElement(r, u)
            }
            return a.Children.count(r) > 1 ? a.Children.only(null) : null
        })).displayName = "Slot.SlotClone", t = n, (r = a.forwardRef((e, r) => {
            let {
                children: n,
                ...i
            } = e;
            d(n) && "function" == typeof u && (n = u(n._payload));
            let o = a.Children.toArray(n),
                s = o.find(m);
            if (s) {
                let e = s.props.children,
                    n = o.map(t => t !== s ? t : a.Children.count(e) > 1 ? a.Children.only(null) : a.isValidElement(e) ? e.props.children : null);
                return (0, l.jsx)(t, {
                    ...i,
                    ref: r,
                    children: a.isValidElement(e) ? a.cloneElement(e, void 0, n) : null
                })
            }
            return (0, l.jsx)(t, {
                ...i,
                ref: r,
                children: n
            })
        })).displayName = "Slot.Slot", r),
        f = Symbol("radix.slottable");

    function m(e) {
        return a.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === f
    }
    e.s(["Slot", 0, c], 493739)
}, 7312, e => {
    "use strict";
    e.s(["disabledOpacity", 0, "opacity-[0.5]"])
}, 69134, e => {
    "use strict";
    var t = e.i(808558),
        r = e.i(7312),
        n = e.i(371847);
    let a = e => {
        let {
            width: t,
            height: r
        } = e;
        return n.default.createElement("svg", {
            className: "foundation-web-loading-spinner",
            width: t,
            height: r,
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, n.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            fill: "currentColor",
            d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
        }))
    };
    var i = e.i(959491),
        o = e.i(7284),
        l = e.i(493739);
    let s = {
            Large: 24,
            Medium: 20,
            Small: 16,
            XSmall: 12
        },
        u = {
            Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
            Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
            Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
            XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
        },
        d = {
            Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-alert", "content-action-alert"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        c = {
            Emphasis: ["bg-action-standard", "content-action-standard"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-standard", "content-action-standard"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-standard", "content-action-standard"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        f = (0, n.forwardRef)((e, f) => {
            let {
                children: m,
                className: p,
                style: g,
                isDisabled: h = !1,
                isLoading: v = !1,
                icon: b,
                size: y = "Large",
                variant: w = "Emphasis",
                asChild: x,
                ...E
            } = e, S = (0, o.default)("foundation-web-button", h ? r.disabledOpacity : [t.interactable, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", u[y], h ? c[w] : d[w], p), P = {
                textDecoration: "none",
                ...g
            }, C = e => n.default.createElement(n.default.Fragment, null, n.default.createElement(t.StateLayer, null), v && n.default.createElement("div", {
                "aria-hidden": "true",
                className: "absolute flex"
            }, n.default.createElement(a, {
                width: s[y],
                height: s[y]
            })), n.default.createElement("span", {
                className: (0, o.default)("flex items-center min-width-0", "Large" === y || "Medium" === y ? "gap-small" : "gap-xsmall", v && "invisible")
            }, b && n.default.createElement(i.Icon, {
                name: b,
                size: y
            }), n.default.createElement("span", {
                className: "padding-y-xsmall text-truncate-end text-no-wrap"
            }, e)));
            if (x) {
                let {
                    as: e,
                    ...t
                } = E, r = n.default.Children.only(m);
                return n.default.createElement(l.Slot, {
                    ref: f,
                    ...t,
                    className: S,
                    style: P,
                    "aria-disabled": h || void 0
                }, n.default.cloneElement(r, {}, C(r.props.children)))
            }
            if ("a" === E.as) {
                let {
                    as: e,
                    href: t,
                    ...r
                } = E;
                return n.default.createElement("a", {
                    ref: f,
                    ...r,
                    "aria-disabled": h,
                    href: h ? void 0 : t,
                    className: S,
                    style: P
                }, C(m))
            }
            let {
                as: O,
                ...R
            } = E;
            return n.default.createElement("button", {
                ref: f,
                type: "button",
                ...R,
                disabled: h,
                className: S,
                style: P
            }, C(m))
        });
    e.s(["Button", 0, f], 69134)
}, 389784, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(922353),
        n = e.i(18731),
        a = e => {
            var a;
            let o, l, {
                    present: s,
                    children: u
                } = e,
                d = function(e) {
                    var r, a;
                    let [o, l] = t.useState(), s = t.useRef({}), u = t.useRef(e), d = t.useRef("none"), [c, f] = (r = e ? "mounted" : "unmounted", a = {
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
                    }, t.useReducer((e, t) => a[e][t] ?? e, r));
                    return t.useEffect(() => {
                        let e = i(s.current);
                        d.current = "mounted" === c ? e : "none"
                    }, [c]), (0, n.useLayoutEffect)(() => {
                        let t = s.current,
                            r = u.current;
                        if (r !== e) {
                            let n = d.current,
                                a = i(t);
                            e ? f("MOUNT") : "none" === a || t?.display === "none" ? f("UNMOUNT") : r && n !== a ? f("ANIMATION_OUT") : f("UNMOUNT"), u.current = e
                        }
                    }, [e, f]), (0, n.useLayoutEffect)(() => {
                        if (o) {
                            let e, t = o.ownerDocument.defaultView ?? window,
                                r = r => {
                                    let n = i(s.current).includes(r.animationName);
                                    if (r.target === o && n && (f("ANIMATION_END"), !u.current)) {
                                        let r = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", e = t.setTimeout(() => {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = r)
                                        })
                                    }
                                },
                                n = e => {
                                    e.target === o && (d.current = i(s.current))
                                };
                            return o.addEventListener("animationstart", n), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r), () => {
                                t.clearTimeout(e), o.removeEventListener("animationstart", n), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                            }
                        }
                        f("ANIMATION_END")
                    }, [o, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(c),
                        ref: t.useCallback(e => {
                            e && (s.current = getComputedStyle(e)), l(e)
                        }, [])
                    }
                }(s),
                c = "function" == typeof u ? u({
                    present: d.isPresent
                }) : t.Children.only(u),
                f = (0, r.useComposedRefs)(d.ref, (a = c, (l = (o = Object.getOwnPropertyDescriptor(a.props, "ref")?.get) && "isReactWarning" in o && o.isReactWarning) ? a.ref : (l = (o = Object.getOwnPropertyDescriptor(a, "ref")?.get) && "isReactWarning" in o && o.isReactWarning) ? a.props.ref : a.props.ref || a.ref));
            return "function" == typeof u || d.isPresent ? t.cloneElement(c, {
                ref: f
            }) : null
        };

    function i(e) {
        return e?.animationName || "none"
    }
    a.displayName = "Presence", e.s(["Presence", 0, a])
}, 386650, 217061, e => {
    "use strict";
    var t = e.i(808558),
        r = e.i(959491),
        n = e.i(7284),
        a = e.i(371847);
    let i = {
            Small: "padding-xsmall",
            Medium: "padding-small",
            Large: "padding-small"
        },
        o = {
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-100"
        },
        l = e => {
            let {
                variant: l,
                size: s,
                isCircular: u,
                className: d,
                ...c
            } = e;
            return a.default.createElement("button", {
                type: "button",
                className: (0, n.default)("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", t.interactable, o[l], i[s], u && "radius-circle", d),
                ...c
            }, a.default.createElement(t.StateLayer, null), a.default.createElement(r.Icon, {
                name: "icon-regular-x",
                size: s
            }))
        };
    e.s(["CloseAffordance", 0, l], 217061);
    var s = e.i(775453),
        u = e.i(922353),
        d = e.i(9413),
        c = e.i(411207),
        f = e.i(584537),
        m = e.i(783660),
        p = e.i(721988),
        g = e.i(199794),
        h = e.i(389784),
        v = e.i(158051),
        b = e.i(634918),
        y = e.i(700312),
        w = e.i(73772),
        x = e.i(178511),
        E = e.i(809804),
        S = "Dialog",
        [P, C] = (0, d.createContextScope)(S),
        [O, R] = P(S),
        j = e => {
            let {
                __scopeDialog: t,
                children: r,
                open: n,
                defaultOpen: i,
                onOpenChange: o,
                modal: l = !0
            } = e, s = a.useRef(null), u = a.useRef(null), [d = !1, m] = (0, f.useControllableState)({
                prop: n,
                defaultProp: i,
                onChange: o
            });
            return (0, E.jsx)(O, {
                scope: t,
                triggerRef: s,
                contentRef: u,
                contentId: (0, c.useId)(),
                titleId: (0, c.useId)(),
                descriptionId: (0, c.useId)(),
                open: d,
                onOpenChange: m,
                onOpenToggle: a.useCallback(() => m(e => !e), [m]),
                modal: l,
                children: r
            })
        };
    j.displayName = S;
    var M = "DialogTrigger";
    a.forwardRef((e, t) => {
        let {
            __scopeDialog: r,
            ...n
        } = e, a = R(M, r), i = (0, u.useComposedRefs)(t, a.triggerRef);
        return (0, E.jsx)(v.Primitive.button, {
            type: "button",
            "aria-haspopup": "dialog",
            "aria-expanded": a.open,
            "aria-controls": a.contentId,
            "data-state": X(a.open),
            ...n,
            ref: i,
            onClick: (0, s.composeEventHandlers)(e.onClick, a.onOpenToggle)
        })
    }).displayName = M;
    var _ = "DialogPortal",
        [N, D] = P(_, {
            forceMount: void 0
        }),
        A = e => {
            let {
                __scopeDialog: t,
                forceMount: r,
                children: n,
                container: i
            } = e, o = R(_, t);
            return (0, E.jsx)(N, {
                scope: t,
                forceMount: r,
                children: a.Children.map(n, e => (0, E.jsx)(h.Presence, {
                    present: r || o.open,
                    children: (0, E.jsx)(g.Portal, {
                        asChild: !0,
                        container: i,
                        children: e
                    })
                }))
            })
        };
    A.displayName = _;
    var I = "DialogOverlay",
        T = a.forwardRef((e, t) => {
            let r = D(I, e.__scopeDialog),
                {
                    forceMount: n = r.forceMount,
                    ...a
                } = e,
                i = R(I, e.__scopeDialog);
            return i.modal ? (0, E.jsx)(h.Presence, {
                present: n || i.open,
                children: (0, E.jsx)(L, {
                    ...a,
                    ref: t
                })
            }) : null
        });
    T.displayName = I;
    var k = (0, x.createSlot)("DialogOverlay.RemoveScroll"),
        L = a.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...n
            } = e, a = R(I, r);
            return (0, E.jsx)(y.RemoveScroll, {
                as: k,
                allowPinchZoom: !0,
                shards: [a.contentRef],
                children: (0, E.jsx)(v.Primitive.div, {
                    "data-state": X(a.open),
                    ...n,
                    ref: t,
                    style: {
                        pointerEvents: "auto",
                        ...n.style
                    }
                })
            })
        }),
        U = "DialogContent",
        z = a.forwardRef((e, t) => {
            let r = D(U, e.__scopeDialog),
                {
                    forceMount: n = r.forceMount,
                    ...a
                } = e,
                i = R(U, e.__scopeDialog);
            return (0, E.jsx)(h.Presence, {
                present: n || i.open,
                children: i.modal ? (0, E.jsx)(F, {
                    ...a,
                    ref: t
                }) : (0, E.jsx)($, {
                    ...a,
                    ref: t
                })
            })
        });
    z.displayName = U;
    var F = a.forwardRef((e, t) => {
            let r = R(U, e.__scopeDialog),
                n = a.useRef(null),
                i = (0, u.useComposedRefs)(t, r.contentRef, n);
            return a.useEffect(() => {
                let e = n.current;
                if (e) return (0, w.hideOthers)(e)
            }, []), (0, E.jsx)(B, {
                ...e,
                ref: i,
                trapFocus: r.open,
                disableOutsidePointerEvents: !0,
                onCloseAutoFocus: (0, s.composeEventHandlers)(e.onCloseAutoFocus, e => {
                    e.preventDefault(), r.triggerRef.current?.focus()
                }),
                onPointerDownOutside: (0, s.composeEventHandlers)(e.onPointerDownOutside, e => {
                    let t = e.detail.originalEvent,
                        r = 0 === t.button && !0 === t.ctrlKey;
                    (2 === t.button || r) && e.preventDefault()
                }),
                onFocusOutside: (0, s.composeEventHandlers)(e.onFocusOutside, e => e.preventDefault())
            })
        }),
        $ = a.forwardRef((e, t) => {
            let r = R(U, e.__scopeDialog),
                n = a.useRef(!1),
                i = a.useRef(!1);
            return (0, E.jsx)(B, {
                ...e,
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: t => {
                    e.onCloseAutoFocus?.(t), t.defaultPrevented || (n.current || r.triggerRef.current?.focus(), t.preventDefault()), n.current = !1, i.current = !1
                },
                onInteractOutside: t => {
                    e.onInteractOutside?.(t), t.defaultPrevented || (n.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                    let a = t.target;
                    r.triggerRef.current?.contains(a) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                }
            })
        }),
        B = a.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                trapFocus: n,
                onOpenAutoFocus: i,
                onCloseAutoFocus: o,
                ...l
            } = e, s = R(U, r), d = a.useRef(null), c = (0, u.useComposedRefs)(t, d);
            return (0, b.useFocusGuards)(), (0, E.jsxs)(E.Fragment, {
                children: [(0, E.jsx)(p.FocusScope, {
                    asChild: !0,
                    loop: !0,
                    trapped: n,
                    onMountAutoFocus: i,
                    onUnmountAutoFocus: o,
                    children: (0, E.jsx)(m.DismissableLayer, {
                        role: "dialog",
                        id: s.contentId,
                        "aria-describedby": s.descriptionId,
                        "aria-labelledby": s.titleId,
                        "data-state": X(s.open),
                        ...l,
                        ref: c,
                        onDismiss: () => s.onOpenChange(!1)
                    })
                }), (0, E.jsxs)(E.Fragment, {
                    children: [(0, E.jsx)(J, {
                        titleId: s.titleId
                    }), (0, E.jsx)(Q, {
                        contentRef: d,
                        descriptionId: s.descriptionId
                    })]
                })]
            })
        }),
        H = "DialogTitle",
        W = a.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...n
            } = e, a = R(H, r);
            return (0, E.jsx)(v.Primitive.h2, {
                id: a.titleId,
                ...n,
                ref: t
            })
        });
    W.displayName = H;
    var q = "DialogDescription";
    a.forwardRef((e, t) => {
        let {
            __scopeDialog: r,
            ...n
        } = e, a = R(q, r);
        return (0, E.jsx)(v.Primitive.p, {
            id: a.descriptionId,
            ...n,
            ref: t
        })
    }).displayName = q;
    var G = "DialogClose",
        V = a.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...n
            } = e, a = R(G, r);
            return (0, E.jsx)(v.Primitive.button, {
                type: "button",
                ...n,
                ref: t,
                onClick: (0, s.composeEventHandlers)(e.onClick, () => a.onOpenChange(!1))
            })
        });

    function X(e) {
        return e ? "open" : "closed"
    }
    V.displayName = G;
    var K = "DialogTitleWarning",
        [Y, Z] = (0, d.createContext)(K, {
            contentName: U,
            titleName: H,
            docsSlug: "dialog"
        }),
        J = e => {
            let {
                titleId: t
            } = e, r = Z(K), n = `\`${r.contentName}\` requires a \`${r.titleName}\` for the component to be accessible for screen reader users.

If you want to hide the \`${r.titleName}\`, you can wrap it with our VisuallyHidden component.

For more information, see https://radix-ui.com/primitives/docs/components/${r.docsSlug}`;
            return a.useEffect(() => {
                t && (document.getElementById(t) || console.error(n))
            }, [n, t]), null
        },
        Q = e => {
            let {
                contentRef: t,
                descriptionId: r
            } = e, n = Z("DialogDescriptionWarning"), i = `Warning: Missing \`Description\` or \`aria-describedby={undefined}\` for {${n.contentName}}.`;
            return a.useEffect(() => {
                let e = t.current?.getAttribute("aria-describedby");
                r && e && (document.getElementById(r) || console.warn(i))
            }, [i, t, r]), null
        },
        ee = e.i(285565),
        et = Object.freeze({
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
        er = a.forwardRef((e, t) => (0, E.jsx)(ee.Primitive.span, {
            ...e,
            ref: t,
            style: {
                ...et,
                ...e.style
            }
        }));
    er.displayName = "VisuallyHidden";
    let en = (0, a.createContext)({
            size: "Medium",
            isModal: !0,
            hasCloseAffordance: !1,
            hasMarginTop: !0,
            hasMarginBottom: !0,
            hasDescription: !1,
            type: "Default"
        }),
        ea = () => {
            let e = (0, a.useContext)(en);
            if (!e) throw Error("Dialog components must be used within a Dialog");
            return e
        },
        ei = {
            Small: "padding-x-large",
            Medium: "padding-x-xlarge",
            Large: "padding-x-xlarge"
        },
        eo = {
            Small: "padding-top-large",
            Medium: "padding-top-xlarge",
            Large: "padding-top-xlarge"
        },
        el = {
            Small: "padding-bottom-large",
            Medium: "padding-bottom-xlarge",
            Large: "padding-bottom-xlarge"
        },
        es = e => {
            let {
                open: t,
                onOpenChange: r,
                children: n,
                size: i,
                type: o = "Default",
                isModal: l,
                hasCloseAffordance: s,
                closeLabel: u,
                hasMarginTop: d = !0,
                hasMarginBottom: c = !0,
                hasDescription: f = !1,
                experimentalDisablePointerEventsStylingOnBody: m = !1
            } = e, p = (0, a.useMemo)(() => ({
                size: i,
                isModal: l,
                type: o,
                hasCloseAffordance: s,
                closeLabel: u,
                hasMarginTop: d,
                hasMarginBottom: c,
                hasDescription: f
            }), [i, l, o, s, u, d, c, f]);
            return (0, a.useEffect)(() => {
                m && setTimeout(() => {
                    Object.assign(document.body.style, {
                        pointerEvents: "unset"
                    })
                }, 0)
            }, [m, t]), a.default.createElement(en.Provider, {
                value: p
            }, a.default.createElement(j, {
                open: t,
                onOpenChange: r
            }, n))
        };
    es.displayName = "Dialog";
    let eu = e => {
        let {
            children: t,
            className: r,
            style: i,
            overlayClassName: o,
            overlayStyle: s,
            onOpenAutoFocus: u,
            ...d
        } = e, {
            size: c,
            isModal: f,
            hasCloseAffordance: m,
            closeLabel: p,
            hasDescription: g
        } = ea(), h = (0, n.default)("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", f && "bg-common-backdrop", o), v = (0, n.default)("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", r);
        return a.default.createElement(A, null, a.default.createElement(T, {
            className: h,
            style: s
        }, a.default.createElement(z, {
            className: v,
            "data-size": c,
            style: i,
            onOpenAutoFocus: u,
            ...!g && {
                "aria-describedby": void 0
            },
            ...d
        }, m && a.default.createElement("div", {
            className: "absolute foundation-web-dialog-close-container"
        }, a.default.createElement(V, {
            asChild: !0
        }, a.default.createElement(l, {
            variant: "OverMedia",
            size: c,
            isCircular: !0,
            "aria-label": p
        }))), t)))
    };
    eu.displayName = "DialogContent";
    let ed = e => {
        let {
            children: t,
            className: r,
            ...i
        } = e;
        return a.default.createElement("div", {
            className: (0, n.default)("foundation-web-dialog-hero-media", r),
            ...i
        }, t)
    };
    ed.displayName = "DialogHeroMedia";
    let ec = e => {
        let {
            children: t,
            className: r,
            ...i
        } = e, {
            size: o,
            hasMarginTop: l,
            hasMarginBottom: s
        } = ea(), u = (0, n.default)(ei[o], l && eo[o], s && el[o], r);
        return a.default.createElement("div", {
            className: u,
            ...i
        }, t)
    };
    ec.displayName = "DialogBody";
    let ef = e => {
        let {
            children: t,
            className: r,
            hidden: n,
            ...i
        } = e, o = a.default.createElement(W, {
            className: r,
            ...i
        }, t);
        return n ? a.default.createElement(er, null, o) : o
    };
    ef.displayName = "DialogTitle";
    let em = e => {
        let {
            children: t,
            className: r,
            ...i
        } = e, {
            size: o
        } = ea(), l = (0, n.default)(ei[o], el[o], r);
        return a.default.createElement("div", {
            className: l,
            ...i
        }, t)
    };
    em.displayName = "DialogFooter", e.s(["Dialog", 0, es, "DialogBody", 0, ec, "DialogContent", 0, eu, "DialogFooter", 0, em, "DialogHeroMedia", 0, ed, "DialogTitle", 0, ef], 386650)
}, 536982, e => {
    "use strict";
    var t = e.i(26853),
        r = e.i(815079);
    e.s(["usePageBaseUrls", 0, () => (0, r.baseUrlsForDomain)((0, t.usePageDomain)())])
}, 686790, e => {
    "use strict";
    var t = e.i(545819),
        r = e.i(126392),
        n = e.i(519003);
    let a = () => (0, n.getPageBaseUrls)().rootDomain;
    e.s(["isAnalyticsCookieAccepted", 0, () => !!t.get("RBXcb")?.value.split("&").find(e => "true" === e.split("=")[1]), "setTrackingRestriction", 0, e => {
        null != e && (0, r.getCurrentUser)()?.id != null && t.set("RBXcp", e ? "restricted" : "standard", {
            domain: a(),
            maxAge: 15552e3,
            sameSite: "lax"
        })
    }, "setUserConsent", 0, (e, r) => {
        let n = [];
        for (let i of r) e.includes(i) ? n.push(`${i}=true`) : (n.push(`${i}=false`), t.delete(i, {
            domain: a()
        }));
        t.set("RBXcb", n.join("&"), {
            domain: a(),
            maxAge: 15552e3
        })
    }])
}, 690255, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        n = e.i(587541),
        a = e.i(851460),
        i = e.i(813537);
    let o = (0, r.forwardRef)((e, r) => {
        let o, {
            href: l,
            prefetch: s = "none",
            ...u
        } = e;
        return "string" == typeof l ? o = l : l instanceof n.Url ? {
            href: o
        } = l : o = {
            pathname: l.path,
            query: null == l.searchParams ? void 0 : a.UrlSearchParams.new(l.searchParams).toString(),
            hash: l.fragment
        }, (0, t.jsx)(i.Nav.Link, {
            ref: r,
            href: o,
            prefetch: "full" === s || "none" !== s && "auto",
            ...u
        })
    });
    e.s(["Link", 0, o], 690255)
}, 798047, (e, t, r) => {
    "use strict";

    function n(e) {
        let {
            widthInt: t,
            heightInt: r,
            blurWidth: n,
            blurHeight: a,
            blurDataURL: i,
            objectFit: o
        } = e, l = n ? 40 * n : t, s = a ? 40 * a : r, u = l && s ? `viewBox='0 0 ${l} ${s}'` : "";
        return `%3Csvg xmlns='http://www.w3.org/2000/svg' ${u}%3E%3Cfilter id='b' color-interpolation-filters='sRGB'%3E%3CfeGaussianBlur stdDeviation='20'/%3E%3CfeColorMatrix values='1 0 0 0 0 0 1 0 0 0 0 0 1 0 0 0 0 0 100 -1' result='s'/%3E%3CfeFlood x='0' y='0' width='100%25' height='100%25'/%3E%3CfeComposite operator='out' in='s'/%3E%3CfeComposite in2='SourceGraphic'/%3E%3CfeGaussianBlur stdDeviation='20'/%3E%3C/filter%3E%3Cimage width='100%25' height='100%25' x='0' y='0' preserveAspectRatio='${u?"none":"contain"===o?"xMidYMid":"cover"===o?"xMidYMid slice":"none"}' style='filter: url(%23b);' href='${i}'/%3E%3C/svg%3E`
    }
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "getImageBlurSvg", {
        enumerable: !0,
        get: function() {
            return n
        }
    })
}, 811526, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    });
    var n = {
        VALID_LOADERS: function() {
            return i
        },
        imageConfigDefault: function() {
            return o
        }
    };
    for (var a in n) Object.defineProperty(r, a, {
        enumerable: !0,
        get: n[a]
    });
    let i = ["default", "imgix", "cloudinary", "akamai", "custom"],
        o = {
            deviceSizes: [640, 750, 828, 1080, 1200, 1920, 2048, 3840],
            imageSizes: [32, 48, 64, 96, 128, 256, 384],
            path: "/_next/image",
            loader: "default",
            loaderFile: "",
            domains: [],
            disableStaticImages: !1,
            minimumCacheTTL: 14400,
            formats: ["image/webp"],
            maximumDiskCacheSize: void 0,
            maximumRedirects: 3,
            maximumResponseBody: 5e7,
            dangerouslyAllowLocalIP: !1,
            dangerouslyAllowSVG: !1,
            contentSecurityPolicy: "script-src 'none'; frame-src 'none'; sandbox;",
            contentDispositionType: "attachment",
            localPatterns: void 0,
            remotePatterns: [],
            qualities: [75],
            unoptimized: !1,
            customCacheHandler: !1
        }
}, 761805, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "getImgProps", {
        enumerable: !0,
        get: function() {
            return u
        }
    }), e.r(324668);
    let n = e.r(61509),
        a = e.r(798047),
        i = e.r(811526),
        o = ["-moz-initial", "fill", "none", "scale-down", void 0];

    function l(e) {
        return void 0 !== e.default
    }

    function s(e) {
        return void 0 === e ? e : "number" == typeof e ? Number.isFinite(e) ? e : NaN : "string" == typeof e && /^[0-9]+$/.test(e) ? parseInt(e, 10) : NaN
    }

    function u(e, t) {
        var r;
        let u, d, c, {
                src: f,
                sizes: m,
                unoptimized: p = !1,
                priority: g = !1,
                preload: h = !1,
                loading: v,
                className: b,
                quality: y,
                width: w,
                height: x,
                fill: E = !1,
                style: S,
                overrideSrc: P,
                onLoad: C,
                onLoadingComplete: O,
                placeholder: R = "empty",
                blurDataURL: j,
                fetchPriority: M,
                decoding: _ = "async",
                layout: N,
                objectFit: D,
                objectPosition: A,
                lazyBoundary: I,
                lazyRoot: T,
                ...k
            } = e,
            {
                imgConf: L,
                showAltText: U,
                blurComplete: z,
                defaultLoader: F
            } = t,
            $ = L || i.imageConfigDefault;
        if ("allSizes" in $) u = $;
        else {
            let e = [...$.deviceSizes, ...$.imageSizes].sort((e, t) => e - t),
                t = $.deviceSizes.sort((e, t) => e - t),
                r = $.qualities?.sort((e, t) => e - t);
            u = {
                ...$,
                allSizes: e,
                deviceSizes: t,
                qualities: r
            }
        }
        if (void 0 === F) throw Object.defineProperty(Error("images.loaderFile detected but the file is missing default export.\nRead more: https://nextjs.org/docs/messages/invalid-images-config"), "__NEXT_ERROR_CODE", {
            value: "E163",
            enumerable: !1,
            configurable: !0
        });
        let B = k.loader || F;
        delete k.loader, delete k.srcSet;
        let H = "__next_img_default" in B;
        if (H) {
            if ("custom" === u.loader) throw Object.defineProperty(Error(`Image with src "${f}" is missing "loader" prop.
Read more: https://nextjs.org/docs/messages/next-image-missing-loader`), "__NEXT_ERROR_CODE", {
                value: "E252",
                enumerable: !1,
                configurable: !0
            })
        } else {
            let e = B;
            B = t => {
                let {
                    config: r,
                    ...n
                } = t;
                return e(n)
            }
        }
        if (N) {
            "fill" === N && (E = !0);
            let e = {
                intrinsic: {
                    maxWidth: "100%",
                    height: "auto"
                },
                responsive: {
                    width: "100%",
                    height: "auto"
                }
            } [N];
            e && (S = {
                ...S,
                ...e
            });
            let t = {
                responsive: "100vw",
                fill: "100vw"
            } [N];
            t && !m && (m = t)
        }
        let W = "",
            q = s(w),
            G = s(x);
        if ((r = f) && "object" == typeof r && (l(r) || void 0 !== r.src)) {
            let e = l(f) ? f.default : f;
            if (!e.src) throw Object.defineProperty(Error(`An object should only be passed to the image component src parameter if it comes from a static image import. It must include src. Received ${JSON.stringify(e)}`), "__NEXT_ERROR_CODE", {
                value: "E460",
                enumerable: !1,
                configurable: !0
            });
            if (!e.height || !e.width) throw Object.defineProperty(Error(`An object should only be passed to the image component src parameter if it comes from a static image import. It must include height and width. Received ${JSON.stringify(e)}`), "__NEXT_ERROR_CODE", {
                value: "E48",
                enumerable: !1,
                configurable: !0
            });
            if (d = e.blurWidth, c = e.blurHeight, j = j || e.blurDataURL, W = e.src, !E)
                if (q || G) {
                    if (q && !G) {
                        let t = q / e.width;
                        G = Math.round(e.height * t)
                    } else if (!q && G) {
                        let t = G / e.height;
                        q = Math.round(e.width * t)
                    }
                } else q = e.width, G = e.height
        }
        let V = !g && !h && ("lazy" === v || void 0 === v);
        (!(f = "string" == typeof f ? f : W) || f.startsWith("data:") || f.startsWith("blob:")) && (p = !0, V = !1), u.unoptimized && (p = !0), H && !u.dangerouslyAllowSVG && f.split("?", 1)[0].endsWith(".svg") && (p = !0);
        let X = s(y),
            K = Object.assign(E ? {
                position: "absolute",
                height: "100%",
                width: "100%",
                left: 0,
                top: 0,
                right: 0,
                bottom: 0,
                objectFit: D,
                objectPosition: A
            } : {}, U ? {} : {
                color: "transparent"
            }, S),
            Y = z || "empty" === R ? null : "blur" === R ? `url("data:image/svg+xml;charset=utf-8,${(0,a.getImageBlurSvg)({widthInt:q,heightInt:G,blurWidth:d,blurHeight:c,blurDataURL:j||"",objectFit:K.objectFit})}")` : `url("${R}")`,
            Z = o.includes(K.objectFit) ? "fill" === K.objectFit ? "100% 100%" : "cover" : K.objectFit,
            J = Y ? {
                backgroundSize: Z,
                backgroundPosition: K.objectPosition || "50% 50%",
                backgroundRepeat: "no-repeat",
                backgroundImage: Y
            } : {},
            Q = function(e) {
                let {
                    config: t,
                    src: r,
                    unoptimized: a,
                    width: i,
                    quality: o,
                    sizes: l,
                    loader: s
                } = e;
                if (a) {
                    if (r.startsWith("/") && !r.startsWith("//")) {
                        let e = (0, n.getDeploymentId)();
                        if (e) {
                            let t = r.indexOf("?");
                            if (-1 !== t) {
                                let n = new URLSearchParams(r.slice(t + 1));
                                n.get("dpl") || (n.append("dpl", e), r = r.slice(0, t) + "?" + n.toString())
                            } else r += `?dpl=${e}`
                        }
                    }
                    return {
                        src: r,
                        srcSet: void 0,
                        sizes: void 0
                    }
                }
                let {
                    widths: u,
                    kind: d
                } = function(e, t, r) {
                    let {
                        deviceSizes: n,
                        allSizes: a
                    } = e;
                    if (r) {
                        let e = /(^|\s)(1?\d?\d)vw/g,
                            t = [];
                        for (let n; n = e.exec(r);) t.push(parseInt(n[2]));
                        if (t.length) {
                            let e = .01 * Math.min(...t);
                            return {
                                widths: a.filter(t => t >= n[0] * e),
                                kind: "w"
                            }
                        }
                        return {
                            widths: a,
                            kind: "w"
                        }
                    }
                    return "number" != typeof t ? {
                        widths: n,
                        kind: "w"
                    } : {
                        widths: [...new Set([t, 2 * t].map(e => a.find(t => t >= e) || a[a.length - 1]))],
                        kind: "x"
                    }
                }(t, i, l), c = u.length - 1;
                return {
                    sizes: l || "w" !== d ? l : "100vw",
                    srcSet: u.map((e, n) => `${s({config:t,src:r,quality:o,width:e})} ${"w"===d?e:n+1}${d}`).join(", "),
                    src: s({
                        config: t,
                        src: r,
                        quality: o,
                        width: u[c]
                    })
                }
            }({
                config: u,
                src: f,
                unoptimized: p,
                width: q,
                quality: X,
                sizes: m,
                loader: B
            }),
            ee = V ? "lazy" : v;
        return {
            props: {
                ...k,
                loading: ee,
                fetchPriority: M,
                width: q,
                height: G,
                decoding: _,
                className: b,
                style: {
                    ...K,
                    ...J
                },
                sizes: Q.sizes,
                srcSet: Q.srcSet,
                src: P || Q.src
            },
            meta: {
                unoptimized: p,
                preload: h || g,
                placeholder: R,
                fill: E
            }
        }
    }
}, 396611, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "default", {
        enumerable: !0,
        get: function() {
            return l
        }
    });
    let n = e.r(371847),
        a = "u" < typeof window,
        i = a ? () => {} : n.useLayoutEffect,
        o = a ? () => {} : n.useEffect;

    function l(e) {
        let {
            headManager: t,
            reduceComponentsToState: r
        } = e;

        function l() {
            if (t && t.mountedInstances) {
                let e = n.Children.toArray(Array.from(t.mountedInstances).filter(Boolean));
                t.updateHead(r(e))
            }
        }
        return a && (t?.mountedInstances?.add(e.children), l()), i(() => (t?.mountedInstances?.add(e.children), () => {
            t?.mountedInstances?.delete(e.children)
        })), i(() => (t && (t._pendingUpdate = l), () => {
            t && (t._pendingUpdate = l)
        })), o(() => (t && t._pendingUpdate && (t._pendingUpdate(), t._pendingUpdate = null), () => {
            t && t._pendingUpdate && (t._pendingUpdate(), t._pendingUpdate = null)
        })), null
    }
}, 631710, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    });
    var n = {
        default: function() {
            return g
        },
        defaultHead: function() {
            return c
        }
    };
    for (var a in n) Object.defineProperty(r, a, {
        enumerable: !0,
        get: n[a]
    });
    let i = e.r(481258),
        o = e.r(744066),
        l = e.r(809804),
        s = o._(e.r(371847)),
        u = i._(e.r(396611)),
        d = e.r(530272);

    function c() {
        return [(0, l.jsx)("meta", {
            charSet: "utf-8"
        }, "charset"), (0, l.jsx)("meta", {
            name: "viewport",
            content: "width=device-width"
        }, "viewport")]
    }

    function f(e, t) {
        return "string" == typeof t || "number" == typeof t ? e : t.type === s.default.Fragment ? e.concat(s.default.Children.toArray(t.props.children).reduce((e, t) => "string" == typeof t || "number" == typeof t ? e : e.concat(t), [])) : e.concat(t)
    }
    e.r(324668);
    let m = ["name", "httpEquiv", "charSet", "itemProp"];

    function p(e) {
        let t, r, n, a;
        return e.reduce(f, []).reverse().concat(c().reverse()).filter((t = new Set, r = new Set, n = new Set, a = {}, e => {
            let i = !0,
                o = !1;
            if (e.key && "number" != typeof e.key && e.key.indexOf("$") > 0) {
                o = !0;
                let r = e.key.slice(e.key.indexOf("$") + 1);
                t.has(r) ? i = !1 : t.add(r)
            }
            switch (e.type) {
                case "title":
                case "base":
                    r.has(e.type) ? i = !1 : r.add(e.type);
                    break;
                case "meta":
                    for (let t = 0, r = m.length; t < r; t++) {
                        let r = m[t];
                        if (e.props.hasOwnProperty(r))
                            if ("charSet" === r) n.has(r) ? i = !1 : n.add(r);
                            else {
                                let t = e.props[r],
                                    n = a[r] || new Set;
                                ("name" !== r || !o) && n.has(t) ? i = !1 : (n.add(t), a[r] = n)
                            }
                    }
            }
            return i
        })).reverse().map((e, t) => {
            let r = e.key || t;
            return s.default.cloneElement(e, {
                key: r
            })
        })
    }
    let g = function(e) {
        let {
            children: t
        } = e, r = (0, s.useContext)(d.HeadManagerContext);
        return (0, l.jsx)(u.default, {
            reduceComponentsToState: p,
            headManager: r,
            children: t
        })
    };
    ("function" == typeof r.default || "object" == typeof r.default && null !== r.default) && void 0 === r.default.__esModule && (Object.defineProperty(r.default, "__esModule", {
        value: !0
    }), Object.assign(r.default, r), t.exports = r.default)
}, 106489, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "ImageConfigContext", {
        enumerable: !0,
        get: function() {
            return i
        }
    });
    let n = e.r(481258)._(e.r(371847)),
        a = e.r(811526),
        i = n.default.createContext(a.imageConfigDefault)
}, 728415, (e, t, r) => {
    "use strict";

    function n(e, t) {
        let r = e || 75;
        return t?.qualities?.length ? t.qualities.reduce((e, t) => Math.abs(t - r) < Math.abs(e - r) ? t : e, t.qualities[0]) : r
    }
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "findClosestQuality", {
        enumerable: !0,
        get: function() {
            return n
        }
    })
}, 307724, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "default", {
        enumerable: !0,
        get: function() {
            return o
        }
    });
    let n = e.r(728415),
        a = e.r(61509);

    function i(e) {
        let {
            config: t,
            src: r,
            width: i,
            quality: o
        } = e, l = (0, a.getDeploymentId)();
        if (r.startsWith("/") && !r.startsWith("//")) {
            let e = r.indexOf("?");
            if (-1 !== e) {
                let t = new URLSearchParams(r.slice(e + 1)),
                    n = t.get("dpl");
                if (n) {
                    l = n, t.delete("dpl");
                    let a = t.toString();
                    r = r.slice(0, e) + (a ? "?" + a : "")
                }
            }
        }
        if (r.startsWith("/") && r.includes("?") && t.localPatterns?.length === 1 && "**" === t.localPatterns[0].pathname && "" === t.localPatterns[0].search) throw Object.defineProperty(Error(`Image with src "${r}" is using a query string which is not configured in images.localPatterns.
Read more: https://nextjs.org/docs/messages/next-image-unconfigured-localpatterns`), "__NEXT_ERROR_CODE", {
            value: "E871",
            enumerable: !1,
            configurable: !0
        });
        let s = (0, n.findClosestQuality)(o, t);
        return `${t.path}?url=${encodeURIComponent(r)}&w=${i}&q=${s}${r.startsWith("/")&&l?`&dpl=${l}`:""}`
    }
    i.__next_img_default = !0;
    let o = i
}, 699248, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "Image", {
        enumerable: !0,
        get: function() {
            return w
        }
    });
    let n = e.r(481258),
        a = e.r(744066),
        i = e.r(809804),
        o = a._(e.r(371847)),
        l = n._(e.r(652447)),
        s = n._(e.r(631710)),
        u = e.r(761805),
        d = e.r(811526),
        c = e.r(106489);
    e.r(324668);
    let f = e.r(409720),
        m = n._(e.r(307724)),
        p = e.r(763426),
        g = {
            deviceSizes: [640, 750, 828, 1080, 1200, 1920, 2048, 3840],
            imageSizes: [32, 48, 64, 96, 128, 256, 384],
            qualities: [75],
            path: "/_next/image",
            loader: "default",
            dangerouslyAllowSVG: !1,
            unoptimized: !0
        };

    function h(e, t, r, n, a, i, o) {
        let l = e?.src;
        e && e["data-loaded-src"] !== l && (e["data-loaded-src"] = l, ("decode" in e ? e.decode() : Promise.resolve()).catch(() => {}).then(() => {
            if (e.parentElement && e.isConnected) {
                if ("empty" !== t && a(!0), r?.current) {
                    let t = new Event("load");
                    Object.defineProperty(t, "target", {
                        writable: !1,
                        value: e
                    });
                    let n = !1,
                        a = !1;
                    r.current({
                        ...t,
                        nativeEvent: t,
                        currentTarget: e,
                        target: e,
                        isDefaultPrevented: () => n,
                        isPropagationStopped: () => a,
                        persist: () => {},
                        preventDefault: () => {
                            n = !0, t.preventDefault()
                        },
                        stopPropagation: () => {
                            a = !0, t.stopPropagation()
                        }
                    })
                }
                n?.current && n.current(e)
            }
        }))
    }

    function v(e) {
        return o.use ? {
            fetchPriority: e
        } : {
            fetchpriority: e
        }
    }
    "u" < typeof window && (globalThis.__NEXT_IMAGE_IMPORTED = !0);
    let b = (0, o.forwardRef)((e, t) => {
        let {
            src: r,
            srcSet: n,
            sizes: a,
            height: l,
            width: s,
            decoding: u,
            className: d,
            style: c,
            fetchPriority: f,
            placeholder: m,
            loading: g,
            unoptimized: b,
            fill: y,
            onLoadRef: w,
            onLoadingCompleteRef: x,
            setBlurComplete: E,
            setShowAltText: S,
            sizesInput: P,
            onLoad: C,
            onError: O,
            ...R
        } = e, j = (0, o.useCallback)(e => {
            e && (O && (e.src = e.src), e.complete && h(e, m, w, x, E, b, P))
        }, [r, m, w, x, E, O, b, P]), M = (0, p.useMergedRef)(t, j);
        return (0, i.jsx)("img", {
            ...R,
            ...v(f),
            loading: g,
            width: s,
            height: l,
            decoding: u,
            "data-nimg": y ? "fill" : "1",
            className: d,
            style: c,
            sizes: a,
            srcSet: n,
            src: r,
            ref: M,
            onLoad: e => {
                h(e.currentTarget, m, w, x, E, b, P)
            },
            onError: e => {
                S(!0), "empty" !== m && E(!0), O && O(e)
            }
        })
    });

    function y(e) {
        let {
            isAppRouter: t,
            imgAttributes: r
        } = e, n = {
            as: "image",
            imageSrcSet: r.srcSet,
            imageSizes: r.sizes,
            crossOrigin: r.crossOrigin,
            referrerPolicy: r.referrerPolicy,
            ...v(r.fetchPriority)
        };
        return t && l.default.preload ? (l.default.preload(r.src, n), null) : (0, i.jsx)(s.default, {
            children: (0, i.jsx)("link", {
                rel: "preload",
                href: r.srcSet ? void 0 : r.src,
                ...n
            }, "__nimg-" + r.src + r.srcSet + r.sizes)
        })
    }
    let w = (0, o.forwardRef)((e, t) => {
        let r = (0, o.useContext)(f.RouterContext),
            n = (0, o.useContext)(c.ImageConfigContext),
            a = (0, o.useMemo)(() => {
                let e = g || n || d.imageConfigDefault,
                    t = [...e.deviceSizes, ...e.imageSizes].sort((e, t) => e - t),
                    r = e.deviceSizes.sort((e, t) => e - t),
                    a = e.qualities?.sort((e, t) => e - t);
                return {
                    ...e,
                    allSizes: t,
                    deviceSizes: r,
                    qualities: a,
                    localPatterns: "u" < typeof window ? n?.localPatterns : e.localPatterns
                }
            }, [n]),
            {
                onLoad: l,
                onLoadingComplete: s
            } = e,
            p = (0, o.useRef)(l);
        (0, o.useEffect)(() => {
            p.current = l
        }, [l]);
        let h = (0, o.useRef)(s);
        (0, o.useEffect)(() => {
            h.current = s
        }, [s]);
        let [v, w] = (0, o.useState)(!1), [x, E] = (0, o.useState)(!1), {
            props: S,
            meta: P
        } = (0, u.getImgProps)(e, {
            defaultLoader: m.default,
            imgConf: a,
            blurComplete: v,
            showAltText: x
        });
        return (0, i.jsxs)(i.Fragment, {
            children: [(0, i.jsx)(b, {
                ...S,
                unoptimized: P.unoptimized,
                placeholder: P.placeholder,
                fill: P.fill,
                onLoadRef: p,
                onLoadingCompleteRef: h,
                setBlurComplete: w,
                setShowAltText: E,
                sizesInput: e.sizes,
                ref: t
            }), P.preload ? (0, i.jsx)(y, {
                isAppRouter: !r,
                imgAttributes: S
            }) : null]
        })
    });
    ("function" == typeof r.default || "object" == typeof r.default && null !== r.default) && void 0 === r.default.__esModule && (Object.defineProperty(r.default, "__esModule", {
        value: !0
    }), Object.assign(r.default, r), t.exports = r.default)
}, 496801, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    });
    var n = {
        default: function() {
            return d
        },
        getImageProps: function() {
            return u
        }
    };
    for (var a in n) Object.defineProperty(r, a, {
        enumerable: !0,
        get: n[a]
    });
    let i = e.r(481258),
        o = e.r(761805),
        l = e.r(699248),
        s = i._(e.r(307724));

    function u(e) {
        let {
            props: t
        } = (0, o.getImgProps)(e, {
            defaultLoader: s.default,
            imgConf: {
                deviceSizes: [640, 750, 828, 1080, 1200, 1920, 2048, 3840],
                imageSizes: [32, 48, 64, 96, 128, 256, 384],
                qualities: [75],
                path: "/_next/image",
                loader: "default",
                dangerouslyAllowSVG: !1,
                unoptimized: !0
            }
        });
        for (let [e, r] of Object.entries(t)) void 0 === r && delete t[e];
        return {
            props: t
        }
    }
    let d = l.Image
}, 931243, (e, t, r) => {
    t.exports = e.r(496801)
}, 814102, e => {
    "use strict";
    let t = ["default", "cosmic-dust", "nebula-drift", "polar-freeze", "nitro-frost", "super-charge", "circuit-rush", "electric-lime", "kinetic-energy", "lava-glow", "inferno-blast", "star-burst", "hyper-plum", "pixel-pop", "quantum-pulse", "classic", "halloween-2026"];
    [...t], e.s(["appThemes", 0, t, "colorModeDatasetAttr", 0, "colorMode", "colorModeOverrideByTheme", 0, {
        "halloween-2026": "dark"
    }, "colorModeThemeOverrideDatasetAttr", 0, "colorModeThemeOverride", "colorModes", 0, ["light", "dark", "system"], "themeDatasetAttr", 0, "theme"])
}, 437080, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        n = e.i(682259),
        a = e.i(723941),
        i = e.i(126392),
        o = e.i(744420);
    let l = (e => {
        let {
            userId: t,
            theme: r,
            colorModeThemeOverride: n,
            colorModeCookieOverride: a,
            defaultDark: i
        } = e, {
            documentElement: o
        } = document, l = o.dataset, s = {
            light: "color-mode-light",
            dark: "color-mode-dark",
            system: "color-mode-system"
        }, u = "light-theme", d = "dark-theme", c = "data-theme", f = "theme", m = "data-color-mode", p = "colorMode", g = "colorModeThemeOverride", h = (() => {
            let e;
            if (null != a) return a;
            if (null == t) return "light";
            try {
                let t = localStorage.getItem("theme");
                e = null == t ? null : JSON.parse(t)
            } catch {
                e = null
            }
            if (null != e && 0 !== e.version) return i ? "dark" : "light";
            let r = e?.data ?? [],
                n = r.find(e => {
                    let [r] = e;
                    return r.toString() === t.toString()
                }),
                o = n?.[2] ?? 0;
            if (i && (1 & o) == 0) {
                let e = r.filter(e => {
                        let [r] = e;
                        return r.toString() !== t.toString()
                    }),
                    n = e.slice(+(e.length >= 100));
                n.push([t, 1, 1 | o]);
                try {
                    localStorage.setItem("theme", JSON.stringify({
                        version: 0,
                        data: n
                    }))
                } catch {}
                return "dark"
            }
            let l = Object.keys(s),
                u = n?.[1];
            return (null == u ? null : l[u]) ?? "light"
        })(), v = window.matchMedia("(prefers-color-scheme: dark)"), b = () => {
            let {
                classList: e
            } = document.body;
            e.toggle(u, !0), e.toggle(d, !1)
        }, y = () => {
            let {
                classList: e
            } = document.body;
            e.toggle(d, !0), e.toggle(u, !1)
        }, w = e => {
            e ? y() : b()
        }, x = e => {
            w(e.matches)
        }, E = e => {
            let {
                classList: t
            } = document.body;
            for (let [r, n] of Object.entries(s)) t.toggle(n, r === e)
        }, S = e => {
            switch (e) {
                case "system":
                    return E(e), w(v.matches), v.addEventListener("change", x), !0;
                case "light":
                    return E(e), v.removeEventListener("change", x), b(), !0;
                case "dark":
                    return E(e), v.removeEventListener("change", x), y(), !0;
                default:
                    return !1
            }
        }, P = () => {
            let e = document.body.dataset;
            S(e[p]) || !e[f] && S(l[g]) || S(l[p])
        }, C = () => {
            let {
                classList: e,
                dataset: t
            } = document.body, r = t[f] || l[f];
            if (!r) return;
            let n = `theme-${r}`;
            for (let t of [...e]) t.startsWith("theme-") && t !== n && e.remove(t);
            e.toggle(n, !0)
        };
        o.classList.remove(...Object.values(s), u, d), l[f] = r, l[g] = n ?? "", l[p] = h;
        let O = new MutationObserver(P);
        O.observe(o, {
            attributeFilter: ["data-color-mode-theme-override", m]
        });
        let R = () => {
                O.observe(document.body, {
                    attributeFilter: [c, m, "class"]
                }), P()
            },
            j = new MutationObserver(C);
        j.observe(o, {
            attributeFilter: [c]
        });
        let M = () => {
            j.observe(document.body, {
                attributeFilter: [c, "class"]
            }), C()
        };
        null == document.body ? new MutationObserver((e, t) => {
            t.disconnect(), R(), M()
        }).observe(o, {
            childList: !0
        }) : (R(), M())
    }).toString();
    var s = e.i(814102);
    e.s(["default", 0, function(e) {
        let {
            userId: u,
            theme: d,
            colorMode: c,
            defaultDark: f,
            nonce: m
        } = e, p = (0, r.useRef)(!1);
        return (0, o.useServerInsertedHTML)(() => {
            if (p.current) return;
            p.current = !0;
            let e = a.serialize({
                userId: null == u ? void 0 : (0, i.userIdToNumber)(u),
                theme: d,
                colorModeThemeOverride: (0, n.recordGet)(s.colorModeOverrideByTheme, d),
                colorModeCookieOverride: c ?? void 0,
                defaultDark: !!f || void 0
            });
            return (0, t.jsx)("script", {
                blocking: "render",
                nonce: m,
                children: `(${l})(${e.value})`
            }, "appearance")
        }), null
    }], 437080)
}, 506630, e => {
    "use strict";
    var t = e.i(682259),
        r = e.i(357355),
        n = e.i(814102);
    e.i(350223);
    var a = e.i(874296),
        i = e.i(646424),
        o = e.i(519003);
    let l = a.object({
            accountTheme: a.object({
                currentValue: a.string()
            })
        }),
        s = {
            isKids: !1,
            isKidsTimestamp: 0,
            theme: "default",
            themeTimestamp: 0,
            colorMode: "light"
        },
        u = () => {
            if (null == r.document) return;
            let {
                dataset: e
            } = r.document.documentElement, a = (e => {
                let {
                    isKids: t,
                    theme: r
                } = e;
                return "default" === r && t ? "kids" : r
            })(s);
            e[n.themeDatasetAttr] = a, e[n.colorModeThemeOverrideDatasetAttr] = (0, t.recordGet)(n.colorModeOverrideByTheme, a) ?? ""
        },
        d = {
            controller: null
        },
        c = () => {
            d.controller?.abort();
            let e = new AbortController,
                {
                    signal: r
                } = e,
                a = {
                    controller: e
                };
            d = a, (e => {
                let {
                    signal: r
                } = e;
                return i.get((0, o.getPageBaseUrls)().apiGateway.withPath("/user-settings-api/v2/user-settings/settings-and-options-subset").withSearchParams({
                    requestedUserSettings: "accountTheme"
                }), l, {
                    credentials: "include",
                    signal: r
                }).map(e => {
                    let r = e.accountTheme.currentValue.replaceAll(/([a-z])([A-Z0-9])/g, "$1-$2").toLowerCase();
                    return (0, t.arrayIncludes)(n.appThemes, r) ? r : null
                })
            })({
                signal: r
            }).inspect(e => {
                null == e || r.aborted || s.theme !== e && (s.theme = e, u())
            }).getOrNull().finally(() => {
                a.controller = null
            })
        },
        f = !1;
    e.s(["init", 0, e => {
        let {
            isKids: a,
            isKidsTimestamp: i,
            theme: o,
            themeTimestamp: l
        } = e;
        if (f) s.isKidsTimestamp < i && (s.isKidsTimestamp = i, s.isKids !== a && (s.isKids = a, u())), s.themeTimestamp < l && (s.themeTimestamp = l, s.theme !== o && c());
        else {
            f = !0, s.isKids = a, s.isKidsTimestamp = i, s.theme = o, s.themeTimestamp = l;
            let e = r.document?.documentElement.dataset[n.colorModeDatasetAttr];
            null != e && (0, t.arrayIncludes)(n.colorModes, e) && (s.colorMode = e)
        }
    }, "refetchTheme", 0, c, "updateColorMode", 0, e => {
        s.colorMode === e || (s.colorMode = e, null != r.document && (r.document.documentElement.dataset[n.colorModeDatasetAttr] = e))
    }], 506630)
}, 990645, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(357355),
        n = e.i(506630),
        a = e.i(883355),
        i = e.i(814102);
    e.s(["default", 0, function(e) {
        let {
            userId: o
        } = e;
        return (0, t.useEffect)(() => {
            let e = e => {
                let {
                    key: t,
                    newValue: r
                } = e;
                if ("theme" === t && null != r) {
                    let e, t, r = (() => {
                        try {
                            let e = a.getItem("theme");
                            if (null == e) return null;
                            let {
                                version: t,
                                data: r
                            } = e;
                            return 0 === t ? r : void 0
                        } catch (e) {
                            return console.error(`Failed to get color mode data: ${e instanceof Error?e:String(e)}`), null
                        }
                    })();
                    if (null == r) return;
                    let l = (e = r.find(e => {
                        let [t] = e;
                        return t.toString() === o
                    }), null == (t = e?.[1]) ? null : i.colorModes[t]);
                    if (null == l) return;
                    (0, n.updateColorMode)(l)
                }
            };
            return r.window?.addEventListener("storage", e), () => {
                r.window?.removeEventListener("storage", e)
            }
        }, [o]), null
    }], 990645)
}, 572195, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(473897),
        n = e.i(506630);
    e.s(["default", 0, function(e) {
        let {
            appearance: a
        } = e, {
            state: i
        } = (0, r.castFromNewType)(a), {
            isKids: o,
            isKidsTimestamp: l,
            theme: s,
            themeTimestamp: u
        } = i;
        return (0, t.useLayoutEffect)(() => {
            (0, n.init)({
                isKids: o,
                isKidsTimestamp: l,
                theme: s,
                themeTimestamp: u
            })
        }, [o, l, s, u]), null
    }])
}, 369554, e => {
    "use strict";
    var t = e.i(371847);
    e.i(350223);
    var r = e.i(874296),
        n = e.i(315607),
        a = e.i(506630),
        i = e.i(217827);
    let o = r.object({
            SettingsChanged: r.array(r.unknown())
        }),
        l = !1;
    e.s(["default", 0, function() {
        let e = (0, t.use)((0, i.getRealtimeClient)());
        return (0, t.useEffect)(() => {
            null == e || l || (l = !0, e.Subscribe("UserSettingsChanged", e => {
                let t = n.safeParse(o, e);
                t.data?.SettingsChanged.includes("AccountTheme") && (0, a.refetchTheme)()
            }))
        }, [e]), null
    }])
}, 341950, e => {
    "use strict";
    var t = e.i(808558),
        r = e.i(7312),
        n = e.i(7284),
        a = e.i(371847),
        i = e.i(493739);
    let o = {
            Large: "size-1200",
            Medium: "size-1000",
            Small: "size-800",
            XSmall: "size-600"
        },
        l = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-700"
        },
        s = {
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
        d = {
            Emphasis: "bg-action-standard",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-0"
        },
        c = {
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
        m = {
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
        p = (0, a.forwardRef)((e, p) => {
            let g, {
                className: h,
                icon: v,
                ariaLabel: b,
                isDisabled: y = !1,
                isCircular: w = !1,
                isSelected: x = !1,
                size: E = "Large",
                variant: S = "Emphasis",
                iconColor: P = "Default",
                asChild: C,
                children: O,
                ...R
            } = e;
            g = y ? d[S] : x ? c[S] : u[S];
            let j = (0, n.default)("foundation-web-icon-button", y ? r.disabledOpacity : [t.interactable, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", o[E], s[E][w ? "circular" : "square"], g, h),
                M = a.default.createElement(a.default.Fragment, null, a.default.createElement(t.StateLayer, null), a.default.createElement("span", {
                    className: (0, n.default)("icon", v, l[E], y ? m[P][S] : f[P][S])
                }));
            if (C) {
                let {
                    as: e,
                    ...t
                } = R, r = a.default.Children.only(O);
                return a.default.createElement(i.Slot, {
                    ref: p,
                    ...t,
                    className: j,
                    "aria-label": b,
                    "aria-disabled": y || void 0
                }, a.default.cloneElement(r, {}, M))
            }
            if ("a" === R.as) {
                let {
                    as: e,
                    href: t,
                    ...r
                } = R;
                return a.default.createElement("a", {
                    ref: p,
                    ...r,
                    "aria-label": b,
                    "aria-disabled": y,
                    href: y ? void 0 : t,
                    className: j
                }, M)
            }
            let {
                as: _,
                ...N
            } = R;
            return a.default.createElement("button", {
                ref: p,
                type: "button",
                ...N,
                "aria-label": b,
                disabled: y,
                className: j
            }, M)
        });
    e.s(["IconButton", 0, p])
}, 219617, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847),
        n = e.i(775453),
        a = e.i(922353),
        i = e.i(9413),
        o = e.i(783660),
        l = e.i(634918),
        s = e.i(721988),
        u = e.i(411207),
        d = e.i(555876),
        c = e.i(199794),
        f = e.i(389784),
        m = e.i(158051),
        p = e.i(178511),
        g = e.i(584537),
        h = e.i(73772),
        v = e.i(700312),
        b = e.i(809804),
        y = "Popover",
        [w, x] = (0, i.createContextScope)(y, [d.createPopperScope]),
        E = (0, d.createPopperScope)(),
        [S, P] = w(y),
        C = e => {
            let {
                __scopePopover: t,
                children: n,
                open: a,
                defaultOpen: i,
                onOpenChange: o,
                modal: l = !1
            } = e, s = E(t), c = r.useRef(null), [f, m] = r.useState(!1), [p = !1, h] = (0, g.useControllableState)({
                prop: a,
                defaultProp: i,
                onChange: o
            });
            return (0, b.jsx)(d.Root, {
                ...s,
                children: (0, b.jsx)(S, {
                    scope: t,
                    contentId: (0, u.useId)(),
                    triggerRef: c,
                    open: p,
                    onOpenChange: h,
                    onOpenToggle: r.useCallback(() => h(e => !e), [h]),
                    hasCustomAnchor: f,
                    onCustomAnchorAdd: r.useCallback(() => m(!0), []),
                    onCustomAnchorRemove: r.useCallback(() => m(!1), []),
                    modal: l,
                    children: n
                })
            })
        };
    C.displayName = y;
    var O = "PopoverAnchor";
    r.forwardRef((e, t) => {
        let {
            __scopePopover: n,
            ...a
        } = e, i = P(O, n), o = E(n), {
            onCustomAnchorAdd: l,
            onCustomAnchorRemove: s
        } = i;
        return r.useEffect(() => (l(), () => s()), [l, s]), (0, b.jsx)(d.Anchor, {
            ...o,
            ...a,
            ref: t
        })
    }).displayName = O;
    var R = "PopoverTrigger",
        j = r.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                ...i
            } = e, o = P(R, r), l = E(r), s = (0, a.useComposedRefs)(t, o.triggerRef), u = (0, b.jsx)(m.Primitive.button, {
                type: "button",
                "aria-haspopup": "dialog",
                "aria-expanded": o.open,
                "aria-controls": o.contentId,
                "data-state": $(o.open),
                ...i,
                ref: s,
                onClick: (0, n.composeEventHandlers)(e.onClick, o.onOpenToggle)
            });
            return o.hasCustomAnchor ? u : (0, b.jsx)(d.Anchor, {
                asChild: !0,
                ...l,
                children: u
            })
        });
    j.displayName = R;
    var M = "PopoverPortal",
        [_, N] = w(M, {
            forceMount: void 0
        }),
        D = e => {
            let {
                __scopePopover: t,
                forceMount: r,
                children: n,
                container: a
            } = e, i = P(M, t);
            return (0, b.jsx)(_, {
                scope: t,
                forceMount: r,
                children: (0, b.jsx)(f.Presence, {
                    present: r || i.open,
                    children: (0, b.jsx)(c.Portal, {
                        asChild: !0,
                        container: a,
                        children: n
                    })
                })
            })
        };
    D.displayName = M;
    var A = "PopoverContent",
        I = r.forwardRef((e, t) => {
            let r = N(A, e.__scopePopover),
                {
                    forceMount: n = r.forceMount,
                    ...a
                } = e,
                i = P(A, e.__scopePopover);
            return (0, b.jsx)(f.Presence, {
                present: n || i.open,
                children: i.modal ? (0, b.jsx)(k, {
                    ...a,
                    ref: t
                }) : (0, b.jsx)(L, {
                    ...a,
                    ref: t
                })
            })
        });
    I.displayName = A;
    var T = (0, p.createSlot)("PopoverContent.RemoveScroll"),
        k = r.forwardRef((e, t) => {
            let i = P(A, e.__scopePopover),
                o = r.useRef(null),
                l = (0, a.useComposedRefs)(t, o),
                s = r.useRef(!1);
            return r.useEffect(() => {
                let e = o.current;
                if (e) return (0, h.hideOthers)(e)
            }, []), (0, b.jsx)(v.RemoveScroll, {
                as: T,
                allowPinchZoom: !0,
                children: (0, b.jsx)(U, {
                    ...e,
                    ref: l,
                    trapFocus: i.open,
                    disableOutsidePointerEvents: !0,
                    onCloseAutoFocus: (0, n.composeEventHandlers)(e.onCloseAutoFocus, e => {
                        e.preventDefault(), s.current || i.triggerRef.current?.focus()
                    }),
                    onPointerDownOutside: (0, n.composeEventHandlers)(e.onPointerDownOutside, e => {
                        let t = e.detail.originalEvent,
                            r = 0 === t.button && !0 === t.ctrlKey;
                        s.current = 2 === t.button || r
                    }, {
                        checkForDefaultPrevented: !1
                    }),
                    onFocusOutside: (0, n.composeEventHandlers)(e.onFocusOutside, e => e.preventDefault(), {
                        checkForDefaultPrevented: !1
                    })
                })
            })
        }),
        L = r.forwardRef((e, t) => {
            let n = P(A, e.__scopePopover),
                a = r.useRef(!1),
                i = r.useRef(!1);
            return (0, b.jsx)(U, {
                ...e,
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: t => {
                    e.onCloseAutoFocus?.(t), t.defaultPrevented || (a.current || n.triggerRef.current?.focus(), t.preventDefault()), a.current = !1, i.current = !1
                },
                onInteractOutside: t => {
                    e.onInteractOutside?.(t), t.defaultPrevented || (a.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                    let r = t.target;
                    n.triggerRef.current?.contains(r) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                }
            })
        }),
        U = r.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                trapFocus: n,
                onOpenAutoFocus: a,
                onCloseAutoFocus: i,
                disableOutsidePointerEvents: u,
                onEscapeKeyDown: c,
                onPointerDownOutside: f,
                onFocusOutside: m,
                onInteractOutside: p,
                ...g
            } = e, h = P(A, r), v = E(r);
            return (0, l.useFocusGuards)(), (0, b.jsx)(s.FocusScope, {
                asChild: !0,
                loop: !0,
                trapped: n,
                onMountAutoFocus: a,
                onUnmountAutoFocus: i,
                children: (0, b.jsx)(o.DismissableLayer, {
                    asChild: !0,
                    disableOutsidePointerEvents: u,
                    onInteractOutside: p,
                    onEscapeKeyDown: c,
                    onPointerDownOutside: f,
                    onFocusOutside: m,
                    onDismiss: () => h.onOpenChange(!1),
                    children: (0, b.jsx)(d.Content, {
                        "data-state": $(h.open),
                        role: "dialog",
                        id: h.contentId,
                        ...v,
                        ...g,
                        ref: t,
                        style: {
                            ...g.style,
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
        z = "PopoverClose",
        F = r.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                ...a
            } = e, i = P(z, r);
            return (0, b.jsx)(m.Primitive.button, {
                type: "button",
                ...a,
                ref: t,
                onClick: (0, n.composeEventHandlers)(e.onClick, () => i.onOpenChange(!1))
            })
        });

    function $(e) {
        return e ? "open" : "closed"
    }
    F.displayName = z, r.forwardRef((e, t) => {
        let {
            __scopePopover: r,
            ...n
        } = e, a = E(r);
        return (0, b.jsx)(d.Arrow, {
            ...a,
            ...n,
            ref: t
        })
    }).displayName = "PopoverArrow";
    let B = e => {
        let t = window.matchMedia?.("(pointer: coarse)")?.matches ?? !1,
            r = document.activeElement?.matches(":focus-visible");
        if (t && !r) return void e.preventDefault();
        let n = e.currentTarget?.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
        n && (e.preventDefault(), n.focus())
    };
    e.s(["Popover", 0, function(e) {
        let {
            open: t,
            defaultOpen: n,
            onOpenChange: a,
            children: i
        } = e;
        return r.createElement(C, {
            open: t,
            defaultOpen: n,
            onOpenChange: a
        }, i)
    }, "PopoverClose", 0, function(e) {
        let {
            children: t,
            ...n
        } = e;
        return r.createElement(F, n, t)
    }, "PopoverContent", 0, function(e) {
        let {
            side: n = "bottom",
            align: a = "center",
            sideOffset: i = 4,
            className: o,
            children: l,
            ariaLabel: s,
            onOpenAutoFocus: u,
            ...d
        } = e;
        return r.createElement(D, null, r.createElement(I, {
            side: n,
            align: a,
            sideOffset: i,
            ...d,
            "aria-label": s ?? d["aria-label"],
            onOpenAutoFocus: u ?? B,
            className: (0, t.default)("foundation-web-portal-zindex", o)
        }, l))
    }, "PopoverTrigger", 0, function(e) {
        let {
            asChild: t,
            disabled: n,
            className: a,
            children: i
        } = e;
        return r.createElement(j, {
            asChild: t,
            disabled: n,
            className: a
        }, i)
    }], 219617)
}, 813537, e => {
    "use strict";
    var t = e.i(744420),
        r = e.i(371847),
        n = e.i(745911),
        a = r["use".trim()],
        i = e.i(254351),
        o = e.i(730828),
        l = e.i(484912),
        s = e.i(809804),
        u = e.i(674123),
        d = e.i(880983);
    let c = function(e) {
        let {
            Link: d,
            config: c,
            getPathname: f,
            ...m
        } = function(e, n) {
            var u, d, c;
            let f = {
                    ...u = n || {},
                    localePrefix: "object" == typeof(c = u.localePrefix) ? c : {
                        mode: c || "always"
                    },
                    localeCookie: !!((d = u.localeCookie) ?? 1) && {
                        name: "NEXT_LOCALE",
                        sameSite: "lax",
                        ..."object" == typeof d && d
                    },
                    localeDetection: u.localeDetection ?? !0,
                    alternateLinks: u.alternateLinks ?? !0
                },
                m = f.pathnames,
                p = (0, r.forwardRef)(function(t, r) {
                    let n, l, {
                        href: u,
                        locale: d,
                        ...c
                    } = t;
                    "object" == typeof u ? (n = u.pathname, l = u.params) : n = u;
                    let p = (0, i.isLocalizableHref)(u),
                        h = e(),
                        v = (0, i.isPromise)(h) ? a(h) : h,
                        b = p ? g({
                            locale: d || v,
                            href: null == m ? n : {
                                pathname: n,
                                params: l
                            },
                            forcePrefix: null != d || void 0
                        }) : n;
                    return (0, s.jsx)(o.default, {
                        ref: r,
                        href: "object" == typeof u ? {
                            ...u,
                            pathname: b
                        } : b,
                        locale: d,
                        localeCookie: f.localeCookie,
                        ...c
                    })
                });

            function g(e) {
                let t, {
                    forcePrefix: r,
                    href: n,
                    locale: a
                } = e;
                return null == m ? "object" == typeof n ? (t = n.pathname, n.query && (t += (0, l.serializeSearchParams)(n.query))) : t = n : t = (0, l.compileLocalizedPathname)({
                    locale: a,
                    ...(0, l.normalizeNameOrNameWithParams)(n),
                    pathnames: f.pathnames
                }), (0, l.applyPathnamePrefix)(t, a, f, r)
            }

            function h(e) {
                return function(t) {
                    for (var r = arguments.length, n = Array(r > 1 ? r - 1 : 0), a = 1; a < r; a++) n[a - 1] = arguments[a];
                    return e(g(t), ...n)
                }
            }
            return {
                config: f,
                Link: p,
                redirect: h(t.redirect),
                permanentRedirect: h(t.permanentRedirect),
                getPathname: g
            }
        }(n.useLocale, e);
        return {
            ...m,
            Link: d,
            usePathname: function() {
                let e, a, o = (e = (0, t.usePathname)(), a = (0, n.useLocale)(), (0, r.useMemo)(() => {
                        if (!e) return e;
                        let t = e,
                            r = (0, i.getLocalePrefix)(a, c.localePrefix);
                        if ((0, i.hasPathnamePrefixed)(r, e)) t = (0, i.unprefixPathname)(e, r);
                        else if ("never" !== c.localePrefix.mode && c.localePrefix.prefixes) {
                            let r = (0, i.getLocaleAsPrefix)(a);
                            (0, i.hasPathnamePrefixed)(r, e) && (t = (0, i.unprefixPathname)(e, r))
                        }
                        return t
                    }, [c.localePrefix, a, e])),
                    s = (0, n.useLocale)();
                return (0, r.useMemo)(() => o && c.pathnames ? (0, l.getRoute)(s, o, c.pathnames) : o, [s, o])
            },
            useRouter: function() {
                let e = (0, t.useRouter)(),
                    a = (0, n.useLocale)(),
                    i = (0, t.usePathname)();
                return (0, r.useMemo)(() => {
                    function t(e) {
                        return function(t, r) {
                            let {
                                locale: n,
                                ...o
                            } = r || {}, l = [f({
                                href: t,
                                locale: n || a,
                                forcePrefix: null != n || void 0
                            })];
                            Object.keys(o).length > 0 && l.push(o), (0, u.default)(c.localeCookie, i, a, n), e(...l)
                        }
                    }
                    return {
                        ...e,
                        push: t(e.push),
                        replace: t(e.replace),
                        prefetch: t(e.prefetch)
                    }
                }, [a, i, e])
            },
            getPathname: f
        }
    }({
        locales: d.locales,
        defaultLocale: d.defaultLocale,
        localePrefix: {
            mode: "as-needed",
            prefixes: Object.fromEntries([...d.locales.map(e => [e, " "]), [d.defaultLocale, `/${d.defaultLanguage}`], ...Object.entries(d.urlLocalePrefixToLanguage).map(e => {
                let [t, r] = e;
                return [t, `/${r}`]
            })])
        },
        localeDetection: !1,
        localeCookie: !1,
        alternateLinks: !1
    });
    e.s(["Nav", 0, c], 813537)
}, 326602, e => {
    "use strict";
    var t = e.i(587541),
        r = e.i(851460);
    e.s(["intoUrl", 0, e => {
        if (e instanceof t.Url) return e.href;
        if ("string" == typeof e) return e;
        let {
            path: n,
            searchParams: a,
            fragment: i
        } = e, o = null == a ? "" : r.UrlSearchParams.new(a).toString(), l = "" === o ? "" : `?${o}`, s = i ? i.startsWith("#") ? i : `#${i}` : "";
        return `${n}${l}${s}`
    }])
}, 784859, e => {
    "use strict";
    let t = void 0 === globalThis.window,
        r = void 0 !== globalThis.window;
    e.s(["isClient", 0, r, "isServer", 0, t])
}, 931070, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(744420),
        n = e.i(851460),
        a = e.i(326602),
        i = e.i(813537),
        o = e.i(784859);
    let l = () => o.isServer ? "" : window.location.hash;
    e.s(["useFragment", 0, () => {
        let [e, r] = (0, t.useState)(l());
        return (0, t.useEffect)(() => {
            let e = () => {
                r(l())
            };
            return window.addEventListener("hashchange", e), window.addEventListener("popstate", e), () => {
                window.removeEventListener("hashchange", e), window.removeEventListener("popstate", e)
            }
        }), e
    }, "usePath", 0, () => i.Nav.usePathname(), "useRouter", 0, () => {
        let e = i.Nav.useRouter();
        return (0, t.useMemo)(() => ({
            back: () => {
                e.back()
            },
            forward: () => {
                e.forward()
            },
            refresh: () => {
                e.refresh()
            },
            push: (t, r) => {
                e.push((0, a.intoUrl)(t), r)
            },
            replace: (t, r) => {
                e.replace((0, a.intoUrl)(t), r)
            },
            prefetch: (t, r) => {
                e.prefetch((0, a.intoUrl)(t), r)
            }
        }), [e])
    }, "useSearchParams", 0, () => n.UrlSearchParams.fromURLSearchParams((0, r.useSearchParams)()), "useUnsanitizedSearchParams", 0, () => n.UrlSearchParams.fromURLSearchParams((0, r.useSearchParams)(), !1)], 931070)
}, 424333, e => {
    "use strict";
    var t = e.i(371847);
    let r = 0;
    e.s(["default", 0, function() {
        let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "«r",
            n = (0, t.useRef)();
        return n.current || (r += 1, n.current = `${e}${r}`), n.current
    }])
}, 570391, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(18731);
    e.s(["useSize", 0, function(e) {
        let [n, a] = t.useState(void 0);
        return (0, r.useLayoutEffect)(() => {
            if (e) {
                a({
                    width: e.offsetWidth,
                    height: e.offsetHeight
                });
                let t = new ResizeObserver(t => {
                    let r, n;
                    if (!Array.isArray(t) || !t.length) return;
                    let i = t[0];
                    if ("borderBoxSize" in i) {
                        let e = i.borderBoxSize,
                            t = Array.isArray(e) ? e[0] : e;
                        r = t.inlineSize, n = t.blockSize
                    } else r = e.offsetWidth, n = e.offsetHeight;
                    a({
                        width: r,
                        height: n
                    })
                });
                return t.observe(e, {
                    box: "border-box"
                }), () => t.unobserve(e)
            }
            a(void 0)
        }, [e]), n
    }])
}, 655010, 468396, e => {
    "use strict";
    var t = e.i(959491),
        r = e.i(654902),
        n = e.i(371847);
    e.s(["LabelTooltip", 0, e => {
        let {
            title: a,
            description: i,
            position: o = "top-center"
        } = e;
        return n.default.createElement(r.Tooltip, {
            position: o,
            title: a,
            description: i
        }, n.default.createElement(r.TooltipTrigger, {
            asChild: !0
        }, n.default.createElement("span", {
            role: "button",
            tabIndex: 0,
            "aria-label": a,
            className: "flex items-center content-muted",
            "data-testid": "label-tooltip-trigger"
        }, n.default.createElement(t.Icon, {
            name: "icon-regular-circle-i",
            size: "Small"
        }))))
    }], 655010), e.s(["INPUT_BACKGROUND_BY_VARIANT", 0, {
        Standard: "bg-none",
        Contrast: "bg-shift-200",
        Utility: "bg-none"
    }, "INPUT_STROKE_BY_VARIANT", 0, {
        Standard: "stroke-standard",
        Contrast: "stroke-none",
        Utility: "stroke-none"
    }, "INPUT_VARIANTS", 0, ["Standard", "Contrast", "Utility"]], 468396)
}, 736536, 119300, e => {
    "use strict";
    let t = {
        MountSearchLanding: "MountSearchLanding",
        ShowSearchLanding: "ShowSearchLanding",
        UpdateSearchSessionInfo: "UpdateSearchSessionInfo",
        SetSearchLandingHasContent: "SetSearchLandingHasContent"
    };
    e.s(["ModalEvent", 0, t], 119300), e.s(["default", 0, {
        ModalEvent: t,
        mountSearchLanding: function() {
            return new Promise(() => {
                let e = new CustomEvent(t.MountSearchLanding, {
                    detail: {}
                });
                window.dispatchEvent(e)
            })
        },
        showSearchLanding: function(e) {
            return new Promise(() => {
                let r = new CustomEvent(t.ShowSearchLanding, {
                    detail: {
                        sessionInfo: e
                    }
                });
                window.dispatchEvent(r)
            })
        },
        updateSessionInfo: function(e) {
            return new Promise(() => {
                let r = new CustomEvent(t.UpdateSearchSessionInfo, {
                    detail: {
                        sessionInfo: e
                    }
                });
                window.dispatchEvent(r)
            })
        },
        setSearchLandingHasContent: function() {
            return new Promise(() => {
                let e = new CustomEvent(t.SetSearchLandingHasContent, {});
                window.dispatchEvent(e)
            })
        }
    }], 736536)
}, 418568, e => {
    "use strict";
    var t = e.i(646424),
        r = e.i(519003);
    e.i(350223);
    var n = e.i(874296);
    let a = n.object({
        gpcVersion: n.number(),
        cooldownPeriodInMs: n.number(),
        cooldownPeriodFuzzyInMs: n.number()
    });
    e.s(["getGlobalPrivacyControlPolicy", 0, () => t.get((0, r.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/user-settings-global-privacy-control-policy"), a), "postGlobalPrivacyControl", 0, () => t.postUntyped((0, r.getPageBaseUrls)().apiGateway.withPath("/user-settings-api/v1/user-settings/gpc"), "", {
        credentials: "include"
    })], 418568)
}, 233971, e => {
    "use strict";
    var t = e.i(360702),
        r = e.i(646424),
        n = e.i(519003),
        a = e.i(418568);
    e.s(["getIsYourPrivacyChoicesModalEnabled", 0, () => r.getUntyped((0, n.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/footer-ui"), {
        credentials: "include"
    }).map(e => null != e && "object" == typeof e && !Array.isArray(e) && !0 === e.IsPrivacyChoiceModalEnabled), "getModalData", 0, e => {
        let i = !0 === window.navigator.globalPrivacyControl;
        return null == e ? (0, t.okAsync)({
            isGpcEnabled: i,
            canUserManageAdsSettings: !1,
            isAdsSellShareDataEnabled: !1
        }) : (0, a.postGlobalPrivacyControl)().andThen(() => {
            let e;
            return t.AsyncResult.all([r.getUntyped((0, n.getPageBaseUrls)().apiGateway.withPath("/user-settings-api/v1/user-settings"), {
                credentials: "include"
            }).map(e => null != e && "object" == typeof e && !Array.isArray(e) && "Enabled" === e.allowSellShareData), (e = (0, n.getPageBaseUrls)().apiGateway.withPath("/access-management/v1/upsell-feature-access").withSearchParams({
                namespace: "account_management/UserSettingsPolicy",
                featureName: "ShouldShowAdsSettings"
            }), r.getUntyped(e, {
                credentials: "include"
            }).map(e => null != e && "object" == typeof e && !Array.isArray(e) && "Granted" === e.access))]).map(e => {
                let [t, r] = e;
                return {
                    isGpcEnabled: i,
                    canUserManageAdsSettings: r,
                    isAdsSellShareDataEnabled: t
                }
            })
        })
    }])
}]);

//# debugId=c8286536-23e8-1874-6e07-0e1fe0665822
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/1713y8zh0os~s.js.map