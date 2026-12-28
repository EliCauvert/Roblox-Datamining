;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "baecdc40-0ece-4bdc-8aa0-190f145c7720")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 407175, e => {
    e.q("https://www-assets.roblox.com/_next/static/media/privacyChoices.107knwhsvo2xp.webp")
}, 559659, e => {
    "use strict";
    var t = e.i(160963),
        r = e.i(214147),
        a = e.i(635668);
    let n = [],
        i = !1,
        o = !1;

    function s() {
        let e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
        for (let t of n) t(e)
    }
    e.s(["createFireTelemetryHistogram", 0, function(e, l) {
        let u, c = l.flushIntervalMs ?? 5e3;

        function d(e, t) {
            if (l.onError) try {
                l.onError(e, t)
            } catch (r) {
                console.error(e, t, r)
            } else console.error(e, t)
        }
        if (!(0, r.isValidIdentifier)(e)) return d(`@rbx/web-telemetry: invalid featureName "${e}"`, {
            name: e
        }), () => {};
        if (!(0, a.hasBigInt)()) return () => {};
        let m = new Map;

        function f() {
            let r = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
            if (0 !== m.size) try {
                let e, a, n, i, s;
                e = m, m = new Map, a = BigInt(Date.now()), n = Array.from(e.values(), e => {
                    let {
                        bucketIndices: t,
                        countsInBuckets: r
                    } = function(e) {
                        let t = [],
                            r = [];
                        for (let [a, n] of e) n > 0 && (t.push(a), r.push(BigInt(n)));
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
                        timestampMs: a,
                        attributes: e.attributes
                    }
                }), i = BigInt(1), s = "u" > typeof crypto && "function" == typeof crypto.randomUUID ? crypto.randomUUID() : `web-telemetry-${Date.now()}-${Math.random().toString(16).slice(2)}`, r || o || "u" > typeof document && "hidden" === document.visibilityState ? (0, t.sendHistogramBatchSync)(n, a, i, s) : (0, t.sendHistogramBatch)(n, a, i, s)
            } catch (t) {
                d(`@rbx/web-telemetry: failed to send histograms: ${String(t)}`, {
                    name: e
                })
            }
        }
        return n.push(f), i || ("u" > typeof document && document.addEventListener("visibilitychange", () => {
                "hidden" === document.visibilityState && s()
            }), window.addEventListener("beforeunload", () => {
                o = !0, s()
            }), i = !0),
            function(t, a, n) {
                let i = `${e}_${t}`;
                if (! function(e, t) {
                        if (!(0, r.isValidIdentifier)(e)) return !1;
                        if (t) {
                            for (let e of Object.keys(t))
                                if (!(0, r.isValidIdentifier)(e)) return !1
                        }
                        return !0
                    }(i, a)) return void d("@rbx/web-telemetry: invalid event name or attribute key", {
                    name: t
                });
                let o = n ?? 0;
                if (!Number.isFinite(o)) return void d("@rbx/web-telemetry: value must be a finite number", {
                    name: t
                });
                let s = a && Object.keys(a).length > 0 ? a : void 0,
                    l = function(e, t) {
                        if (!t || 0 === Object.keys(t).length) return e;
                        let r = Object.keys(t).sort().map(e => `${e}=${t[e]}`).join("&");
                        return `${e}|${r}`
                    }(i, s),
                    p = m.get(l);
                p || (p = {
                    name: i,
                    attributes: s,
                    sum: 0,
                    count: 0,
                    bucketCounts: new Map
                }, m.set(l, p)), p.sum += o, p.count += 1;
                let h = function(e) {
                    if (e <= 0) return -1;
                    if (e < 1e-4) return 1;
                    if (e > 1e11) return 272;
                    let t = Math.log10(e),
                        r = Math.floor((t - -4) * 18);
                    return 1e-9 > Math.abs((t - -4) * 18 - r) && r > 0 && (r -= 1), r + 2
                }(o);
                p.bucketCounts.set(h, (p.bucketCounts.get(h) ?? 0) + 1),
                    function e() {
                        void 0 === u && (u = setTimeout(() => {
                            u = void 0, f(), m.size > 0 && e()
                        }, c))
                    }()
            }
    }, "flushTelemetryHistograms", 0, function() {
        s(!0)
    }])
}, 663373, e => {
    "use strict";
    var t = e.i(242102),
        r = e.i(396672),
        a = e.i(433422),
        n = e.i(7284),
        i = e.i(371847);
    let o = (0, i.forwardRef)((e, o) => {
        let {
            title: s,
            icon: l,
            actionLabel: u,
            onAction: c,
            actions: d,
            onClose: m,
            closeIconAriaLabel: f = "Dismiss snackbar",
            shouldAutoDismiss: p,
            autoDismissDurationMs: h,
            className: g,
            ...v
        } = e, [b, y] = (0, i.useState)("enter"), w = (0, i.useRef)(void 0), S = (0, i.useRef)(void 0), P = (0, i.useRef)(void 0), E = (0, i.useRef)(null), x = d ?? (u && c && i.default.createElement(r.Button, {
            size: "Small",
            variant: "Utility",
            className: "content-inverse-emphasis",
            onClick: c,
            ref: E
        }, u)), C = !!x, _ = s.length > 80, O = p ?? !0, I = 4e3;
        C && (I = _ ? 1e4 : 7e3);
        let A = h ?? I,
            R = (0, i.useCallback)(() => {
                "exit" !== b && (y("exit"), void 0 !== S.current && (window.clearTimeout(S.current), S.current = void 0), P.current = window.setTimeout(() => {
                    m?.()
                }, 150))
            }, [m, b]);
        (0, i.useEffect)(() => (w.current = window.requestAnimationFrame(() => {
            y("idle")
        }), () => {
            void 0 !== w.current && window.cancelAnimationFrame(w.current)
        }), []), (0, i.useEffect)(() => {
            void 0 !== S.current && (window.clearTimeout(S.current), S.current = void 0), O && "exit" !== b && (S.current = window.setTimeout(() => {
                R()
            }, A))
        }, [A, O, b, R]), (0, i.useEffect)(() => {
            C && E.current?.focus()
        }, [C]), (0, i.useEffect)(() => () => {
            void 0 !== S.current && window.clearTimeout(S.current), void 0 !== P.current && window.clearTimeout(P.current), void 0 !== w.current && window.cancelAnimationFrame(w.current)
        }, []);
        let k = {
                position: "fixed",
                left: "50%",
                bottom: "max(var(--padding-xxlarge, 32px), env(safe-area-inset-bottom))",
                transform: `translate(-50%, ${"idle"===b?"0":"120%"})`,
                zIndex: "var(--foundation-portal-zindex, 9999)"
            },
            M = v.style ? {
                ...k,
                ...v.style
            } : k;
        return i.default.createElement("div", {
            ref: o,
            role: "status",
            "aria-live": "polite",
            className: (0, n.default)("flex items-center gap-xxlarge radius-medium shadow-transient-low bg-inverse-surface-0 padding-x-medium padding-y-medium stroke-standard shrink-0", "max-width-[480px] min-height-[48px]", "min-width-[min(100%-max(2_*_var(--margin-small),env(safe-area-inset-left)+env(safe-area-inset-right)),393px)]", "foundation-web-portal-zindex pointer-events-auto", "exit" === b ? "ease-standard-in" : "ease-standard-out", g),
            style: {
                ...M,
                transitionDuration: `${"exit"===b?150:200}ms`,
                transitionProperty: "transform"
            },
            ...v
        }, i.default.createElement("div", {
            className: "flex items-center gap-medium grow-1 basis-0 min-h-[40px]"
        }, l && i.default.createElement(t.Icon, {
            name: l,
            size: "Small",
            className: "shrink-0 content-inverse-emphasis"
        }), i.default.createElement("div", {
            className: "grow-1 basis-0 text-caption-large content-inverse-emphasis text-truncate-end"
        }, s)), i.default.createElement("div", {
            className: "flex items-center justify-end gap-small shrink-0"
        }, x, m && i.default.createElement(a.CloseAffordance, {
            variant: "Utility",
            size: "Small",
            isCircular: !0,
            className: "content-inverse-emphasis",
            "aria-label": f,
            onClick: R
        })))
    });
    e.s(["Snackbar", 0, o])
}, 351853, (e, t, r) => {
    var a = 0 / 0,
        n = /^\s+|\s+$/g,
        i = /^[-+]0x[0-9a-f]+$/i,
        o = /^0b[01]+$/i,
        s = /^0o[0-7]+$/i,
        l = parseInt,
        u = e.g && e.g.Object === Object && e.g,
        c = "object" == typeof self && self && self.Object === Object && self,
        d = u || c || Function("return this")(),
        m = Object.prototype.toString,
        f = Math.max,
        p = Math.min,
        h = function() {
            return d.Date.now()
        };

    function g(e) {
        var t = typeof e;
        return !!e && ("object" == t || "function" == t)
    }

    function v(e) {
        if ("number" == typeof e) return e;
        if ("symbol" == typeof(t = e) || t && "object" == typeof t && "[object Symbol]" == m.call(t)) return a;
        if (g(e)) {
            var t, r = "function" == typeof e.valueOf ? e.valueOf() : e;
            e = g(r) ? r + "" : r
        }
        if ("string" != typeof e) return 0 === e ? e : +e;
        e = e.replace(n, "");
        var u = o.test(e);
        return u || s.test(e) ? l(e.slice(2), u ? 2 : 8) : i.test(e) ? a : +e
    }
    t.exports = function(e, t, r) {
        var a, n, i, o, s, l, u = 0,
            c = !1,
            d = !1,
            m = !0;
        if ("function" != typeof e) throw TypeError("Expected a function");

        function b(t) {
            var r = a,
                i = n;
            return a = n = void 0, u = t, o = e.apply(i, r)
        }

        function y(e) {
            var r = e - l,
                a = e - u;
            return void 0 === l || r >= t || r < 0 || d && a >= i
        }

        function w() {
            var e, r, a, n = h();
            if (y(n)) return S(n);
            s = setTimeout(w, (e = n - l, r = n - u, a = t - e, d ? p(a, i - r) : a))
        }

        function S(e) {
            return (s = void 0, m && a) ? b(e) : (a = n = void 0, o)
        }

        function P() {
            var e, r = h(),
                i = y(r);
            if (a = arguments, n = this, l = r, i) {
                if (void 0 === s) return u = e = l, s = setTimeout(w, t), c ? b(e) : o;
                if (d) return s = setTimeout(w, t), b(l)
            }
            return void 0 === s && (s = setTimeout(w, t)), o
        }
        return t = v(t) || 0, g(r) && (c = !!r.leading, i = (d = "maxWait" in r) ? f(v(r.maxWait) || 0, t) : i, m = "trailing" in r ? !!r.trailing : m), P.cancel = function() {
            void 0 !== s && clearTimeout(s), u = 0, a = l = n = s = void 0
        }, P.flush = function() {
            return void 0 === s ? o : S(h())
        }, P
    }
}, 250646, e => {
    "use strict";
    var t = e.i(371847);
    e.i(351853);
    var r = "u" > typeof window ? t.useLayoutEffect : t.useEffect,
        a = "u" < typeof window;
    e.s(["useMediaQuery", 0, function(e) {
        let {
            defaultValue: n = !1,
            initializeWithValue: i = !0
        } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, o = e => a ? n : window.matchMedia(e).matches, [s, l] = (0, t.useState)(() => i ? o(e) : n);

        function u() {
            l(o(e))
        }
        return r(() => {
            let t = window.matchMedia(e);
            return u(), t.addListener ? t.addListener(u) : t.addEventListener("change", u), () => {
                t.removeListener ? t.removeListener(u) : t.removeEventListener("change", u)
            }
        }, [e]), s
    }])
}, 635134, e => {
    "use strict";
    var t = e.i(213815),
        r = e.i(652032),
        a = e.i(7284),
        n = e.i(371847),
        i = e.i(493739);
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
        l = {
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
        d = {
            Emphasis: "bg-action-emphasis",
            Standard: "bg-action-standard",
            Alert: "bg-action-standard",
            Utility: "bg-shift-300",
            OverMedia: "bg-over-media-0"
        },
        m = {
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
        f = {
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
        p = (0, n.forwardRef)((e, p) => {
            let h, {
                className: g,
                icon: v,
                ariaLabel: b,
                isDisabled: y = !1,
                isCircular: w = !1,
                isSelected: S = !1,
                size: P = "Large",
                variant: E = "Emphasis",
                iconColor: x = "Default",
                asChild: C,
                children: _,
                ...O
            } = e;
            h = y ? c[E] : S ? d[E] : u[E];
            let I = (0, a.default)("foundation-web-icon-button", y ? r.disabledOpacity : [t.interactable, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", o[P], l[P][w ? "circular" : "square"], h, g),
                A = n.default.createElement(n.default.Fragment, null, n.default.createElement(t.StateLayer, null), n.default.createElement("span", {
                    className: (0, a.default)("icon", v, s[P], y ? f[x][E] : m[x][E])
                }));
            if (C) {
                let {
                    as: e,
                    ...t
                } = O, r = n.default.Children.only(_);
                return n.default.createElement(i.Slot, {
                    ref: p,
                    ...t,
                    className: I,
                    "aria-label": b,
                    "aria-disabled": y || void 0
                }, n.default.cloneElement(r, {}, A))
            }
            if ("a" === O.as) {
                let {
                    as: e,
                    href: t,
                    ...r
                } = O;
                return n.default.createElement("a", {
                    ref: p,
                    ...r,
                    "aria-label": b,
                    "aria-disabled": y,
                    href: y ? void 0 : t,
                    className: I
                }, A)
            }
            let {
                as: R,
                ...k
            } = O;
            return n.default.createElement("button", {
                ref: p,
                type: "button",
                ...k,
                "aria-label": b,
                disabled: y,
                className: I
            }, A)
        });
    e.s(["IconButton", 0, p])
}, 929214, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847),
        a = e.i(775453),
        n = e.i(922353),
        i = e.i(9413),
        o = e.i(783660),
        s = e.i(634918),
        l = e.i(721988),
        u = e.i(411207),
        c = e.i(555876),
        d = e.i(199794),
        m = e.i(389784),
        f = e.i(158051),
        p = e.i(178511),
        h = e.i(584537),
        g = e.i(73772),
        v = e.i(700312),
        b = e.i(809804),
        y = "Popover",
        [w, S] = (0, i.createContextScope)(y, [c.createPopperScope]),
        P = (0, c.createPopperScope)(),
        [E, x] = w(y),
        C = e => {
            let {
                __scopePopover: t,
                children: a,
                open: n,
                defaultOpen: i,
                onOpenChange: o,
                modal: s = !1
            } = e, l = P(t), d = r.useRef(null), [m, f] = r.useState(!1), [p = !1, g] = (0, h.useControllableState)({
                prop: n,
                defaultProp: i,
                onChange: o
            });
            return (0, b.jsx)(c.Root, {
                ...l,
                children: (0, b.jsx)(E, {
                    scope: t,
                    contentId: (0, u.useId)(),
                    triggerRef: d,
                    open: p,
                    onOpenChange: g,
                    onOpenToggle: r.useCallback(() => g(e => !e), [g]),
                    hasCustomAnchor: m,
                    onCustomAnchorAdd: r.useCallback(() => f(!0), []),
                    onCustomAnchorRemove: r.useCallback(() => f(!1), []),
                    modal: s,
                    children: a
                })
            })
        };
    C.displayName = y;
    var _ = "PopoverAnchor";
    r.forwardRef((e, t) => {
        let {
            __scopePopover: a,
            ...n
        } = e, i = x(_, a), o = P(a), {
            onCustomAnchorAdd: s,
            onCustomAnchorRemove: l
        } = i;
        return r.useEffect(() => (s(), () => l()), [s, l]), (0, b.jsx)(c.Anchor, {
            ...o,
            ...n,
            ref: t
        })
    }).displayName = _;
    var O = "PopoverTrigger",
        I = r.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                ...i
            } = e, o = x(O, r), s = P(r), l = (0, n.useComposedRefs)(t, o.triggerRef), u = (0, b.jsx)(f.Primitive.button, {
                type: "button",
                "aria-haspopup": "dialog",
                "aria-expanded": o.open,
                "aria-controls": o.contentId,
                "data-state": F(o.open),
                ...i,
                ref: l,
                onClick: (0, a.composeEventHandlers)(e.onClick, o.onOpenToggle)
            });
            return o.hasCustomAnchor ? u : (0, b.jsx)(c.Anchor, {
                asChild: !0,
                ...s,
                children: u
            })
        });
    I.displayName = O;
    var A = "PopoverPortal",
        [R, k] = w(A, {
            forceMount: void 0
        }),
        M = e => {
            let {
                __scopePopover: t,
                forceMount: r,
                children: a,
                container: n
            } = e, i = x(A, t);
            return (0, b.jsx)(R, {
                scope: t,
                forceMount: r,
                children: (0, b.jsx)(m.Presence, {
                    present: r || i.open,
                    children: (0, b.jsx)(d.Portal, {
                        asChild: !0,
                        container: n,
                        children: a
                    })
                })
            })
        };
    M.displayName = A;
    var T = "PopoverContent",
        j = r.forwardRef((e, t) => {
            let r = k(T, e.__scopePopover),
                {
                    forceMount: a = r.forceMount,
                    ...n
                } = e,
                i = x(T, e.__scopePopover);
            return (0, b.jsx)(m.Presence, {
                present: a || i.open,
                children: i.modal ? (0, b.jsx)(N, {
                    ...n,
                    ref: t
                }) : (0, b.jsx)(L, {
                    ...n,
                    ref: t
                })
            })
        });
    j.displayName = T;
    var D = (0, p.createSlot)("PopoverContent.RemoveScroll"),
        N = r.forwardRef((e, t) => {
            let i = x(T, e.__scopePopover),
                o = r.useRef(null),
                s = (0, n.useComposedRefs)(t, o),
                l = r.useRef(!1);
            return r.useEffect(() => {
                let e = o.current;
                if (e) return (0, g.hideOthers)(e)
            }, []), (0, b.jsx)(v.RemoveScroll, {
                as: D,
                allowPinchZoom: !0,
                children: (0, b.jsx)(U, {
                    ...e,
                    ref: s,
                    trapFocus: i.open,
                    disableOutsidePointerEvents: !0,
                    onCloseAutoFocus: (0, a.composeEventHandlers)(e.onCloseAutoFocus, e => {
                        e.preventDefault(), l.current || i.triggerRef.current?.focus()
                    }),
                    onPointerDownOutside: (0, a.composeEventHandlers)(e.onPointerDownOutside, e => {
                        let t = e.detail.originalEvent,
                            r = 0 === t.button && !0 === t.ctrlKey;
                        l.current = 2 === t.button || r
                    }, {
                        checkForDefaultPrevented: !1
                    }),
                    onFocusOutside: (0, a.composeEventHandlers)(e.onFocusOutside, e => e.preventDefault(), {
                        checkForDefaultPrevented: !1
                    })
                })
            })
        }),
        L = r.forwardRef((e, t) => {
            let a = x(T, e.__scopePopover),
                n = r.useRef(!1),
                i = r.useRef(!1);
            return (0, b.jsx)(U, {
                ...e,
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: t => {
                    e.onCloseAutoFocus?.(t), t.defaultPrevented || (n.current || a.triggerRef.current?.focus(), t.preventDefault()), n.current = !1, i.current = !1
                },
                onInteractOutside: t => {
                    e.onInteractOutside?.(t), t.defaultPrevented || (n.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                    let r = t.target;
                    a.triggerRef.current?.contains(r) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                }
            })
        }),
        U = r.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                trapFocus: a,
                onOpenAutoFocus: n,
                onCloseAutoFocus: i,
                disableOutsidePointerEvents: u,
                onEscapeKeyDown: d,
                onPointerDownOutside: m,
                onFocusOutside: f,
                onInteractOutside: p,
                ...h
            } = e, g = x(T, r), v = P(r);
            return (0, s.useFocusGuards)(), (0, b.jsx)(l.FocusScope, {
                asChild: !0,
                loop: !0,
                trapped: a,
                onMountAutoFocus: n,
                onUnmountAutoFocus: i,
                children: (0, b.jsx)(o.DismissableLayer, {
                    asChild: !0,
                    disableOutsidePointerEvents: u,
                    onInteractOutside: p,
                    onEscapeKeyDown: d,
                    onPointerDownOutside: m,
                    onFocusOutside: f,
                    onDismiss: () => g.onOpenChange(!1),
                    children: (0, b.jsx)(c.Content, {
                        "data-state": F(g.open),
                        role: "dialog",
                        id: g.contentId,
                        ...v,
                        ...h,
                        ref: t,
                        style: {
                            ...h.style,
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
        $ = "PopoverClose",
        z = r.forwardRef((e, t) => {
            let {
                __scopePopover: r,
                ...n
            } = e, i = x($, r);
            return (0, b.jsx)(f.Primitive.button, {
                type: "button",
                ...n,
                ref: t,
                onClick: (0, a.composeEventHandlers)(e.onClick, () => i.onOpenChange(!1))
            })
        });

    function F(e) {
        return e ? "open" : "closed"
    }
    z.displayName = $, r.forwardRef((e, t) => {
        let {
            __scopePopover: r,
            ...a
        } = e, n = P(r);
        return (0, b.jsx)(c.Arrow, {
            ...n,
            ...a,
            ref: t
        })
    }).displayName = "PopoverArrow";
    let W = e => {
        let t = window.matchMedia?.("(pointer: coarse)")?.matches ?? !1,
            r = document.activeElement?.matches(":focus-visible");
        if (t && !r) return void e.preventDefault();
        let a = e.currentTarget?.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
        a && (e.preventDefault(), a.focus())
    };
    e.s(["Popover", 0, function(e) {
        let {
            open: t,
            defaultOpen: a,
            onOpenChange: n,
            children: i
        } = e;
        return r.createElement(C, {
            open: t,
            defaultOpen: a,
            onOpenChange: n
        }, i)
    }, "PopoverClose", 0, function(e) {
        let {
            children: t,
            ...a
        } = e;
        return r.createElement(z, a, t)
    }, "PopoverContent", 0, function(e) {
        let {
            side: a = "bottom",
            align: n = "center",
            sideOffset: i = 4,
            className: o,
            children: s,
            ariaLabel: l,
            onOpenAutoFocus: u,
            ...c
        } = e;
        return r.createElement(M, null, r.createElement(j, {
            side: a,
            align: n,
            sideOffset: i,
            ...c,
            "aria-label": l ?? c["aria-label"],
            onOpenAutoFocus: u ?? W,
            className: (0, t.default)("foundation-web-portal-zindex", o)
        }, s))
    }, "PopoverTrigger", 0, function(e) {
        let {
            asChild: t,
            disabled: a,
            className: n,
            children: i
        } = e;
        return r.createElement(I, {
            asChild: t,
            disabled: a,
            className: n
        }, i)
    }], 929214)
}, 713639, e => {
    "use strict";
    var t = e.i(745911);

    function r(e, t) {
        return function() {
            for (var e = arguments.length, r = Array(e), a = 0; a < e; a++) r[a] = arguments[a];
            try {
                return t(...r)
            } catch {
                throw Error(void 0)
            }
        }
    }
    let a = r(0, t.useTranslations),
        n = r(0, t.useFormatter);
    e.s(["useFormatter", 0, n, "useTranslations", 0, a])
}, 801827, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(713639),
        a = e.i(682877),
        n = e.i(61907);
    e.s(["useTranslations", 0, e => {
        let i = (0, r.useTranslations)((0, n.fromPeriodToColonDelimited)(e));
        return (0, t.useMemo)(() => (0, a.adaptTranslator)(i, e), [i, e])
    }, "useTranslationsInternal", 0, () => (0, r.useTranslations)()])
}, 254664, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    let a = {
            XSmall: "size-[var(--icon-size-xsmall)]",
            Small: "size-[var(--icon-size-small)]",
            Medium: "size-[var(--icon-size-medium)]",
            Large: "size-[var(--icon-size-large)]",
            XLarge: "size-[var(--icon-size-xlarge)]",
            XXLarge: "size-[var(--icon-size-xxlarge)]"
        },
        n = r.default.forwardRef((e, n) => {
            let {
                name: i,
                size: o = "Medium",
                className: s,
                children: l,
                ...u
            } = e;
            return r.default.createElement("span", {
                ref: n,
                "aria-hidden": !0,
                "data-testid": "foundation-web-icon",
                className: (0, t.default)("grow-0 shrink-0 basis-auto icon", i, a[o], s),
                ...u
            })
        });
    n.displayName = "Icon", e.s(["Icon", 0, n])
}, 213815, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    e.s(["StateLayer", 0, e => {
        let {
            className: a
        } = e;
        return r.default.createElement("div", {
            "aria-hidden": !0,
            "data-testid": "foundation-web-state-layer",
            className: (0, t.default)("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", a)
        })
    }, "interactable", 0, "relative clip group/interactable focus-visible:outline-focus disabled:outline-none"])
}, 493739, 922353, e => {
    "use strict";
    let t, r, a;
    var n = e.i(371847);

    function i(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function o() {
        for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
        return e => {
            let r = !1,
                a = t.map(t => {
                    let a = i(t, e);
                    return r || "function" != typeof a || (r = !0), a
                });
            if (r) return () => {
                for (let e = 0; e < a.length; e++) {
                    let r = a[e];
                    "function" == typeof r ? r() : i(t[e], null)
                }
            }
        }
    }
    e.s(["composeRefs", 0, o, "useComposedRefs", 0, function() {
        for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
        return n.useCallback(o(...t), t)
    }], 922353);
    var s = e.i(809804),
        l = Symbol.for("react.lazy"),
        u = n[" use ".trim().toString()];

    function c(e) {
        var t;
        return null != e && "object" == typeof e && "$$typeof" in e && e.$$typeof === l && "_payload" in e && "object" == typeof(t = e._payload) && null !== t && "then" in t
    }
    var d = ((a = n.forwardRef((e, t) => {
            let {
                children: r,
                ...a
            } = e;
            if (c(r) && "function" == typeof u && (r = u(r._payload)), n.isValidElement(r)) {
                var i;
                let e, s, l = (i = r, (s = (e = Object.getOwnPropertyDescriptor(i.props, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? i.ref : (s = (e = Object.getOwnPropertyDescriptor(i, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? i.props.ref : i.props.ref || i.ref),
                    u = function(e, t) {
                        let r = {
                            ...t
                        };
                        for (let a in t) {
                            let n = e[a],
                                i = t[a];
                            /^on[A-Z]/.test(a) ? n && i ? r[a] = function() {
                                for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                                let a = i(...t);
                                return n(...t), a
                            } : n && (r[a] = n) : "style" === a ? r[a] = {
                                ...n,
                                ...i
                            } : "className" === a && (r[a] = [n, i].filter(Boolean).join(" "))
                        }
                        return {
                            ...e,
                            ...r
                        }
                    }(a, r.props);
                return r.type !== n.Fragment && (u.ref = t ? o(t, l) : l), n.cloneElement(r, u)
            }
            return n.Children.count(r) > 1 ? n.Children.only(null) : null
        })).displayName = "Slot.SlotClone", t = a, (r = n.forwardRef((e, r) => {
            let {
                children: a,
                ...i
            } = e;
            c(a) && "function" == typeof u && (a = u(a._payload));
            let o = n.Children.toArray(a),
                l = o.find(f);
            if (l) {
                let e = l.props.children,
                    a = o.map(t => t !== l ? t : n.Children.count(e) > 1 ? n.Children.only(null) : n.isValidElement(e) ? e.props.children : null);
                return (0, s.jsx)(t, {
                    ...i,
                    ref: r,
                    children: n.isValidElement(e) ? n.cloneElement(e, void 0, a) : null
                })
            }
            return (0, s.jsx)(t, {
                ...i,
                ref: r,
                children: a
            })
        })).displayName = "Slot.Slot", r),
        m = Symbol("radix.slottable");

    function f(e) {
        return n.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === m
    }
    e.s(["Slot", 0, d], 493739)
}, 652032, e => {
    "use strict";
    e.s(["disabledOpacity", 0, "opacity-[0.5]"])
}, 965707, e => {
    "use strict";
    var t = e.i(213815),
        r = e.i(652032),
        a = e.i(371847);
    let n = e => {
        let {
            width: t,
            height: r
        } = e;
        return a.default.createElement("svg", {
            className: "foundation-web-loading-spinner",
            width: t,
            height: r,
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, a.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            fill: "currentColor",
            d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
        }))
    };
    var i = e.i(254664),
        o = e.i(7284),
        s = e.i(493739);
    let l = {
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
        c = {
            Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-alert", "content-action-alert"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        d = {
            Emphasis: ["bg-action-standard", "content-action-standard"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-standard", "content-action-standard"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-standard", "content-action-standard"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        m = (0, a.forwardRef)((e, m) => {
            let {
                children: f,
                className: p,
                style: h,
                isDisabled: g = !1,
                isLoading: v = !1,
                icon: b,
                size: y = "Large",
                variant: w = "Emphasis",
                asChild: S,
                ...P
            } = e, E = (0, o.default)("foundation-web-button", g ? r.disabledOpacity : [t.interactable, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", u[y], g ? d[w] : c[w], p), x = {
                textDecoration: "none",
                ...h
            }, C = e => a.default.createElement(a.default.Fragment, null, a.default.createElement(t.StateLayer, null), v && a.default.createElement("div", {
                "aria-hidden": "true",
                className: "absolute flex"
            }, a.default.createElement(n, {
                width: l[y],
                height: l[y]
            })), a.default.createElement("span", {
                className: (0, o.default)("flex items-center min-width-0", "Large" === y || "Medium" === y ? "gap-small" : "gap-xsmall", v && "invisible")
            }, b && a.default.createElement(i.Icon, {
                name: b,
                size: y
            }), a.default.createElement("span", {
                className: "padding-y-xsmall text-truncate-end text-no-wrap"
            }, e)));
            if (S) {
                let {
                    as: e,
                    ...t
                } = P, r = a.default.Children.only(f);
                return a.default.createElement(s.Slot, {
                    ref: m,
                    ...t,
                    className: E,
                    style: x,
                    "aria-disabled": g || void 0
                }, a.default.cloneElement(r, {}, C(r.props.children)))
            }
            if ("a" === P.as) {
                let {
                    as: e,
                    href: t,
                    ...r
                } = P;
                return a.default.createElement("a", {
                    ref: m,
                    ...r,
                    "aria-disabled": g,
                    href: g ? void 0 : t,
                    className: E,
                    style: x
                }, C(f))
            }
            let {
                as: _,
                ...O
            } = P;
            return a.default.createElement("button", {
                ref: m,
                type: "button",
                ...O,
                disabled: g,
                className: E,
                style: x
            }, C(f))
        });
    e.s(["Button", 0, m], 965707)
}, 389784, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(922353),
        a = e.i(18731),
        n = e => {
            var n;
            let o, s, {
                    present: l,
                    children: u
                } = e,
                c = function(e) {
                    var r, n;
                    let [o, s] = t.useState(), l = t.useRef({}), u = t.useRef(e), c = t.useRef("none"), [d, m] = (r = e ? "mounted" : "unmounted", n = {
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
                    }, t.useReducer((e, t) => n[e][t] ?? e, r));
                    return t.useEffect(() => {
                        let e = i(l.current);
                        c.current = "mounted" === d ? e : "none"
                    }, [d]), (0, a.useLayoutEffect)(() => {
                        let t = l.current,
                            r = u.current;
                        if (r !== e) {
                            let a = c.current,
                                n = i(t);
                            e ? m("MOUNT") : "none" === n || t?.display === "none" ? m("UNMOUNT") : r && a !== n ? m("ANIMATION_OUT") : m("UNMOUNT"), u.current = e
                        }
                    }, [e, m]), (0, a.useLayoutEffect)(() => {
                        if (o) {
                            let e, t = o.ownerDocument.defaultView ?? window,
                                r = r => {
                                    let a = i(l.current).includes(r.animationName);
                                    if (r.target === o && a && (m("ANIMATION_END"), !u.current)) {
                                        let r = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", e = t.setTimeout(() => {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = r)
                                        })
                                    }
                                },
                                a = e => {
                                    e.target === o && (c.current = i(l.current))
                                };
                            return o.addEventListener("animationstart", a), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r), () => {
                                t.clearTimeout(e), o.removeEventListener("animationstart", a), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                            }
                        }
                        m("ANIMATION_END")
                    }, [o, m]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: t.useCallback(e => {
                            e && (l.current = getComputedStyle(e)), s(e)
                        }, [])
                    }
                }(l),
                d = "function" == typeof u ? u({
                    present: c.isPresent
                }) : t.Children.only(u),
                m = (0, r.useComposedRefs)(c.ref, (n = d, (s = (o = Object.getOwnPropertyDescriptor(n.props, "ref")?.get) && "isReactWarning" in o && o.isReactWarning) ? n.ref : (s = (o = Object.getOwnPropertyDescriptor(n, "ref")?.get) && "isReactWarning" in o && o.isReactWarning) ? n.props.ref : n.props.ref || n.ref));
            return "function" == typeof u || c.isPresent ? t.cloneElement(d, {
                ref: m
            }) : null
        };

    function i(e) {
        return e?.animationName || "none"
    }
    n.displayName = "Presence", e.s(["Presence", 0, n])
}, 630568, e => {
    "use strict";
    var t = e.i(213815),
        r = e.i(254664),
        a = e.i(7284),
        n = e.i(371847);
    let i = {
            Small: "padding-xsmall",
            Medium: "padding-small",
            Large: "padding-small"
        },
        o = {
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-100"
        };
    e.s(["CloseAffordance", 0, e => {
        let {
            variant: s,
            size: l,
            isCircular: u,
            className: c,
            ...d
        } = e;
        return n.default.createElement("button", {
            type: "button",
            className: (0, a.default)("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", t.interactable, o[s], i[l], u && "radius-circle", c),
            ...d
        }, n.default.createElement(t.StateLayer, null), n.default.createElement(r.Icon, {
            name: "icon-regular-x",
            size: l
        }))
    }])
}, 587312, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(285565),
        a = e.i(809804),
        n = Object.freeze({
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
        i = t.forwardRef((e, t) => (0, a.jsx)(r.Primitive.span, {
            ...e,
            ref: t,
            style: {
                ...n,
                ...e.style
            }
        }));
    i.displayName = "VisuallyHidden", e.s(["VisuallyHidden", 0, i])
}, 906041, e => {
    "use strict";
    var t = e.i(630568),
        r = e.i(7284),
        a = e.i(371847),
        n = e.i(775453),
        i = e.i(922353),
        o = e.i(9413),
        s = e.i(411207),
        l = e.i(584537),
        u = e.i(783660),
        c = e.i(721988),
        d = e.i(199794),
        m = e.i(389784),
        f = e.i(158051),
        p = e.i(634918),
        h = e.i(700312),
        g = e.i(73772),
        v = e.i(178511),
        b = e.i(809804),
        y = "Dialog",
        [w, S] = (0, o.createContextScope)(y),
        [P, E] = w(y),
        x = e => {
            let {
                __scopeDialog: t,
                children: r,
                open: n,
                defaultOpen: i,
                onOpenChange: o,
                modal: u = !0
            } = e, c = a.useRef(null), d = a.useRef(null), [m = !1, f] = (0, l.useControllableState)({
                prop: n,
                defaultProp: i,
                onChange: o
            });
            return (0, b.jsx)(P, {
                scope: t,
                triggerRef: c,
                contentRef: d,
                contentId: (0, s.useId)(),
                titleId: (0, s.useId)(),
                descriptionId: (0, s.useId)(),
                open: m,
                onOpenChange: f,
                onOpenToggle: a.useCallback(() => f(e => !e), [f]),
                modal: u,
                children: r
            })
        };
    x.displayName = y;
    var C = "DialogTrigger";
    a.forwardRef((e, t) => {
        let {
            __scopeDialog: r,
            ...a
        } = e, o = E(C, r), s = (0, i.useComposedRefs)(t, o.triggerRef);
        return (0, b.jsx)(f.Primitive.button, {
            type: "button",
            "aria-haspopup": "dialog",
            "aria-expanded": o.open,
            "aria-controls": o.contentId,
            "data-state": G(o.open),
            ...a,
            ref: s,
            onClick: (0, n.composeEventHandlers)(e.onClick, o.onOpenToggle)
        })
    }).displayName = C;
    var _ = "DialogPortal",
        [O, I] = w(_, {
            forceMount: void 0
        }),
        A = e => {
            let {
                __scopeDialog: t,
                forceMount: r,
                children: n,
                container: i
            } = e, o = E(_, t);
            return (0, b.jsx)(O, {
                scope: t,
                forceMount: r,
                children: a.Children.map(n, e => (0, b.jsx)(m.Presence, {
                    present: r || o.open,
                    children: (0, b.jsx)(d.Portal, {
                        asChild: !0,
                        container: i,
                        children: e
                    })
                }))
            })
        };
    A.displayName = _;
    var R = "DialogOverlay",
        k = a.forwardRef((e, t) => {
            let r = I(R, e.__scopeDialog),
                {
                    forceMount: a = r.forceMount,
                    ...n
                } = e,
                i = E(R, e.__scopeDialog);
            return i.modal ? (0, b.jsx)(m.Presence, {
                present: a || i.open,
                children: (0, b.jsx)(T, {
                    ...n,
                    ref: t
                })
            }) : null
        });
    k.displayName = R;
    var M = (0, v.createSlot)("DialogOverlay.RemoveScroll"),
        T = a.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...a
            } = e, n = E(R, r);
            return (0, b.jsx)(h.RemoveScroll, {
                as: M,
                allowPinchZoom: !0,
                shards: [n.contentRef],
                children: (0, b.jsx)(f.Primitive.div, {
                    "data-state": G(n.open),
                    ...a,
                    ref: t,
                    style: {
                        pointerEvents: "auto",
                        ...a.style
                    }
                })
            })
        }),
        j = "DialogContent",
        D = a.forwardRef((e, t) => {
            let r = I(j, e.__scopeDialog),
                {
                    forceMount: a = r.forceMount,
                    ...n
                } = e,
                i = E(j, e.__scopeDialog);
            return (0, b.jsx)(m.Presence, {
                present: a || i.open,
                children: i.modal ? (0, b.jsx)(N, {
                    ...n,
                    ref: t
                }) : (0, b.jsx)(L, {
                    ...n,
                    ref: t
                })
            })
        });
    D.displayName = j;
    var N = a.forwardRef((e, t) => {
            let r = E(j, e.__scopeDialog),
                o = a.useRef(null),
                s = (0, i.useComposedRefs)(t, r.contentRef, o);
            return a.useEffect(() => {
                let e = o.current;
                if (e) return (0, g.hideOthers)(e)
            }, []), (0, b.jsx)(U, {
                ...e,
                ref: s,
                trapFocus: r.open,
                disableOutsidePointerEvents: !0,
                onCloseAutoFocus: (0, n.composeEventHandlers)(e.onCloseAutoFocus, e => {
                    e.preventDefault(), r.triggerRef.current?.focus()
                }),
                onPointerDownOutside: (0, n.composeEventHandlers)(e.onPointerDownOutside, e => {
                    let t = e.detail.originalEvent,
                        r = 0 === t.button && !0 === t.ctrlKey;
                    (2 === t.button || r) && e.preventDefault()
                }),
                onFocusOutside: (0, n.composeEventHandlers)(e.onFocusOutside, e => e.preventDefault())
            })
        }),
        L = a.forwardRef((e, t) => {
            let r = E(j, e.__scopeDialog),
                n = a.useRef(!1),
                i = a.useRef(!1);
            return (0, b.jsx)(U, {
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
        U = a.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                trapFocus: n,
                onOpenAutoFocus: o,
                onCloseAutoFocus: s,
                ...l
            } = e, d = E(j, r), m = a.useRef(null), f = (0, i.useComposedRefs)(t, m);
            return (0, p.useFocusGuards)(), (0, b.jsxs)(b.Fragment, {
                children: [(0, b.jsx)(c.FocusScope, {
                    asChild: !0,
                    loop: !0,
                    trapped: n,
                    onMountAutoFocus: o,
                    onUnmountAutoFocus: s,
                    children: (0, b.jsx)(u.DismissableLayer, {
                        role: "dialog",
                        id: d.contentId,
                        "aria-describedby": d.descriptionId,
                        "aria-labelledby": d.titleId,
                        "data-state": G(d.open),
                        ...l,
                        ref: f,
                        onDismiss: () => d.onOpenChange(!1)
                    })
                }), (0, b.jsxs)(b.Fragment, {
                    children: [(0, b.jsx)(V, {
                        titleId: d.titleId
                    }), (0, b.jsx)(K, {
                        contentRef: m,
                        descriptionId: d.descriptionId
                    })]
                })]
            })
        }),
        $ = "DialogTitle",
        z = a.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...a
            } = e, n = E($, r);
            return (0, b.jsx)(f.Primitive.h2, {
                id: n.titleId,
                ...a,
                ref: t
            })
        });
    z.displayName = $;
    var F = "DialogDescription";
    a.forwardRef((e, t) => {
        let {
            __scopeDialog: r,
            ...a
        } = e, n = E(F, r);
        return (0, b.jsx)(f.Primitive.p, {
            id: n.descriptionId,
            ...a,
            ref: t
        })
    }).displayName = F;
    var W = "DialogClose",
        B = a.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...a
            } = e, i = E(W, r);
            return (0, b.jsx)(f.Primitive.button, {
                type: "button",
                ...a,
                ref: t,
                onClick: (0, n.composeEventHandlers)(e.onClick, () => i.onOpenChange(!1))
            })
        });

    function G(e) {
        return e ? "open" : "closed"
    }
    B.displayName = W;
    var q = "DialogTitleWarning",
        [H, Q] = (0, o.createContext)(q, {
            contentName: j,
            titleName: $,
            docsSlug: "dialog"
        }),
        V = e => {
            let {
                titleId: t
            } = e, r = Q(q), n = `\`${r.contentName}\` requires a \`${r.titleName}\` for the component to be accessible for screen reader users.

If you want to hide the \`${r.titleName}\`, you can wrap it with our VisuallyHidden component.

For more information, see https://radix-ui.com/primitives/docs/components/${r.docsSlug}`;
            return a.useEffect(() => {
                t && (document.getElementById(t) || console.error(n))
            }, [n, t]), null
        },
        K = e => {
            let {
                contentRef: t,
                descriptionId: r
            } = e, n = Q("DialogDescriptionWarning"), i = `Warning: Missing \`Description\` or \`aria-describedby={undefined}\` for {${n.contentName}}.`;
            return a.useEffect(() => {
                let e = t.current?.getAttribute("aria-describedby");
                r && e && (document.getElementById(r) || console.warn(i))
            }, [i, t, r]), null
        },
        X = e.i(587312);
    let J = (0, a.createContext)({
            size: "Medium",
            isModal: !0,
            hasCloseAffordance: !1,
            hasMarginTop: !0,
            hasMarginBottom: !0,
            hasDescription: !1,
            type: "Default"
        }),
        Y = () => {
            let e = (0, a.useContext)(J);
            if (!e) throw Error("Dialog components must be used within a Dialog");
            return e
        },
        Z = {
            Small: "padding-x-large",
            Medium: "padding-x-xlarge",
            Large: "padding-x-xlarge"
        },
        ee = {
            Small: "padding-top-large",
            Medium: "padding-top-xlarge",
            Large: "padding-top-xlarge"
        },
        et = {
            Small: "padding-bottom-large",
            Medium: "padding-bottom-xlarge",
            Large: "padding-bottom-xlarge"
        },
        er = e => {
            let {
                open: t,
                onOpenChange: r,
                children: n,
                size: i,
                type: o = "Default",
                isModal: s,
                hasCloseAffordance: l,
                closeLabel: u,
                hasMarginTop: c = !0,
                hasMarginBottom: d = !0,
                hasDescription: m = !1,
                experimentalDisablePointerEventsStylingOnBody: f = !1
            } = e, p = (0, a.useMemo)(() => ({
                size: i,
                isModal: s,
                type: o,
                hasCloseAffordance: l,
                closeLabel: u,
                hasMarginTop: c,
                hasMarginBottom: d,
                hasDescription: m
            }), [i, s, o, l, u, c, d, m]);
            return (0, a.useEffect)(() => {
                f && setTimeout(() => {
                    Object.assign(document.body.style, {
                        pointerEvents: "unset"
                    })
                }, 0)
            }, [f, t]), a.default.createElement(J.Provider, {
                value: p
            }, a.default.createElement(x, {
                open: t,
                onOpenChange: r
            }, n))
        };
    er.displayName = "Dialog";
    let ea = e => {
        let {
            children: n,
            className: i,
            style: o,
            overlayClassName: s,
            overlayStyle: l,
            onOpenAutoFocus: u,
            ...c
        } = e, {
            size: d,
            isModal: m,
            hasCloseAffordance: f,
            closeLabel: p,
            hasDescription: h
        } = Y(), g = (0, r.default)("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", m && "bg-common-backdrop", s), v = (0, r.default)("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", i);
        return a.default.createElement(A, null, a.default.createElement(k, {
            className: g,
            style: l
        }, a.default.createElement(D, {
            className: v,
            "data-size": d,
            style: o,
            onOpenAutoFocus: u,
            ...!h && {
                "aria-describedby": void 0
            },
            ...c
        }, f && a.default.createElement("div", {
            className: "absolute foundation-web-dialog-close-container"
        }, a.default.createElement(B, {
            asChild: !0
        }, a.default.createElement(t.CloseAffordance, {
            variant: "OverMedia",
            size: d,
            isCircular: !0,
            "aria-label": p
        }))), n)))
    };
    ea.displayName = "DialogContent";
    let en = e => {
        let {
            children: t,
            className: n,
            ...i
        } = e;
        return a.default.createElement("div", {
            className: (0, r.default)("foundation-web-dialog-hero-media", n),
            ...i
        }, t)
    };
    en.displayName = "DialogHeroMedia";
    let ei = e => {
        let {
            children: t,
            className: n,
            ...i
        } = e, {
            size: o,
            hasMarginTop: s,
            hasMarginBottom: l
        } = Y(), u = (0, r.default)(Z[o], s && ee[o], l && et[o], n);
        return a.default.createElement("div", {
            className: u,
            ...i
        }, t)
    };
    ei.displayName = "DialogBody";
    let eo = e => {
        let {
            children: t,
            className: r,
            hidden: n,
            ...i
        } = e, o = a.default.createElement(z, {
            className: r,
            ...i
        }, t);
        return n ? a.default.createElement(X.VisuallyHidden, null, o) : o
    };
    eo.displayName = "DialogTitle";
    let es = e => {
        let {
            children: t,
            className: n,
            ...i
        } = e, {
            size: o
        } = Y(), s = (0, r.default)(Z[o], et[o], n);
        return a.default.createElement("div", {
            className: s,
            ...i
        }, t)
    };
    es.displayName = "DialogFooter", e.s(["Dialog", 0, er, "DialogBody", 0, ei, "DialogContent", 0, ea, "DialogFooter", 0, es, "DialogHeroMedia", 0, en, "DialogTitle", 0, eo], 906041)
}, 536982, e => {
    "use strict";
    var t = e.i(26853),
        r = e.i(815079);
    e.s(["usePageBaseUrls", 0, () => (0, r.baseUrlsForDomain)((0, t.usePageDomain)())])
}, 686790, e => {
    "use strict";
    var t = e.i(545819),
        r = e.i(126392),
        a = e.i(519003);
    let n = () => (0, a.getPageBaseUrls)().rootDomain;
    e.s(["isAnalyticsCookieAccepted", 0, () => !!t.get("RBXcb")?.value.split("&").find(e => "true" === e.split("=")[1]), "setTrackingRestriction", 0, e => {
        null != e && (0, r.getCurrentUser)()?.id != null && t.set("RBXcp", e ? "restricted" : "standard", {
            domain: n(),
            maxAge: 15552e3,
            sameSite: "lax"
        })
    }, "setUserConsent", 0, (e, r) => {
        let a = [];
        for (let i of r) e.includes(i) ? a.push(`${i}=true`) : (a.push(`${i}=false`), t.delete(i, {
            domain: n()
        }));
        t.set("RBXcb", a.join("&"), {
            domain: n(),
            maxAge: 15552e3
        })
    }])
}, 526005, e => {
    "use strict";
    var t, r, a, n, i, o, s = e.i(371847),
        l = e.i(376054),
        u = e.i(136927),
        c = e.i(550475),
        d = e.i(42297),
        m = e.i(474754),
        f = e.i(51449),
        p = e.i(259864),
        h = e.i(578889),
        g = e.i(766271),
        v = (t = new WeakMap, r = new WeakMap, a = new WeakMap, n = new WeakMap, i = new WeakSet, o = new WeakSet, class extends h.Subscribable {
            bindMethods() {
                this.mutate = this.mutate.bind(this), this.reset = this.reset.bind(this)
            }
            setOptions(e) {
                let r = this.options;
                this.options = (0, l._)(this, t).defaultMutationOptions(e), (0, g.shallowEqualObjects)(this.options, r) || (0, l._)(this, t).getMutationCache().notify({
                    type: "observerOptionsUpdated",
                    mutation: (0, l._)(this, a),
                    observer: this
                }), r?.mutationKey && this.options.mutationKey && (0, g.hashKey)(r.mutationKey) !== (0, g.hashKey)(this.options.mutationKey) ? this.reset() : (0, l._)(this, a)?.state.status === "pending" && (0, l._)(this, a).setOptions(this.options)
            }
            onUnsubscribe() {
                this.hasListeners() || (0, l._)(this, a)?.removeObserver(this)
            }
            onMutationUpdate(e) {
                (0, d._)(this, i, b).call(this), (0, d._)(this, o, y).call(this, e)
            }
            getCurrentResult() {
                return (0, l._)(this, r)
            }
            reset() {
                (0, l._)(this, a)?.removeObserver(this), (0, c._)(this, a, void 0), (0, d._)(this, i, b).call(this), (0, d._)(this, o, y).call(this)
            }
            mutate(e, r) {
                return (0, c._)(this, n, r), (0, l._)(this, a)?.removeObserver(this), (0, c._)(this, a, (0, l._)(this, t).getMutationCache().build((0, l._)(this, t), this.options)), (0, l._)(this, a).addObserver(this), (0, l._)(this, a).execute(e)
            }
            constructor(e, s) {
                super(), (0, m._)(this, i), (0, m._)(this, o), (0, u._)(this, t, {
                    writable: !0,
                    value: void 0
                }), (0, u._)(this, r, {
                    writable: !0,
                    value: void 0
                }), (0, u._)(this, a, {
                    writable: !0,
                    value: void 0
                }), (0, u._)(this, n, {
                    writable: !0,
                    value: void 0
                }), (0, c._)(this, t, e), this.setOptions(s), this.bindMethods(), (0, d._)(this, i, b).call(this)
            }
        });

    function b() {
        let e = (0, l._)(this, a)?.state ?? (0, f.getDefaultState)();
        (0, c._)(this, r, {
            ...e,
            isPending: "pending" === e.status,
            isSuccess: "success" === e.status,
            isError: "error" === e.status,
            isIdle: "idle" === e.status,
            mutate: this.mutate,
            reset: this.reset
        })
    }

    function y(e) {
        p.notifyManager.batch(() => {
            if ((0, l._)(this, n) && this.hasListeners()) {
                let a = (0, l._)(this, r).variables,
                    i = (0, l._)(this, r).context,
                    o = {
                        client: (0, l._)(this, t),
                        meta: this.options.meta,
                        mutationKey: this.options.mutationKey
                    };
                if (e?.type === "success") {
                    try {
                        (0, l._)(this, n).onSuccess?.(e.data, a, i, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        (0, l._)(this, n).onSettled?.(e.data, null, a, i, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                } else if (e?.type === "error") {
                    try {
                        (0, l._)(this, n).onError?.(e.error, a, i, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        (0, l._)(this, n).onSettled?.(void 0, e.error, a, i, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                }
            }
            this.listeners.forEach(e => {
                e((0, l._)(this, r))
            })
        })
    }
    var w = e.i(391855);
    e.s(["useMutation", 0, function(e, t) {
        let r = (0, w.useQueryClient)(t),
            [a] = s.useState(() => new v(r, e));
        s.useEffect(() => {
            a.setOptions(e)
        }, [a, e]);
        let n = s.useSyncExternalStore(s.useCallback(e => a.subscribe(p.notifyManager.batchCalls(e)), [a]), () => a.getCurrentResult(), () => a.getCurrentResult()),
            i = s.useCallback((e, t) => {
                a.mutate(e, t).catch(g.noop)
            }, [a]);
        if (n.error && (0, g.shouldThrowError)(a.options.throwOnError, [n.error])) throw n.error;
        return {
            ...n,
            mutate: i,
            mutateAsync: n.mutate
        }
    }], 526005)
}, 653639, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    let a = ["[&::after]:[content:'']", "[&::after]:absolute", "[&::after]:inset-[0]", "[&::after]:[background:linear-gradient(90deg,var(--color-extended-white-0)_0%,var(--color-extended-white-20)_50%,var(--color-extended-white-0)_100%)]", "[&::after]:[animation:foundation-web-skeleton-shimmer_1.5s_linear_infinite]", "motion-reduce:[&::after]:[content:none]"],
        n = (0, r.forwardRef)((e, n) => {
            let {
                className: i,
                style: o,
                variant: s = "Rectangle",
                isAnimated: l = !0,
                width: u,
                height: c,
                ...d
            } = e, m = "Text" === s, f = "Circle" === s, p = {};
            return m ? (p.height = c ?? "1em", p.width = u ?? "100%") : (void 0 !== u && (p.width = u), void 0 !== c && (p.height = c)), r.default.createElement("div", {
                ref: n,
                "aria-hidden": "true",
                "data-variant": s,
                ...d,
                className: (0, t.default)("relative clip block bg-[var(--color-common-shimmer)]", m && "radius-xsmall", f && "radius-circle", !m && !f && "radius-small", l && a, i),
                style: {
                    ...p,
                    ...o
                }
            })
        });
    n.displayName = "Skeleton", e.s(["Skeleton", 0, n])
}, 591385, e => {
    "use strict";
    var t = e.i(245837),
        r = e.i(646424),
        a = e.i(587541),
        n = e.i(645020),
        i = e.i(723941),
        o = e.i(357355);
    let s = [],
        l = !1,
        u = () => {
            if (l = !1, 0 === s.length) return;
            let e = s;
            s = [];
            try {
                r.postUntyped(a.Url.parse(`${t.default.beaconApi}/v1/measurements`).getOrThrow(), e, {
                    credentials: "include",
                    keepalive: !0,
                    signal: AbortSignal.timeout(3e3)
                })
            } catch {}
        };
    e.s(["logMeasurement", 0, (e, t) => {
        let r = (0, i.serialize)(t);
        s.push({
            metricName: e,
            jsonData: r.isOk() ? r.value : "{}"
        });
        let {
            batchSize: a,
            waitMs: c
        } = (() => {
            if (void 0 === o.document) return {
                batchSize: 100,
                waitMs: 1e3
            };
            let e = o.document.getElementsByName("performance")[0],
                t = (0, n.parseInt)(e?.getAttribute("data-ui-performance-metrics-batch-size") ?? ""),
                [r, a, i] = (e?.getAttribute("data-ui-performance-metrics-batch-wait-time") ?? "").split(":"),
                s = (((0, n.parseInt)(r ?? "") ?? 0) * 3600 + ((0, n.parseInt)(a ?? "") ?? 0) * 60 + ((0, n.parseInt)(i ?? "") ?? 0)) * 1e3;
            return {
                batchSize: t ?? 100,
                waitMs: 0 === s ? 1e3 : s
            }
        })();
        s.length >= a ? u() : l || (l = !0, setTimeout(u, c))
    }, "metricThumbnailType", 0, e => `${"AvatarHeadShot"===e?"AvatarHeadshot":e}_2d`, "shouldSampleMeasurement", 0, () => {
        let e = o.document?.getElementsByName("thumbnail-meta-data")[0],
            t = void 0 === e ? 10 : (0, n.parseInt)(e.dataset.thumbnailMetricsSampleSize ?? "");
        return null !== t && Math.floor(100 * Math.random()) <= t
    }])
}, 116163, 86680, 473273, 639877, e => {
    "use strict";
    let t;
    var r = e.i(809804),
        a = e.i(371847),
        n = e.i(708923),
        i = e.i(653639);
    let o = Error("thumbnail pending"),
        s = (e, t) => t === o && e < 5;
    e.s(["THUMBNAIL_PENDING", 0, o, "retryPendingThumbnail", 0, s], 86680), e.i(350223);
    var l = e.i(874296),
        u = e.i(245837),
        c = e.i(646424),
        d = e.i(357355),
        m = e.i(734899),
        f = e.i(587541);
    let p = "150x150",
        h = "webp",
        g = e => `${e.type}:${e.targetId}:${e.size??p}:${e.format??h}:${e.version??""}:${e.headShape??""}:${e.includeBackground?"bg":""}:${e.includeProfileFrame?"frame":""}`,
        v = l.object({
            data: l.array(l.object({
                requestId: l.string(),
                state: l.literal(["Completed", "Pending", "Blocked", "Error", "InReview"]),
                imageUrl: l.nullish(l.string())
            }))
        }),
        b = async e => {
            var t, r;
            let a, n = f.Url.parse(u.default.thumbnailsApi).getOrThrow().withPath("/v1/batch"),
                i = e.map(e => ({
                    requestId: g(e),
                    type: e.type,
                    targetId: e.targetId,
                    size: e.size ?? p,
                    format: e.format ?? h,
                    ...null != e.version ? {
                        version: e.version
                    } : {},
                    ...e.headShape ? {
                        headShape: e.headShape
                    } : {},
                    ...e.includeBackground ? {
                        includeBackground: !0
                    } : {},
                    ...e.includeProfileFrame && "AvatarHeadShot" === e.type ? {
                        includeProfileFrame: !0
                    } : {}
                })),
                o = 0;
            return t = (await c.post(n, i, v, {
                credentials: "include",
                headers: {
                    Accept: "application/json"
                },
                retry: (e, t) => {
                    let r = c.defaultBrowserRetryDelay(e, t);
                    return Number.isNaN(r) || (o += 1), r
                }
            })).getOrThrow(), r = o, a = new Map, t.data.forEach(e => {
                let {
                    requestId: t,
                    state: n,
                    imageUrl: i
                } = e;
                "Completed" === n ? a.set(t, null != i ? {
                    state: n,
                    imageUrl: i,
                    transportRetries: r
                } : {
                    state: "Error",
                    transportRetries: r
                }) : a.set(t, null != i ? {
                    state: n,
                    imageUrl: i,
                    transportRetries: r
                } : {
                    state: n,
                    transportRetries: r
                })
            }), a
        }, y = (0, m.batchQuery)({
            delay: 50,
            maxSize: 100
        }, b, (e, t) => e.get(g(t)) ?? {
            state: "Error"
        }), w = new Set(["GameIcon", "GameThumbnail"]), S = async e => {
            let {
                type: r,
                format: a
            } = e, n = w.has(r) ? "webp" : a ?? h;
            return "webp" !== n ? n : await (t ??= new Promise(e => {
                if (void 0 === d.window) return void e(!0);
                let t = new d.window.Image;
                t.onload = () => {
                    e(t.width > 0 && t.height > 0)
                }, t.onerror = () => {
                    e(!1)
                }, t.src = "data:image/webp;base64,UklGRkoAAABXRUJQVlA4WAoAAAAQAAAAAAAAAAAAQUxQSAwAAAARBxAR/Q9ERP8DAABWUDggGAAAABQBAJ0BKgEAAQAAAP4AAA3AAP7mtQAAAA=="
            })) ? "webp" : "png"
        }, P = async e => y({
            ...e,
            format: await S(e)
        });
    e.s(["resolveThumbnail", 0, P], 473273);
    let E = (e, t) => t ?? e?.toLowerCase() === "avatarheadshot";
    e.s(["resolveIncludeBackground", 0, E], 639877);
    var x = e.i(591385);
    e.s(["Thumbnail2d", 0, e => {
        let {
            targetId: t,
            type: l,
            size: u,
            format: c,
            version: d,
            headShape: m,
            includeBackground: f,
            includeProfileFrame: p,
            altName: h = "",
            imgClassName: g = "",
            containerClassName: v = "",
            onLoad: b
        } = e, y = (0, a.useRef)(Date.now()), w = (0, a.useRef)(0), S = (0, a.useRef)(!1), C = (0, a.useRef)(!1), _ = E(l, f), {
            data: O,
            isError: I,
            error: A,
            isPending: R,
            isLoading: k
        } = (0, n.useQuery)({
            queryKey: ["thumbnail-2d", l, t, u, c, d, m, _, p],
            staleTime: 1 / 0,
            retry: s,
            queryFn: async () => {
                let e = await P({
                    type: l,
                    targetId: t,
                    size: u,
                    format: c,
                    version: d,
                    headShape: m,
                    includeBackground: _,
                    includeProfileFrame: p
                });
                if (w.current += e.transportRetries ?? 0, "Pending" === e.state) throw w.current += 1, o;
                return (0, x.shouldSampleMeasurement)() && (0, x.logMeasurement)("ThumbnailStatusCountWebapp", {
                    Status: e.state,
                    ThumbnailType: (0, x.metricThumbnailType)(l)
                }), e
            }
        });
        (0, a.useEffect)(() => {
            y.current = Date.now(), w.current = 0, S.current = !1, C.current = !1
        }, [l, t, u, c, d, m, _, p]), (0, a.useEffect)(() => {
            !S.current && I && A === o && (S.current = !0, (0, x.shouldSampleMeasurement)() && (0, x.logMeasurement)("ThumbnailTimeoutWebapp", {
                ThumbnailType: (0, x.metricThumbnailType)(l)
            }))
        }, [I, A, l]);
        let M = O?.imageUrl ?? null,
            T = O?.state === "Blocked" ? "icon-blocked" : O?.state === "InReview" ? "icon-in-review" : O?.state === "Error" ? "icon-broken" : I ? A === o ? "icon-pending" : "icon-broken" : "",
            j = R ?? k,
            D = ["thumbnail-2d-container float-left overflow-hidden", v, T, j && "thumbnail-2d-loading"].filter(Boolean).join(" ");
        return (0, r.jsxs)("span", {
            className: D,
            children: [j && (0, r.jsx)(i.Skeleton, {
                className: "thumbnail-2d-skeleton",
                variant: "Rectangle",
                width: "100%",
                height: "100%"
            }), null != M && "" !== M && (0, r.jsx)("img", {
                className: ["size-full", g].filter(Boolean).join(" "),
                src: M,
                alt: h,
                onLoad: () => {
                    if (!C.current && O?.state === "Completed") {
                        C.current = !0;
                        let e = (0, x.metricThumbnailType)(l),
                            t = w.current;
                        (0, x.logMeasurement)("ThumbnailLoadDurationWebapp", {
                            Status: "Success",
                            ThumbnailType: e,
                            Value: String(Date.now() - y.current)
                        }), (0, x.logMeasurement)(0 === t ? "ThumbnailNoRetrySuccessWebapp" : "ThumbnailRetryWebapp", 0 === t ? {
                            ThumbnailType: e
                        } : {
                            ThumbnailType: e,
                            Value: String(t)
                        })
                    }
                    b?.()
                }
            })]
        })
    }], 116163)
}, 82927, 59408, e => {
    "use strict";
    let t = (e, t) => t.some(t => t instanceof RegExp ? t.test(e) : t === e),
        r = new Set(["https:", "http:", "file:"]);

    function a(e, a) {
        if ("string" != typeof(a = {
                defaultProtocol: "http",
                normalizeProtocol: !0,
                forceHttp: !1,
                forceHttps: !1,
                stripAuthentication: !0,
                stripHash: !1,
                stripTextFragment: !0,
                stripWWW: !0,
                removeQueryParameters: [/^utm_\w+/i],
                removeTrailingSlash: !0,
                removeSingleSlash: !0,
                removeDirectoryIndex: !1,
                removeExplicitPort: !1,
                sortQueryParameters: !0,
                removePath: !1,
                transformPath: !1,
                ...a
            }).defaultProtocol || a.defaultProtocol.endsWith(":") || (a.defaultProtocol = `${a.defaultProtocol}:`), e = e.trim(), /^data:/i.test(e)) return ((e, t) => {
            let {
                stripHash: r
            } = t, a = /^data:(?<type>[^,]*?),(?<data>[^#]*?)(?:#(?<hash>.*))?$/.exec(e);
            if (!a) throw Error(`Invalid URL: ${e}`);
            let {
                type: n,
                data: i,
                hash: o
            } = a.groups, s = n.split(";");
            o = r ? "" : o;
            let l = !1;
            "base64" === s[s.length - 1] && (s.pop(), l = !0);
            let u = s.shift()?.toLowerCase() ?? "",
                c = [...s.map(e => {
                    let [t, r = ""] = e.split("=").map(e => e.trim());
                    return "charset" === t && "us-ascii" === (r = r.toLowerCase()) ? "" : `${t}${r?`=${r}`:""}`
                }).filter(Boolean)];
            return l && c.push("base64"), (c.length > 0 || u && "text/plain" !== u) && c.unshift(u), `data:${c.join(";")},${l?i.trim():i}${o?`#${o}`:""}`
        })(e, a);
        if ((e => {
                try {
                    let {
                        protocol: t
                    } = new URL(e);
                    return t.endsWith(":") && !t.includes(".") && !r.has(t)
                } catch {
                    return !1
                }
            })(e)) return e;
        let n = e.startsWith("//");
        !n && /^\.*\//.test(e) || (e = e.replace(/^(?!(?:\w+:)?\/\/)|^\/\//, a.defaultProtocol));
        let i = new URL(e);
        if (a.forceHttp && a.forceHttps) throw Error("The `forceHttp` and `forceHttps` options cannot be used together");
        if (a.forceHttp && "https:" === i.protocol && (i.protocol = "http:"), a.forceHttps && "http:" === i.protocol && (i.protocol = "https:"), a.stripAuthentication && (i.username = "", i.password = ""), a.stripHash ? i.hash = "" : a.stripTextFragment && (i.hash = i.hash.replace(/#?:~:text.*?$/i, "")), i.pathname) {
            let e = /\b[a-z][a-z\d+\-.]{1,50}:\/\//g,
                t = 0,
                r = "";
            for (;;) {
                let a = e.exec(i.pathname);
                if (!a) break;
                let n = a[0],
                    o = a.index;
                r += i.pathname.slice(t, o).replace(/\/{2,}/g, "/"), r += n, t = o + n.length
            }
            r += i.pathname.slice(t, i.pathname.length).replace(/\/{2,}/g, "/"), i.pathname = r
        }
        if (i.pathname) try {
            i.pathname = decodeURI(i.pathname).replace(/\\/g, "%5C")
        } catch {}
        if (!0 === a.removeDirectoryIndex && (a.removeDirectoryIndex = [/^index\.[a-z]+$/]), Array.isArray(a.removeDirectoryIndex) && a.removeDirectoryIndex.length > 0) {
            let e = i.pathname.split("/");
            t(e[e.length - 1], a.removeDirectoryIndex) && (i.pathname = (e = e.slice(0, -1)).slice(1).join("/") + "/")
        }
        if (a.removePath && (i.pathname = "/"), a.transformPath && "function" == typeof a.transformPath) {
            let e = i.pathname.split("/").filter(Boolean),
                t = a.transformPath(e);
            i.pathname = t?.length > 0 ? `/${t.join("/")}` : "/"
        }
        if (i.hostname && (i.hostname = i.hostname.replace(/\.$/, ""), a.stripWWW && /^www\.(?!www\.)[a-z\-\d]{1,63}\.[a-z.\-\d]{2,63}$/.test(i.hostname) && (i.hostname = i.hostname.replace(/^www\./, ""))), Array.isArray(a.removeQueryParameters))
            for (let e of [...i.searchParams.keys()]) t(e, a.removeQueryParameters) && i.searchParams.delete(e);
        if (Array.isArray(a.keepQueryParameters) || !0 !== a.removeQueryParameters || (i.search = ""), Array.isArray(a.keepQueryParameters) && a.keepQueryParameters.length > 0)
            for (let e of [...i.searchParams.keys()]) t(e, a.keepQueryParameters) || i.searchParams.delete(e);
        if (a.sortQueryParameters) {
            let e = i.search;
            i.searchParams.sort();
            try {
                i.search = decodeURIComponent(i.search)
            } catch {}
            for (let t of e.slice(1).split("&").filter(e => e && !e.includes("="))) {
                let e = decodeURIComponent(t);
                i.search = i.search.replace(`?${e}=`, `?${e}`).replace(`&${e}=`, `&${e}`)
            }
        }
        a.removeTrailingSlash && (i.pathname = i.pathname.replace(/\/$/, "")), a.removeExplicitPort && i.port && (i.port = "");
        let o = e;
        return e = i.toString(), a.removeSingleSlash || "/" !== i.pathname || o.endsWith("/") || "" !== i.hash || (e = e.replace(/\/$/, "")), (a.removeTrailingSlash || "/" === i.pathname) && "" === i.hash && a.removeSingleSlash && (e = e.replace(/\/$/, "")), n && !a.normalizeProtocol && (e = e.replace(/^http:\/\//, "//")), a.stripProtocol && (e = e.replace(/^(?:https?:)?\/\//, "")), e
    }
    e.s(["default", 0, a], 59408);
    var n = e.i(851460),
        i = e.i(577896),
        o = e.i(245837),
        s = e.i(371078);
    let l = function() {
            let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
            return n.UrlSearchParams.new(Object.entries(e).filter(e => {
                let [, t] = e;
                if (null == t) return !1;
                switch (typeof t) {
                    case "boolean":
                    case "string":
                    case "number":
                    case "bigint":
                        return !0
                }
                return !1
            }).map(e => {
                let [t, r] = e;
                return [t, r.toString()]
            }), !1).toSorted().toString()
        },
        u = (e, t) => {
            let r = l(t);
            return (0, s.getAbsoluteUrl)("" === r ? e : `${e}?${r}`)
        },
        c = e => {
            try {
                let {
                    protocol: t
                } = new URL(e);
                return "http:" === t || "https:" === t
            } catch {
                return !1
            }
        };
    e.s(["composeQueryString", 0, l, "getQueryParam", 0, e => n.UrlSearchParams.parse(window.location.search).get(e) ?? void 0, "getUrlWithLocale", 0, (e, t) => t ? u(e, {
        locale: t
    }) : e, "getUrlWithQueries", 0, u, "isValidHttpUrl", 0, c, "isValidStripeCheckoutUrl", 0, e => c(e) && (e.includes("checkout.stripe.com") || e.includes(o.default.stripeCheckoutDomain)), "urlSafetyValidation", 0, e => {
        let t;
        try {
            t = a(e, {
                defaultProtocol: "https",
                stripWWW: !1,
                sortQueryParameters: !1
            })
        } catch {
            return
        }
        if (!c(t)) return;
        let r = new URL(t),
            {
                hostname: n
            } = r;
        return [o.default.domain, i.defaultRootDomain].some(e => n === e || n.endsWith(`.${e}`)) ? r : void 0
    }], 82927)
}, 940311, e => {
    "use strict";
    var t = e.i(545819),
        r = e.i(883355);
    let a = "mrrouter-env",
        n = () => {
            let {
                hostname: e
            } = window.location;
            return /^\d\d?\d?\.\d\d?\d?\.\d\d?\d?\.\d\d?\d?$/.test(e) ? e : e.substring(e.indexOf(".") + 1)
        },
        i = () => ({
            envName: t.get(a)?.value ?? ""
        });
    e.s(["SSR_COOKIE_NAME", 0, a, "getMrRouterConfig", 0, i, "getMrRouterEnvName", 0, () => i().envName, "setMrRouterEnvName", 0, e => {
        let i = e ?? "";
        r.removeItem("Roblox.MrRouterConfig"), "" === i ? t.delete(a, {
            domain: n()
        }) : t.set(a, i, {
            domain: n(),
            maxAge: 86400
        })
    }])
}, 460987, 200643, e => {
    "use strict";
    var t, r = e.i(932598),
        a = e.i(357355);
    (t = {}).Edge = "edge", t.IE = "ie", t.Chrome = "chrome", t.Opera = "opera", t.Safari = "safari", t.Firefox = "firefox", t.Unknown = "";
    let n = function() {
        let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : a.navigator?.userAgent;
        if (void 0 !== e) {
            if (null !== /Edge\/([0-9._]+)/.exec(e) || null !== /EdgA?\/([0-9.]+)/.exec(e)) return "edge";
            if (null !== /(?!Chrom.*OPR)Chrom(?:e|ium)\/([0-9.]+)(:?\s|$)/.exec(e)) return "chrome";
            if (null !== /Firefox\/([0-9.]+)(?:\s|$)/.exec(e)) return "firefox";
            if (null !== /Opera\/([0-9.]+)(?:\s|$)/.exec(e) || null !== /OPR\/([0-9.]+)(:?\s|$)/.exec(e)) return "opera";
            if (null !== /Trident\/7\.0.*rv:([0-9.]+).*\).*Gecko$/.exec(e) || null !== /MSIE\s([0-9.]+);.*Trident\/[4-7].0/.exec(e) || null !== /MSIE\s(7\.0)/.exec(e)) return "ie";
            if (null !== /Version\/([0-9._]+).*Safari/.exec(e)) return "safari"
        }
        return ""
    };
    var i = e.i(548835),
        o = e.i(245837);
    let s = e => "play" !== e,
        l = ["sitetest1.robloxlabs.com", "sitetest2.robloxlabs.com", "sitetest3.robloxlabs.com"],
        u = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : o.default.domain;
            return l.includes(t) ? `${e}-${t.split(".")[0]}` : e
        },
        c = (e, t, r, a) => `${e}?${Object.entries({request:t,browserTrackerId:r,...Object.fromEntries(Object.entries(a).filter(e=>{let[,t]=e;return void 0!==t}))}).map(e=>{let[t,r]=e;return`
    $ {
        encodeURIComponent(t)
    } = $ {
        encodeURIComponent(r ?? "")
    }
    `}).join("&").replace(/%20/g,"+")}`, d = (e, t, r) => {
        let a = ["1", `launchmode:${e.launchMode}`];
        return t && a.push(`gameinfo:${encodeURIComponent(t)}`), a.push(`launchtime:${String(e.launchTime)}`), r && (null != r.userId && a.push("distributorType:Global", `userId:${String(r.userId)}`), a.push(`browser:${r.browser}`)), Object.entries(e.otherParams).forEach(e => {
            let [t, r] = e;
            a.push(t === r ? t : `${t}:${encodeURIComponent(String(r))}`)
        }), `${e.protocolName}:${a.join("+")}`
    };
    e.s(["buildPlaceLauncherUrl", 0, c, "buildProtocolUrl", 0, d, "getProtocolNameForEnvironment", 0, u, "isStudioLaunchMode", 0, s], 200643);
    let m = e => {
        document.querySelector("iframe#gamelaunch")?.remove();
        let t = document.createElement("iframe");
        t.id = "gamelaunch", t.className = "hidden", t.src = e, document.body.appendChild(t), window.dispatchEvent(new Event("ProtocolLaunchStartSelenium"))
    };
    e.s(["createGameLauncher", 0, e => {
        let t, r = e.installState ?? (t = !1, {
                get: () => t,
                set: e => {
                    t = e
                }
            }),
            a = e.openProtocolUrl ?? m,
            o = e => ({
                launchMethod: "Protocol",
                params: e
            }),
            l = async t => {
                try {
                    let l, u = s(t.launchMode),
                        c = (0, i.resetClientStatus)();
                    e.isAuthenticated() && !u ? [l] = await Promise.all([(0, i.getAuthTicket)(), c]) : await c;
                    let m = u ? {
                        userId: e.isAuthenticated() ? e.getUserId() : null,
                        browser: n()
                    } : void 0;
                    a(d(t, l, m)), e.onLaunchSucceeded(), e.onEvent("startClientSucceeded", o(t)), r.get() && (e.onEvent("successfulInstall", o(t)), r.set(!1))
                } catch (t) {
                    e.onLaunchFailed(t)
                }
            }, f = function(t) {
                let r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "play",
                    a = e.getConfig(),
                    n = s(r),
                    i = {
                        ...t,
                        protocolName: u(n ? "roblox-studio" : "roblox-player"),
                        launchMode: r,
                        launchTime: Date.now()
                    },
                    {
                        otherParams: c
                    } = i;
                c.browsertrackerid = e.getBrowserTrackerId(), c.robloxLocale = a.robloxLocale, c.gameLocale = a.gameLocale, n || !a.isDuarAutoOptInEnabled || c.LaunchExp || (c.LaunchExp = a.isDuarOptOutDisabled ? "InApp" : "PreferInApp"), e.onEvent("startClientAttempted", o(i));
                let d = l(i);
                return e.onLaunchStarted(i, () => l(i)), d
            }, p = (t, r) => {
                let n = () => {
                    a(t)
                };
                e.onLaunchStarted(r, () => (n(), Promise.resolve())), n()
            }, h = (t, r) => c(e.getConfig().placeLauncherUrl, t, e.getBrowserTrackerId(), r), g = t => null == e.onGuestLaunch || e.isAuthenticated() ? t() : (e.onGuestLaunch(), Promise.resolve()), v = (t, r, a) => e.launchInApp?.({
                ...t,
                browserTrackerId: e.getBrowserTrackerId(),
                ..."string" == typeof r.joinAttemptId ? {
                    joinAttemptId: r.joinAttemptId
                } : {},
                ..."string" == typeof r.joinAttemptOrigin ? {
                    joinAttemptOrigin: r.joinAttemptOrigin
                } : {}
            }) ?? a();
        return {
            joinMultiplayerGame: (e, t) => g(() => v({
                requestType: "RequestGame",
                placeId: String(e.placeId),
                isPlayTogetherGame: !0 === e.isPlayTogetherGame
            }, e, () => f({
                otherParams: {
                    placelauncherurl: h("RequestGame", e)
                },
                placeId: e.placeId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                launchData: e.launchData,
                eventId: e.eventId,
                getPlayOnWeb: t
            }))),
            followPlayerIntoGame: e => g(() => v({
                requestType: "RequestFollowUser",
                userId: String(e.userId)
            }, e, () => f({
                otherParams: {
                    placelauncherurl: h("RequestFollowUser", e)
                }
            }))),
            joinGameInstance: (e, t) => g(() => v({
                requestType: "RequestGameJob",
                placeId: String(e.placeId),
                instanceId: e.gameId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame
            }, e, () => f({
                otherParams: {
                    placelauncherurl: h("RequestGameJob", e)
                },
                placeId: e.placeId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                getPlayOnWeb: t
            }))),
            joinPrivateGame: (e, t) => v({
                requestType: "RequestPrivateGame",
                placeId: String(e.placeId),
                ...null == e.accessCode ? {} : {
                    accessCode: e.accessCode
                },
                ...null == e.linkCode ? {} : {
                    linkCode: e.linkCode
                }
            }, e, () => f({
                otherParams: {
                    placelauncherurl: h("RequestPrivateGame", e)
                },
                placeId: e.placeId,
                getPlayOnWeb: t
            })),
            playTogetherGame: e => g(() => v({
                requestType: "RequestGame",
                placeId: String(e.placeId),
                conversationId: String(e.conversationId)
            }, e, () => f({
                otherParams: {
                    placelauncherurl: h("RequestPlayTogetherGame", e)
                },
                placeId: e.placeId,
                conversationId: e.conversationId
            }))),
            openStudio: () => f({
                otherParams: {
                    avatar: "avatar"
                }
            }, "edit"),
            editGameInStudio: e => {
                let {
                    placeId: t,
                    universeId: r,
                    startTeamTest: a = !1,
                    instanceId: n,
                    annotationId: i
                } = e;
                return f({
                    otherParams: {
                        task: a ? "StartTeamTest" : "EditPlace",
                        placeId: t,
                        universeId: r,
                        ...!a && n ? {
                            targetInstanceId: n
                        } : {},
                        ...!a && i ? {
                            annotationId: i
                        } : {},
                        avatar: "avatar"
                    },
                    placeId: t
                }, "edit")
            },
            tryAssetInStudio: e => {
                let {
                    assetId: t
                } = e;
                return f({
                    otherParams: {
                        assetid: t,
                        avatar: "avatar"
                    }
                }, "asset")
            },
            openPluginInStudio: e => {
                let {
                    pluginId: t
                } = e;
                return f({
                    otherParams: {
                        pluginid: t,
                        avatar: "avatar"
                    }
                }, "plugin")
            },
            startDeepLinkFlow: e => {
                p(e, {})
            },
            startGameWithDeepLinkUrl: (e, t) => {
                p(e, {
                    protocolName: u("roblox-player"),
                    launchMode: "play",
                    otherParams: {},
                    placeId: t
                })
            },
            beginInstall: t => {
                e.onEvent("beginInstall", o(t)), r.set(!0)
            },
            manualDownload: () => {
                e.onEvent("manualDownload", o({}))
            }
        }
    }, "withJoinAttemptId", 0, (e, t, a) => ({
        ...e,
        joinAttemptId: t ?? (0, r.generateRandomUuid)(),
        ...a ? {
            joinAttemptOrigin: a
        } : {}
    })], 460987)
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
}, 548835, e => {
    "use strict";
    e.i(350223);
    var t = e.i(874296),
        r = e.i(245837),
        a = e.i(646424),
        n = e.i(723941),
        i = e.i(587541);
    let o = (e, t) => i.Url.parse(`${e.replace(/\/+$/,"")}${t}`).getOrThrow(),
        s = t.object({
            status: t.string()
        }),
        l = ["Unknown", "BootstrapperInstalling", "AppStarted", "AcquiringGame", "JoiningGame", "InGame", "LeftGame"],
        u = async () => {
            let {
                status: e
            } = (await a.get(o(r.default.matchmakingApi, "/v1/client-status"), s, {
                credentials: "include"
            })).getOrThrow();
            return l.find(t => t === e) ?? "Unknown"
        }, c = async () => {
            (await a.fetch(o(r.default.matchmakingApi, "/v1/client-status"), {
                method: "POST",
                credentials: "include",
                headers: {
                    "content-type": "application/json"
                },
                body: (0, n.serialize)({
                    status: "Unknown"
                }).value
            })).getOrThrow()
        }, d = async () => {
            let e = await a.getUntyped(o(r.default.authApi, "/v1/client-assertion/"), {
                    credentials: "include"
                }),
                t = await a.fetch(o(r.default.authApi, "/v1/authentication-ticket/"), {
                    method: "POST",
                    credentials: "include",
                    headers: {
                        "content-type": "application/json"
                    },
                    body: (0, n.serialize)((e.isOk() ? e.value : null) ?? {}).getOrThrow()
                });
            if (t.isErr()) return;
            let i = t.value.headers.get("rbx-authentication-ticket");
            if (i) return i
        };
    e.s(["getAuthTicket", 0, d, "getClientStatus", 0, u, "resetClientStatus", 0, c])
}, 165188, 364457, 80247, e => {
    "use strict";
    let t = "EdpDownloadRobloxInstaller",
        r = "tokenAction",
        a = "create-token-attempt",
        n = {
            Installer: "installer",
            WebGameJoin: "web_game_join"
        },
        i = "deeplink";
    e.s(["deferredDeeplinkCreateTokenAction", 0, a, "deferredDeeplinkCreateTokenEventName", 0, r, "deferredDeeplinkDownloadInstallerContext", 0, t, "deferredDeeplinkGroupName", 0, i, "downloadSourceType", 0, n], 364457);
    var o = e.i(646424),
        s = e.i(587541),
        l = e.i(245837),
        u = e.i(778579);
    let c = function(e, n, o) {
            try {
                (0, u.sendEventWithTarget)(r, t, {
                    link_url: n,
                    group: i,
                    action: a,
                    status_code: o,
                    token: e ?? ""
                }, u.targetTypes.WWW)
            } catch {}
        },
        d = async function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                {
                    authTicket: r,
                    btId: a,
                    downloadSource: n
                } = t,
                u = {
                    linkId: e,
                    group: i
                };
            r && (u.authTicket = r), a && (u.btId = a), n && (u.downloadSource = n);
            try {
                let t = await o.fetch(s.Url.parse(l.default.apiGatewayUrl).getOrThrow().withPath("/deferred-deep-link/token-api/create-token"), {
                        method: "POST",
                        credentials: "include",
                        headers: {
                            "content-type": "application/json"
                        },
                        body: JSON.stringify(u)
                    }).getOrThrow(),
                    r = await t.json(),
                    a = "object" == typeof r && null !== r && "token" in r && ("string" == typeof r.token || null === r.token) ? r.token : null;
                return c(a, e, t.status), a
            } catch {
                return null
            }
        };
    var m = e.i(309937),
        f = e.i(270784),
        p = e.i(548835);
    let h = async () => ({
        authTicket: null != (0, m.authenticatedUser)() ? await (0, p.getAuthTicket)() : void 0,
        btId: (0, f.getBrowserTrackerId)() || void 0
    }), g = async e => {
        let {
            linkId: t,
            downloadSource: r
        } = e;
        if (null == t) return {};
        let {
            authTicket: a,
            btId: n
        } = await h(), i = await d(t, {
            authTicket: a,
            btId: n,
            downloadSource: r
        });
        return i ? {
            token: i
        } : {}
    };
    e.s(["getDownloadLinkParams", 0, g], 80247);
    let v = ["/games/{placeId}/{placeName}", "/share-links?code={linkId}&type=ExperienceInvite"].map(e => new RegExp(e.replace(/\{.*?\}/g, "([^/]+)"))),
        b = async e => {
            let t = (e => {
                let t = (e => {
                    try {
                        let t = new URL(e).searchParams.get("referralUrl");
                        if (!t) return null;
                        let r = new URL(decodeURIComponent(t));
                        return "/share-links" === r.pathname && "ExperienceAffiliate" === r.searchParams.get("type") ? r.href : null
                    } catch {
                        return null
                    }
                })(e);
                if (t) return t;
                let r = new URL(e);
                return r.search = "", r.hash = "", v.some(e => e.test(r.pathname)) ? r.toString() : null
            })(e);
            if (!t) return "";
            let {
                token: r
            } = await g({
                linkId: t,
                downloadSource: n.Installer
            });
            return r ? `?token=${r}` : ""
        };
    e.s(["getInstallerDeeplinkQueryParams", 0, b], 165188)
}, 690255, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        a = e.i(587541),
        n = e.i(851460),
        i = e.i(813537);
    let o = (0, r.forwardRef)((e, r) => {
        let o, {
            href: s,
            prefetch: l = "none",
            ...u
        } = e;
        return "string" == typeof s ? o = s : s instanceof a.Url ? {
            href: o
        } = s : o = {
            pathname: s.path,
            query: null == s.searchParams ? void 0 : n.UrlSearchParams.new(s.searchParams).toString(),
            hash: s.fragment
        }, (0, t.jsx)(i.Nav.Link, {
            ref: r,
            href: o,
            prefetch: "full" === l || "none" !== l && "auto",
            ...u
        })
    });
    e.s(["Link", 0, o], 690255)
}, 798047, (e, t, r) => {
    "use strict";

    function a(e) {
        let {
            widthInt: t,
            heightInt: r,
            blurWidth: a,
            blurHeight: n,
            blurDataURL: i,
            objectFit: o
        } = e, s = a ? 40 * a : t, l = n ? 40 * n : r, u = s && l ? `viewBox='0 0 ${s} ${l}'` : "";
        return `%3Csvg xmlns='http://www.w3.org/2000/svg' ${u}%3E%3Cfilter id='b' color-interpolation-filters='sRGB'%3E%3CfeGaussianBlur stdDeviation='20'/%3E%3CfeColorMatrix values='1 0 0 0 0 0 1 0 0 0 0 0 1 0 0 0 0 0 100 -1' result='s'/%3E%3CfeFlood x='0' y='0' width='100%25' height='100%25'/%3E%3CfeComposite operator='out' in='s'/%3E%3CfeComposite in2='SourceGraphic'/%3E%3CfeGaussianBlur stdDeviation='20'/%3E%3C/filter%3E%3Cimage width='100%25' height='100%25' x='0' y='0' preserveAspectRatio='${u?"none":"contain"===o?"xMidYMid":"cover"===o?"xMidYMid slice":"none"}' style='filter: url(%23b);' href='${i}'/%3E%3C/svg%3E`
    }
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "getImageBlurSvg", {
        enumerable: !0,
        get: function() {
            return a
        }
    })
}, 811526, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    });
    var a = {
        VALID_LOADERS: function() {
            return i
        },
        imageConfigDefault: function() {
            return o
        }
    };
    for (var n in a) Object.defineProperty(r, n, {
        enumerable: !0,
        get: a[n]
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
    let a = e.r(61509),
        n = e.r(798047),
        i = e.r(811526),
        o = ["-moz-initial", "fill", "none", "scale-down", void 0];

    function s(e) {
        return void 0 !== e.default
    }

    function l(e) {
        return void 0 === e ? e : "number" == typeof e ? Number.isFinite(e) ? e : NaN : "string" == typeof e && /^[0-9]+$/.test(e) ? parseInt(e, 10) : NaN
    }

    function u(e, t) {
        var r;
        let u, c, d, {
                src: m,
                sizes: f,
                unoptimized: p = !1,
                priority: h = !1,
                preload: g = !1,
                loading: v,
                className: b,
                quality: y,
                width: w,
                height: S,
                fill: P = !1,
                style: E,
                overrideSrc: x,
                onLoad: C,
                onLoadingComplete: _,
                placeholder: O = "empty",
                blurDataURL: I,
                fetchPriority: A,
                decoding: R = "async",
                layout: k,
                objectFit: M,
                objectPosition: T,
                lazyBoundary: j,
                lazyRoot: D,
                ...N
            } = e,
            {
                imgConf: L,
                showAltText: U,
                blurComplete: $,
                defaultLoader: z
            } = t,
            F = L || i.imageConfigDefault;
        if ("allSizes" in F) u = F;
        else {
            let e = [...F.deviceSizes, ...F.imageSizes].sort((e, t) => e - t),
                t = F.deviceSizes.sort((e, t) => e - t),
                r = F.qualities?.sort((e, t) => e - t);
            u = {
                ...F,
                allSizes: e,
                deviceSizes: t,
                qualities: r
            }
        }
        if (void 0 === z) throw Object.defineProperty(Error("images.loaderFile detected but the file is missing default export.\nRead more: https://nextjs.org/docs/messages/invalid-images-config"), "__NEXT_ERROR_CODE", {
            value: "E163",
            enumerable: !1,
            configurable: !0
        });
        let W = N.loader || z;
        delete N.loader, delete N.srcSet;
        let B = "__next_img_default" in W;
        if (B) {
            if ("custom" === u.loader) throw Object.defineProperty(Error(`Image with src "${m}" is missing "loader" prop.
Read more: https://nextjs.org/docs/messages/next-image-missing-loader`), "__NEXT_ERROR_CODE", {
                value: "E252",
                enumerable: !1,
                configurable: !0
            })
        } else {
            let e = W;
            W = t => {
                let {
                    config: r,
                    ...a
                } = t;
                return e(a)
            }
        }
        if (k) {
            "fill" === k && (P = !0);
            let e = {
                intrinsic: {
                    maxWidth: "100%",
                    height: "auto"
                },
                responsive: {
                    width: "100%",
                    height: "auto"
                }
            } [k];
            e && (E = {
                ...E,
                ...e
            });
            let t = {
                responsive: "100vw",
                fill: "100vw"
            } [k];
            t && !f && (f = t)
        }
        let G = "",
            q = l(w),
            H = l(S);
        if ((r = m) && "object" == typeof r && (s(r) || void 0 !== r.src)) {
            let e = s(m) ? m.default : m;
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
            if (c = e.blurWidth, d = e.blurHeight, I = I || e.blurDataURL, G = e.src, !P)
                if (q || H) {
                    if (q && !H) {
                        let t = q / e.width;
                        H = Math.round(e.height * t)
                    } else if (!q && H) {
                        let t = H / e.height;
                        q = Math.round(e.width * t)
                    }
                } else q = e.width, H = e.height
        }
        let Q = !h && !g && ("lazy" === v || void 0 === v);
        (!(m = "string" == typeof m ? m : G) || m.startsWith("data:") || m.startsWith("blob:")) && (p = !0, Q = !1), u.unoptimized && (p = !0), B && !u.dangerouslyAllowSVG && m.split("?", 1)[0].endsWith(".svg") && (p = !0);
        let V = l(y),
            K = Object.assign(P ? {
                position: "absolute",
                height: "100%",
                width: "100%",
                left: 0,
                top: 0,
                right: 0,
                bottom: 0,
                objectFit: M,
                objectPosition: T
            } : {}, U ? {} : {
                color: "transparent"
            }, E),
            X = $ || "empty" === O ? null : "blur" === O ? `url("data:image/svg+xml;charset=utf-8,${(0,n.getImageBlurSvg)({widthInt:q,heightInt:H,blurWidth:c,blurHeight:d,blurDataURL:I||"",objectFit:K.objectFit})}")` : `url("${O}")`,
            J = o.includes(K.objectFit) ? "fill" === K.objectFit ? "100% 100%" : "cover" : K.objectFit,
            Y = X ? {
                backgroundSize: J,
                backgroundPosition: K.objectPosition || "50% 50%",
                backgroundRepeat: "no-repeat",
                backgroundImage: X
            } : {},
            Z = function(e) {
                let {
                    config: t,
                    src: r,
                    unoptimized: n,
                    width: i,
                    quality: o,
                    sizes: s,
                    loader: l
                } = e;
                if (n) {
                    if (r.startsWith("/") && !r.startsWith("//")) {
                        let e = (0, a.getDeploymentId)();
                        if (e) {
                            let t = r.indexOf("?");
                            if (-1 !== t) {
                                let a = new URLSearchParams(r.slice(t + 1));
                                a.get("dpl") || (a.append("dpl", e), r = r.slice(0, t) + "?" + a.toString())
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
                    kind: c
                } = function(e, t, r) {
                    let {
                        deviceSizes: a,
                        allSizes: n
                    } = e;
                    if (r) {
                        let e = /(^|\s)(1?\d?\d)vw/g,
                            t = [];
                        for (let a; a = e.exec(r);) t.push(parseInt(a[2]));
                        if (t.length) {
                            let e = .01 * Math.min(...t);
                            return {
                                widths: n.filter(t => t >= a[0] * e),
                                kind: "w"
                            }
                        }
                        return {
                            widths: n,
                            kind: "w"
                        }
                    }
                    return "number" != typeof t ? {
                        widths: a,
                        kind: "w"
                    } : {
                        widths: [...new Set([t, 2 * t].map(e => n.find(t => t >= e) || n[n.length - 1]))],
                        kind: "x"
                    }
                }(t, i, s), d = u.length - 1;
                return {
                    sizes: s || "w" !== c ? s : "100vw",
                    srcSet: u.map((e, a) => `${l({config:t,src:r,quality:o,width:e})} ${"w"===c?e:a+1}${c}`).join(", "),
                    src: l({
                        config: t,
                        src: r,
                        quality: o,
                        width: u[d]
                    })
                }
            }({
                config: u,
                src: m,
                unoptimized: p,
                width: q,
                quality: V,
                sizes: f,
                loader: W
            }),
            ee = Q ? "lazy" : v;
        return {
            props: {
                ...N,
                loading: ee,
                fetchPriority: A,
                width: q,
                height: H,
                decoding: R,
                className: b,
                style: {
                    ...K,
                    ...Y
                },
                sizes: Z.sizes,
                srcSet: Z.srcSet,
                src: x || Z.src
            },
            meta: {
                unoptimized: p,
                preload: g || h,
                placeholder: O,
                fill: P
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
            return s
        }
    });
    let a = e.r(371847),
        n = "u" < typeof window,
        i = n ? () => {} : a.useLayoutEffect,
        o = n ? () => {} : a.useEffect;

    function s(e) {
        let {
            headManager: t,
            reduceComponentsToState: r
        } = e;

        function s() {
            if (t && t.mountedInstances) {
                let e = a.Children.toArray(Array.from(t.mountedInstances).filter(Boolean));
                t.updateHead(r(e))
            }
        }
        return n && (t?.mountedInstances?.add(e.children), s()), i(() => (t?.mountedInstances?.add(e.children), () => {
            t?.mountedInstances?.delete(e.children)
        })), i(() => (t && (t._pendingUpdate = s), () => {
            t && (t._pendingUpdate = s)
        })), o(() => (t && t._pendingUpdate && (t._pendingUpdate(), t._pendingUpdate = null), () => {
            t && t._pendingUpdate && (t._pendingUpdate(), t._pendingUpdate = null)
        })), null
    }
}, 631710, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    });
    var a = {
        default: function() {
            return h
        },
        defaultHead: function() {
            return d
        }
    };
    for (var n in a) Object.defineProperty(r, n, {
        enumerable: !0,
        get: a[n]
    });
    let i = e.r(481258),
        o = e.r(744066),
        s = e.r(809804),
        l = o._(e.r(371847)),
        u = i._(e.r(396611)),
        c = e.r(530272);

    function d() {
        return [(0, s.jsx)("meta", {
            charSet: "utf-8"
        }, "charset"), (0, s.jsx)("meta", {
            name: "viewport",
            content: "width=device-width"
        }, "viewport")]
    }

    function m(e, t) {
        return "string" == typeof t || "number" == typeof t ? e : t.type === l.default.Fragment ? e.concat(l.default.Children.toArray(t.props.children).reduce((e, t) => "string" == typeof t || "number" == typeof t ? e : e.concat(t), [])) : e.concat(t)
    }
    e.r(324668);
    let f = ["name", "httpEquiv", "charSet", "itemProp"];

    function p(e) {
        let t, r, a, n;
        return e.reduce(m, []).reverse().concat(d().reverse()).filter((t = new Set, r = new Set, a = new Set, n = {}, e => {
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
                    for (let t = 0, r = f.length; t < r; t++) {
                        let r = f[t];
                        if (e.props.hasOwnProperty(r))
                            if ("charSet" === r) a.has(r) ? i = !1 : a.add(r);
                            else {
                                let t = e.props[r],
                                    a = n[r] || new Set;
                                ("name" !== r || !o) && a.has(t) ? i = !1 : (a.add(t), n[r] = a)
                            }
                    }
            }
            return i
        })).reverse().map((e, t) => {
            let r = e.key || t;
            return l.default.cloneElement(e, {
                key: r
            })
        })
    }
    let h = function(e) {
        let {
            children: t
        } = e, r = (0, l.useContext)(c.HeadManagerContext);
        return (0, s.jsx)(u.default, {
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
    let a = e.r(481258)._(e.r(371847)),
        n = e.r(811526),
        i = a.default.createContext(n.imageConfigDefault)
}, 728415, (e, t, r) => {
    "use strict";

    function a(e, t) {
        let r = e || 75;
        return t?.qualities?.length ? t.qualities.reduce((e, t) => Math.abs(t - r) < Math.abs(e - r) ? t : e, t.qualities[0]) : r
    }
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "findClosestQuality", {
        enumerable: !0,
        get: function() {
            return a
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
    let a = e.r(728415),
        n = e.r(61509);

    function i(e) {
        let {
            config: t,
            src: r,
            width: i,
            quality: o
        } = e, s = (0, n.getDeploymentId)();
        if (r.startsWith("/") && !r.startsWith("//")) {
            let e = r.indexOf("?");
            if (-1 !== e) {
                let t = new URLSearchParams(r.slice(e + 1)),
                    a = t.get("dpl");
                if (a) {
                    s = a, t.delete("dpl");
                    let n = t.toString();
                    r = r.slice(0, e) + (n ? "?" + n : "")
                }
            }
        }
        if (r.startsWith("/") && r.includes("?") && t.localPatterns?.length === 1 && "**" === t.localPatterns[0].pathname && "" === t.localPatterns[0].search) throw Object.defineProperty(Error(`Image with src "${r}" is using a query string which is not configured in images.localPatterns.
Read more: https://nextjs.org/docs/messages/next-image-unconfigured-localpatterns`), "__NEXT_ERROR_CODE", {
            value: "E871",
            enumerable: !1,
            configurable: !0
        });
        let l = (0, a.findClosestQuality)(o, t);
        return `${t.path}?url=${encodeURIComponent(r)}&w=${i}&q=${l}${r.startsWith("/")&&s?`&dpl=${s}`:""}`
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
    let a = e.r(481258),
        n = e.r(744066),
        i = e.r(809804),
        o = n._(e.r(371847)),
        s = a._(e.r(652447)),
        l = a._(e.r(631710)),
        u = e.r(761805),
        c = e.r(811526),
        d = e.r(106489);
    e.r(324668);
    let m = e.r(409720),
        f = a._(e.r(307724)),
        p = e.r(763426),
        h = {
            deviceSizes: [640, 750, 828, 1080, 1200, 1920, 2048, 3840],
            imageSizes: [32, 48, 64, 96, 128, 256, 384],
            qualities: [75],
            path: "/_next/image",
            loader: "default",
            dangerouslyAllowSVG: !1,
            unoptimized: !0
        };

    function g(e, t, r, a, n, i, o) {
        let s = e?.src;
        e && e["data-loaded-src"] !== s && (e["data-loaded-src"] = s, ("decode" in e ? e.decode() : Promise.resolve()).catch(() => {}).then(() => {
            if (e.parentElement && e.isConnected) {
                if ("empty" !== t && n(!0), r?.current) {
                    let t = new Event("load");
                    Object.defineProperty(t, "target", {
                        writable: !1,
                        value: e
                    });
                    let a = !1,
                        n = !1;
                    r.current({
                        ...t,
                        nativeEvent: t,
                        currentTarget: e,
                        target: e,
                        isDefaultPrevented: () => a,
                        isPropagationStopped: () => n,
                        persist: () => {},
                        preventDefault: () => {
                            a = !0, t.preventDefault()
                        },
                        stopPropagation: () => {
                            n = !0, t.stopPropagation()
                        }
                    })
                }
                a?.current && a.current(e)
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
            srcSet: a,
            sizes: n,
            height: s,
            width: l,
            decoding: u,
            className: c,
            style: d,
            fetchPriority: m,
            placeholder: f,
            loading: h,
            unoptimized: b,
            fill: y,
            onLoadRef: w,
            onLoadingCompleteRef: S,
            setBlurComplete: P,
            setShowAltText: E,
            sizesInput: x,
            onLoad: C,
            onError: _,
            ...O
        } = e, I = (0, o.useCallback)(e => {
            e && (_ && (e.src = e.src), e.complete && g(e, f, w, S, P, b, x))
        }, [r, f, w, S, P, _, b, x]), A = (0, p.useMergedRef)(t, I);
        return (0, i.jsx)("img", {
            ...O,
            ...v(m),
            loading: h,
            width: l,
            height: s,
            decoding: u,
            "data-nimg": y ? "fill" : "1",
            className: c,
            style: d,
            sizes: n,
            srcSet: a,
            src: r,
            ref: A,
            onLoad: e => {
                g(e.currentTarget, f, w, S, P, b, x)
            },
            onError: e => {
                E(!0), "empty" !== f && P(!0), _ && _(e)
            }
        })
    });

    function y(e) {
        let {
            isAppRouter: t,
            imgAttributes: r
        } = e, a = {
            as: "image",
            imageSrcSet: r.srcSet,
            imageSizes: r.sizes,
            crossOrigin: r.crossOrigin,
            referrerPolicy: r.referrerPolicy,
            ...v(r.fetchPriority)
        };
        return t && s.default.preload ? (s.default.preload(r.src, a), null) : (0, i.jsx)(l.default, {
            children: (0, i.jsx)("link", {
                rel: "preload",
                href: r.srcSet ? void 0 : r.src,
                ...a
            }, "__nimg-" + r.src + r.srcSet + r.sizes)
        })
    }
    let w = (0, o.forwardRef)((e, t) => {
        let r = (0, o.useContext)(m.RouterContext),
            a = (0, o.useContext)(d.ImageConfigContext),
            n = (0, o.useMemo)(() => {
                let e = h || a || c.imageConfigDefault,
                    t = [...e.deviceSizes, ...e.imageSizes].sort((e, t) => e - t),
                    r = e.deviceSizes.sort((e, t) => e - t),
                    n = e.qualities?.sort((e, t) => e - t);
                return {
                    ...e,
                    allSizes: t,
                    deviceSizes: r,
                    qualities: n,
                    localPatterns: "u" < typeof window ? a?.localPatterns : e.localPatterns
                }
            }, [a]),
            {
                onLoad: s,
                onLoadingComplete: l
            } = e,
            p = (0, o.useRef)(s);
        (0, o.useEffect)(() => {
            p.current = s
        }, [s]);
        let g = (0, o.useRef)(l);
        (0, o.useEffect)(() => {
            g.current = l
        }, [l]);
        let [v, w] = (0, o.useState)(!1), [S, P] = (0, o.useState)(!1), {
            props: E,
            meta: x
        } = (0, u.getImgProps)(e, {
            defaultLoader: f.default,
            imgConf: n,
            blurComplete: v,
            showAltText: S
        });
        return (0, i.jsxs)(i.Fragment, {
            children: [(0, i.jsx)(b, {
                ...E,
                unoptimized: x.unoptimized,
                placeholder: x.placeholder,
                fill: x.fill,
                onLoadRef: p,
                onLoadingCompleteRef: g,
                setBlurComplete: w,
                setShowAltText: P,
                sizesInput: e.sizes,
                ref: t
            }), x.preload ? (0, i.jsx)(y, {
                isAppRouter: !r,
                imgAttributes: E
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
    var a = {
        default: function() {
            return c
        },
        getImageProps: function() {
            return u
        }
    };
    for (var n in a) Object.defineProperty(r, n, {
        enumerable: !0,
        get: a[n]
    });
    let i = e.r(481258),
        o = e.r(761805),
        s = e.r(699248),
        l = i._(e.r(307724));

    function u(e) {
        let {
            props: t
        } = (0, o.getImgProps)(e, {
            defaultLoader: l.default,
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
    let c = s.Image
}, 931243, (e, t, r) => {
    t.exports = e.r(496801)
}, 175067, e => {
    "use strict";
    let t = null;
    e.s(["getGameLauncher", 0, () => t, "setGameLauncher", 0, e => {
        t = e
    }])
}, 266712, 567950, e => {
    "use strict";
    let t = (e, t, r) => new Promise(a => {
        let n = new CustomEvent(e, {
            cancelable: !0,
            detail: t(a)
        });
        window.dispatchEvent(n) && a(r)
    });
    e.s(["requestFromContainer", 0, t], 567950), e.s(["startAccessManagementUpsell", 0, e => {
        let {
            featureName: r,
            redirectLink: a,
            ampFeatureCheckData: n = [],
            isAsyncCall: i = !0,
            usePrologue: o = !1,
            ampRecourseData: s = null,
            featureSpecificData: l,
            namespace: u,
            wizardIntent: c
        } = e;
        return t("StartAccessManagementUpsell", e => ({
            featureName: r,
            redirectLink: a ?? null,
            ampFeatureCheckData: n,
            isAsyncCall: i,
            usePrologue: o,
            ampRecourseData: s,
            featureSpecificData: l ?? null,
            namespace: u ?? null,
            wizardIntent: c ?? null,
            closeCallback: t => {
                e("Granted" === t)
            }
        }), !1)
    }], 266712)
}, 888104, e => {
    "use strict";
    var t, r, a, n, i, o, s, l, u, c, d, m, f, p, h, g = e.i(371847);
    e.i(912035);
    var v = e.i(376054),
        b = e.i(136927),
        y = e.i(550475),
        w = e.i(42297),
        S = e.i(474754),
        P = e.i(259864),
        E = e.i(414822),
        x = e.i(578889),
        C = e.i(766271);

    function _(e, t) {
        let r = new Set(t);
        return e.filter(e => !r.has(e))
    }
    var O = (t = new WeakMap, r = new WeakMap, a = new WeakMap, n = new WeakMap, i = new WeakMap, o = new WeakMap, s = new WeakMap, l = new WeakMap, u = new WeakMap, c = new WeakMap, d = new WeakSet, m = new WeakSet, f = new WeakSet, p = new WeakSet, h = new WeakSet, class extends x.Subscribable {
        onSubscribe() {
            1 === this.listeners.size && (0, v._)(this, i).forEach(e => {
                e.subscribe(t => {
                    (0, w._)(this, p, k).call(this, e, t)
                })
            })
        }
        onUnsubscribe() {
            this.listeners.size || this.destroy()
        }
        destroy() {
            this.listeners = new Set, (0, v._)(this, i).forEach(e => {
                e.destroy()
            })
        }
        setQueries(e, t) {
            (0, y._)(this, a, e), (0, y._)(this, n, t), P.notifyManager.batch(() => {
                let e = (0, v._)(this, i),
                    t = (0, w._)(this, f, R).call(this, (0, v._)(this, a));
                t.forEach(e => e.observer.setOptions(e.defaultedQueryOptions));
                let n = t.map(e => e.observer),
                    o = n.map(e => e.getCurrentResult()),
                    s = e.length !== n.length,
                    l = n.some((t, r) => t !== e[r]),
                    u = s || l,
                    d = !!u || o.some((e, t) => {
                        let a = (0, v._)(this, r)[t];
                        return !a || !(0, C.shallowEqualObjects)(e, a)
                    });
                (u || d) && (u && ((0, y._)(this, c, t), (0, y._)(this, i, n)), (0, y._)(this, r, o), this.hasListeners() && (u && (_(e, n).forEach(e => {
                    e.destroy()
                }), _(n, e).forEach(e => {
                    e.subscribe(t => {
                        (0, w._)(this, p, k).call(this, e, t)
                    })
                })), (0, w._)(this, h, M).call(this)))
            })
        }
        getCurrentResult() {
            return (0, v._)(this, r)
        }
        getQueries() {
            return (0, v._)(this, i).map(e => e.getCurrentQuery())
        }
        getObservers() {
            return (0, v._)(this, i)
        }
        getOptimisticResult(e, t) {
            let r = (0, w._)(this, f, R).call(this, e),
                a = r.map(e => e.observer.getOptimisticResult(e.defaultedQueryOptions)),
                n = r.map(e => e.defaultedQueryOptions.queryHash);
            return [a, e => (0, w._)(this, m, A).call(this, e ?? a, t, n), () => (0, w._)(this, d, I).call(this, a, r)]
        }
        constructor(e, g, v) {
            super(), (0, S._)(this, d), (0, S._)(this, m), (0, S._)(this, f), (0, S._)(this, p), (0, S._)(this, h), (0, b._)(this, t, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, r, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, a, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, n, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, i, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, o, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, s, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, l, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, u, {
                writable: !0,
                value: void 0
            }), (0, b._)(this, c, {
                writable: !0,
                value: []
            }), (0, y._)(this, t, e), (0, y._)(this, n, v), (0, y._)(this, a, []), (0, y._)(this, i, []), (0, y._)(this, r, []), this.setQueries(g)
        }
    });

    function I(e, t) {
        return t.map((r, a) => {
            let n = e[a];
            return r.defaultedQueryOptions.notifyOnChangeProps ? n : r.observer.trackResult(n, e => {
                t.forEach(t => {
                    t.observer.trackProp(e)
                })
            })
        })
    }

    function A(e, t, a) {
        if (t) {
            let n = (0, v._)(this, u),
                i = void 0 !== a && void 0 !== n && (n.length !== a.length || a.some((e, t) => e !== n[t]));
            return (!(0, v._)(this, o) || (0, v._)(this, r) !== (0, v._)(this, l) || i || t !== (0, v._)(this, s)) && ((0, y._)(this, s, t), (0, y._)(this, l, (0, v._)(this, r)), void 0 !== a && (0, y._)(this, u, a), (0, y._)(this, o, (0, C.replaceEqualDeep)((0, v._)(this, o), t(e)))), (0, v._)(this, o)
        }
        return e
    }

    function R(e) {
        let r = new Map;
        (0, v._)(this, i).forEach(e => {
            let t = e.options.queryHash;
            if (!t) return;
            let a = r.get(t);
            a ? a.push(e) : r.set(t, [e])
        });
        let a = [];
        return e.forEach(e => {
            let n = (0, v._)(this, t).defaultQueryOptions(e),
                i = r.get(n.queryHash)?.shift() ?? new E.QueryObserver((0, v._)(this, t), n);
            a.push({
                defaultedQueryOptions: n,
                observer: i
            })
        }), a
    }

    function k(e, t) {
        let a = (0, v._)(this, i).indexOf(e);
        if (-1 !== a) {
            var n;
            let e;
            (0, y._)(this, r, (n = (0, v._)(this, r), (e = n.slice(0))[a] = t, e)), (0, w._)(this, h, M).call(this)
        }
    }

    function M() {
        if (this.hasListeners()) {
            let e = (0, v._)(this, o),
                t = (0, w._)(this, d, I).call(this, (0, v._)(this, r), (0, v._)(this, c));
            e !== (0, w._)(this, m, A).call(this, t, (0, v._)(this, n)?.combine) && P.notifyManager.batch(() => {
                this.listeners.forEach(e => {
                    e((0, v._)(this, r))
                })
            })
        }
    }
    var T = e.i(391855),
        j = e.i(373201),
        D = e.i(653350),
        N = e.i(997962),
        L = e.i(322910);
    e.s(["useQueries", 0, function(e, t) {
        let {
            queries: r,
            ...a
        } = e, n = (0, T.useQueryClient)(t), i = (0, j.useIsRestoring)(), o = (0, D.useQueryErrorResetBoundary)(), s = g.useMemo(() => r.map(e => {
            let t = n.defaultQueryOptions(e);
            return t._optimisticResults = i ? "isRestoring" : "optimistic", t
        }), [r, n, i]);
        s.forEach(e => {
            (0, L.ensureSuspenseTimers)(e);
            let t = n.getQueryCache().get(e.queryHash);
            (0, N.ensurePreventErrorBoundaryRetry)(e, o, t)
        }), (0, N.useClearResetErrorBoundary)(o);
        let [l] = g.useState(() => new O(n, s, a)), [u, c, d] = l.getOptimisticResult(s, a.combine), m = !i && !1 !== a.subscribed;
        g.useSyncExternalStore(g.useCallback(e => m ? l.subscribe(P.notifyManager.batchCalls(e)) : C.noop, [l, m]), () => l.getCurrentResult(), () => l.getCurrentResult()), g.useEffect(() => {
            l.setQueries(s, a)
        }, [s, a, l]);
        let f = u.some((e, t) => (0, L.shouldSuspend)(s[t], e)) ? u.flatMap((e, t) => {
            let r = s[t];
            if (r && (0, L.shouldSuspend)(r, e)) {
                let e = new E.QueryObserver(n, r);
                return (0, L.fetchOptimistic)(r, e, o)
            }
            return []
        }) : [];
        if (f.length > 0) throw Promise.all(f);
        let p = u.find((e, t) => {
            let r = s[t];
            return r && (0, N.getHasError)({
                result: e,
                errorResetBoundary: o,
                throwOnError: r.throwOnError,
                query: n.getQueryCache().get(r.queryHash),
                suspense: r.suspense
            })
        });
        if (null == p ? void 0 : p.error) throw p.error;
        return c(d())
    }], 888104)
}, 100266, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(888104),
        a = e.i(734899);
    e.i(350223);
    var n = e.i(874296),
        i = e.i(245837),
        o = e.i(646424),
        s = e.i(587541);
    let l = n.nullish(n.string()),
        u = n.looseObject({
            userId: n.number(),
            names: n.nullish(n.looseObject({
                combinedName: l,
                username: l,
                displayName: l,
                alias: l,
                contactName: l,
                platformName: l,
                inExperienceName: l
            }))
        }),
        c = n.object({
            profileDetails: n.nullish(n.array(u))
        }),
        d = async (e, t) => {
            let r = s.Url.parse(i.default.apiGatewayUrl).getOrThrow().withPath("/user-profile-api/v1/user/profiles/get-profiles");
            return (await o.post(r, {
                userIds: [...e],
                fields: [...t]
            }, c, {
                credentials: "include",
                headers: {
                    Accept: "application/json"
                },
                retry: o.defaultBrowserRetryDelay
            })).getOrThrow().profileDetails ?? []
        }, m = async (e, t) => {
            let r = [...new Set(e)],
                a = [];
            for (let e = 0; e < r.length; e += 200) a.push(r.slice(e, e + 200));
            let n = await Promise.all(a.map(e => d(e, t))),
                i = {};
            for (let e of n.flat()) i[e.userId] = e;
            return i
        }, f = e => [...new Set(e)].sort(), p = {
            all: () => ["userProfiles"],
            fields: e => [...p.all(), f(e).join(",")],
            user: (e, t) => [...p.fields(e), t]
        }, h = new Map;
    e.s(["useUserProfiles", 0, function(e, n) {
        let {
            enabled: i = !0,
            staleTime: o = 3e5
        } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, s = (0, t.useMemo)(() => [...new Set(e)], [e]), l = (0, r.useQueries)({
            queries: s.map(e => ({
                queryKey: p.user(n, e),
                queryFn: () => {
                    let t, r, i;
                    return r = (t = f(n)).join(","), null == (i = h.get(r)) && (i = (0, a.batchQuery)({
                        delay: 10,
                        maxSize: 200
                    }, e => m(e, t), (e, t) => e[t] ?? {
                        userId: t
                    }), h.set(r, i)), i(e)
                },
                enabled: i,
                staleTime: o
            }))
        }), u = l.map(e => e.data), c = (0, t.useRef)(null);
        if (c.current?.profiles.length !== u.length || c.current.profiles.some((e, t) => e !== u[t])) {
            let e = {};
            u.forEach(t => {
                null != t && (e[t.userId] = t)
            }), c.current = {
                profiles: u,
                data: e
            }
        }
        let d = i && l.some(e => void 0 === e.data && "error" !== e.status);
        return {
            data: c.current.data,
            isLoading: d
        }
    }, "userProfilesQueryKeys", 0, p], 100266)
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
        a = e.i(682259),
        n = e.i(723941),
        i = e.i(126392),
        o = e.i(744420);
    let s = (e => {
        let {
            userId: t,
            theme: r,
            colorModeThemeOverride: a,
            colorModeCookieOverride: n,
            defaultDark: i
        } = e, {
            documentElement: o
        } = document, s = o.dataset, l = {
            light: "color-mode-light",
            dark: "color-mode-dark",
            system: "color-mode-system"
        }, u = "light-theme", c = "dark-theme", d = "data-theme", m = "theme", f = "data-color-mode", p = "colorMode", h = "colorModeThemeOverride", g = (() => {
            let e;
            if (null != n) return n;
            if (null == t) return "light";
            try {
                let t = localStorage.getItem("theme");
                e = null == t ? null : JSON.parse(t)
            } catch {
                e = null
            }
            if (null != e && 0 !== e.version) return i ? "dark" : "light";
            let r = e?.data ?? [],
                a = r.find(e => {
                    let [r] = e;
                    return r.toString() === t.toString()
                }),
                o = a?.[2] ?? 0;
            if (i && (1 & o) == 0) {
                let e = r.filter(e => {
                        let [r] = e;
                        return r.toString() !== t.toString()
                    }),
                    a = e.slice(+(e.length >= 100));
                a.push([t, 1, 1 | o]);
                try {
                    localStorage.setItem("theme", JSON.stringify({
                        version: 0,
                        data: a
                    }))
                } catch {}
                return "dark"
            }
            let s = Object.keys(l),
                u = a?.[1];
            return (null == u ? null : s[u]) ?? "light"
        })(), v = window.matchMedia("(prefers-color-scheme: dark)"), b = () => {
            let {
                classList: e
            } = document.body;
            e.toggle(u, !0), e.toggle(c, !1)
        }, y = () => {
            let {
                classList: e
            } = document.body;
            e.toggle(c, !0), e.toggle(u, !1)
        }, w = e => {
            e ? y() : b()
        }, S = e => {
            w(e.matches)
        }, P = e => {
            let {
                classList: t
            } = document.body;
            for (let [r, a] of Object.entries(l)) t.toggle(a, r === e)
        }, E = e => {
            switch (e) {
                case "system":
                    return P(e), w(v.matches), v.addEventListener("change", S), !0;
                case "light":
                    return P(e), v.removeEventListener("change", S), b(), !0;
                case "dark":
                    return P(e), v.removeEventListener("change", S), y(), !0;
                default:
                    return !1
            }
        }, x = () => {
            let e = document.body.dataset;
            E(e[p]) || !e[m] && E(s[h]) || E(s[p])
        }, C = () => {
            let {
                classList: e,
                dataset: t
            } = document.body, r = t[m] || s[m];
            if (!r) return;
            let a = `theme-${r}`;
            for (let t of [...e]) t.startsWith("theme-") && t !== a && e.remove(t);
            e.toggle(a, !0)
        };
        o.classList.remove(...Object.values(l), u, c), s[m] = r, s[h] = a ?? "", s[p] = g;
        let _ = new MutationObserver(x);
        _.observe(o, {
            attributeFilter: ["data-color-mode-theme-override", f]
        });
        let O = () => {
                _.observe(document.body, {
                    attributeFilter: [d, f, "class"]
                }), x()
            },
            I = new MutationObserver(C);
        I.observe(o, {
            attributeFilter: [d]
        });
        let A = () => {
            I.observe(document.body, {
                attributeFilter: [d, "class"]
            }), C()
        };
        null == document.body ? new MutationObserver((e, t) => {
            null != document.body && (t.disconnect(), O(), A())
        }).observe(o, {
            childList: !0
        }) : (O(), A())
    }).toString();
    var l = e.i(814102);
    e.s(["default", 0, function(e) {
        let {
            userId: u,
            theme: c,
            colorMode: d,
            defaultDark: m,
            nonce: f
        } = e, p = (0, r.useRef)(!1);
        return (0, o.useServerInsertedHTML)(() => {
            if (p.current) return;
            p.current = !0;
            let e = n.serialize({
                userId: null == u ? void 0 : (0, i.userIdToNumber)(u),
                theme: c,
                colorModeThemeOverride: (0, a.recordGet)(l.colorModeOverrideByTheme, c),
                colorModeCookieOverride: d ?? void 0,
                defaultDark: !!m || void 0
            });
            return (0, t.jsx)("script", {
                blocking: "render",
                nonce: f,
                children: `(${s})(${e.value})`
            }, "appearance")
        }), null
    }], 437080)
}, 506630, e => {
    "use strict";
    var t = e.i(682259),
        r = e.i(357355),
        a = e.i(814102);
    e.i(350223);
    var n = e.i(874296),
        i = e.i(646424),
        o = e.i(519003);
    let s = n.object({
            accountTheme: n.object({
                currentValue: n.string()
            })
        }),
        l = {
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
            } = r.document.documentElement, n = (e => {
                let {
                    isKids: t,
                    theme: r
                } = e;
                return "default" === r && t ? "kids" : r
            })(l);
            e[a.themeDatasetAttr] = n, e[a.colorModeThemeOverrideDatasetAttr] = (0, t.recordGet)(a.colorModeOverrideByTheme, n) ?? ""
        },
        c = {
            controller: null
        },
        d = () => {
            c.controller?.abort();
            let e = new AbortController,
                {
                    signal: r
                } = e,
                n = {
                    controller: e
                };
            c = n, (e => {
                let {
                    signal: r
                } = e;
                return i.get((0, o.getPageBaseUrls)().apiGateway.withPath("/user-settings-api/v2/user-settings/settings-and-options-subset").withSearchParams({
                    requestedUserSettings: "accountTheme"
                }), s, {
                    credentials: "include",
                    signal: r
                }).map(e => {
                    let r = e.accountTheme.currentValue.replaceAll(/([a-z])([A-Z0-9])/g, "$1-$2").toLowerCase();
                    return (0, t.arrayIncludes)(a.appThemes, r) ? r : null
                })
            })({
                signal: r
            }).inspect(e => {
                null == e || r.aborted || l.theme !== e && (l.theme = e, u())
            }).getOrNull().finally(() => {
                n.controller = null
            })
        },
        m = !1;
    e.s(["init", 0, e => {
        let {
            isKids: n,
            isKidsTimestamp: i,
            theme: o,
            themeTimestamp: s
        } = e;
        if (m) l.isKidsTimestamp < i && (l.isKidsTimestamp = i, l.isKids !== n && (l.isKids = n, u())), l.themeTimestamp < s && (l.themeTimestamp = s, l.theme !== o && d());
        else {
            m = !0, l.isKids = n, l.isKidsTimestamp = i, l.theme = o, l.themeTimestamp = s;
            let e = r.document?.documentElement.dataset[a.colorModeDatasetAttr];
            null != e && (0, t.arrayIncludes)(a.colorModes, e) && (l.colorMode = e)
        }
    }, "refetchTheme", 0, d, "updateColorMode", 0, e => {
        l.colorMode === e || (l.colorMode = e, null != r.document && (r.document.documentElement.dataset[a.colorModeDatasetAttr] = e))
    }], 506630)
}, 990645, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(357355),
        a = e.i(506630),
        n = e.i(883355),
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
                            let e = n.getItem("theme");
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
                    let s = (e = r.find(e => {
                        let [t] = e;
                        return t.toString() === o
                    }), null == (t = e?.[1]) ? null : i.colorModes[t]);
                    if (null == s) return;
                    (0, a.updateColorMode)(s)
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
        a = e.i(506630);
    e.s(["default", 0, function(e) {
        let {
            appearance: n
        } = e, {
            state: i
        } = (0, r.castFromNewType)(n), {
            isKids: o,
            isKidsTimestamp: s,
            theme: l,
            themeTimestamp: u
        } = i;
        return (0, t.useLayoutEffect)(() => {
            (0, a.init)({
                isKids: o,
                isKidsTimestamp: s,
                theme: l,
                themeTimestamp: u
            })
        }, [o, s, l, u]), null
    }])
}, 369554, e => {
    "use strict";
    var t = e.i(371847);
    e.i(350223);
    var r = e.i(874296),
        a = e.i(315607),
        n = e.i(506630),
        i = e.i(217827);
    let o = r.object({
            SettingsChanged: r.array(r.unknown())
        }),
        s = !1;
    e.s(["default", 0, function() {
        let e = (0, t.use)((0, i.getRealtimeClient)());
        return (0, t.useEffect)(() => {
            null == e || s || (s = !0, e.Subscribe("UserSettingsChanged", e => {
                let t = a.safeParse(o, e);
                t.data?.SettingsChanged.includes("AccountTheme") && (0, n.refetchTheme)()
            }))
        }, [e]), null
    }])
}, 418568, e => {
    "use strict";
    var t = e.i(646424),
        r = e.i(519003);
    e.i(350223);
    var a = e.i(874296);
    let n = a.object({
        gpcVersion: a.number(),
        cooldownPeriodInMs: a.number(),
        cooldownPeriodFuzzyInMs: a.number()
    });
    e.s(["getGlobalPrivacyControlPolicy", 0, () => t.get((0, r.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/user-settings-global-privacy-control-policy"), n), "postGlobalPrivacyControl", 0, () => t.postUntyped((0, r.getPageBaseUrls)().apiGateway.withPath("/user-settings-api/v1/user-settings/gpc"), "", {
        credentials: "include"
    })], 418568)
}, 233971, e => {
    "use strict";
    var t = e.i(360702),
        r = e.i(646424),
        a = e.i(519003),
        n = e.i(418568);
    e.s(["getIsYourPrivacyChoicesModalEnabled", 0, () => r.getUntyped((0, a.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/footer-ui"), {
        credentials: "include"
    }).map(e => null != e && "object" == typeof e && !Array.isArray(e) && !0 === e.IsPrivacyChoiceModalEnabled), "getModalData", 0, e => {
        let i = !0 === window.navigator.globalPrivacyControl;
        return null == e ? (0, t.okAsync)({
            isGpcEnabled: i,
            canUserManageAdsSettings: !1,
            isAdsSellShareDataEnabled: !1
        }) : (0, n.postGlobalPrivacyControl)().andThen(() => {
            let e;
            return t.AsyncResult.all([r.getUntyped((0, a.getPageBaseUrls)().apiGateway.withPath("/user-settings-api/v1/user-settings"), {
                credentials: "include"
            }).map(e => null != e && "object" == typeof e && !Array.isArray(e) && "Enabled" === e.allowSellShareData), (e = (0, a.getPageBaseUrls)().apiGateway.withPath("/access-management/v1/upsell-feature-access").withSearchParams({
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
}, 190230, e => {
    "use strict";
    var t = e.i(371847);
    let r = 0;
    e.s(["default", 0, function() {
        let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "«r",
            a = (0, t.useRef)();
        return a.current || (r += 1, a.current = `${e}${r}`), a.current
    }])
}, 570391, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(18731);
    e.s(["useSize", 0, function(e) {
        let [a, n] = t.useState(void 0);
        return (0, r.useLayoutEffect)(() => {
            if (e) {
                n({
                    width: e.offsetWidth,
                    height: e.offsetHeight
                });
                let t = new ResizeObserver(t => {
                    let r, a;
                    if (!Array.isArray(t) || !t.length) return;
                    let i = t[0];
                    if ("borderBoxSize" in i) {
                        let e = i.borderBoxSize,
                            t = Array.isArray(e) ? e[0] : e;
                        r = t.inlineSize, a = t.blockSize
                    } else r = e.offsetWidth, a = e.offsetHeight;
                    n({
                        width: r,
                        height: a
                    })
                });
                return t.observe(e, {
                    box: "border-box"
                }), () => t.unobserve(e)
            }
            n(void 0)
        }, [e]), a
    }])
}, 23493, e => {
    "use strict";
    e.s(["INPUT_BACKGROUND_BY_VARIANT", 0, {
        Standard: "bg-none",
        Contrast: "bg-shift-200",
        Utility: "bg-none"
    }, "INPUT_STROKE_BY_VARIANT", 0, {
        Standard: "stroke-standard",
        Contrast: "stroke-none",
        Utility: "stroke-none"
    }, "INPUT_VARIANTS", 0, ["Standard", "Contrast", "Utility"]])
}, 813537, e => {
    "use strict";
    var t = e.i(744420),
        r = e.i(371847),
        a = e.i(745911),
        n = r["use".trim()],
        i = e.i(254351),
        o = e.i(730828),
        s = e.i(484912),
        l = e.i(809804),
        u = e.i(674123),
        c = e.i(880983);
    let d = function(e) {
        let {
            Link: c,
            config: d,
            getPathname: m,
            ...f
        } = function(e, a) {
            var u, c, d;
            let m = {
                    ...u = a || {},
                    localePrefix: "object" == typeof(d = u.localePrefix) ? d : {
                        mode: d || "always"
                    },
                    localeCookie: !!((c = u.localeCookie) ?? 1) && {
                        name: "NEXT_LOCALE",
                        sameSite: "lax",
                        ..."object" == typeof c && c
                    },
                    localeDetection: u.localeDetection ?? !0,
                    alternateLinks: u.alternateLinks ?? !0
                },
                f = m.pathnames,
                p = (0, r.forwardRef)(function(t, r) {
                    let a, s, {
                        href: u,
                        locale: c,
                        ...d
                    } = t;
                    "object" == typeof u ? (a = u.pathname, s = u.params) : a = u;
                    let p = (0, i.isLocalizableHref)(u),
                        g = e(),
                        v = (0, i.isPromise)(g) ? n(g) : g,
                        b = p ? h({
                            locale: c || v,
                            href: null == f ? a : {
                                pathname: a,
                                params: s
                            },
                            forcePrefix: null != c || void 0
                        }) : a;
                    return (0, l.jsx)(o.default, {
                        ref: r,
                        href: "object" == typeof u ? {
                            ...u,
                            pathname: b
                        } : b,
                        locale: c,
                        localeCookie: m.localeCookie,
                        ...d
                    })
                });

            function h(e) {
                let t, {
                    forcePrefix: r,
                    href: a,
                    locale: n
                } = e;
                return null == f ? "object" == typeof a ? (t = a.pathname, a.query && (t += (0, s.serializeSearchParams)(a.query))) : t = a : t = (0, s.compileLocalizedPathname)({
                    locale: n,
                    ...(0, s.normalizeNameOrNameWithParams)(a),
                    pathnames: m.pathnames
                }), (0, s.applyPathnamePrefix)(t, n, m, r)
            }

            function g(e) {
                return function(t) {
                    for (var r = arguments.length, a = Array(r > 1 ? r - 1 : 0), n = 1; n < r; n++) a[n - 1] = arguments[n];
                    return e(h(t), ...a)
                }
            }
            return {
                config: m,
                Link: p,
                redirect: g(t.redirect),
                permanentRedirect: g(t.permanentRedirect),
                getPathname: h
            }
        }(a.useLocale, e);
        return {
            ...f,
            Link: c,
            usePathname: function() {
                let e, n, o = (e = (0, t.usePathname)(), n = (0, a.useLocale)(), (0, r.useMemo)(() => {
                        if (!e) return e;
                        let t = e,
                            r = (0, i.getLocalePrefix)(n, d.localePrefix);
                        if ((0, i.hasPathnamePrefixed)(r, e)) t = (0, i.unprefixPathname)(e, r);
                        else if ("never" !== d.localePrefix.mode && d.localePrefix.prefixes) {
                            let r = (0, i.getLocaleAsPrefix)(n);
                            (0, i.hasPathnamePrefixed)(r, e) && (t = (0, i.unprefixPathname)(e, r))
                        }
                        return t
                    }, [d.localePrefix, n, e])),
                    l = (0, a.useLocale)();
                return (0, r.useMemo)(() => o && d.pathnames ? (0, s.getRoute)(l, o, d.pathnames) : o, [l, o])
            },
            useRouter: function() {
                let e = (0, t.useRouter)(),
                    n = (0, a.useLocale)(),
                    i = (0, t.usePathname)();
                return (0, r.useMemo)(() => {
                    function t(e) {
                        return function(t, r) {
                            let {
                                locale: a,
                                ...o
                            } = r || {}, s = [m({
                                href: t,
                                locale: a || n,
                                forcePrefix: null != a || void 0
                            })];
                            Object.keys(o).length > 0 && s.push(o), (0, u.default)(d.localeCookie, i, n, a), e(...s)
                        }
                    }
                    return {
                        ...e,
                        push: t(e.push),
                        replace: t(e.replace),
                        prefetch: t(e.prefetch)
                    }
                }, [n, i, e])
            },
            getPathname: m
        }
    }({
        locales: c.locales,
        defaultLocale: c.defaultLocale,
        localePrefix: {
            mode: "as-needed",
            prefixes: Object.fromEntries([...c.locales.map(e => [e, " "]), [c.defaultLocale, `/${c.defaultLanguage}`], ...Object.entries(c.urlLocalePrefixToLanguage).map(e => {
                let [t, r] = e;
                return [t, `/${r}`]
            })])
        },
        localeDetection: !1,
        localeCookie: !1,
        alternateLinks: !1
    });
    e.s(["Nav", 0, d], 813537)
}, 326602, e => {
    "use strict";
    var t = e.i(587541),
        r = e.i(851460);
    e.s(["intoUrl", 0, e => {
        if (e instanceof t.Url) return e.href;
        if ("string" == typeof e) return e;
        let {
            path: a,
            searchParams: n,
            fragment: i
        } = e, o = null == n ? "" : r.UrlSearchParams.new(n).toString(), s = "" === o ? "" : `?${o}`, l = i ? i.startsWith("#") ? i : `#${i}` : "";
        return `${a}${s}${l}`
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
        a = e.i(851460),
        n = e.i(326602),
        i = e.i(813537),
        o = e.i(784859);
    let s = () => o.isServer ? "" : window.location.hash;
    e.s(["useFragment", 0, () => {
        let [e, r] = (0, t.useState)(s());
        return (0, t.useEffect)(() => {
            let e = () => {
                r(s())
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
                e.push((0, n.intoUrl)(t), r)
            },
            replace: (t, r) => {
                e.replace((0, n.intoUrl)(t), r)
            },
            prefetch: (t, r) => {
                e.prefetch((0, n.intoUrl)(t), r)
            }
        }), [e])
    }, "useSearchParams", 0, () => a.UrlSearchParams.fromURLSearchParams((0, r.useSearchParams)()), "useUnsanitizedSearchParams", 0, () => a.UrlSearchParams.fromURLSearchParams((0, r.useSearchParams)(), !1)], 931070)
}]);

//# debugId=baecdc40-0ece-4bdc-8aa0-190f145c7720
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0p8gt02-terkm.js.map