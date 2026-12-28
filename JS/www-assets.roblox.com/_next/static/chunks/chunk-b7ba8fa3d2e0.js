;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "c22ef727-ba7e-3cb6-1260-166ae46e409d")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 407175, e => {
    e.q("https://www-assets.roblox.com/_next/static/media/privacyChoices.107knwhsvo2xp.webp")
}, 559659, e => {
    "use strict";
    var t = e.i(160963),
        r = e.i(214147);
    let a = [],
        i = !1,
        n = !1;

    function l() {
        let e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
        for (let t of a) t(e)
    }
    e.s(["createFireTelemetryHistogram", 0, function(e, s) {
        let o, u = s.flushIntervalMs ?? 5e3;

        function d(e, t) {
            if (s.onError) try {
                s.onError(e, t)
            } catch (r) {
                console.error(e, t, r)
            } else console.error(e, t)
        }
        if (!(0, r.isValidIdentifier)(e)) return d(`@rbx/web-telemetry: invalid featureName "${e}"`, {
            name: e
        }), () => {};
        let c = new Map;

        function f() {
            let r = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
            if (0 !== c.size) try {
                let e, a, i, l;
                e = c, c = new Map, a = Date.now(), i = Array.from(e.values(), e => {
                    let {
                        bucketIndices: t,
                        countsInBuckets: r
                    } = function(e) {
                        let t = [],
                            r = [];
                        for (let [a, i] of e) i > 0 && (t.push(a), r.push(i));
                        return {
                            bucketIndices: t,
                            countsInBuckets: r
                        }
                    }(e.bucketCounts);
                    return {
                        name: e.name,
                        sum: e.sum,
                        count: e.count,
                        bucketIndices: t,
                        countsInBuckets: r,
                        timestampMs: a,
                        attributes: e.attributes
                    }
                }), l = "u" > typeof crypto && "function" == typeof crypto.randomUUID ? crypto.randomUUID() : `web-telemetry-${Date.now()}-${Math.random().toString(16).slice(2)}`, r || n || "u" > typeof document && "hidden" === document.visibilityState ? (0, t.sendHistogramBatchSync)(i, a, 1, l) : (0, t.sendHistogramBatch)(i, a, 1, l)
            } catch (t) {
                d(`@rbx/web-telemetry: failed to send histograms: ${String(t)}`, {
                    name: e
                })
            }
        }
        return a.push(f), i || ("u" > typeof document && document.addEventListener("visibilitychange", () => {
                "hidden" === document.visibilityState && l()
            }), window.addEventListener("beforeunload", () => {
                n = !0, l()
            }), i = !0),
            function(t, a, i) {
                let n = `${e}_${t}`;
                if (! function(e, t) {
                        if (!(0, r.isValidIdentifier)(e)) return !1;
                        if (t) {
                            for (let e of Object.keys(t))
                                if (!(0, r.isValidIdentifier)(e)) return !1
                        }
                        return !0
                    }(n, a)) return void d("@rbx/web-telemetry: invalid event name or attribute key", {
                    name: t
                });
                let l = i ?? 0;
                if (!Number.isFinite(l)) return void d("@rbx/web-telemetry: value must be a finite number", {
                    name: t
                });
                let s = a && Object.keys(a).length > 0 ? a : void 0,
                    m = function(e, t) {
                        if (!t || 0 === Object.keys(t).length) return e;
                        let r = Object.keys(t).sort().map(e => `${e}=${t[e]}`).join("&");
                        return `${e}|${r}`
                    }(n, s),
                    p = c.get(m);
                p || (p = {
                    name: n,
                    attributes: s,
                    sum: 0,
                    count: 0,
                    bucketCounts: new Map
                }, c.set(m, p)), p.sum += l, p.count += 1;
                let h = function(e) {
                    if (e <= 0) return -1;
                    if (e < 1e-4) return 1;
                    if (e > 1e11) return 272;
                    let t = Math.log10(e),
                        r = Math.floor((t - -4) * 18);
                    return 1e-9 > Math.abs((t - -4) * 18 - r) && r > 0 && (r -= 1), r + 2
                }(l);
                p.bucketCounts.set(h, (p.bucketCounts.get(h) ?? 0) + 1),
                    function e() {
                        void 0 === o && (o = setTimeout(() => {
                            o = void 0, f(), c.size > 0 && e()
                        }, u))
                    }()
            }
    }, "flushTelemetryHistograms", 0, function() {
        l(!0)
    }])
}, 207887, e => {
    "use strict";
    var t = e.i(805502),
        r = e.i(353296),
        a = e.i(691681),
        i = e.i(7284),
        n = e.i(371847);
    let l = (0, n.forwardRef)((e, l) => {
        let {
            title: s,
            icon: o,
            actionLabel: u,
            onAction: d,
            actions: c,
            onClose: f,
            closeIconAriaLabel: m = "Dismiss snackbar",
            shouldAutoDismiss: p,
            autoDismissDurationMs: h,
            className: g,
            ...v
        } = e, [y, b] = (0, n.useState)("enter"), w = (0, n.useRef)(void 0), x = (0, n.useRef)(void 0), S = (0, n.useRef)(void 0), E = (0, n.useRef)(null), C = c ?? (u && d && n.default.createElement(r.Button, {
            size: "Small",
            variant: "Utility",
            className: "content-inverse-emphasis",
            onClick: d,
            ref: E
        }, u)), _ = !!C, P = s.length > 80, O = p ?? !0, k = 4e3;
        _ && (k = P ? 1e4 : 7e3);
        let M = h ?? k,
            R = (0, n.useCallback)(() => {
                "exit" !== y && (b("exit"), void 0 !== x.current && (window.clearTimeout(x.current), x.current = void 0), S.current = window.setTimeout(() => {
                    f?.()
                }, 150))
            }, [f, y]);
        (0, n.useEffect)(() => (w.current = window.requestAnimationFrame(() => {
            b("idle")
        }), () => {
            void 0 !== w.current && window.cancelAnimationFrame(w.current)
        }), []), (0, n.useEffect)(() => {
            void 0 !== x.current && (window.clearTimeout(x.current), x.current = void 0), O && "exit" !== y && (x.current = window.setTimeout(() => {
                R()
            }, M))
        }, [M, O, y, R]), (0, n.useEffect)(() => {
            _ && E.current?.focus()
        }, [_]), (0, n.useEffect)(() => () => {
            void 0 !== x.current && window.clearTimeout(x.current), void 0 !== S.current && window.clearTimeout(S.current), void 0 !== w.current && window.cancelAnimationFrame(w.current)
        }, []);
        let j = {
                position: "fixed",
                left: "50%",
                bottom: "max(var(--padding-xxlarge, 32px), env(safe-area-inset-bottom))",
                transform: `translate(-50%, ${"idle"===y?"0":"120%"})`,
                zIndex: "var(--foundation-portal-zindex, 9999)"
            },
            I = v.style ? {
                ...j,
                ...v.style
            } : j;
        return n.default.createElement("div", {
            ref: l,
            role: "status",
            "aria-live": "polite",
            className: (0, i.default)("flex items-center gap-xxlarge radius-medium shadow-transient-low bg-inverse-surface-0 padding-x-medium padding-y-medium stroke-standard shrink-0", "max-width-[480px] min-height-[48px]", "min-width-[min(100%-max(2_*_var(--margin-small),env(safe-area-inset-left)+env(safe-area-inset-right)),393px)]", "foundation-web-portal-zindex pointer-events-auto", "exit" === y ? "ease-standard-in" : "ease-standard-out", g),
            style: {
                ...I,
                transitionDuration: `${"exit"===y?150:200}ms`,
                transitionProperty: "transform"
            },
            ...v
        }, n.default.createElement("div", {
            className: "flex items-center gap-medium grow-1 basis-0 min-h-[40px]"
        }, o && n.default.createElement(t.Icon, {
            name: o,
            size: "Small",
            className: "shrink-0 content-inverse-emphasis"
        }), n.default.createElement("div", {
            className: "grow-1 basis-0 text-caption-large content-inverse-emphasis text-truncate-end"
        }, s)), n.default.createElement("div", {
            className: "flex items-center justify-end gap-small shrink-0"
        }, C, f && n.default.createElement(a.CloseAffordance, {
            variant: "Utility",
            size: "Small",
            isCircular: !0,
            className: "content-inverse-emphasis",
            "aria-label": m,
            onClick: R
        })))
    });
    e.s(["Snackbar", 0, l])
}, 813537, e => {
    "use strict";
    var t = e.i(744420),
        r = e.i(371847),
        a = e.i(745911),
        i = r["use".trim()],
        n = e.i(254351),
        l = e.i(730828),
        s = e.i(484912),
        o = e.i(809804),
        u = e.i(674123),
        d = e.i(880983);
    let c = function(e) {
        let {
            Link: d,
            config: c,
            getPathname: f,
            ...m
        } = function(e, a) {
            var u, d, c;
            let f = {
                    ...u = a || {},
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
                    let a, s, {
                        href: u,
                        locale: d,
                        ...c
                    } = t;
                    "object" == typeof u ? (a = u.pathname, s = u.params) : a = u;
                    let p = (0, n.isLocalizableHref)(u),
                        g = e(),
                        v = (0, n.isPromise)(g) ? i(g) : g,
                        y = p ? h({
                            locale: d || v,
                            href: null == m ? a : {
                                pathname: a,
                                params: s
                            },
                            forcePrefix: null != d || void 0
                        }) : a;
                    return (0, o.jsx)(l.default, {
                        ref: r,
                        href: "object" == typeof u ? {
                            ...u,
                            pathname: y
                        } : y,
                        locale: d,
                        localeCookie: f.localeCookie,
                        ...c
                    })
                });

            function h(e) {
                let t, {
                    forcePrefix: r,
                    href: a,
                    locale: i
                } = e;
                return null == m ? "object" == typeof a ? (t = a.pathname, a.query && (t += (0, s.serializeSearchParams)(a.query))) : t = a : t = (0, s.compileLocalizedPathname)({
                    locale: i,
                    ...(0, s.normalizeNameOrNameWithParams)(a),
                    pathnames: f.pathnames
                }), (0, s.applyPathnamePrefix)(t, i, f, r)
            }

            function g(e) {
                return function(t) {
                    for (var r = arguments.length, a = Array(r > 1 ? r - 1 : 0), i = 1; i < r; i++) a[i - 1] = arguments[i];
                    return e(h(t), ...a)
                }
            }
            return {
                config: f,
                Link: p,
                redirect: g(t.redirect),
                permanentRedirect: g(t.permanentRedirect),
                getPathname: h
            }
        }(a.useLocale, e);
        return {
            ...m,
            Link: d,
            usePathname: function() {
                let e, i, l = (e = (0, t.usePathname)(), i = (0, a.useLocale)(), (0, r.useMemo)(() => {
                        if (!e) return e;
                        let t = e,
                            r = (0, n.getLocalePrefix)(i, c.localePrefix);
                        if ((0, n.hasPathnamePrefixed)(r, e)) t = (0, n.unprefixPathname)(e, r);
                        else if ("never" !== c.localePrefix.mode && c.localePrefix.prefixes) {
                            let r = (0, n.getLocaleAsPrefix)(i);
                            (0, n.hasPathnamePrefixed)(r, e) && (t = (0, n.unprefixPathname)(e, r))
                        }
                        return t
                    }, [c.localePrefix, i, e])),
                    o = (0, a.useLocale)();
                return (0, r.useMemo)(() => l && c.pathnames ? (0, s.getRoute)(o, l, c.pathnames) : l, [o, l])
            },
            useRouter: function() {
                let e = (0, t.useRouter)(),
                    i = (0, a.useLocale)(),
                    n = (0, t.usePathname)();
                return (0, r.useMemo)(() => {
                    function t(e) {
                        return function(t, r) {
                            let {
                                locale: a,
                                ...l
                            } = r || {}, s = [f({
                                href: t,
                                locale: a || i,
                                forcePrefix: null != a || void 0
                            })];
                            Object.keys(l).length > 0 && s.push(l), (0, u.default)(c.localeCookie, n, i, a), e(...s)
                        }
                    }
                    return {
                        ...e,
                        push: t(e.push),
                        replace: t(e.replace),
                        prefetch: t(e.prefetch)
                    }
                }, [i, n, e])
            },
            getPathname: f
        }
    }({
        locales: d.locales,
        defaultLocale: d.defaultLocale,
        localePrefix: {
            mode: "as-needed",
            prefixes: Object.fromEntries(d.locales.map(e => {
                if (e === d.defaultLocale) return [e, `/${d.defaultLanguage}`];
                let t = (0, d.localeToUrlLanguagePrefix)(e);
                return [e, null == t ? " " : `/${t}`]
            }))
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
            path: a,
            searchParams: i,
            fragment: n
        } = e, l = null == i ? "" : r.UrlSearchParams.new(i).toString(), s = "" === l ? "" : `?${l}`, o = n ? n.startsWith("#") ? n : `#${n}` : "";
        return `${a}${s}${o}`
    }])
}, 931070, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(744420),
        a = e.i(851460),
        i = e.i(326602),
        n = e.i(813537),
        l = e.i(784859);
    let s = () => l.isServer ? "" : window.location.hash;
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
    }, "usePath", 0, () => n.Nav.usePathname(), "useRouter", 0, () => {
        let e = n.Nav.useRouter();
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
                e.push((0, i.intoUrl)(t), r)
            },
            replace: (t, r) => {
                e.replace((0, i.intoUrl)(t), r)
            },
            prefetch: (t, r) => {
                e.prefetch((0, i.intoUrl)(t), r)
            }
        }), [e])
    }, "useSearchParams", 0, () => a.UrlSearchParams.fromURLSearchParams((0, r.useSearchParams)()), "useUnsanitizedSearchParams", 0, () => a.UrlSearchParams.fromURLSearchParams((0, r.useSearchParams)(), !1)], 931070)
}, 351853, (e, t, r) => {
    var a = 0 / 0,
        i = /^\s+|\s+$/g,
        n = /^[-+]0x[0-9a-f]+$/i,
        l = /^0b[01]+$/i,
        s = /^0o[0-7]+$/i,
        o = parseInt,
        u = e.g && e.g.Object === Object && e.g,
        d = "object" == typeof self && self && self.Object === Object && self,
        c = u || d || Function("return this")(),
        f = Object.prototype.toString,
        m = Math.max,
        p = Math.min,
        h = function() {
            return c.Date.now()
        };

    function g(e) {
        var t = typeof e;
        return !!e && ("object" == t || "function" == t)
    }

    function v(e) {
        if ("number" == typeof e) return e;
        if ("symbol" == typeof(t = e) || t && "object" == typeof t && "[object Symbol]" == f.call(t)) return a;
        if (g(e)) {
            var t, r = "function" == typeof e.valueOf ? e.valueOf() : e;
            e = g(r) ? r + "" : r
        }
        if ("string" != typeof e) return 0 === e ? e : +e;
        e = e.replace(i, "");
        var u = l.test(e);
        return u || s.test(e) ? o(e.slice(2), u ? 2 : 8) : n.test(e) ? a : +e
    }
    t.exports = function(e, t, r) {
        var a, i, n, l, s, o, u = 0,
            d = !1,
            c = !1,
            f = !0;
        if ("function" != typeof e) throw TypeError("Expected a function");

        function y(t) {
            var r = a,
                n = i;
            return a = i = void 0, u = t, l = e.apply(n, r)
        }

        function b(e) {
            var r = e - o,
                a = e - u;
            return void 0 === o || r >= t || r < 0 || c && a >= n
        }

        function w() {
            var e, r, a, i = h();
            if (b(i)) return x(i);
            s = setTimeout(w, (e = i - o, r = i - u, a = t - e, c ? p(a, n - r) : a))
        }

        function x(e) {
            return (s = void 0, f && a) ? y(e) : (a = i = void 0, l)
        }

        function S() {
            var e, r = h(),
                n = b(r);
            if (a = arguments, i = this, o = r, n) {
                if (void 0 === s) return u = e = o, s = setTimeout(w, t), d ? y(e) : l;
                if (c) return s = setTimeout(w, t), y(o)
            }
            return void 0 === s && (s = setTimeout(w, t)), l
        }
        return t = v(t) || 0, g(r) && (d = !!r.leading, n = (c = "maxWait" in r) ? m(v(r.maxWait) || 0, t) : n, f = "trailing" in r ? !!r.trailing : f), S.cancel = function() {
            void 0 !== s && clearTimeout(s), u = 0, a = o = i = s = void 0
        }, S.flush = function() {
            return void 0 === s ? l : x(h())
        }, S
    }
}, 250646, e => {
    "use strict";
    var t = e.i(371847);
    e.i(351853);
    var r = "u" > typeof window ? t.useLayoutEffect : t.useEffect,
        a = "u" < typeof window;
    e.s(["useMediaQuery", 0, function(e) {
        let {
            defaultValue: i = !1,
            initializeWithValue: n = !0
        } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, l = e => a ? i : window.matchMedia(e).matches, [s, o] = (0, t.useState)(() => n ? l(e) : i);

        function u() {
            o(l(e))
        }
        return r(() => {
            let t = window.matchMedia(e);
            return u(), t.addListener ? t.addListener(u) : t.addEventListener("change", u), () => {
                t.removeListener ? t.removeListener(u) : t.removeEventListener("change", u)
            }
        }, [e]), s
    }])
}, 353837, e => {
    "use strict";
    var t = e.i(160014),
        r = e.i(527548),
        a = e.i(982097),
        i = e.i(7284),
        n = e.i(371847),
        l = e.i(493739);
    let s = {
            Large: "size-1200",
            Medium: "size-1000",
            Small: "size-800",
            XSmall: "size-600"
        },
        o = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-700"
        },
        u = {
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
        d = {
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
        f = {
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
        h = (0, n.forwardRef)((e, h) => {
            let g, {
                    className: v,
                    icon: y,
                    ariaLabel: b,
                    isDisabled: w = !1,
                    isCircular: x = !1,
                    isSelected: S = !1,
                    size: E,
                    variant: C = "Emphasis",
                    iconColor: _ = "Default",
                    asChild: P,
                    children: O,
                    ...k
                } = e,
                M = (0, n.useContext)(a.ButtonGroupContext)?.size ?? E ?? "Large";
            g = w ? c[C] : S ? f[C] : d[C];
            let R = (0, i.default)("foundation-web-icon-button", w ? r.disabledOpacity : [t.interactable, "cursor-pointer"], "relative grow-0 shrink-0 basis-auto flex items-center justify-center padding-none stroke-none select-none", s[M], u[M][x ? "circular" : "square"], g, v),
                j = n.default.createElement(n.default.Fragment, null, n.default.createElement(t.StateLayer, null), n.default.createElement("span", {
                    className: (0, i.default)("icon", y, o[M], w ? p[_][C] : m[_][C])
                }));
            if (P) {
                let {
                    as: e,
                    ...t
                } = k, r = n.default.Children.only(O);
                return n.default.createElement(l.Slot, {
                    ref: h,
                    ...t,
                    className: R,
                    "aria-label": b,
                    "aria-disabled": w || void 0
                }, n.default.cloneElement(r, {}, j))
            }
            if ("a" === k.as) {
                let {
                    as: e,
                    href: t,
                    ...r
                } = k;
                return n.default.createElement("a", {
                    ref: h,
                    ...r,
                    "aria-label": b,
                    "aria-disabled": w,
                    href: w ? void 0 : t,
                    className: R
                }, j)
            }
            let {
                as: I,
                ...T
            } = k;
            return n.default.createElement("button", {
                ref: h,
                type: "button",
                ...T,
                "aria-label": b,
                disabled: w,
                className: R
            }, j)
        });
    e.s(["IconButton", 0, h])
}, 611357, e => {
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
        let [a, i] = t.useState(void 0);
        return (0, r.useLayoutEffect)(() => {
            if (e) {
                i({
                    width: e.offsetWidth,
                    height: e.offsetHeight
                });
                let t = new ResizeObserver(t => {
                    let r, a;
                    if (!Array.isArray(t) || !t.length) return;
                    let n = t[0];
                    if ("borderBoxSize" in n) {
                        let e = n.borderBoxSize,
                            t = Array.isArray(e) ? e[0] : e;
                        r = t.inlineSize, a = t.blockSize
                    } else r = e.offsetWidth, a = e.offsetHeight;
                    i({
                        width: r,
                        height: a
                    })
                });
                return t.observe(e, {
                    box: "border-box"
                }), () => t.unobserve(e)
            }
            i(void 0)
        }, [e]), a
    }])
}, 554215, e => {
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
}, 797928, e => {
    "use strict";
    var t = e.i(527548),
        r = e.i(644476),
        a = e.i(611357),
        i = e.i(883066),
        n = e.i(554215),
        l = e.i(7284),
        s = e.i(371847);
    let o = {
            XSmall: "padding-x-small",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-medium"
        },
        u = {
            XSmall: "gap-x-xsmall",
            Small: "gap-x-small",
            Medium: "gap-x-small",
            Large: "gap-x-small"
        },
        d = {
            XSmall: "height-600",
            Small: "height-800",
            Medium: "height-1000",
            Large: "height-1200"
        },
        c = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        f = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        m = {
            XSmall: ["text-body-small", "placeholder:text-body-small"],
            Small: ["text-body-small", "placeholder:text-body-small"],
            Medium: ["text-body-medium", "placeholder:text-body-medium"],
            Large: ["text-body-large", "placeholder:text-body-large"]
        },
        p = (0, s.forwardRef)((e, p) => {
            let {
                label: h,
                labelTooltip: g,
                leadingIconName: v,
                trailingIconName: y,
                leadingIconNode: b,
                trailingIconNode: w,
                hasError: x,
                error: S,
                helperText: E,
                size: C,
                variant: _ = "Standard",
                isRequired: P,
                isDisabled: O,
                className: k,
                style: M,
                inputContainerClassName: R,
                inputContainerClassStyle: j,
                id: I,
                ...T
            } = e, D = (0, a.default)(), N = I || D, L = `${N}-description`, A = C ?? "Large", U = x || !!S, z = S || E, $ = (0, s.useMemo)(() => v ? s.default.createElement(r.Icon, {
                name: v,
                size: A,
                className: "content-emphasis",
                "data-testid": "text-input-leading-icon"
            }) : b, [v, b, A]), B = (0, s.useMemo)(() => y ? s.default.createElement(r.Icon, {
                name: y,
                size: A,
                className: "content-emphasis",
                "data-testid": "text-input-trailing-icon"
            }) : w, [A, y, w]), F = h ? s.default.createElement("label", {
                htmlFor: N,
                className: (0, l.default)(f[A], "content-emphasis")
            }, h, P && s.default.createElement(s.default.Fragment, null, " ", s.default.createElement("span", {
                className: "content-default"
            }, "*"))) : null;
            return s.default.createElement("div", {
                "data-testid": "text-input-wrapper",
                className: (0, l.default)(`flex width-full flex-col gap-small ${k}`, {
                    [t.disabledOpacity]: O
                }),
                style: M
            }, F && (g ? s.default.createElement("div", {
                className: "flex items-center gap-xsmall"
            }, F, s.default.createElement(i.LabelTooltip, g)) : F), s.default.createElement("div", {
                "data-testid": "text-input-container",
                className: (0, l.default)("foundation-web-input flex items-center width-full", n.INPUT_STROKE_BY_VARIANT[_], n.INPUT_BACKGROUND_BY_VARIANT[_], R, d[A], c[A], o[A], u[A], U ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                style: j
            }, $, s.default.createElement("input", {
                type: "text",
                id: N,
                ref: p,
                className: (0, l.default)("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", m[A]),
                style: {
                    appearance: "none"
                },
                "aria-invalid": U,
                "aria-describedby": z ? L : void 0,
                required: P,
                ...T,
                disabled: O
            }), B), z && s.default.createElement("span", {
                id: L,
                className: (0, l.default)("text-caption-small", {
                    "content-system-alert": U,
                    "content-default": !U
                })
            }, z))
        });
    p.displayName = "TextInput", e.s(["TextInput", 0, p])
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
        i = r(0, t.useFormatter);
    e.s(["useFormatter", 0, i, "useTranslations", 0, a])
}, 801827, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(713639),
        a = e.i(682877),
        i = e.i(61907);
    e.s(["useTranslations", 0, e => {
        let n = (0, r.useTranslations)((0, i.fromPeriodToColonDelimited)(e));
        return (0, t.useMemo)(() => (0, a.adaptTranslator)(n, e), [n, e])
    }, "useTranslationsInternal", 0, () => (0, r.useTranslations)()])
}, 644476, e => {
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
        i = r.default.forwardRef((e, i) => {
            let {
                name: n,
                size: l = "Medium",
                className: s,
                children: o,
                ...u
            } = e;
            return r.default.createElement("span", {
                ref: i,
                "aria-hidden": "true",
                "data-testid": "foundation-web-icon",
                className: (0, t.default)("grow-0 shrink-0 basis-auto icon", n, a[l], s),
                ...u
            })
        });
    i.displayName = "Icon", e.s(["Icon", 0, i])
}, 160014, e => {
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
}, 982097, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    let a = (0, r.createContext)(null);
    (0, r.forwardRef)((e, i) => {
        let {
            size: n = "Medium",
            orientation: l = "Horizontal",
            fillBehavior: s = "Hug",
            className: o,
            children: u,
            ...d
        } = e, c = "Vertical" === l, f = !c && "Fill" === s, m = (0, r.useMemo)(() => ({
            size: n,
            fill: f
        }), [n, f]);
        return r.default.createElement("div", {
            ...d,
            ref: i,
            role: "group",
            className: (0, t.default)("foundation-web-button-group flex gap-small min-width-0 max-width-full", c || "Fill" === s ? "width-full" : null, c ? "flex-col items-stretch" : null, o)
        }, r.default.createElement(a.Provider, {
            value: m
        }, u))
    }).displayName = "ButtonGroup", e.s(["ButtonGroupContext", 0, a])
}, 922353, e => {
    "use strict";
    var t = e.i(371847);

    function r(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function a() {
        for (var e = arguments.length, t = Array(e), a = 0; a < e; a++) t[a] = arguments[a];
        return e => {
            let a = !1,
                i = t.map(t => {
                    let i = r(t, e);
                    return a || "function" != typeof i || (a = !0), i
                });
            if (a) return () => {
                for (let e = 0; e < i.length; e++) {
                    let a = i[e];
                    "function" == typeof a ? a() : r(t[e], null)
                }
            }
        }
    }
    e.s(["composeRefs", 0, a, "useComposedRefs", 0, function() {
        for (var e = arguments.length, r = Array(e), i = 0; i < e; i++) r[i] = arguments[i];
        return t.useCallback(a(...r), r)
    }])
}, 493739, e => {
    "use strict";
    let t, r, a;
    var i = e.i(371847),
        n = e.i(922353),
        l = e.i(809804),
        s = Symbol.for("react.lazy"),
        o = i[" use ".trim().toString()];

    function u(e) {
        var t;
        return null != e && "object" == typeof e && "$$typeof" in e && e.$$typeof === s && "_payload" in e && "object" == typeof(t = e._payload) && null !== t && "then" in t
    }
    var d = ((a = i.forwardRef((e, t) => {
            let {
                children: r,
                ...a
            } = e;
            if (u(r) && "function" == typeof o && (r = o(r._payload)), i.isValidElement(r)) {
                var l;
                let e, s, o = (l = r, (s = (e = Object.getOwnPropertyDescriptor(l.props, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? l.ref : (s = (e = Object.getOwnPropertyDescriptor(l, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? l.props.ref : l.props.ref || l.ref),
                    u = function(e, t) {
                        let r = {
                            ...t
                        };
                        for (let a in t) {
                            let i = e[a],
                                n = t[a];
                            /^on[A-Z]/.test(a) ? i && n ? r[a] = function() {
                                for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                                let a = n(...t);
                                return i(...t), a
                            } : i && (r[a] = i) : "style" === a ? r[a] = {
                                ...i,
                                ...n
                            } : "className" === a && (r[a] = [i, n].filter(Boolean).join(" "))
                        }
                        return {
                            ...e,
                            ...r
                        }
                    }(a, r.props);
                return r.type !== i.Fragment && (u.ref = t ? (0, n.composeRefs)(t, o) : o), i.cloneElement(r, u)
            }
            return i.Children.count(r) > 1 ? i.Children.only(null) : null
        })).displayName = "Slot.SlotClone", t = a, (r = i.forwardRef((e, r) => {
            let {
                children: a,
                ...n
            } = e;
            u(a) && "function" == typeof o && (a = o(a._payload));
            let s = i.Children.toArray(a),
                d = s.find(f);
            if (d) {
                let e = d.props.children,
                    a = s.map(t => t !== d ? t : i.Children.count(e) > 1 ? i.Children.only(null) : i.isValidElement(e) ? e.props.children : null);
                return (0, l.jsx)(t, {
                    ...n,
                    ref: r,
                    children: i.isValidElement(e) ? i.cloneElement(e, void 0, a) : null
                })
            }
            return (0, l.jsx)(t, {
                ...n,
                ref: r,
                children: a
            })
        })).displayName = "Slot.Slot", r),
        c = Symbol("radix.slottable");

    function f(e) {
        return i.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === c
    }
    e.s(["Slot", 0, d])
}, 527548, e => {
    "use strict";
    e.s(["disabledOpacity", 0, "opacity-[0.5]"])
}, 307966, e => {
    "use strict";
    var t = e.i(160014),
        r = e.i(527548),
        a = e.i(371847);
    let i = e => {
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
    var n = e.i(644476),
        l = e.i(982097),
        s = e.i(7284),
        o = e.i(493739);
    let u = {
            Large: 24,
            Medium: 20,
            Small: 16,
            XSmall: 12
        },
        d = {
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
        f = {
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
                children: p,
                className: h,
                style: g,
                isDisabled: v = !1,
                isLoading: y = !1,
                icon: b,
                size: w,
                variant: x = "Emphasis",
                asChild: S,
                ...E
            } = e, C = (0, a.useContext)(l.ButtonGroupContext), _ = C?.size ?? w ?? "Large", P = (0, s.default)("foundation-web-button", v ? r.disabledOpacity : [t.interactable, "cursor-pointer"], "relative clip flex items-center justify-center stroke-none padding-y-none select-none", d[_], v ? f[x] : c[x], C?.fill ? "fill basis-0" : null, h), O = {
                textDecoration: "none",
                ...g
            }, k = e => a.default.createElement(a.default.Fragment, null, a.default.createElement(t.StateLayer, null), y && a.default.createElement("div", {
                "aria-hidden": "true",
                className: "absolute flex"
            }, a.default.createElement(i, {
                width: u[_],
                height: u[_]
            })), a.default.createElement("span", {
                className: (0, s.default)("flex items-center min-width-0", "Large" === _ || "Medium" === _ ? "gap-small" : "gap-xsmall", y && "invisible")
            }, b && a.default.createElement(n.Icon, {
                name: b,
                size: _
            }), a.default.createElement("span", {
                className: "padding-y-xsmall text-truncate-end text-no-wrap"
            }, e)));
            if (S) {
                let {
                    as: e,
                    ...t
                } = E, r = a.default.Children.only(p);
                return a.default.createElement(o.Slot, {
                    ref: m,
                    ...t,
                    className: P,
                    style: O,
                    "aria-disabled": v || void 0
                }, a.default.cloneElement(r, {}, k(r.props.children)))
            }
            if ("a" === E.as) {
                let {
                    as: e,
                    href: t,
                    ...r
                } = E;
                return a.default.createElement("a", {
                    ref: m,
                    ...r,
                    "aria-disabled": v,
                    href: v ? void 0 : t,
                    className: P,
                    style: O
                }, k(p))
            }
            let {
                as: M,
                ...R
            } = E;
            return a.default.createElement("button", {
                ref: m,
                type: "button",
                ...R,
                disabled: v,
                className: P,
                style: O
            }, k(p))
        });
    e.s(["Button", 0, m], 307966)
}, 221096, 184453, e => {
    "use strict";
    var t = e.i(160014),
        r = e.i(644476),
        a = e.i(7284),
        i = e.i(371847);
    let n = {
            Small: "padding-xsmall",
            Medium: "padding-small",
            Large: "padding-small"
        },
        l = {
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-100"
        };
    e.s(["CloseAffordance", 0, e => {
        let {
            variant: s,
            size: o,
            isCircular: u,
            className: d,
            ...c
        } = e;
        return i.default.createElement("button", {
            type: "button",
            className: (0, a.default)("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", t.interactable, l[s], n[o], u && "radius-circle", d),
            ...c
        }, i.default.createElement(t.StateLayer, null), i.default.createElement(r.Icon, {
            name: "icon-regular-x",
            size: o
        }))
    }], 221096);
    var s = e.i(775453),
        o = e.i(922353),
        u = e.i(9413),
        d = e.i(411207),
        c = e.i(584537),
        f = e.i(783660),
        m = e.i(721988),
        p = e.i(199794),
        h = e.i(389784),
        g = e.i(158051),
        v = e.i(634918),
        y = e.i(700312),
        b = e.i(73772),
        w = e.i(178511),
        x = e.i(809804),
        S = "Dialog",
        [E, C] = (0, u.createContextScope)(S),
        [_, P] = E(S),
        O = e => {
            let {
                __scopeDialog: t,
                children: r,
                open: a,
                defaultOpen: n,
                onOpenChange: l,
                modal: s = !0
            } = e, o = i.useRef(null), u = i.useRef(null), [f = !1, m] = (0, c.useControllableState)({
                prop: a,
                defaultProp: n,
                onChange: l
            });
            return (0, x.jsx)(_, {
                scope: t,
                triggerRef: o,
                contentRef: u,
                contentId: (0, d.useId)(),
                titleId: (0, d.useId)(),
                descriptionId: (0, d.useId)(),
                open: f,
                onOpenChange: m,
                onOpenToggle: i.useCallback(() => m(e => !e), [m]),
                modal: s,
                children: r
            })
        };
    O.displayName = S;
    var k = "DialogTrigger",
        M = i.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...a
            } = e, i = P(k, r), n = (0, o.useComposedRefs)(t, i.triggerRef);
            return (0, x.jsx)(g.Primitive.button, {
                type: "button",
                "aria-haspopup": "dialog",
                "aria-expanded": i.open,
                "aria-controls": i.contentId,
                "data-state": X(i.open),
                ...a,
                ref: n,
                onClick: (0, s.composeEventHandlers)(e.onClick, i.onOpenToggle)
            })
        });
    M.displayName = k;
    var R = "DialogPortal",
        [j, I] = E(R, {
            forceMount: void 0
        }),
        T = e => {
            let {
                __scopeDialog: t,
                forceMount: r,
                children: a,
                container: n
            } = e, l = P(R, t);
            return (0, x.jsx)(j, {
                scope: t,
                forceMount: r,
                children: i.Children.map(a, e => (0, x.jsx)(h.Presence, {
                    present: r || l.open,
                    children: (0, x.jsx)(p.Portal, {
                        asChild: !0,
                        container: n,
                        children: e
                    })
                }))
            })
        };
    T.displayName = R;
    var D = "DialogOverlay",
        N = i.forwardRef((e, t) => {
            let r = I(D, e.__scopeDialog),
                {
                    forceMount: a = r.forceMount,
                    ...i
                } = e,
                n = P(D, e.__scopeDialog);
            return n.modal ? (0, x.jsx)(h.Presence, {
                present: a || n.open,
                children: (0, x.jsx)(A, {
                    ...i,
                    ref: t
                })
            }) : null
        });
    N.displayName = D;
    var L = (0, w.createSlot)("DialogOverlay.RemoveScroll"),
        A = i.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...a
            } = e, i = P(D, r);
            return (0, x.jsx)(y.RemoveScroll, {
                as: L,
                allowPinchZoom: !0,
                shards: [i.contentRef],
                children: (0, x.jsx)(g.Primitive.div, {
                    "data-state": X(i.open),
                    ...a,
                    ref: t,
                    style: {
                        pointerEvents: "auto",
                        ...a.style
                    }
                })
            })
        }),
        U = "DialogContent",
        z = i.forwardRef((e, t) => {
            let r = I(U, e.__scopeDialog),
                {
                    forceMount: a = r.forceMount,
                    ...i
                } = e,
                n = P(U, e.__scopeDialog);
            return (0, x.jsx)(h.Presence, {
                present: a || n.open,
                children: n.modal ? (0, x.jsx)($, {
                    ...i,
                    ref: t
                }) : (0, x.jsx)(B, {
                    ...i,
                    ref: t
                })
            })
        });
    z.displayName = U;
    var $ = i.forwardRef((e, t) => {
            let r = P(U, e.__scopeDialog),
                a = i.useRef(null),
                n = (0, o.useComposedRefs)(t, r.contentRef, a);
            return i.useEffect(() => {
                let e = a.current;
                if (e) return (0, b.hideOthers)(e)
            }, []), (0, x.jsx)(F, {
                ...e,
                ref: n,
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
        B = i.forwardRef((e, t) => {
            let r = P(U, e.__scopeDialog),
                a = i.useRef(!1),
                n = i.useRef(!1);
            return (0, x.jsx)(F, {
                ...e,
                ref: t,
                trapFocus: !1,
                disableOutsidePointerEvents: !1,
                onCloseAutoFocus: t => {
                    e.onCloseAutoFocus?.(t), t.defaultPrevented || (a.current || r.triggerRef.current?.focus(), t.preventDefault()), a.current = !1, n.current = !1
                },
                onInteractOutside: t => {
                    e.onInteractOutside?.(t), t.defaultPrevented || (a.current = !0, "pointerdown" === t.detail.originalEvent.type && (n.current = !0));
                    let i = t.target;
                    r.triggerRef.current?.contains(i) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && n.current && t.preventDefault()
                }
            })
        }),
        F = i.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                trapFocus: a,
                onOpenAutoFocus: n,
                onCloseAutoFocus: l,
                ...s
            } = e, u = P(U, r), d = i.useRef(null), c = (0, o.useComposedRefs)(t, d);
            return (0, v.useFocusGuards)(), (0, x.jsxs)(x.Fragment, {
                children: [(0, x.jsx)(m.FocusScope, {
                    asChild: !0,
                    loop: !0,
                    trapped: a,
                    onMountAutoFocus: n,
                    onUnmountAutoFocus: l,
                    children: (0, x.jsx)(f.DismissableLayer, {
                        role: "dialog",
                        id: u.contentId,
                        "aria-describedby": u.descriptionId,
                        "aria-labelledby": u.titleId,
                        "data-state": X(u.open),
                        ...s,
                        ref: c,
                        onDismiss: () => u.onOpenChange(!1)
                    })
                }), (0, x.jsxs)(x.Fragment, {
                    children: [(0, x.jsx)(Z, {
                        titleId: u.titleId
                    }), (0, x.jsx)(ee, {
                        contentRef: d,
                        descriptionId: u.descriptionId
                    })]
                })]
            })
        }),
        W = "DialogTitle",
        q = i.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...a
            } = e, i = P(W, r);
            return (0, x.jsx)(g.Primitive.h2, {
                id: i.titleId,
                ...a,
                ref: t
            })
        });
    q.displayName = W;
    var G = "DialogDescription",
        H = i.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...a
            } = e, i = P(G, r);
            return (0, x.jsx)(g.Primitive.p, {
                id: i.descriptionId,
                ...a,
                ref: t
            })
        });
    H.displayName = G;
    var Q = "DialogClose",
        V = i.forwardRef((e, t) => {
            let {
                __scopeDialog: r,
                ...a
            } = e, i = P(Q, r);
            return (0, x.jsx)(g.Primitive.button, {
                type: "button",
                ...a,
                ref: t,
                onClick: (0, s.composeEventHandlers)(e.onClick, () => i.onOpenChange(!1))
            })
        });

    function X(e) {
        return e ? "open" : "closed"
    }
    V.displayName = Q;
    var K = "DialogTitleWarning",
        [J, Y] = (0, u.createContext)(K, {
            contentName: U,
            titleName: W,
            docsSlug: "dialog"
        }),
        Z = e => {
            let {
                titleId: t
            } = e, r = Y(K), a = `\`${r.contentName}\` requires a \`${r.titleName}\` for the component to be accessible for screen reader users.

If you want to hide the \`${r.titleName}\`, you can wrap it with our VisuallyHidden component.

For more information, see https://radix-ui.com/primitives/docs/components/${r.docsSlug}`;
            return i.useEffect(() => {
                t && (document.getElementById(t) || console.error(a))
            }, [a, t]), null
        },
        ee = e => {
            let {
                contentRef: t,
                descriptionId: r
            } = e, a = Y("DialogDescriptionWarning"), n = `Warning: Missing \`Description\` or \`aria-describedby={undefined}\` for {${a.contentName}}.`;
            return i.useEffect(() => {
                let e = t.current?.getAttribute("aria-describedby");
                r && e && (document.getElementById(r) || console.warn(n))
            }, [n, t, r]), null
        };
    e.s(["Close", 0, V, "Content", 0, z, "Description", 0, H, "Overlay", 0, N, "Portal", 0, T, "Root", 0, O, "Title", 0, q, "Trigger", 0, M], 184453)
}, 587312, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(285565),
        a = e.i(809804),
        i = Object.freeze({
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
        n = t.forwardRef((e, t) => (0, a.jsx)(r.Primitive.span, {
            ...e,
            ref: t,
            style: {
                ...i,
                ...e.style
            }
        }));
    n.displayName = "VisuallyHidden", e.s(["VisuallyHidden", 0, n])
}, 655455, e => {
    "use strict";
    var t = e.i(982097),
        r = e.i(221096),
        a = e.i(7284),
        i = e.i(371847),
        n = e.i(184453),
        l = e.i(587312);
    let s = (0, i.createContext)({
            size: "Medium",
            isModal: !0,
            hasCloseAffordance: !1,
            hasMarginTop: !0,
            hasMarginBottom: !0,
            hasDescription: !1,
            type: "Default"
        }),
        o = () => {
            let e = (0, i.useContext)(s);
            if (!e) throw Error("Dialog components must be used within a Dialog");
            return e
        },
        u = {
            Small: "padding-x-large",
            Medium: "padding-x-xlarge",
            Large: "padding-x-xlarge"
        },
        d = {
            Small: "padding-top-large",
            Medium: "padding-top-xlarge",
            Large: "padding-top-xlarge"
        },
        c = {
            Small: "padding-bottom-large",
            Medium: "padding-bottom-xlarge",
            Large: "padding-bottom-xlarge"
        },
        f = e => {
            let {
                open: t,
                onOpenChange: r,
                children: a,
                size: l,
                type: o = "Default",
                isModal: u,
                hasCloseAffordance: d,
                closeLabel: c,
                hasMarginTop: f = !0,
                hasMarginBottom: m = !0,
                hasDescription: p = !1,
                experimentalDisablePointerEventsStylingOnBody: h = !1
            } = e, g = (0, i.useMemo)(() => ({
                size: l,
                isModal: u,
                type: o,
                hasCloseAffordance: d,
                closeLabel: c,
                hasMarginTop: f,
                hasMarginBottom: m,
                hasDescription: p
            }), [l, u, o, d, c, f, m, p]);
            return (0, i.useEffect)(() => {
                h && setTimeout(() => {
                    Object.assign(document.body.style, {
                        pointerEvents: "unset"
                    })
                }, 0)
            }, [h, t]), i.default.createElement(s.Provider, {
                value: g
            }, i.default.createElement(n.Root, {
                open: t,
                onOpenChange: r
            }, a))
        };
    f.displayName = "Dialog";
    let m = e => {
        let {
            children: l,
            className: s,
            style: u,
            overlayClassName: d,
            overlayStyle: c,
            onOpenAutoFocus: f,
            ...m
        } = e, {
            size: p,
            isModal: h,
            hasCloseAffordance: g,
            closeLabel: v,
            hasDescription: y
        } = o(), b = (0, a.default)("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", h && "bg-common-backdrop", d), w = (0, a.default)("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", s);
        return i.default.createElement(t.ButtonGroupContext.Provider, {
            value: null
        }, i.default.createElement(n.Portal, null, i.default.createElement(n.Overlay, {
            className: b,
            style: c
        }, i.default.createElement(n.Content, {
            className: w,
            "data-size": p,
            style: u,
            onOpenAutoFocus: f,
            ...!y && {
                "aria-describedby": void 0
            },
            ...m
        }, g && i.default.createElement("div", {
            className: "absolute foundation-web-dialog-close-container"
        }, i.default.createElement(n.Close, {
            asChild: !0
        }, i.default.createElement(r.CloseAffordance, {
            variant: "OverMedia",
            size: p,
            isCircular: !0,
            "aria-label": v
        }))), l))))
    };
    m.displayName = "DialogContent";
    let p = e => {
        let {
            children: t,
            className: r,
            ...n
        } = e;
        return i.default.createElement("div", {
            className: (0, a.default)("foundation-web-dialog-hero-media", r),
            ...n
        }, t)
    };
    p.displayName = "DialogHeroMedia";
    let h = e => {
        let {
            children: t,
            className: r,
            ...n
        } = e, {
            size: l,
            hasMarginTop: s,
            hasMarginBottom: f
        } = o(), m = (0, a.default)(u[l], s && d[l], f && c[l], r);
        return i.default.createElement("div", {
            className: m,
            ...n
        }, t)
    };
    h.displayName = "DialogBody";
    let g = e => {
        let {
            children: t,
            className: r,
            hidden: s,
            ...o
        } = e, u = i.default.createElement(n.Title, {
            className: (0, a.default)("content-emphasis", r),
            ...o
        }, t);
        return s ? i.default.createElement(l.VisuallyHidden, null, u) : u
    };
    g.displayName = "DialogTitle";
    let v = e => {
        let {
            children: t,
            className: r,
            ...n
        } = e, {
            size: l
        } = o(), s = (0, a.default)(u[l], c[l], r);
        return i.default.createElement("div", {
            className: s,
            ...n
        }, t)
    };
    v.displayName = "DialogFooter", e.s(["Dialog", 0, f, "DialogBody", 0, h, "DialogContent", 0, m, "DialogFooter", 0, v, "DialogHeroMedia", 0, p, "DialogTitle", 0, g])
}, 536982, e => {
    "use strict";
    var t = e.i(26853),
        r = e.i(815079);
    e.s(["usePageBaseUrls", 0, () => (0, r.baseUrlsForDomain)((0, t.usePageDomain)())])
}, 686790, e => {
    "use strict";
    var t = e.i(545819),
        r = e.i(347330),
        a = e.i(519003);
    let i = () => (0, a.getPageBaseUrls)().rootDomain;
    e.s(["isAnalyticsCookieAccepted", 0, () => !!t.get("RBXcb")?.value.split("&").find(e => "true" === e.split("=")[1]), "setTrackingRestriction", 0, e => {
        null != e && (0, r.getCurrentUser)()?.id != null && t.set("RBXcp", e ? "restricted" : "standard", {
            domain: i(),
            maxAge: 15552e3,
            sameSite: "lax"
        })
    }, "setUserConsent", 0, (e, r) => {
        let a = [];
        for (let n of r) e.includes(n) ? a.push(`${n}=true`) : (a.push(`${n}=false`), t.delete(n, {
            domain: i()
        }));
        t.set("RBXcb", a.join("&"), {
            domain: i(),
            maxAge: 15552e3
        })
    }])
}, 548835, e => {
    "use strict";
    e.i(350223);
    var t = e.i(874296),
        r = e.i(245837),
        a = e.i(360702),
        i = e.i(646424),
        n = e.i(723941),
        l = e.i(587541);
    let s = (e, t) => l.Url.parse(`${e.replace(/\/+$/,"")}${t}`).getOrThrow(),
        o = t.object({
            status: t.string()
        }),
        u = ["Unknown", "BootstrapperInstalling", "AppStarted", "AcquiringGame", "JoiningGame", "InGame", "LeftGame"],
        d = async () => {
            (await i.fetch(s(r.default.matchmakingApi, "/v1/client-status"), {
                method: "POST",
                credentials: "include",
                headers: {
                    "content-type": "application/json"
                },
                body: (0, n.serialize)({
                    status: "Unknown"
                }).value
            })).getOrThrow()
        }, c = async () => {
            let e = await i.getUntyped(s(r.default.authApi, "/v1/client-assertion/"), {
                    credentials: "include"
                }),
                t = await i.fetch(s(r.default.authApi, "/v1/authentication-ticket/"), {
                    method: "POST",
                    credentials: "include",
                    headers: {
                        "content-type": "application/json"
                    },
                    body: (0, n.serialize)((e.isOk() ? e.value : null) ?? {}).getOrThrow()
                });
            if (t.isErr()) return;
            let a = t.value.headers.get("rbx-authentication-ticket");
            if (a) return a
        };
    e.s(["clientStatusAttempts", 0, 3, "clientStatusRetryDelayMs", 0, 2500, "getAuthTicket", 0, c, "getClientStatus", 0, e => (0, a.tryCatch)(() => s(r.default.matchmakingApi, "/v1/client-status"), e => e instanceof Error ? e : Error(String(e))).andThenAsync(t => i.get(t, o, {
        ...e,
        credentials: "include"
    })).map(e => {
        let {
            status: t
        } = e;
        return u.find(e => e === t) ?? "Unknown"
    }), "resetClientStatus", 0, d])
}, 165188, 364457, 80247, e => {
    "use strict";
    let t = "EdpDownloadRobloxInstaller",
        r = "tokenAction",
        a = "create-token-attempt",
        i = {
            Installer: "installer",
            WebGameJoin: "web_game_join"
        },
        n = "deeplink";
    e.s(["deferredDeeplinkCreateTokenAction", 0, a, "deferredDeeplinkCreateTokenEventName", 0, r, "deferredDeeplinkDownloadInstallerContext", 0, t, "deferredDeeplinkGroupName", 0, n, "downloadSourceType", 0, i], 364457);
    var l = e.i(646424),
        s = e.i(587541),
        o = e.i(245837),
        u = e.i(778579);
    let d = function(e, i, l) {
            try {
                (0, u.sendEventWithTarget)(r, t, {
                    link_url: i,
                    group: n,
                    action: a,
                    status_code: l,
                    token: e ?? ""
                }, u.targetTypes.WWW)
            } catch {}
        },
        c = async function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                {
                    authTicket: r,
                    btId: a,
                    downloadSource: i
                } = t,
                u = {
                    linkId: e,
                    group: n
                };
            r && (u.authTicket = r), a && (u.btId = a), i && (u.downloadSource = i);
            try {
                let t = await l.fetch(s.Url.parse(o.default.apiGatewayUrl).getOrThrow().withPath("/deferred-deep-link/token-api/create-token"), {
                        method: "POST",
                        credentials: "include",
                        headers: {
                            "content-type": "application/json"
                        },
                        body: JSON.stringify(u)
                    }).getOrThrow(),
                    r = await t.json(),
                    a = "object" == typeof r && null !== r && "token" in r && ("string" == typeof r.token || null === r.token) ? r.token : null;
                return d(a, e, t.status), a
            } catch {
                return null
            }
        };
    var f = e.i(309937),
        m = e.i(270784),
        p = e.i(548835);
    let h = async () => ({
        authTicket: null != (0, f.authenticatedUser)() ? await (0, p.getAuthTicket)() : void 0,
        btId: (0, m.getBrowserTrackerId)() || void 0
    }), g = async e => {
        let {
            linkId: t,
            downloadSource: r
        } = e;
        if (null == t) return {};
        let {
            authTicket: a,
            btId: i
        } = await h(), n = await c(t, {
            authTicket: a,
            btId: i,
            downloadSource: r
        });
        return n ? {
            token: n
        } : {}
    };
    e.s(["getDownloadLinkParams", 0, g], 80247);
    let v = ["/games/{placeId}/{placeName}", "/share-links?code={linkId}&type=ExperienceInvite"].map(e => new RegExp(e.replace(/\{.*?\}/g, "([^/]+)"))),
        y = async e => {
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
                downloadSource: i.Installer
            });
            return r ? `?token=${r}` : ""
        };
    e.s(["getInstallerDeeplinkQueryParams", 0, y, "getWindowsInstallerFileName", 0, e => {
        let t = new URLSearchParams(e).get("token");
        return t ? `RobloxPlayerInstaller-${t}.exe` : "RobloxPlayerInstaller.exe"
    }], 165188)
}, 690255, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        a = e.i(587541),
        i = e.i(851460),
        n = e.i(813537);
    let l = (0, r.forwardRef)((e, r) => {
        let l, {
            href: s,
            prefetch: o = "none",
            ...u
        } = e;
        return "string" == typeof s ? l = s : s instanceof a.Url ? {
            href: l
        } = s : l = {
            pathname: s.path,
            query: null == s.searchParams ? void 0 : i.UrlSearchParams.new(s.searchParams).toString(),
            hash: s.fragment
        }, (0, t.jsx)(n.Nav.Link, {
            ref: r,
            href: l,
            prefetch: "full" === o || "none" !== o && "auto",
            ...u
        })
    });
    e.s(["Link", 0, l], 690255)
}, 798047, (e, t, r) => {
    "use strict";

    function a(e) {
        let {
            widthInt: t,
            heightInt: r,
            blurWidth: a,
            blurHeight: i,
            blurDataURL: n,
            objectFit: l
        } = e, s = a ? 40 * a : t, o = i ? 40 * i : r, u = s && o ? `viewBox='0 0 ${s} ${o}'` : "";
        return `%3Csvg xmlns='http://www.w3.org/2000/svg' ${u}%3E%3Cfilter id='b' color-interpolation-filters='sRGB'%3E%3CfeGaussianBlur stdDeviation='20'/%3E%3CfeColorMatrix values='1 0 0 0 0 0 1 0 0 0 0 0 1 0 0 0 0 0 100 -1' result='s'/%3E%3CfeFlood x='0' y='0' width='100%25' height='100%25'/%3E%3CfeComposite operator='out' in='s'/%3E%3CfeComposite in2='SourceGraphic'/%3E%3CfeGaussianBlur stdDeviation='20'/%3E%3C/filter%3E%3Cimage width='100%25' height='100%25' x='0' y='0' preserveAspectRatio='${u?"none":"contain"===l?"xMidYMid":"cover"===l?"xMidYMid slice":"none"}' style='filter: url(%23b);' href='${n}'/%3E%3C/svg%3E`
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
            return n
        },
        imageConfigDefault: function() {
            return l
        }
    };
    for (var i in a) Object.defineProperty(r, i, {
        enumerable: !0,
        get: a[i]
    });
    let n = ["default", "imgix", "cloudinary", "akamai", "custom"],
        l = {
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
        i = e.r(798047),
        n = e.r(811526),
        l = ["-moz-initial", "fill", "none", "scale-down", void 0];

    function s(e) {
        return void 0 !== e.default
    }

    function o(e) {
        return void 0 === e ? e : "number" == typeof e ? Number.isFinite(e) ? e : NaN : "string" == typeof e && /^[0-9]+$/.test(e) ? parseInt(e, 10) : NaN
    }

    function u(e, t) {
        var r;
        let u, d, c, {
                src: f,
                sizes: m,
                unoptimized: p = !1,
                priority: h = !1,
                preload: g = !1,
                loading: v,
                className: y,
                quality: b,
                width: w,
                height: x,
                fill: S = !1,
                style: E,
                overrideSrc: C,
                onLoad: _,
                onLoadingComplete: P,
                placeholder: O = "empty",
                blurDataURL: k,
                fetchPriority: M,
                decoding: R = "async",
                layout: j,
                objectFit: I,
                objectPosition: T,
                lazyBoundary: D,
                lazyRoot: N,
                ...L
            } = e,
            {
                imgConf: A,
                showAltText: U,
                blurComplete: z,
                defaultLoader: $
            } = t,
            B = A || n.imageConfigDefault;
        if ("allSizes" in B) u = B;
        else {
            let e = [...B.deviceSizes, ...B.imageSizes].sort((e, t) => e - t),
                t = B.deviceSizes.sort((e, t) => e - t),
                r = B.qualities?.sort((e, t) => e - t);
            u = {
                ...B,
                allSizes: e,
                deviceSizes: t,
                qualities: r
            }
        }
        if (void 0 === $) throw Object.defineProperty(Error("images.loaderFile detected but the file is missing default export.\nRead more: https://nextjs.org/docs/messages/invalid-images-config"), "__NEXT_ERROR_CODE", {
            value: "E163",
            enumerable: !1,
            configurable: !0
        });
        let F = L.loader || $;
        delete L.loader, delete L.srcSet;
        let W = "__next_img_default" in F;
        if (W) {
            if ("custom" === u.loader) throw Object.defineProperty(Error(`Image with src "${f}" is missing "loader" prop.
Read more: https://nextjs.org/docs/messages/next-image-missing-loader`), "__NEXT_ERROR_CODE", {
                value: "E252",
                enumerable: !1,
                configurable: !0
            })
        } else {
            let e = F;
            F = t => {
                let {
                    config: r,
                    ...a
                } = t;
                return e(a)
            }
        }
        if (j) {
            "fill" === j && (S = !0);
            let e = {
                intrinsic: {
                    maxWidth: "100%",
                    height: "auto"
                },
                responsive: {
                    width: "100%",
                    height: "auto"
                }
            } [j];
            e && (E = {
                ...E,
                ...e
            });
            let t = {
                responsive: "100vw",
                fill: "100vw"
            } [j];
            t && !m && (m = t)
        }
        let q = "",
            G = o(w),
            H = o(x);
        if ((r = f) && "object" == typeof r && (s(r) || void 0 !== r.src)) {
            let e = s(f) ? f.default : f;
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
            if (d = e.blurWidth, c = e.blurHeight, k = k || e.blurDataURL, q = e.src, !S)
                if (G || H) {
                    if (G && !H) {
                        let t = G / e.width;
                        H = Math.round(e.height * t)
                    } else if (!G && H) {
                        let t = H / e.height;
                        G = Math.round(e.width * t)
                    }
                } else G = e.width, H = e.height
        }
        let Q = !h && !g && ("lazy" === v || void 0 === v);
        (!(f = "string" == typeof f ? f : q) || f.startsWith("data:") || f.startsWith("blob:")) && (p = !0, Q = !1), u.unoptimized && (p = !0), W && !u.dangerouslyAllowSVG && f.split("?", 1)[0].endsWith(".svg") && (p = !0);
        let V = o(b),
            X = Object.assign(S ? {
                position: "absolute",
                height: "100%",
                width: "100%",
                left: 0,
                top: 0,
                right: 0,
                bottom: 0,
                objectFit: I,
                objectPosition: T
            } : {}, U ? {} : {
                color: "transparent"
            }, E),
            K = z || "empty" === O ? null : "blur" === O ? `url("data:image/svg+xml;charset=utf-8,${(0,i.getImageBlurSvg)({widthInt:G,heightInt:H,blurWidth:d,blurHeight:c,blurDataURL:k||"",objectFit:X.objectFit})}")` : `url("${O}")`,
            J = l.includes(X.objectFit) ? "fill" === X.objectFit ? "100% 100%" : "cover" : X.objectFit,
            Y = K ? {
                backgroundSize: J,
                backgroundPosition: X.objectPosition || "50% 50%",
                backgroundRepeat: "no-repeat",
                backgroundImage: K
            } : {},
            Z = function(e) {
                let {
                    config: t,
                    src: r,
                    unoptimized: i,
                    width: n,
                    quality: l,
                    sizes: s,
                    loader: o
                } = e;
                if (i) {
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
                    kind: d
                } = function(e, t, r) {
                    let {
                        deviceSizes: a,
                        allSizes: i
                    } = e;
                    if (r) {
                        let e = /(^|\s)(1?\d?\d)vw/g,
                            t = [];
                        for (let a; a = e.exec(r);) t.push(parseInt(a[2]));
                        if (t.length) {
                            let e = .01 * Math.min(...t);
                            return {
                                widths: i.filter(t => t >= a[0] * e),
                                kind: "w"
                            }
                        }
                        return {
                            widths: i,
                            kind: "w"
                        }
                    }
                    return "number" != typeof t ? {
                        widths: a,
                        kind: "w"
                    } : {
                        widths: [...new Set([t, 2 * t].map(e => i.find(t => t >= e) || i[i.length - 1]))],
                        kind: "x"
                    }
                }(t, n, s), c = u.length - 1;
                return {
                    sizes: s || "w" !== d ? s : "100vw",
                    srcSet: u.map((e, a) => `${o({config:t,src:r,quality:l,width:e})} ${"w"===d?e:a+1}${d}`).join(", "),
                    src: o({
                        config: t,
                        src: r,
                        quality: l,
                        width: u[c]
                    })
                }
            }({
                config: u,
                src: f,
                unoptimized: p,
                width: G,
                quality: V,
                sizes: m,
                loader: F
            }),
            ee = Q ? "lazy" : v;
        return {
            props: {
                ...L,
                loading: ee,
                fetchPriority: M,
                width: G,
                height: H,
                decoding: R,
                className: y,
                style: {
                    ...X,
                    ...Y
                },
                sizes: Z.sizes,
                srcSet: Z.srcSet,
                src: C || Z.src
            },
            meta: {
                unoptimized: p,
                preload: g || h,
                placeholder: O,
                fill: S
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
        i = "u" < typeof window,
        n = i ? () => {} : a.useLayoutEffect,
        l = i ? () => {} : a.useEffect;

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
        return i && (t?.mountedInstances?.add(e.children), s()), n(() => (t?.mountedInstances?.add(e.children), () => {
            t?.mountedInstances?.delete(e.children)
        })), n(() => (t && (t._pendingUpdate = s), () => {
            t && (t._pendingUpdate = s)
        })), l(() => (t && t._pendingUpdate && (t._pendingUpdate(), t._pendingUpdate = null), () => {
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
            return c
        }
    };
    for (var i in a) Object.defineProperty(r, i, {
        enumerable: !0,
        get: a[i]
    });
    let n = e.r(481258),
        l = e.r(744066),
        s = e.r(809804),
        o = l._(e.r(371847)),
        u = n._(e.r(396611)),
        d = e.r(530272);

    function c() {
        return [(0, s.jsx)("meta", {
            charSet: "utf-8"
        }, "charset"), (0, s.jsx)("meta", {
            name: "viewport",
            content: "width=device-width"
        }, "viewport")]
    }

    function f(e, t) {
        return "string" == typeof t || "number" == typeof t ? e : t.type === o.default.Fragment ? e.concat(o.default.Children.toArray(t.props.children).reduce((e, t) => "string" == typeof t || "number" == typeof t ? e : e.concat(t), [])) : e.concat(t)
    }
    e.r(324668);
    let m = ["name", "httpEquiv", "charSet", "itemProp"];

    function p(e) {
        let t, r, a, i;
        return e.reduce(f, []).reverse().concat(c().reverse()).filter((t = new Set, r = new Set, a = new Set, i = {}, e => {
            let n = !0,
                l = !1;
            if (e.key && "number" != typeof e.key && e.key.indexOf("$") > 0) {
                l = !0;
                let r = e.key.slice(e.key.indexOf("$") + 1);
                t.has(r) ? n = !1 : t.add(r)
            }
            switch (e.type) {
                case "title":
                case "base":
                    r.has(e.type) ? n = !1 : r.add(e.type);
                    break;
                case "meta":
                    for (let t = 0, r = m.length; t < r; t++) {
                        let r = m[t];
                        if (e.props.hasOwnProperty(r))
                            if ("charSet" === r) a.has(r) ? n = !1 : a.add(r);
                            else {
                                let t = e.props[r],
                                    a = i[r] || new Set;
                                ("name" !== r || !l) && a.has(t) ? n = !1 : (a.add(t), i[r] = a)
                            }
                    }
            }
            return n
        })).reverse().map((e, t) => {
            let r = e.key || t;
            return o.default.cloneElement(e, {
                key: r
            })
        })
    }
    let h = function(e) {
        let {
            children: t
        } = e, r = (0, o.useContext)(d.HeadManagerContext);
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
            return n
        }
    });
    let a = e.r(481258)._(e.r(371847)),
        i = e.r(811526),
        n = a.default.createContext(i.imageConfigDefault)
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
            return l
        }
    });
    let a = e.r(728415),
        i = e.r(61509);

    function n(e) {
        let {
            config: t,
            src: r,
            width: n,
            quality: l
        } = e, s = (0, i.getDeploymentId)();
        if (r.startsWith("/") && !r.startsWith("//")) {
            let e = r.indexOf("?");
            if (-1 !== e) {
                let t = new URLSearchParams(r.slice(e + 1)),
                    a = t.get("dpl");
                if (a) {
                    s = a, t.delete("dpl");
                    let i = t.toString();
                    r = r.slice(0, e) + (i ? "?" + i : "")
                }
            }
        }
        if (r.startsWith("/") && r.includes("?") && t.localPatterns?.length === 1 && "**" === t.localPatterns[0].pathname && "" === t.localPatterns[0].search) throw Object.defineProperty(Error(`Image with src "${r}" is using a query string which is not configured in images.localPatterns.
Read more: https://nextjs.org/docs/messages/next-image-unconfigured-localpatterns`), "__NEXT_ERROR_CODE", {
            value: "E871",
            enumerable: !1,
            configurable: !0
        });
        let o = (0, a.findClosestQuality)(l, t);
        return `${t.path}?url=${encodeURIComponent(r)}&w=${n}&q=${o}${r.startsWith("/")&&s?`&dpl=${s}`:""}`
    }
    n.__next_img_default = !0;
    let l = n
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
        i = e.r(744066),
        n = e.r(809804),
        l = i._(e.r(371847)),
        s = a._(e.r(652447)),
        o = a._(e.r(631710)),
        u = e.r(761805),
        d = e.r(811526),
        c = e.r(106489);
    e.r(324668);
    let f = e.r(409720),
        m = a._(e.r(307724)),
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

    function g(e, t, r, a, i, n, l) {
        let s = e?.src;
        e && e["data-loaded-src"] !== s && (e["data-loaded-src"] = s, ("decode" in e ? e.decode() : Promise.resolve()).catch(() => {}).then(() => {
            if (e.parentElement && e.isConnected) {
                if ("empty" !== t && i(!0), r?.current) {
                    let t = new Event("load");
                    Object.defineProperty(t, "target", {
                        writable: !1,
                        value: e
                    });
                    let a = !1,
                        i = !1;
                    r.current({
                        ...t,
                        nativeEvent: t,
                        currentTarget: e,
                        target: e,
                        isDefaultPrevented: () => a,
                        isPropagationStopped: () => i,
                        persist: () => {},
                        preventDefault: () => {
                            a = !0, t.preventDefault()
                        },
                        stopPropagation: () => {
                            i = !0, t.stopPropagation()
                        }
                    })
                }
                a?.current && a.current(e)
            }
        }))
    }

    function v(e) {
        return l.use ? {
            fetchPriority: e
        } : {
            fetchpriority: e
        }
    }
    "u" < typeof window && (globalThis.__NEXT_IMAGE_IMPORTED = !0);
    let y = (0, l.forwardRef)((e, t) => {
        let {
            src: r,
            srcSet: a,
            sizes: i,
            height: s,
            width: o,
            decoding: u,
            className: d,
            style: c,
            fetchPriority: f,
            placeholder: m,
            loading: h,
            unoptimized: y,
            fill: b,
            onLoadRef: w,
            onLoadingCompleteRef: x,
            setBlurComplete: S,
            setShowAltText: E,
            sizesInput: C,
            onLoad: _,
            onError: P,
            ...O
        } = e, k = (0, l.useCallback)(e => {
            e && (P && (e.src = e.src), e.complete && g(e, m, w, x, S, y, C))
        }, [r, m, w, x, S, P, y, C]), M = (0, p.useMergedRef)(t, k);
        return (0, n.jsx)("img", {
            ...O,
            ...v(f),
            loading: h,
            width: o,
            height: s,
            decoding: u,
            "data-nimg": b ? "fill" : "1",
            className: d,
            style: c,
            sizes: i,
            srcSet: a,
            src: r,
            ref: M,
            onLoad: e => {
                g(e.currentTarget, m, w, x, S, y, C)
            },
            onError: e => {
                E(!0), "empty" !== m && S(!0), P && P(e)
            }
        })
    });

    function b(e) {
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
        return t && s.default.preload ? (s.default.preload(r.src, a), null) : (0, n.jsx)(o.default, {
            children: (0, n.jsx)("link", {
                rel: "preload",
                href: r.srcSet ? void 0 : r.src,
                ...a
            }, "__nimg-" + r.src + r.srcSet + r.sizes)
        })
    }
    let w = (0, l.forwardRef)((e, t) => {
        let r = (0, l.useContext)(f.RouterContext),
            a = (0, l.useContext)(c.ImageConfigContext),
            i = (0, l.useMemo)(() => {
                let e = h || a || d.imageConfigDefault,
                    t = [...e.deviceSizes, ...e.imageSizes].sort((e, t) => e - t),
                    r = e.deviceSizes.sort((e, t) => e - t),
                    i = e.qualities?.sort((e, t) => e - t);
                return {
                    ...e,
                    allSizes: t,
                    deviceSizes: r,
                    qualities: i,
                    localPatterns: "u" < typeof window ? a?.localPatterns : e.localPatterns
                }
            }, [a]),
            {
                onLoad: s,
                onLoadingComplete: o
            } = e,
            p = (0, l.useRef)(s);
        (0, l.useEffect)(() => {
            p.current = s
        }, [s]);
        let g = (0, l.useRef)(o);
        (0, l.useEffect)(() => {
            g.current = o
        }, [o]);
        let [v, w] = (0, l.useState)(!1), [x, S] = (0, l.useState)(!1), {
            props: E,
            meta: C
        } = (0, u.getImgProps)(e, {
            defaultLoader: m.default,
            imgConf: i,
            blurComplete: v,
            showAltText: x
        });
        return (0, n.jsxs)(n.Fragment, {
            children: [(0, n.jsx)(y, {
                ...E,
                unoptimized: C.unoptimized,
                placeholder: C.placeholder,
                fill: C.fill,
                onLoadRef: p,
                onLoadingCompleteRef: g,
                setBlurComplete: w,
                setShowAltText: S,
                sizesInput: e.sizes,
                ref: t
            }), C.preload ? (0, n.jsx)(b, {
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
            return d
        },
        getImageProps: function() {
            return u
        }
    };
    for (var i in a) Object.defineProperty(r, i, {
        enumerable: !0,
        get: a[i]
    });
    let n = e.r(481258),
        l = e.r(761805),
        s = e.r(699248),
        o = n._(e.r(307724));

    function u(e) {
        let {
            props: t
        } = (0, l.getImgProps)(e, {
            defaultLoader: o.default,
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
    let d = s.Image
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
        a = e.i(682259),
        i = e.i(723941),
        n = e.i(792519),
        l = e.i(744420);
    let s = (e => {
        let {
            userId: t,
            theme: r,
            colorModeThemeOverride: a,
            colorModeCookieOverride: i,
            defaultDark: n
        } = e, {
            documentElement: l
        } = document, s = l.dataset, o = {
            light: "color-mode-light",
            dark: "color-mode-dark",
            system: "color-mode-system"
        }, u = "light-theme", d = "dark-theme", c = "data-theme", f = "theme", m = "data-color-mode", p = "colorMode", h = "colorModeThemeOverride", g = (() => {
            let e;
            if (null != i) return i;
            if (null == t) return "light";
            try {
                let t = localStorage.getItem("theme");
                e = null == t ? null : JSON.parse(t)
            } catch {
                e = null
            }
            if (null != e && 0 !== e.version) return n ? "dark" : "light";
            let r = e?.data ?? [],
                a = r.find(e => {
                    let [r] = e;
                    return r.toString() === t.toString()
                }),
                l = a?.[2] ?? 0;
            if (n && (1 & l) == 0) {
                let e = r.filter(e => {
                        let [r] = e;
                        return r.toString() !== t.toString()
                    }),
                    a = e.slice(+(e.length >= 100));
                a.push([t, 1, 1 | l]);
                try {
                    localStorage.setItem("theme", JSON.stringify({
                        version: 0,
                        data: a
                    }))
                } catch {}
                return "dark"
            }
            let s = Object.keys(o),
                u = a?.[1];
            return (null == u ? null : s[u]) ?? "light"
        })(), v = window.matchMedia("(prefers-color-scheme: dark)"), y = () => {
            let {
                classList: e
            } = document.body;
            e.toggle(u, !0), e.toggle(d, !1)
        }, b = () => {
            let {
                classList: e
            } = document.body;
            e.toggle(d, !0), e.toggle(u, !1)
        }, w = e => {
            e ? b() : y()
        }, x = e => {
            w(e.matches)
        }, S = e => {
            let {
                classList: t
            } = document.body;
            for (let [r, a] of Object.entries(o)) t.toggle(a, r === e)
        }, E = e => {
            switch (e) {
                case "system":
                    return S(e), w(v.matches), v.addEventListener("change", x), !0;
                case "light":
                    return S(e), v.removeEventListener("change", x), y(), !0;
                case "dark":
                    return S(e), v.removeEventListener("change", x), b(), !0;
                default:
                    return !1
            }
        }, C = () => {
            let e = document.body.dataset;
            E(e[p]) || !e[f] && E(s[h]) || E(s[p])
        }, _ = () => {
            let {
                classList: e,
                dataset: t
            } = document.body, r = t[f] || s[f];
            if (!r) return;
            let a = `theme-${r}`;
            for (let t of [...e]) t.startsWith("theme-") && t !== a && e.remove(t);
            e.toggle(a, !0)
        };
        l.classList.remove(...Object.values(o), u, d), s[f] = r, s[h] = a ?? "", s[p] = g;
        let P = new MutationObserver(C);
        P.observe(l, {
            attributeFilter: ["data-color-mode-theme-override", m]
        });
        let O = () => {
                P.observe(document.body, {
                    attributeFilter: [c, m, "class"]
                }), C()
            },
            k = new MutationObserver(_);
        k.observe(l, {
            attributeFilter: [c]
        });
        let M = () => {
            k.observe(document.body, {
                attributeFilter: [c, "class"]
            }), _()
        };
        null == document.body ? new MutationObserver((e, t) => {
            null != document.body && (t.disconnect(), O(), M())
        }).observe(l, {
            childList: !0
        }) : (O(), M())
    }).toString();
    var o = e.i(814102);
    e.s(["default", 0, function(e) {
        let {
            userId: u,
            theme: d,
            colorMode: c,
            defaultDark: f,
            nonce: m
        } = e, p = (0, r.useRef)(!1);
        return (0, l.useServerInsertedHTML)(() => {
            if (p.current) return;
            p.current = !0;
            let e = i.serialize({
                userId: null == u ? void 0 : (0, n.userIdToNumber)(u),
                theme: d,
                colorModeThemeOverride: (0, a.recordGet)(o.colorModeOverrideByTheme, d),
                colorModeCookieOverride: c ?? void 0,
                defaultDark: !!f || void 0
            });
            return (0, t.jsx)("script", {
                blocking: "render",
                nonce: m,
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
    var i = e.i(874296),
        n = e.i(646424),
        l = e.i(519003);
    let s = i.object({
            accountTheme: i.object({
                currentValue: i.string()
            })
        }),
        o = {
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
            } = r.document.documentElement, i = (e => {
                let {
                    isKids: t,
                    theme: r
                } = e;
                return "default" === r && t ? "kids" : r
            })(o);
            e[a.themeDatasetAttr] = i, e[a.colorModeThemeOverrideDatasetAttr] = (0, t.recordGet)(a.colorModeOverrideByTheme, i) ?? ""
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
                i = {
                    controller: e
                };
            d = i, (e => {
                let {
                    signal: r
                } = e;
                return n.get((0, l.getPageBaseUrls)().apiGateway.withPath("/user-settings-api/v2/user-settings/settings-and-options-subset").withSearchParams({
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
                null == e || r.aborted || o.theme !== e && (o.theme = e, u())
            }).getOrNull().finally(() => {
                i.controller = null
            })
        },
        f = !1;
    e.s(["init", 0, e => {
        let {
            isKids: i,
            isKidsTimestamp: n,
            theme: l,
            themeTimestamp: s
        } = e;
        if (f) o.isKidsTimestamp < n && (o.isKidsTimestamp = n, o.isKids !== i && (o.isKids = i, u())), o.themeTimestamp < s && (o.themeTimestamp = s, o.theme !== l && c());
        else {
            f = !0, o.isKids = i, o.isKidsTimestamp = n, o.theme = l, o.themeTimestamp = s;
            let e = r.document?.documentElement.dataset[a.colorModeDatasetAttr];
            null != e && (0, t.arrayIncludes)(a.colorModes, e) && (o.colorMode = e)
        }
    }, "refetchTheme", 0, c, "updateColorMode", 0, e => {
        o.colorMode === e || (o.colorMode = e, null != r.document && (r.document.documentElement.dataset[a.colorModeDatasetAttr] = e))
    }], 506630)
}, 990645, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(357355),
        a = e.i(506630),
        i = e.i(883355),
        n = e.i(814102);
    e.s(["default", 0, function(e) {
        let {
            userId: l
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
                            let e = i.getItem("theme");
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
                        return t.toString() === l
                    }), null == (t = e?.[1]) ? null : n.colorModes[t]);
                    if (null == s) return;
                    (0, a.updateColorMode)(s)
                }
            };
            return r.window?.addEventListener("storage", e), () => {
                r.window?.removeEventListener("storage", e)
            }
        }, [l]), null
    }], 990645)
}, 572195, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(473897),
        a = e.i(506630);
    e.s(["default", 0, function(e) {
        let {
            appearance: i
        } = e, {
            state: n
        } = (0, r.castFromNewType)(i), {
            isKids: l,
            isKidsTimestamp: s,
            theme: o,
            themeTimestamp: u
        } = n;
        return (0, t.useLayoutEffect)(() => {
            (0, a.init)({
                isKids: l,
                isKidsTimestamp: s,
                theme: o,
                themeTimestamp: u
            })
        }, [l, s, o, u]), null
    }])
}, 369554, e => {
    "use strict";
    var t = e.i(371847);
    e.i(350223);
    var r = e.i(874296),
        a = e.i(315607),
        i = e.i(506630),
        n = e.i(217827);
    let l = r.object({
            SettingsChanged: r.array(r.unknown())
        }),
        s = !1;
    e.s(["default", 0, function() {
        let e = (0, t.use)((0, n.getRealtimeClient)());
        return (0, t.useEffect)(() => {
            null == e || s || (s = !0, e.Subscribe("UserSettingsChanged", e => {
                let t = a.safeParse(l, e);
                t.data?.SettingsChanged.includes("AccountTheme") && (0, i.refetchTheme)()
            }))
        }, [e]), null
    }])
}, 888104, e => {
    "use strict";
    var t, r, a, i, n, l, s, o, u, d, c, f, m, p, h, g = e.i(371847);
    e.i(912035);
    var v = e.i(376054),
        y = e.i(136927),
        b = e.i(550475),
        w = e.i(42297),
        x = e.i(474754),
        S = e.i(259864),
        E = e.i(414822),
        C = e.i(578889),
        _ = e.i(766271);

    function P(e, t) {
        let r = new Set(t);
        return e.filter(e => !r.has(e))
    }
    var O = (t = new WeakMap, r = new WeakMap, a = new WeakMap, i = new WeakMap, n = new WeakMap, l = new WeakMap, s = new WeakMap, o = new WeakMap, u = new WeakMap, d = new WeakMap, c = new WeakSet, f = new WeakSet, m = new WeakSet, p = new WeakSet, h = new WeakSet, class extends C.Subscribable {
        onSubscribe() {
            1 === this.listeners.size && (0, v._)(this, n).forEach(e => {
                e.subscribe(t => {
                    (0, w._)(this, p, j).call(this, e, t)
                })
            })
        }
        onUnsubscribe() {
            this.listeners.size || this.destroy()
        }
        destroy() {
            this.listeners = new Set, (0, v._)(this, n).forEach(e => {
                e.destroy()
            })
        }
        setQueries(e, t) {
            (0, b._)(this, a, e), (0, b._)(this, i, t), S.notifyManager.batch(() => {
                let e = (0, v._)(this, n),
                    t = (0, w._)(this, m, R).call(this, (0, v._)(this, a));
                t.forEach(e => e.observer.setOptions(e.defaultedQueryOptions));
                let i = t.map(e => e.observer),
                    l = i.map(e => e.getCurrentResult()),
                    s = e.length !== i.length,
                    o = i.some((t, r) => t !== e[r]),
                    u = s || o,
                    c = !!u || l.some((e, t) => {
                        let a = (0, v._)(this, r)[t];
                        return !a || !(0, _.shallowEqualObjects)(e, a)
                    });
                (u || c) && (u && ((0, b._)(this, d, t), (0, b._)(this, n, i)), (0, b._)(this, r, l), this.hasListeners() && (u && (P(e, i).forEach(e => {
                    e.destroy()
                }), P(i, e).forEach(e => {
                    e.subscribe(t => {
                        (0, w._)(this, p, j).call(this, e, t)
                    })
                })), (0, w._)(this, h, I).call(this)))
            })
        }
        getCurrentResult() {
            return (0, v._)(this, r)
        }
        getQueries() {
            return (0, v._)(this, n).map(e => e.getCurrentQuery())
        }
        getObservers() {
            return (0, v._)(this, n)
        }
        getOptimisticResult(e, t) {
            let r = (0, w._)(this, m, R).call(this, e),
                a = r.map(e => e.observer.getOptimisticResult(e.defaultedQueryOptions)),
                i = r.map(e => e.defaultedQueryOptions.queryHash);
            return [a, e => (0, w._)(this, f, M).call(this, e ?? a, t, i), () => (0, w._)(this, c, k).call(this, a, r)]
        }
        constructor(e, g, v) {
            super(), (0, x._)(this, c), (0, x._)(this, f), (0, x._)(this, m), (0, x._)(this, p), (0, x._)(this, h), (0, y._)(this, t, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, r, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, a, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, i, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, n, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, l, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, s, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, o, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, u, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, d, {
                writable: !0,
                value: []
            }), (0, b._)(this, t, e), (0, b._)(this, i, v), (0, b._)(this, a, []), (0, b._)(this, n, []), (0, b._)(this, r, []), this.setQueries(g)
        }
    });

    function k(e, t) {
        return t.map((r, a) => {
            let i = e[a];
            return r.defaultedQueryOptions.notifyOnChangeProps ? i : r.observer.trackResult(i, e => {
                t.forEach(t => {
                    t.observer.trackProp(e)
                })
            })
        })
    }

    function M(e, t, a) {
        if (t) {
            let i = (0, v._)(this, u),
                n = void 0 !== a && void 0 !== i && (i.length !== a.length || a.some((e, t) => e !== i[t]));
            return (!(0, v._)(this, l) || (0, v._)(this, r) !== (0, v._)(this, o) || n || t !== (0, v._)(this, s)) && ((0, b._)(this, s, t), (0, b._)(this, o, (0, v._)(this, r)), void 0 !== a && (0, b._)(this, u, a), (0, b._)(this, l, (0, _.replaceEqualDeep)((0, v._)(this, l), t(e)))), (0, v._)(this, l)
        }
        return e
    }

    function R(e) {
        let r = new Map;
        (0, v._)(this, n).forEach(e => {
            let t = e.options.queryHash;
            if (!t) return;
            let a = r.get(t);
            a ? a.push(e) : r.set(t, [e])
        });
        let a = [];
        return e.forEach(e => {
            let i = (0, v._)(this, t).defaultQueryOptions(e),
                n = r.get(i.queryHash)?.shift() ?? new E.QueryObserver((0, v._)(this, t), i);
            a.push({
                defaultedQueryOptions: i,
                observer: n
            })
        }), a
    }

    function j(e, t) {
        let a = (0, v._)(this, n).indexOf(e);
        if (-1 !== a) {
            var i;
            let e;
            (0, b._)(this, r, (i = (0, v._)(this, r), (e = i.slice(0))[a] = t, e)), (0, w._)(this, h, I).call(this)
        }
    }

    function I() {
        if (this.hasListeners()) {
            let e = (0, v._)(this, l),
                t = (0, w._)(this, c, k).call(this, (0, v._)(this, r), (0, v._)(this, d));
            e !== (0, w._)(this, f, M).call(this, t, (0, v._)(this, i)?.combine) && S.notifyManager.batch(() => {
                this.listeners.forEach(e => {
                    e((0, v._)(this, r))
                })
            })
        }
    }
    var T = e.i(391855),
        D = e.i(373201),
        N = e.i(653350),
        L = e.i(997962),
        A = e.i(322910);
    e.s(["useQueries", 0, function(e, t) {
        let {
            queries: r,
            ...a
        } = e, i = (0, T.useQueryClient)(t), n = (0, D.useIsRestoring)(), l = (0, N.useQueryErrorResetBoundary)(), s = g.useMemo(() => r.map(e => {
            let t = i.defaultQueryOptions(e);
            return t._optimisticResults = n ? "isRestoring" : "optimistic", t
        }), [r, i, n]);
        s.forEach(e => {
            (0, A.ensureSuspenseTimers)(e);
            let t = i.getQueryCache().get(e.queryHash);
            (0, L.ensurePreventErrorBoundaryRetry)(e, l, t)
        }), (0, L.useClearResetErrorBoundary)(l);
        let [o] = g.useState(() => new O(i, s, a)), [u, d, c] = o.getOptimisticResult(s, a.combine), f = !n && !1 !== a.subscribed;
        g.useSyncExternalStore(g.useCallback(e => f ? o.subscribe(S.notifyManager.batchCalls(e)) : _.noop, [o, f]), () => o.getCurrentResult(), () => o.getCurrentResult()), g.useEffect(() => {
            o.setQueries(s, a)
        }, [s, a, o]);
        let m = u.some((e, t) => (0, A.shouldSuspend)(s[t], e)) ? u.flatMap((e, t) => {
            let r = s[t];
            if (r && (0, A.shouldSuspend)(r, e)) {
                let e = new E.QueryObserver(i, r);
                return (0, A.fetchOptimistic)(r, e, l)
            }
            return []
        }) : [];
        if (m.length > 0) throw Promise.all(m);
        let p = u.find((e, t) => {
            let r = s[t];
            return r && (0, L.getHasError)({
                result: e,
                errorResetBoundary: l,
                throwOnError: r.throwOnError,
                query: i.getQueryCache().get(r.queryHash),
                suspense: r.suspense
            })
        });
        if (null == p ? void 0 : p.error) throw p.error;
        return d(c())
    }], 888104)
}, 100266, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(888104),
        a = e.i(734899);
    e.i(350223);
    var i = e.i(874296),
        n = e.i(245837),
        l = e.i(646424),
        s = e.i(587541);
    let o = i.nullish(i.string()),
        u = i.looseObject({
            userId: i.number(),
            names: i.nullish(i.looseObject({
                combinedName: o,
                username: o,
                displayName: o,
                alias: o,
                contactName: o,
                platformName: o,
                inExperienceName: o
            }))
        }),
        d = i.object({
            profileDetails: i.nullish(i.array(u))
        }),
        c = async (e, t) => {
            let r = s.Url.parse(n.default.apiGatewayUrl).getOrThrow().withPath("/user-profile-api/v1/user/profiles/get-profiles");
            return (await l.post(r, {
                userIds: [...e],
                fields: [...t]
            }, d, {
                credentials: "include",
                headers: {
                    Accept: "application/json"
                },
                retry: l.defaultBrowserRetryDelay
            })).getOrThrow().profileDetails ?? []
        }, f = async (e, t) => {
            let r = [...new Set(e)],
                a = [];
            for (let e = 0; e < r.length; e += 200) a.push(r.slice(e, e + 200));
            let i = await Promise.all(a.map(e => c(e, t))),
                n = {};
            for (let e of i.flat()) n[e.userId] = e;
            return n
        }, m = e => [...new Set(e)].sort(), p = {
            all: () => ["userProfiles"],
            fields: e => [...p.all(), m(e).join(",")],
            user: (e, t) => [...p.fields(e), t]
        }, h = new Map;
    e.s(["useUserProfiles", 0, function(e, i) {
        let {
            enabled: n = !0,
            staleTime: l = 3e5
        } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, s = (0, t.useMemo)(() => [...new Set(e)], [e]), o = (0, r.useQueries)({
            queries: s.map(e => ({
                queryKey: p.user(i, e),
                queryFn: () => {
                    let t, r, n;
                    return r = (t = m(i)).join(","), null == (n = h.get(r)) && (n = (0, a.batchQuery)({
                        delay: 10,
                        maxSize: 200
                    }, e => f(e, t), (e, t) => e[t] ?? {
                        userId: t
                    }), h.set(r, n)), n(e)
                },
                enabled: n,
                staleTime: l
            }))
        }), u = o.map(e => e.data), d = (0, t.useRef)(null);
        if (d.current?.profiles.length !== u.length || d.current.profiles.some((e, t) => e !== u[t])) {
            let e = {};
            u.forEach(t => {
                null != t && (e[t.userId] = t)
            }), d.current = {
                profiles: u,
                data: e
            }
        }
        let c = n && o.some(e => void 0 === e.data && "error" !== e.status);
        return {
            data: d.current.data,
            isLoading: c
        }
    }, "userProfilesQueryKeys", 0, p], 100266)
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
    var a = e.i(874296);
    let i = a.object({
        gpcVersion: a.number(),
        cooldownPeriodInMs: a.number(),
        cooldownPeriodFuzzyInMs: a.number()
    });
    e.s(["getGlobalPrivacyControlPolicy", 0, () => t.get((0, r.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/user-settings-global-privacy-control-policy"), i), "postGlobalPrivacyControl", 0, () => t.postUntyped((0, r.getPageBaseUrls)().apiGateway.withPath("/user-settings-api/v1/user-settings/gpc"), "", {
        credentials: "include"
    })], 418568)
}, 233971, e => {
    "use strict";
    var t = e.i(360702),
        r = e.i(646424),
        a = e.i(519003),
        i = e.i(418568);
    e.s(["getIsYourPrivacyChoicesModalEnabled", 0, () => r.getUntyped((0, a.getPageBaseUrls)().apiGateway.withPath("/guac-v2/v1/bundles/footer-ui"), {
        credentials: "include"
    }).map(e => null != e && "object" == typeof e && !Array.isArray(e) && !0 === e.IsPrivacyChoiceModalEnabled), "getModalData", 0, e => {
        let n = !0 === window.navigator.globalPrivacyControl;
        return null == e ? (0, t.okAsync)({
            isGpcEnabled: n,
            canUserManageAdsSettings: !1,
            isAdsSellShareDataEnabled: !1
        }) : (0, i.postGlobalPrivacyControl)().andThen(() => {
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
                    isGpcEnabled: n,
                    canUserManageAdsSettings: r,
                    isAdsSellShareDataEnabled: t
                }
            })
        })
    }])
}]);

//# debugId=c22ef727-ba7e-3cb6-1260-166ae46e409d
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0ibd1-7fae2mh.js.map