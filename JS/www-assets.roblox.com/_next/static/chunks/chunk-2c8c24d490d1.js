;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "31c0d8d1-1c10-107d-f04c-4c67a63a741b")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 139047, e => {
    "use strict";
    var t = e.i(245837),
        r = e.i(10224);
    let n = async (e, n) => {
        let o = ((e, r) => {
            let {
                apiGatewayUrl: n
            } = t.default, o = "/guac-v2/v1/bundles/<behaviour-name>".replace("<behaviour-name>", e), i = r?.toString() ?? "";
            return `${n}${o}${""===i?"":`?${i}`}`
        })(e, n);
        return (await (0, r.get)({
            url: o,
            withCredentials: !0
        })).data
    };
    e.s(["callBehaviour", 0, n])
}, 763426, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "useMergedRef", {
        enumerable: !0,
        get: function() {
            return o
        }
    });
    let n = e.r(371847);

    function o(e, t) {
        let r = (0, n.useRef)(null),
            o = (0, n.useRef)(null);
        return (0, n.useCallback)(n => {
            if (null === n) {
                let e = r.current;
                e && (r.current = null, e());
                let t = o.current;
                t && (o.current = null, t())
            } else e && (r.current = i(e, n)), t && (o.current = i(t, n))
        }, [e, t])
    }

    function i(e, t) {
        if ("function" != typeof e) return e.current = t, () => {
            e.current = null
        };
        {
            let r = e(t);
            return "function" == typeof r ? r : () => e(null)
        }
    }("function" == typeof r.default || "object" == typeof r.default && null !== r.default) && void 0 === r.default.__esModule && (Object.defineProperty(r.default, "__esModule", {
        value: !0
    }), Object.assign(r.default, r), t.exports = r.default)
}, 875380, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "errorOnce", {
        enumerable: !0,
        get: function() {
            return n
        }
    });
    let n = e => {}
}, 336235, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    });
    var n = {
        default: function() {
            return b
        },
        useLinkStatus: function() {
            return v
        }
    };
    for (var o in n) Object.defineProperty(r, o, {
        enumerable: !0,
        get: n[o]
    });
    let i = e.r(744066),
        l = e.r(809804),
        a = i._(e.r(371847)),
        s = e.r(414035),
        u = e.r(684397),
        c = e.r(763426),
        d = e.r(378201),
        p = e.r(393806);
    e.r(324668);
    let f = e.r(873533),
        m = e.r(883100),
        h = e.r(686429),
        g = e.r(669714);

    function b(t) {
        var r, n;
        let o, i, b, [v, w] = (0, a.useOptimistic)(m.IDLE_LINK_STATUS),
            S = (0, a.useRef)(null),
            {
                href: E,
                as: _,
                children: C,
                prefetch: x = null,
                passHref: P,
                replace: R,
                shallow: A,
                scroll: T,
                onClick: O,
                onMouseEnter: I,
                onTouchStart: k,
                legacyBehavior: D = !1,
                onNavigate: j,
                transitionTypes: B,
                ref: M,
                unstable_dynamicOnHover: L,
                ...N
            } = t;
        o = C, D && ("string" == typeof o || "number" == typeof o) && (o = (0, l.jsx)("a", {
            children: o
        }));
        let F = a.default.useContext(u.AppRouterContext),
            U = !1 !== x,
            W = !1 !== x ? null === (n = x) || "auto" === n ? g.FetchStrategy.PPR : g.FetchStrategy.Full : g.FetchStrategy.PPR,
            $ = "string" == typeof(r = _ || E) ? r : (0, s.formatUrl)(r);
        if (D) {
            if (o?.$$typeof === Symbol.for("react.lazy")) throw Object.defineProperty(Error("`<Link legacyBehavior>` received a direct child that is either a Server Component, or JSX that was loaded with React.lazy(). This is not supported. Either remove legacyBehavior, or make the direct child a Client Component that renders the Link's `<a>` tag."), "__NEXT_ERROR_CODE", {
                value: "E863",
                enumerable: !1,
                configurable: !0
            });
            i = a.default.Children.only(o)
        }
        let q = D ? i && "object" == typeof i && i.ref : M,
            G = a.default.useCallback(e => (null !== F && (S.current = (0, m.mountLinkInstance)(e, $, F, W, U, w)), () => {
                S.current && ((0, m.unmountLinkForCurrentNavigation)(S.current), S.current = null), (0, m.unmountPrefetchableInstance)(e)
            }), [U, $, F, W, w]),
            z = {
                ref: (0, c.useMergedRef)(G, q),
                onClick(t) {
                    D || "function" != typeof O || O(t), D && i.props && "function" == typeof i.props.onClick && i.props.onClick(t), !F || t.defaultPrevented || function(t, r, n, o, i, l, s) {
                        if ("u" > typeof window) {
                            let u, {
                                nodeName: c
                            } = t.currentTarget;
                            if ("A" === c.toUpperCase() && ((u = t.currentTarget.getAttribute("target")) && "_self" !== u || t.metaKey || t.ctrlKey || t.shiftKey || t.altKey || t.nativeEvent && 2 === t.nativeEvent.which) || t.currentTarget.hasAttribute("download")) return;
                            if (!(0, h.isLocalURL)(r)) {
                                o && (t.preventDefault(), location.replace(r));
                                return
                            }
                            if (t.preventDefault(), l) {
                                let e = !1;
                                if (l({
                                        preventDefault: () => {
                                            e = !0
                                        }
                                    }), e) return
                            }
                            let {
                                dispatchNavigateAction: d
                            } = e.r(265936);
                            a.default.startTransition(() => {
                                d(r, o ? "replace" : "push", !1 === i ? f.ScrollBehavior.NoScroll : f.ScrollBehavior.Default, n.current, s)
                            })
                        }
                    }(t, $, S, R, T, j, B)
                },
                onMouseEnter(e) {
                    D || "function" != typeof I || I(e), D && i.props && "function" == typeof i.props.onMouseEnter && i.props.onMouseEnter(e), F && U && (0, m.onNavigationIntent)(e.currentTarget, !0 === L)
                },
                onTouchStart: function(e) {
                    D || "function" != typeof k || k(e), D && i.props && "function" == typeof i.props.onTouchStart && i.props.onTouchStart(e), F && U && (0, m.onNavigationIntent)(e.currentTarget, !0 === L)
                }
            };
        return (0, d.isAbsoluteUrl)($) ? z.href = $ : D && !P && ("a" !== i.type || "href" in i.props) || (z.href = (0, p.addBasePath)($)), b = D ? a.default.cloneElement(i, z) : (0, l.jsx)("a", {
            ...N,
            ...z,
            children: o
        }), (0, l.jsx)(y.Provider, {
            value: v,
            children: b
        })
    }
    e.r(875380);
    let y = (0, a.createContext)(m.IDLE_LINK_STATUS),
        v = () => (0, a.useContext)(y);
    ("function" == typeof r.default || "object" == typeof r.default && null !== r.default) && void 0 === r.default.__esModule && (Object.defineProperty(r.default, "__esModule", {
        value: !0
    }), Object.assign(r.default, r), t.exports = r.default)
}, 744420, (e, t, r) => {
    t.exports = e.r(664213)
}, 730828, 254351, 484912, 674123, e => {
    "use strict";
    var t = e.i(336235),
        r = e.i(744420),
        n = e.i(371847),
        o = e.i(745911),
        i = e.i(912035);

    function l(e) {
        let t;
        return ("object" == typeof e ? null == e.host && null == e.hostname : !/^[a-z]+:/i.test(e)) && (null == (t = "object" == typeof e ? e.pathname : e) || !!t.startsWith("/"))
    }

    function a(e, t) {
        let r = e;
        return /^\/(\?.*)?$/.test(t) && (t = t.slice(1)), r += t
    }

    function s(e, t, r) {
        return "string" == typeof e ? e : e[t] || r
    }

    function u(e) {
        let t = function() {
                try {
                    return "true" === i.default.env._next_intl_trailing_slash
                } catch {
                    return !1
                }
            }(),
            [r, ...n] = e.split("#"),
            o = n.join("#"),
            l = r;
        if ("/" !== l) {
            let e = l.endsWith("/");
            t && !e ? l += "/" : !t && e && (l = l.slice(0, -1))
        }
        return o && (l += "#" + o), l
    }

    function c(e, t) {
        let r, n = u(e),
            o = u(t);
        return (r = n.replace(/\/\[\[(\.\.\.[^\]]+)\]\]/g, "(?:/(.*))?").replace(/\[\[(\.\.\.[^\]]+)\]\]/g, "(?:/(.*))?").replace(/\[(\.\.\.[^\]]+)\]/g, "(.+)").replace(/\[([^\]]+)\]/g, "([^/]+)"), RegExp(`^${r}$`)).test(o)
    }

    function d(e, t) {
        return "never" !== t.mode && t.prefixes?.[e] || p(e)
    }

    function p(e) {
        return "/" + e
    }

    function f(e) {
        return e.includes("[[...")
    }

    function m(e) {
        return e.includes("[...")
    }

    function h(e) {
        return e.includes("[")
    }

    function g(e, t) {
        let r = e.split("/"),
            n = t.split("/"),
            o = Math.max(r.length, n.length);
        for (let e = 0; e < o; e++) {
            let t = r[e],
                o = n[e];
            if (!t && o) return -1;
            if (t && !o) return 1;
            if (t || o) {
                if (!h(t) && h(o)) return -1;
                if (h(t) && !h(o)) return 1;
                if (!m(t) && m(o)) return -1;
                if (m(t) && !m(o)) return 1;
                if (!f(t) && f(o)) return -1;
                if (f(t) && !f(o)) return 1
            }
        }
        return 0
    }

    function b(e) {
        return e.sort(g)
    }

    function y(e) {
        let t = new URLSearchParams;
        for (let [r, n] of Object.entries(e)) Array.isArray(n) ? n.forEach(e => {
            t.append(r, String(e))
        }) : t.set(r, String(n));
        return "?" + t.toString()
    }

    function v(e) {
        let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : window.location.pathname;
        return "/" === e ? t : t.replace(e, "")
    }

    function w(e, t, r, n) {
        if (!e || n === r || null == n || !t) return;
        let o = v(t),
            {
                name: i,
                ...l
            } = e;
        l.path || (l.path = "" !== o ? o : "/");
        let a = `${i}=${n};`;
        for (let [e, t] of Object.entries(l)) a += `${"maxAge"===e?"max-age":e}`, "boolean" != typeof t && (a += "=" + t), a += ";";
        document.cookie = a
    }
    e.s(["getLocaleAsPrefix", 0, p, "getLocalePrefix", 0, d, "getLocalizedTemplate", 0, s, "getSortedPathnames", 0, b, "hasPathnamePrefixed", 0, function(e, t) {
        return t === e || t.startsWith(`${e}/`)
    }, "isLocalizableHref", 0, l, "isPromise", 0, function(e) {
        return "function" == typeof e.then
    }, "matchesPathname", 0, c, "normalizeTrailingSlash", 0, u, "prefixPathname", 0, a, "unprefixPathname", 0, function(e, t) {
        return e.replace(RegExp(`^${t}`), "") || "/"
    }], 254351), e.s(["applyPathnamePrefix", 0, function(e, t, r, n) {
        let o, {
            mode: i
        } = r.localePrefix;
        if (void 0 !== n) o = n;
        else if (l(e)) {
            let e = r.domains?.find(e => e.locales.includes(t)),
                n = e?.localePrefix || i;
            "always" === n ? o = !0 : "as-needed" === n && (o = e ? t !== e.defaultLocale : t !== r.defaultLocale)
        }
        return o ? a(d(t, r.localePrefix), e) : e
    }, "compileLocalizedPathname", 0, function(e) {
        let {
            pathname: t,
            locale: r,
            params: n,
            pathnames: o,
            query: i
        } = e;

        function l(e) {
            let t, l = o[e];
            return l ? (t = s(l, r, e), n && Object.entries(n).forEach(e => {
                let r, n, [o, i] = e;
                Array.isArray(i) ? (r = `(\\[)?\\[...${o}\\](\\])?`, n = i.map(e => String(e)).join("/")) : (r = `\\[${o}\\]`, n = String(i)), t = t.replace(RegExp(r, "g"), n)
            }), t = new URL(t = t.replace(/\[\[\.\.\..+\]\]/g, ""), "http://l").pathname) : t = e, t = u(t), i && (t += y(i)), t
        }
        if ("string" == typeof t) return l(t);
        {
            let {
                pathname: e,
                ...r
            } = t;
            return {
                ...r,
                pathname: l(e)
            }
        }
    }, "getBasePath", 0, v, "getRoute", 0, function(e, t, r) {
        let n = b(Object.keys(r)),
            o = decodeURI(t);
        for (let t of n) {
            let n = r[t];
            if ("string" == typeof n) {
                if (c(n, o)) return t
            } else if (c(s(n, e, t), o)) return t
        }
        return t
    }, "normalizeNameOrNameWithParams", 0, function(e) {
        return "string" == typeof e ? {
            pathname: e
        } : e
    }, "serializeSearchParams", 0, y], 484912), e.s(["default", 0, w], 674123);
    var S = e.i(809804),
        E = (0, n.forwardRef)(function(e, n) {
            let {
                href: i,
                locale: l,
                localeCookie: a,
                onClick: s,
                prefetch: u,
                ...c
            } = e, d = (0, o.useLocale)(), p = null != l && l !== d, f = (0, r.usePathname)();
            return p && (u = !1), (0, S.jsx)(t.default, {
                ref: n,
                href: i,
                hrefLang: p ? l : void 0,
                onClick: function(e) {
                    w(a, f, d, l), s && s(e)
                },
                prefetch: u,
                ...c
            })
        });
    e.s(["default", 0, E], 730828)
}, 757986, e => {
    "use strict";
    var t = e.i(745911),
        r = e.i(809804);
    e.s(["default", 0, function(e) {
        let {
            locale: n,
            ...o
        } = e;
        if (!n) throw Error(void 0);
        return (0, r.jsx)(t.IntlProvider, {
            locale: n,
            ...o
        })
    }])
}, 434468, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "BailoutToCSR", {
        enumerable: !0,
        get: function() {
            return o
        }
    });
    let n = e.r(504791);

    function o(e) {
        let {
            reason: t,
            children: r
        } = e;
        if ("u" < typeof window) throw Object.defineProperty(new n.BailoutToCSRError(t), "__NEXT_ERROR_CODE", {
            value: "E394",
            enumerable: !1,
            configurable: !0
        });
        return r
    }
}, 815952, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "PreloadChunks", {
        enumerable: !0,
        get: function() {
            return s
        }
    });
    let n = e.r(809804),
        o = e.r(652447),
        i = e.r(371431),
        l = e.r(482729),
        a = e.r(61509);

    function s(e) {
        let {
            moduleIds: t
        } = e;
        if ("u" > typeof window) return null;
        let r = i.workAsyncStorage.getStore();
        if (void 0 === r) return null;
        let s = [];
        if (r.reactLoadableManifest && t) {
            let e = r.reactLoadableManifest;
            for (let r of t) {
                if (!e[r]) continue;
                let t = e[r].files;
                s.push(...t)
            }
        }
        if (0 === s.length) return null;
        let u = (0, a.getAssetTokenQuery)();
        return (0, n.jsx)(n.Fragment, {
            children: s.map(e => {
                let t = `${r.assetPrefix}/_next/${(0,l.encodeURIPath)(e)}${u}`;
                return e.endsWith(".css") ? (0, n.jsx)("link", {
                    precedence: "dynamic",
                    href: t,
                    rel: "stylesheet",
                    as: "style",
                    nonce: r.nonce
                }, e) : ((0, o.preload)(t, {
                    as: "script",
                    fetchPriority: "low",
                    nonce: r.nonce
                }), null)
            })
        })
    }
}, 147181, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "default", {
        enumerable: !0,
        get: function() {
            return u
        }
    });
    let n = e.r(809804),
        o = e.r(371847),
        i = e.r(434468),
        l = e.r(815952);

    function a(e) {
        return {
            default: e && "default" in e ? e.default : e
        }
    }
    let s = {
            loader: () => Promise.resolve(a(() => null)),
            loading: null,
            ssr: !0
        },
        u = function(e) {
            let t = {
                    ...s,
                    ...e
                },
                r = (0, o.lazy)(() => t.loader().then(a)),
                u = t.loading;

            function c(e) {
                let a = u ? (0, n.jsx)(u, {
                        isLoading: !0,
                        pastDelay: !0,
                        error: null
                    }) : null,
                    s = !t.ssr || !!t.loading,
                    c = s ? o.Suspense : o.Fragment,
                    d = t.ssr ? (0, n.jsxs)(n.Fragment, {
                        children: ["u" < typeof window ? (0, n.jsx)(l.PreloadChunks, {
                            moduleIds: t.modules
                        }) : null, (0, n.jsx)(r, {
                            ...e
                        })]
                    }) : (0, n.jsx)(i.BailoutToCSR, {
                        reason: "next/dynamic",
                        children: (0, n.jsx)(r, {
                            ...e
                        })
                    });
                return (0, n.jsx)(c, {
                    ...s ? {
                        fallback: a
                    } : {},
                    children: d
                })
            }
            return c.displayName = "LoadableComponent", c
        }
}, 865581, (e, t, r) => {
    "use strict";
    Object.defineProperty(r, "__esModule", {
        value: !0
    }), Object.defineProperty(r, "default", {
        enumerable: !0,
        get: function() {
            return o
        }
    });
    let n = e.r(481258)._(e.r(147181));

    function o(e, t) {
        let r = {};
        "function" == typeof e && (r.loader = e);
        let o = {
            ...r,
            ...t
        };
        return (0, n.default)({
            ...o,
            modules: o.loadableGenerated?.modules
        })
    }("function" == typeof r.default || "object" == typeof r.default && null !== r.default) && void 0 === r.default.__esModule && (Object.defineProperty(r.default, "__esModule", {
        value: !0
    }), Object.assign(r.default, r), t.exports = r.default)
}, 26853, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        n = e.i(577896);
    let o = (0, r.createContext)(n.defaultRootDomain);
    e.s(["DomainProvider", 0, function(e) {
        let {
            domain: r,
            children: n
        } = e;
        return (0, t.jsx)(o.Provider, {
            value: r,
            children: n
        })
    }, "usePageDomain", 0, () => (0, r.useContext)(o)])
}, 883355, e => {
    "use strict";
    var t = e.i(868275),
        r = e.i(360702),
        n = e.i(723941);
    let o = e => {
            try {
                localStorage.removeItem(e)
            } catch {}
        },
        i = e => {
            let t = null;
            try {
                t = localStorage.getItem(e)
            } catch {}
            return null == t ? null : (0, n.deserializeUntyped)(t).getOrNull()
        };
    class l extends Error {
        constructor(e) {
            super(e.code, {
                cause: e
            }), (0, t._)(this, "cause", void 0), this.cause = e
        }
    }
    let a = (e, t) => {
            let o = (0, n.serialize)(t);
            if (o.isErr()) return (0, r.err)(new l({
                code: "JsonSerialization",
                error: o.error
            }));
            try {
                return localStorage.setItem(e, o.value), (0, r.ok)(null)
            } catch (e) {
                return (0, r.err)(new l({
                    code: "Unknown",
                    error: e
                }))
            }
        },
        s = 0,
        u = e => {
            s = Number.MAX_SAFE_INTEGER;
            let t = i("expiryList");
            if (null != t && 0 !== t.version) return (0, r.err)(new l({
                code: "PageRefreshNeeded"
            }));
            let n = Date.now(),
                u = {};
            for (let [r, i] of Object.entries(t?.data ?? {}))
                if (r === e?.key) {
                    let {
                        maxAge: t
                    } = e.options;
                    if (null != t) {
                        let e = n + t;
                        s = Math.min(s, e), u[r] = e
                    }
                } else n >= i ? o(r) : (s = Math.min(s, i), u[r] = i);
            return a("expiryList", {
                version: 0,
                data: u
            })
        };
    e.s(["LocalStorageWriteError", 0, l, "getItem", 0, e => (Date.now() >= s && u(), i(e)), "hasItem", 0, e => {
        try {
            return null != localStorage.getItem(e)
        } catch {
            return !1
        }
    }, "removeItem", 0, o, "setItem", 0, function(e, t) {
        let r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
        return u({
            key: e,
            options: r
        }).andThen(() => a(e, t))
    }])
}, 10224, e => {
    "use strict";
    var t, r, n = e.i(868275),
        o = e.i(357355),
        i = e.i(646424),
        l = e.i(849735),
        a = e.i(552566),
        s = e.i(723941),
        u = e.i(587541),
        c = e.i(519003),
        d = ((t = {})[t.ok = 200] = "ok", t[t.accepted = 202] = "accepted", t[t.movedPermanently = 301] = "movedPermanently", t[t.badRequest = 400] = "badRequest", t[t.unauthorized = 401] = "unauthorized", t[t.forbidden = 403] = "forbidden", t[t.notFound = 404] = "notFound", t[t.methodNotAllowed = 405] = "methodNotAllowed", t[t.conflict = 409] = "conflict", t[t.payloadTooLarge = 413] = "payloadTooLarge", t[t.tooManyAttempts = 429] = "tooManyAttempts", t[t.serverError = 500] = "serverError", t[t.serviceUnavailable = 503] = "serviceUnavailable", t),
        p = ((r = {}).GET = "get", r.HEAD = "head", r.POST = "post", r.PUT = "put", r.DELETE = "delete", r.OPTIONS = "options", r.PATCH = "patch", r);
    class f extends Error {
        constructor(e, t, r, o) {
            super(e), (0, n._)(this, "config", void 0), (0, n._)(this, "response", void 0), (0, n._)(this, "code", void 0), (0, n._)(this, "isAxiosError", void 0), this.config = t, this.response = r, this.code = o, this.isAxiosError = !0, this.name = "AxiosError"
        }
    }
    let m = [...u.defaultUrlOptions.domainAllowlist, ".rbxcdn.com"],
        h = e => "string" == typeof e || "number" == typeof e || "boolean" == typeof e ? String(e) : (0, s.serialize)(e).getOrThrow(),
        g = (e, t, r, n, o) => {
            let i;
            return {
                data: (e => {
                    if (0 === e.length) return "";
                    let t = (0, s.deserializeUntyped)(e);
                    return t.isErr() ? e : t.value
                })(o),
                status: t,
                statusText: r,
                headers: (i = {}, n.forEach((e, t) => {
                    i[t] = e
                }), i),
                config: e
            }
        },
        b = async (e, t, r, n) => {
            let a, d = (a = new Headers, t.noCache && (a.set("Cache-Control", "no-cache, no-store, must-revalidate"), a.set("Pragma", "no-cache"), a.set("Expires", "0")), Object.entries(t.headers ?? {}).forEach(e => {
                    let [t, r] = e;
                    null != r && a.set(t, String(r))
                }), t.noPragma && a.delete("Pragma"), null != t.authBearerToken && a.set("X-Auth-Bearer-Token", t.authBearerToken), {
                    headers: a,
                    includeBodyOnError: !0,
                    ...t.withCredentials ? {
                        credentials: "include"
                    } : {},
                    ...null != t.timeout && t.timeout > 0 ? {
                        signal: AbortSignal.timeout(t.timeout)
                    } : {}
                }),
                p = new Headers(d.headers),
                b = "GET" === e || "DELETE" === e ? void 0 : ((e, t) => {
                    if (null != e) return "string" == typeof e || e instanceof ArrayBuffer || ArrayBuffer.isView(e) ? e : null != o.window && e instanceof o.window.Document ? (t.set("Content-Type", "application/xml"), new o.window.XMLSerializer().serializeToString(e)) : Array.isArray(e) || Object.getPrototypeOf(e) === Object.prototype ? (t.has("Content-Type") || t.set("Content-Type", "application/json"), (0, s.serialize)(e).getOrThrow()) : e
                })(r, p),
                y = void 0 === n ? t : {
                    ...t,
                    params: n
                };
            try {
                let r = await i.fetch(((e, t) => {
                    var r;
                    let n, i = (r = e.url, n = /^([a-z]+:\/\/|\/\/)/i.test(r) ? r.startsWith("//") ? `https:${r}` : r : new URL(r, (0, c.getPageBaseUrls)().wwwRoblox.href).href, u.Url.parseWithOptions(n, {
                        domainAllowlist: m
                    }).getOrThrow());
                    if (null == t) return i;
                    let l = null != o.window && t instanceof o.window.URLSearchParams ? [...t.entries()] : Object.entries(t).flatMap(e => {
                        let [t, r] = e;
                        return null == r ? [] : Array.isArray(r) ? r.map(e => [`${t}[]`, h(e)]) : [
                            [t, h(r)]
                        ]
                    });
                    return i.withSearchParamsAppended(l)
                })(t, n), {
                    ...d,
                    method: e,
                    headers: p,
                    body: b
                }).getOrThrow();
                return g(y, r.status, r.statusText, r.headers, await r.text())
            } catch (r) {
                if (!(r instanceof l.HttpError)) throw r;
                let e = g(y, r.response.status, r.response.statusText, r.response.headers, r.response.body ?? "");
                if (t.fullError) return Promise.reject(new f(r.message, t, e));
                return Promise.reject(e)
            }
        }, y = e => {
            let t = [];
            if (!e || "object" != typeof e) return [];
            let {
                errors: r
            } = e;
            return r instanceof Array ? (r.forEach(e => {
                if (!e || "object" != typeof e) return;
                let {
                    code: r
                } = e;
                "number" == typeof r && t.push(r)
            }), t) : []
        };
    e.s(["AxiosError", 0, f, "HttpRequestMethods", () => p, "HttpResponseCodes", () => d, "delete", 0, (e, t) => b("DELETE", e, void 0, t ?? e.params), "get", 0, (e, t) => b("GET", e, void 0, t ?? e.params), "getApiErrorCodes", 0, y, "isCancelled", 0, e => e instanceof a.AbortError || e instanceof Error && "AbortError" === e.name, "parseErrorCode", 0, e => {
        let t = y(e);
        return "object" == typeof e && null != e && y(e.data).forEach(e => {
            t.push(e)
        }), t[0] ?? null
    }, "patch", 0, (e, t) => b("PATCH", e, t, e.params), "post", 0, (e, t) => b("POST", e, t, e.params), "put", 0, (e, t) => b("PUT", e, t, e.params)])
}, 496283, e => {
    "use strict";
    e.s(["getInternalPageName", 0, () => {
        if ("u" < typeof document) return;
        let e = document.querySelector('meta[name="page-meta"]');
        return e?.dataset.internalPageName
    }])
}, 341332, e => {
    "use strict";
    var t = e.i(357355),
        r = e.i(358239);
    e.s(["DeviceTypes", 0, {
        computer: "computer",
        tablet: "tablet",
        phone: "phone",
        console: "console"
    }, "getDeviceMeta", 0, () => (0, r.getDeviceClient)(), "isIos13Ipad", 0, () => t.navigator?.platform === "MacIntel" && t.navigator.maxTouchPoints > 1, "isMac", 0, () => "osx" === (0, r.getDeviceClient)().operatingSystem, "isWindows", 0, () => "windows" === (0, r.getDeviceClient)().operatingSystem])
}, 679025, e => {
    "use strict";
    var t = e.i(695524),
        r = e.i(420546),
        n = e.i(285586),
        o = e.i(828873),
        i = e.i(563969),
        l = e.i(865607);
    e.s(["showReportDialog", 0, function() {
        let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
            a = l.WINDOW.document,
            s = a?.head || a?.body;
        if (!s) {
            i.DEBUG_BUILD && t.debug.error("[showReportDialog] Global document not defined");
            return
        }
        let u = (0, r.getCurrentScope)(),
            c = (0, r.getClient)(),
            d = c?.getDsn();
        if (!d) {
            i.DEBUG_BUILD && t.debug.error("[showReportDialog] DSN not configured");
            return
        }
        let p = {
                ...e,
                user: {
                    ...u.getUser(),
                    ...e.user
                },
                eventId: e.eventId || (0, n.lastEventId)()
            },
            f = l.WINDOW.document.createElement("script");
        f.async = !0, f.crossOrigin = "anonymous", f.src = (0, o.getReportDialogEndpoint)(d, p);
        let {
            onLoad: m,
            onClose: h
        } = p;
        if (m && (f.onload = m), h) {
            let e = t => {
                if ("__sentry_reportdialog_closed__" === t.data) try {
                    h()
                } finally {
                    l.WINDOW.removeEventListener("message", e)
                }
            };
            l.WINDOW.addEventListener("message", e)
        }
        s.appendChild(f)
    }])
}, 302952, e => {
    "use strict";
    let t = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__;
    e.s(["DEBUG_BUILD", 0, t])
}, 468512, 793502, e => {
    "use strict";
    var t = e.i(420546),
        r = e.i(285586),
        n = e.i(59172),
        o = e.i(371847);

    function i(e, i, l) {
        let a, {
            componentStack: s
        } = i;
        if (null !== (a = o.version.match(/^([^.]+)/)) && parseInt(a[0]) >= 17 && (0, n.isError)(e) && s) {
            let t, r = Error(e.message);
            r.name = `React ErrorBoundary ${e.name}`, r.stack = s, t = new WeakSet,
                function e(r, n) {
                    if (!t.has(r)) {
                        if (r.cause) return t.add(r), e(r.cause, n);
                        r.cause = n
                    }
                }(e, r)
        }
        return (0, t.withScope)(t => (t.setContext("react", {
            componentStack: s
        }), (0, r.captureException)(e, l)))
    }
    e.s(["captureReactException", 0, i, "reactErrorHandler", 0, function(e) {
        return (t, r) => {
            let n = !!e,
                o = i(t, r, {
                    mechanism: {
                        handled: n,
                        type: "auto.function.react.error_handler"
                    }
                });
            n && e(t, r, o)
        }
    }], 468512);
    let l = {
            childContextTypes: !0,
            contextType: !0,
            contextTypes: !0,
            defaultProps: !0,
            displayName: !0,
            getDefaultProps: !0,
            getDerivedStateFromError: !0,
            getDerivedStateFromProps: !0,
            mixins: !0,
            propTypes: !0,
            type: !0
        },
        a = {
            name: !0,
            length: !0,
            prototype: !0,
            caller: !0,
            callee: !0,
            arguments: !0,
            arity: !0
        },
        s = {
            $$typeof: !0,
            compare: !0,
            defaultProps: !0,
            displayName: !0,
            propTypes: !0,
            type: !0
        },
        u = Symbol.for("react.forward_ref"),
        c = Symbol.for("react.memo"),
        d = {};

    function p(e) {
        if ("object" == typeof e && null !== e && e.$$typeof === c) return s;
        let t = e.$$typeof;
        return t && d[t] || l
    }
    d[u] = {
        $$typeof: !0,
        render: !0,
        defaultProps: !0,
        displayName: !0,
        propTypes: !0
    }, d[c] = s;
    let f = Object.defineProperty.bind(Object),
        m = Object.getOwnPropertyNames.bind(Object),
        h = Object.getOwnPropertySymbols?.bind(Object),
        g = Object.getOwnPropertyDescriptor.bind(Object),
        b = Object.getPrototypeOf.bind(Object),
        y = Object.prototype;
    e.s(["hoistNonReactStatics", 0, function e(t, r, n) {
        if ("string" != typeof r) {
            if (y) {
                let n = b(r);
                n && n !== y && e(t, n)
            }
            let n = m(r);
            h && (n = n.concat(h(r)));
            let o = p(t),
                i = p(r);
            for (let e of n)
                if (!a[e] && !i?.[e] && !o?.[e] && !g(t, e)) {
                    let n = g(r, e);
                    if (n) try {
                        f(t, e, n)
                    } catch (e) {}
                }
        }
        return t
    }], 793502)
}, 432464, e => {
    "use strict";
    var t = e.i(420546),
        r = e.i(679025),
        n = e.i(695524),
        o = e.i(371847),
        i = e.i(302952),
        l = e.i(468512),
        a = e.i(793502);
    let s = {
        componentStack: null,
        error: null,
        eventId: null
    };
    class u extends o.Component {
        componentDidCatch(e, n) {
            let {
                componentStack: o
            } = n, {
                beforeCapture: i,
                onError: a,
                showDialog: s,
                dialogOptions: u
            } = this.props;
            (0, t.withScope)(t => {
                i && i(t, e, o);
                let c = null != this.props.handled ? this.props.handled : !!this.props.fallback,
                    d = (0, l.captureReactException)(e, n, {
                        mechanism: {
                            handled: c,
                            type: "auto.function.react.error_boundary"
                        }
                    });
                a && a(e, o, d), s && (this._lastEventId = d, this._openFallbackReportDialog && (0, r.showReportDialog)({
                    ...u,
                    eventId: d
                })), this.setState({
                    error: e,
                    componentStack: o,
                    eventId: d
                })
            })
        }
        componentDidMount() {
            let {
                onMount: e
            } = this.props;
            e && e()
        }
        componentWillUnmount() {
            let {
                error: e,
                componentStack: t,
                eventId: r
            } = this.state, {
                onUnmount: n
            } = this.props;
            n && (this.state === s ? n(null, null, null) : n(e, t, r)), this._cleanupHook && (this._cleanupHook(), this._cleanupHook = void 0)
        }
        resetErrorBoundary() {
            let {
                onReset: e
            } = this.props, {
                error: t,
                componentStack: r,
                eventId: n
            } = this.state;
            e && e(t, r, n), this.setState(s)
        }
        render() {
            let {
                fallback: e,
                children: t
            } = this.props, r = this.state;
            if (null === r.componentStack) return "function" == typeof t ? t() : t;
            let l = "function" == typeof e ? o.createElement(e, {
                error: r.error,
                componentStack: r.componentStack,
                resetError: () => this.resetErrorBoundary(),
                eventId: r.eventId
            }) : e;
            return o.isValidElement(l) ? l : (e && i.DEBUG_BUILD && n.debug.warn("fallback did not produce a valid ReactElement"), null)
        }
        constructor(e) {
            super(e), this.state = s, this._openFallbackReportDialog = !0;
            const n = (0, t.getClient)();
            n && e.showDialog && (this._openFallbackReportDialog = !1, this._cleanupHook = n.on("afterSendEvent", t => {
                !t.type && this._lastEventId && t.event_id === this._lastEventId && (0, r.showReportDialog)({
                    ...e.dialogOptions,
                    eventId: this._lastEventId
                })
            }))
        }
    }
    e.s(["ErrorBoundary", 0, u, "withErrorBoundary", 0, function(e, t) {
        let r = e.displayName || e.name || "unknown",
            n = o.memo(r => o.createElement(u, {
                ...t
            }, o.createElement(e, {
                ...r
            })));
        return n.displayName = `errorBoundary(${r})`, (0, a.hoistNonReactStatics)(n, e), n
    }])
}, 27628, e => {
    "use strict";
    var t = e.i(357355);
    e.s(["reportedDevice", 0, () => {
        let e;
        return {
            deviceMemoryGiB: "number" == typeof(e = null == t.navigator ? void 0 : Reflect.get(t.navigator, "deviceMemory")) && e > 0 ? e : null,
            reportedCores: Math.max(t.navigator?.hardwareConcurrency ?? 1, 1)
        }
    }])
}, 998159, e => {
    "use strict";
    var t, r = ((t = {}).Edge = "edge", t.IE = "ie", t.Chrome = "chrome", t.Opera = "opera", t.Safari = "safari", t.Firefox = "firefox", t.Unknown = "", t);
    e.s(["Browser", () => r, "currentBrowser", 0, () => {
        if (navigator?.userAgent !== void 0) {
            let {
                userAgent: e
            } = navigator;
            if (null !== /Edge\/([0-9._]+)/.exec(e) || null !== /EdgA?\/([0-9.]+)/.exec(e)) return "edge";
            if (null !== /(?!Chrom.*OPR)Chrom(?:e|ium)\/([0-9.]+)(:?\s|$)/.exec(e)) return "chrome";
            if (null !== /Firefox\/([0-9.]+)(?:\s|$)/.exec(e)) return "firefox";
            if (null !== /Opera\/([0-9.]+)(?:\s|$)/.exec(e) || null !== /OPR\/([0-9.]+)(:?\s|$)/.exec(e)) return "opera";
            if (null !== /Trident\/7\.0.*rv:([0-9.]+).*\).*Gecko$/.exec(e) || null !== /MSIE\s([0-9.]+);.*Trident\/[4-7].0/.exec(e) || null !== /MSIE\s(7\.0)/.exec(e)) return "ie";
            if (null !== /Version\/([0-9._]+).*Safari/.exec(e)) return "safari"
        }
        return ""
    }])
}, 667903, e => {
    "use strict";
    var t = e.i(357355),
        r = e.i(27628),
        n = e.i(341332),
        o = e.i(998159);
    let i = () => {
        let e = (0, n.getDeviceMeta)();
        return (0, o.currentBrowser)() === o.Browser.Chrome && null !== e && !e.isInApp && (e.isDesktop && ((0, n.isWindows)() || (0, n.isMac)()) || e.isAndroidDevice)
    };
    var l = e.i(883355);
    let a = {
            requiredFeatures: ["wasmSimd", "wasmExceptions", "jspi", "bulkMemory", "atomics", "webWorkers", "webgpu", "can2GBAlloc"],
            minDeviceMemoryGiB: 4,
            minEffectiveCores: 4,
            minSingleThreadScore: 0,
            minWebgpuScore: 0,
            requireWebgpuRenders: !0
        },
        s = (e, t) => t.minDeviceMemoryGiB > 0 && (e ?? 0) < t.minDeviceMemoryGiB,
        u = (e, t) => {
            let r, n = (r = e.features, t.requiredFeatures.filter(e => !Object.hasOwn(r, e) || !r[e]).map(e => `feature:${e}`));
            return s(e.memory.deviceMemoryGiB, t) && n.push("minDeviceMemoryGiB"), e.cpu.effectiveCores < t.minEffectiveCores && n.push("minEffectiveCores"), e.cpu.singleThreadScore < t.minSingleThreadScore && n.push("minSingleThreadScore"), e.gpu.webgpuScore < t.minWebgpuScore && n.push("minWebgpuScore"), t.requireWebgpuRenders && !e.gpu.webgpuRenders && n.push("requireWebgpuRenders"), n
        },
        c = {
            enabled: !1,
            requiredSpec: a,
            timeoutMs: 1e4
        },
        d = c,
        p = e => "number" == typeof e && Number.isFinite(e) && e >= 0,
        f = "RBX_WASM_DEVICE_PROBE",
        m = `${f}_`,
        h = e => {
            try {
                let t = JSON.parse(e ?? "null");
                if ("object" != typeof t || null === t) return null;
                let r = Reflect.get(t, "measuredAt"),
                    n = "number" == typeof r ? r : Reflect.get(t, "failedAt");
                return "number" == typeof n && Number.isFinite(n) ? n : null
            } catch {
                return null
            }
        },
        g = "RBX_WASM_DEVICE_PROBE_V1_P4",
        b = ["wasmSimd", "wasmExceptions", "jspi", "bulkMemory", "bigInt", "sharedArrayBuffer", "crossOriginIsolated", "atomics", "webWorkers", "webgpu", "webSocket", "fetch", "audioContext", "audioWorklet", "opfs", "textDecoder", "can2GBAlloc", "can4GBAlloc"],
        y = [
            ["Edge", /\bEdg(?:e|A|iOS)?\/(\d+)/],
            ["Opera", /\bOPR\/(\d+)/],
            ["SamsungBrowser", /\bSamsungBrowser\/(\d+)/],
            ["Firefox", /\b(?:Firefox|FxiOS)\/(\d+)/],
            ["Chrome", /\b(?:Chrome|CriOS)\/(\d+)/],
            ["Safari", /\bVersion\/(\d+)\b.*\bSafari\//]
        ],
        v = () => {
            let e = t.navigator?.userAgent ?? "";
            for (let [t, r] of y) {
                let n = r.exec(e)?.[1];
                if (null != n) return `${t}/${n}`
            }
            return "unknown"
        },
        w = e => "object" == typeof e && null !== e && !Array.isArray(e),
        S = e => "number" == typeof e && Number.isFinite(e),
        E = e => {
            let {
                isolated: t,
                cpu: r,
                gpu: n,
                memory: o
            } = e, i = (e => {
                if (!w(e)) return null;
                let t = {};
                for (let r of b) {
                    let n = e[r];
                    if ("boolean" != typeof n) return null;
                    t[r] = n
                }
                return t
            })(e.features);
            return "boolean" == typeof t && null != i && w(r) && S(r.effectiveCores) && S(r.singleThreadScore) && w(n) && "boolean" == typeof n.webgpuRenders && S(n.webgpuScore) && w(o) && (null === o.deviceMemoryGiB || S(o.deviceMemoryGiB)) && S(o.maxSharedAllocMiB) ? {
                isolated: t,
                features: i,
                cpu: {
                    effectiveCores: r.effectiveCores,
                    singleThreadScore: r.singleThreadScore
                },
                gpu: {
                    webgpuRenders: n.webgpuRenders,
                    webgpuScore: n.webgpuScore
                },
                memory: {
                    deviceMemoryGiB: o.deviceMemoryGiB,
                    maxSharedAllocMiB: o.maxSharedAllocMiB
                }
            } : null
        },
        _ = new Set(["minDeviceMemoryGiB", "minEffectiveCores", "minSingleThreadScore", "minWebgpuScore", "requireWebgpuRenders", "softwareRenderer"]),
        C = new Set(b.map(e => `feature:${e}`)),
        x = e => _.has(e) || C.has(e),
        P = e => {
            let t = (0, l.getItem)(g);
            if (!w(t) || t.browser !== v() || !S(t.measuredAt)) return null;
            let {
                measuredAt: r
            } = t, n = Math.min(S(t.expiresAt) ? t.expiresAt : r + 1728e5, r + 6048e5);
            return e >= r && e < n ? E(t) : null
        },
        R = (e, t) => {
            let r = 0 === u(e, d.requiredSpec).length;
            (0, l.setItem)(g, {
                measuredAt: t,
                expiresAt: t + (r ? 6048e5 : 1728e5),
                browser: v(),
                ...e
            })
        },
        A = new Set(["error", "timeout", "crashed"]),
        T = () => {
            let e = (0, l.getItem)(g);
            return w(e) && e.browser === v() && S(e.failedAt) && S(e.failureCount) && !(e.failureCount < 1) && A.has(e.reason) ? {
                browser: e.browser,
                failedAt: e.failedAt,
                failureCount: e.failureCount,
                reason: e.reason,
                ...!0 === e.crashReported && {
                    crashReported: !0
                }
            } : null
        },
        O = (e, t) => {
            let r = T();
            if (null == r) return null;
            let n = e - r.failedAt,
                o = r.failureCount >= 2 ? 6048e5 : 36e5;
            return n >= 0 && n < o && !("crashed" === r.reason && n < t) ? r : null
        },
        I = (e, t, r) => (0, l.setItem)(g, {
            browser: v(),
            failedAt: r,
            failureCount: t,
            reason: e
        }).isOk(),
        k = e => {
            null == e ? (0, l.removeItem)(g) : (0, l.setItem)(g, e)
        };
    var D = e.i(139047);
    let j = "RBX_WASM_WEB_PLAY_NOT_OFFERED",
        B = "RBX_WASM_WEB_PLAY_REGION_UNKNOWN",
        M = (e, r, n) => {
            try {
                let o = Number(t.window?.sessionStorage.getItem(e)),
                    i = n - o;
                return Number.isFinite(o) && o > 0 && i >= 0 && i < r
            } catch {
                return !1
            }
        },
        L = () => e.A(301475).then(e => e.deviceProbeTelemetry),
        N = () => !0,
        F = N,
        U = null,
        W = [],
        $ = "unloaded",
        q = (e, t) => {
            let [r, n] = t;
            try {
                e[r](n)
            } catch {}
        },
        G = (e, t) => {
            try {
                let r = [e, t];
                if (null != U) return void q(U, r);
                if ("failed" === $) return;
                W.push(r), "unloaded" === $ && ($ = "loading", Promise.resolve().then(L).then(e => {
                    U = e;
                    let t = W;
                    for (let r of (W = [], t)) q(e, r)
                }, () => {
                    $ = "failed", W = []
                }))
            } catch {}
        },
        z = () => {
            try {
                return F()
            } catch {
                return !1
            }
        },
        H = "RBX_DEVICE_PROBE_STARTS",
        V = () => {
            let e = (0, l.getItem)(H);
            if ("object" != typeof e || null === e || Reflect.get(e, "browser") !== v()) return null;
            let t = Reflect.get(e, "startedAt");
            return {
                startedAt: Array.isArray(t) ? t : [],
                skipReported: !0 === Reflect.get(e, "skipReported")
            }
        },
        X = (e, t) => (e?.startedAt ?? []).filter(e => "number" == typeof e && t - e >= 0 && t - e < 864e5),
        K = null,
        Y = (e, t) => {
            let r = O(e, t);
            return null != r && G("probeSkipped", {
                reason: r.reason,
                browser: r.browser
            }), null != r
        },
        J = async e => {
            let r = t.navigator?.locks;
            return null == r ? e(d.timeoutMs) : await r.request("rbx-device-probe", () => e(0))
        }, Q = async () => {
            let e = await (() => {
                var e;
                let r = t.window;
                if (null == r) return Promise.resolve("unknown");
                let n = M(j, 864e5, e = Date.now()) ? "notOffered" : M(B, 9e5, e) ? "unknown" : null;
                return null != n ? Promise.resolve(n) : (r.rbxDeviceProbeRegionAnswer ??= new Promise(e => {
                    let r, n = !1,
                        o = o => {
                            n || (n = !0, clearTimeout(r), "offered" !== o && ((e, r) => {
                                try {
                                    t.window?.sessionStorage.setItem(e, String(r))
                                } catch {}
                            })("notOffered" === o ? j : B, Date.now()), e(o))
                        };
                    r = setTimeout(() => {
                        o("unknown")
                    }, 5e3), (0, D.callBehaviour)("wasm").then(e => {
                        o((e => {
                            switch (e?.wasmClientAvailable) {
                                case !0:
                                    return "offered";
                                case !1:
                                    return "notOffered";
                                default:
                                    return "unknown"
                            }
                        })(e))
                    }, () => {
                        o("unknown")
                    })
                }), r.rbxDeviceProbeRegionAnswer)
            })();
            return "offered" !== e ? ("notOffered" === e && (0, l.removeItem)(g), null) : (await new Promise(e => {
                let r = t.document;
                if (r?.visibilityState !== "hidden") return void e();
                let n = () => {
                    "hidden" !== r.visibilityState && (r.removeEventListener("visibilitychange", n), e())
                };
                r.addEventListener("visibilitychange", n)
            }), J(async e => {
                var n;
                let o, i, a = P(Date.now());
                if (null != a) return a;
                if (Y(Date.now(), e) || !d.enabled || t.document?.visibilityState === "hidden") return null;
                let c = (0, r.reportedDevice)(),
                    p = (n = d.requiredSpec, o = [], s(c.deviceMemoryGiB, n) && o.push("minDeviceMemoryGiB"), c.reportedCores < n.minEffectiveCores && o.push("minEffectiveCores"), o);
                if (p.length > 0) {
                    let e = (e => {
                        let {
                            deviceMemoryGiB: t
                        } = e;
                        return {
                            isolated: !1,
                            features: Object.fromEntries(b.map(e => [e, !1])),
                            cpu: {
                                effectiveCores: 0,
                                singleThreadScore: 0
                            },
                            gpu: {
                                webgpuRenders: !1,
                                webgpuScore: 0
                            },
                            memory: {
                                deviceMemoryGiB: t,
                                maxSharedAllocMiB: 0
                            }
                        }
                    })(c);
                    return R(e, Date.now()), G("probeCompleted", {
                        durationMs: 0,
                        browser: v(),
                        isolated: null,
                        failedRules: p
                    }), e
                }
                if ((e => {
                        let {
                            reached: t,
                            firstSkip: r
                        } = (e => {
                            let t = V(),
                                r = X(t, e);
                            if (r.length < 2) return {
                                reached: !1,
                                firstSkip: !1
                            };
                            let n = t?.skipReported !== !0;
                            return n && (0, l.setItem)(H, {
                                browser: v(),
                                startedAt: r,
                                skipReported: !0
                            }), {
                                reached: !0,
                                firstSkip: n
                            }
                        })(e);
                        return r && G("probeSkipped", {
                            reason: "attemptCap",
                            browser: v()
                        }), t
                    })(Date.now())) return null;
                let f = T(),
                    m = (f?.failureCount ?? 0) + 1,
                    h = Date.now();
                if (!(0, l.setItem)(H, {
                        browser: v(),
                        startedAt: [...X(V(), h), h].slice(-2)
                    }).isOk() || !I("crashed", m, h)) return null;
                let g = v();
                G("probeStarted", {
                    browser: g
                }), f?.reason === "crashed" && !0 !== f.crashReported && h - f.failedAt >= e && (G("probeFailed", {
                    reason: "crashed",
                    durationMs: null,
                    browser: g,
                    isolated: null
                }), f = {
                    ...f,
                    crashReported: !0
                });
                let y = await (i = d.timeoutMs, new Promise(e => {
                        let r = t.window,
                            n = t.document;
                        if (null == r || null == n) return void e({
                            ok: !1,
                            reason: "error"
                        });
                        let o = n.createElement("iframe"),
                            l = [],
                            a = t => {
                                for (let e of l) e();
                                o.remove(), e(t)
                            };
                        o.src = `/device-probe?v=${encodeURIComponent("1.6.0")}`, o.title = "Device probe", o.tabIndex = -1, o.setAttribute("aria-hidden", "true"), o.style.cssText = "position:fixed;top:0;left:0;width:1px;height:1px;border:0;opacity:0;pointer-events:none";
                        let s = "u" < typeof performance ? 0 : performance.now(),
                            u = () => {
                                let e;
                                e = o.src, "u" > typeof performance && "function" == typeof performance.getEntriesByName && performance.getEntriesByName(e).some(e => e.startTime >= s && "responseStatus" in e && "number" == typeof e.responseStatus && e.responseStatus >= 400) && a({
                                    ok: !1,
                                    reason: "error"
                                })
                            },
                            c = e => {
                                let t = e.data;
                                if (e.origin === r.location.origin && null != e.source && e.source === o.contentWindow && "object" == typeof t && null !== t && "rbx-device-probe:result" === t.type) {
                                    if (4 !== t.version) return void a({
                                        ok: !1,
                                        reason: "version"
                                    });
                                    a(!0 === t.ok ? {
                                        ok: !0,
                                        scores: t.scores
                                    } : {
                                        ok: !1,
                                        reason: "error"
                                    })
                                }
                            },
                            d = () => {
                                "hidden" === n.visibilityState && a({
                                    ok: !1,
                                    reason: "hidden"
                                })
                            };
                        o.addEventListener("load", u), n.body.append(o), r.addEventListener("message", c), n.addEventListener("visibilitychange", d);
                        let p = setTimeout(() => {
                            a({
                                ok: !1,
                                reason: "timeout"
                            })
                        }, i);
                        l.push(() => {
                            clearTimeout(p), o.removeEventListener("load", u), r.removeEventListener("message", c), n.removeEventListener("visibilitychange", d)
                        })
                    })).catch(() => ({
                        ok: !1,
                        reason: "error"
                    })),
                    S = Date.now() - h,
                    _ = y.ok ? (e => {
                        var t;
                        if (!w(e) || !w(e.features) || !w(e.cpu)) return null;
                        let r = null == (t = e.earlyStop) ? null : w(t) && Array.isArray(t.failedRules) && 0 !== t.failedRules.length && t.failedRules.every(x) ? t.failedRules : void 0;
                        if (void 0 === r) return null;
                        let {
                            measuredWhileVisible: n
                        } = e.cpu, o = w(e.gpu) && w(e.gpu.webgpu) ? e.gpu.webgpu : {}, i = E({
                            isolated: e.features.crossOriginIsolated,
                            features: e.features,
                            cpu: e.cpu,
                            gpu: {
                                webgpuRenders: o.renders,
                                webgpuScore: o.score
                            },
                            memory: e.memory
                        });
                        return null == i || "boolean" != typeof n || null == r && i.cpu.effectiveCores < 1 ? null : {
                            measurement: i,
                            measuredWhileVisible: n,
                            earlyStop: r
                        }
                    })(y.scores) : null;
                if (null == _) {
                    let e = y.ok ? "error" : y.reason;
                    return "hidden" === e || "version" === e ? k(f) : I(e, m, Date.now()), G("probeFailed", {
                        reason: e,
                        durationMs: S,
                        browser: g,
                        isolated: null
                    }), null
                }
                let {
                    measurement: C,
                    measuredWhileVisible: A,
                    earlyStop: O
                } = _, {
                    isolated: D
                } = C, j = () => {
                    null == O && G("probeScores", {
                        browser: g,
                        isolated: D,
                        singleThreadScore: A ? C.cpu.singleThreadScore : null,
                        webgpuScore: C.gpu.webgpuRenders ? C.gpu.webgpuScore : null
                    })
                };
                return A ? (R(C, Date.now()), G("probeCompleted", {
                    durationMs: S,
                    browser: g,
                    isolated: D,
                    failedRules: O ?? u(C, d.requiredSpec)
                }), j(), C) : (k(f), G("probeFailed", {
                    reason: "throttled",
                    durationMs: S,
                    browser: g,
                    isolated: D
                }), j(), null)
            }))
        }, Z = async () => {
            try {
                return await Q()
            } catch {
                return G("probeFailed", {
                    reason: "error",
                    durationMs: null,
                    browser: v(),
                    isolated: null
                }), null
            }
        }, ee = async () => {
            try {
                if (!z()) return !1;
                let e = P(Date.now());
                if (null == e && (Y(Date.now(), d.timeoutMs) || !d.enabled || (K ??= Z().finally(() => {
                        K = null
                    }), e = await K, !z()))) return !1;
                return null != e && 0 === u(e, d.requiredSpec).length
            } catch {
                return !1
            }
        }, et = () => {
            try {
                if (!z()) return !1;
                let e = Date.now(),
                    t = P(e);
                if (null == t) return null == O(e, d.timeoutMs) && null;
                return 0 === u(t, d.requiredSpec).length
            } catch {
                return null
            }
        };
    e.s(["cachedMeetsRequiredSpec", 0, et, "runDeviceProbeInBackground", 0, () => {
        let e, r, n = t.window;
        if (null == n || !0 === n.rbxDeviceProbeBackgroundRun || (n.rbxDeviceProbeBackgroundRun = !0, n.top !== n)) return;
        F = i ?? N;
        var o, s, u, g, b = Date.now();
        try {
            let e = t.window?.localStorage;
            null != e && (e => {
                for (let t of (e => {
                        let t = [];
                        for (let r = 0; r < e.length; r += 1) {
                            let n = e.key(r);
                            (n === f || n?.startsWith(m) === !0) && t.push(n)
                        }
                        return t
                    })(e)) {
                    let r = t === f ? null : h(e.getItem(t)),
                        n = null == r ? NaN : b - r;
                    n >= -6e4 && n < 6048e5 || e.removeItem(t)
                }
            })(e)
        } catch {}
        if (o = Date.now(), (0, l.hasItem)(H) && 0 === X(V(), o).length && (0, l.removeItem)(H), s = Date.now(), e = T(), e?.reason === "crashed" && e.failureCount >= 2 && !0 !== e.crashReported && s - e.failedAt >= d.timeoutMs && (G("probeFailed", {
                reason: "crashed",
                durationMs: null,
                browser: e.browser,
                isolated: null
            }), k({
                ...e,
                crashReported: !0
            })), null !== et()) return;
        d = {
            enabled: !0 === (u = {
                enabled: !0
            }).enabled,
            requiredSpec: null == u.requiredSpec ? a : {
                requiredFeatures: Array.isArray((g = u.requiredSpec).requiredFeatures) && g.requiredFeatures.every(e => "string" == typeof e) ? g.requiredFeatures : a.requiredFeatures,
                minDeviceMemoryGiB: p(g.minDeviceMemoryGiB) ? g.minDeviceMemoryGiB : a.minDeviceMemoryGiB,
                minEffectiveCores: p(g.minEffectiveCores) ? g.minEffectiveCores : a.minEffectiveCores,
                minSingleThreadScore: p(g.minSingleThreadScore) ? g.minSingleThreadScore : a.minSingleThreadScore,
                minWebgpuScore: p(g.minWebgpuScore) ? g.minWebgpuScore : a.minWebgpuScore,
                requireWebgpuRenders: "boolean" == typeof g.requireWebgpuRenders ? g.requireWebgpuRenders : a.requireWebgpuRenders
            },
            timeoutMs: p(r = u.timeoutMs) && r > 0 ? u.timeoutMs : c.timeoutMs
        };
        let y = () => {
            ee()
        };
        t.document?.readyState === "complete" ? y() : n.addEventListener("load", y, {
            once: !0
        })
    }], 667903)
}, 5673, 394752, e => {
    "use strict";
    let t = e.i(245837).default.domain.includes("sitetest") ? "//client.px-cloud.net/PXDU9eCzTY/main.min.js" : "//client.px-cloud.net/PXbf8PROpW/main.min.js",
        r = "captcha-v2-sensor",
        n = "px-captcha",
        o = "captcha-v2-block-script",
        i = "_px3";
    e.s(["BLOCK_SCRIPT_ID", 0, o, "CHALLENGE_ID_STORAGE_KEY", 0, "CaptchaV2ChallengeId", "DEFAULT_ACTION_TYPE", 0, "ACTION_TYPE_INVALID", "EVENT_CONSTANTS", 0, {
        eventName: "accountSecurityChallengeCaptchaV2Event",
        context: {
            challengeInitialized: "challengeInitialized",
            sensorFinished: "sensorFinished",
            challengeDisplayed: "challengeDisplayed",
            challengeCompleted: "challengeCompleted",
            challengeInvalidated: "challengeInvalidated",
            challengeAbandoned: "challengeAbandoned",
            abrLoaded: "abrLoaded",
            abrFailed: "abrFailed",
            abrSucceeded: "abrSucceeded",
            abrAccepted: "abrAccepted",
            abrRejected: "abrRejected"
        }
    }, "FEATURE_NAME", 0, "CaptchaV2", "METRICS_CONSTANTS", 0, {
        event: {
            challengeInitialized: "ChallengeInitialized",
            sensorFinished: "SensorFinished",
            challengeDisplayed: "ChallengeDisplayed",
            challengeCompleted: "ChallengeCompleted",
            challengeInvalidated: "ChallengeInvalidated",
            challengeAbandoned: "ChallengeAbandoned",
            abrLoaded: "AbrLoaded",
            abrFailed: "AbrFailed",
            abrSucceeded: "AbrSucceeded",
            abrAccepted: "AbrAccepted",
            abrRejected: "AbrRejected"
        },
        sequence: {
            challengeSolveTime: "ChallengeSolveTime",
            sensorFinishTime: "SensorFinishTime"
        }
    }, "PX_CAPTCHA_CONTAINER_ID", 0, n, "SENSOR_COOKIE_NAME", 0, i, "SENSOR_LOAD_DELAY", 0, 2e3, "SENSOR_POLL_INTERVAL", 0, 50, "SENSOR_SCRIPT_ID", 0, r, "SENSOR_SCRIPT_URL", 0, t, "TRANSLATION_NAMESPACES", 0, ["Feature.CaptchaV2Challenge"]], 394752);
    let l = {
            width: "100%",
            height: 40,
            backgroundColor: "#233679",
            fillColor: "#335FFF",
            borderColor: "#233679",
            borderWidth: 0,
            innerMargin: 0,
            textColor: "#FFFFFF",
            borderRadius: 8,
            css: ["https://cdn.foundation.roblox.com/current/human-captcha/challenge.css"],
            textFont: "Builder Sans, Helvetica Neue, Helvetica, Arial, Lucida Grande, sans-serif",
            texSize: 14,
            fontWeight: 600,
            textTransform: "none",
            animation: !1
        },
        a = e => {
            if (null !== document.getElementById(r)) return void e?.();
            let n = document.createElement("script");
            n.id = r, n.type = "text/javascript", n.src = t, n.async = !0;
            let o = document.querySelector("script[nonce]")?.nonce;
            o && (n.nonce = o), e && (n.onload = e), document.head.appendChild(n)
        },
        s = () => document.cookie.split("; ").some(e => e.startsWith(`${i}=`));
    e.s(["clearCaptchaSuccessCallback", 0, () => {
        delete window._pxOnCaptchaSuccess
    }, "preloadSensor", 0, () => {
        let e = () => a();
        "function" == typeof window.requestIdleCallback ? window.requestIdleCallback(e) : window.setTimeout(e, 0)
    }, "setCaptchaSuccessCallback", 0, e => {
        window._pxOnCaptchaSuccess = e
    }, "startCustomChallenge", 0, (e, t) => {
        let {
            buttonLabel: r,
            onCaptchaEvent: i
        } = t, a = window;
        a._pxAppId = e.appId, a._pxJsClientSrc = e.jsClientSrc, a._pxFirstPartyEnabled = e.firstPartyEnabled, a._pxVid = e.vid, a._pxUuid = e.uuid, a._pxHostUrl = e.hostUrl, void 0 !== e.blockedUrl && (a._pxBlockedUrl = e.blockedUrl);
        let s = `_${e.appId}`;
        window[s] = {
            challenge: {
                view: {
                    ...l
                },
                translation: {
                    default: {
                        btn: r
                    }
                },
                context: {
                    failed: {
                        color: "transparent",
                        fontSize: "0px"
                    }
                }
            }
        };
        let u = `${e.appId}_asyncInit`;
        window[u] = e => {
            i && e.Events.on("captcha", i)
        }, document.getElementById(o)?.remove();
        let c = document.createElement("script");
        return c.id = o, c.type = "text/javascript", c.src = e.blockScript, c.async = !0, document.head.appendChild(c), () => {
            c.remove(), document.getElementById(n)?.replaceChildren(), delete a._pxAppId, delete a._pxJsClientSrc, delete a._pxFirstPartyEnabled, delete a._pxVid, delete a._pxUuid, delete a._pxHostUrl, delete a._pxBlockedUrl, Reflect.deleteProperty(window, s), Reflect.deleteProperty(window, u)
        }
    }, "waitForSensorReady", 0, e => {
        let t = 0,
            r = 0,
            n = !1,
            o = () => {
                window.clearInterval(t), window.clearTimeout(r)
            },
            i = t => {
                n || (n = !0, o(), e(t))
            };
        return r = window.setTimeout(i, 2e3, !1), a(() => {
            if (!n) {
                if (s()) return void i(!0);
                t = window.setInterval(() => {
                    s() && i(!0)
                }, 50)
            }
        }), o
    }], 5673)
}, 178595, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(217827);
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => (0, r.startRealtime)(), []), null
    }])
}, 206181, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(645020),
        n = e.i(126392);
    e.i(350223);
    var o = e.i(874296),
        i = e.i(245837),
        l = e.i(357355),
        a = e.i(646424),
        s = e.i(587541);
    let u = ["click", "dblclick", "focus", "hover", "keypress", "mousedown", "mouseenter", "mouseover", "scroll", "touchmove", "touchstart"],
        c = ["blur"],
        d = o.object({
            isEnabled: o.optional(o.boolean()),
            rolloutPercentage: o.optional(o.number()),
            intervalTimeMs: o.optional(o.number())
        }),
        p = () => s.Url.parse(i.default.apiGatewayUrl).getOrThrow(),
        f = async e => {
            let t = await a.get(p().withPath("/guac-v2/v1/bundles/user-heartbeats"), d, {
                credentials: "include"
            });
            if (t.isErr()) return "configFailed";
            let r = t.value;
            return !0 !== r.isEnabled || e % 100 >= (r.rolloutPercentage ?? 0) ? "gatedOff" : r.intervalTimeMs ?? 3e4
        }, m = async () => (await a.postUntyped(p().withPath("/user-heartbeats-api/pulse"), {
            clientSideTimestampEpochMs: Date.now(),
            sessionInfo: {
                sessionId: /sessionid=([a-f0-9-]{36})/.exec(l.document?.cookie ?? "")?.[1] ?? "unknown"
            },
            locationInfo: {
                websiteLocationInfo: {
                    url: l.window?.location.href ?? ""
                }
            }
        }, {
            credentials: "include"
        })).isOk();
    var h = e.i(981498);
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            var e;
            let t, o, i, a, s, d, p, g, b = (0, n.getCurrentUser)()?.id,
                y = null == b ? null : (0, r.parseInt)(b);
            return null == y ? void 0 : (e = e => {
                (0, h.trackAppShellCounter)("PresenceHeartbeat", {
                    outcome: e
                })
            }, o = !1, i = !1, a = !1, s = 3e4, d = () => {
                i = !0, a = !1, m().then(t => {
                    e?.(t ? "sent" : "failed")
                }), t = setTimeout(() => {
                    a ? d() : i = !1
                }, s)
            }, p = () => {
                i ? a = !0 : d()
            }, g = () => {
                a = !1
            }, f(y).then(t => {
                if (!o) {
                    if ("string" == typeof t) return void e?.(t);
                    s = t, e?.("started"), u.forEach(e => {
                        l.window?.addEventListener(e, p, {
                            passive: !0
                        })
                    }), c.forEach(e => {
                        l.window?.addEventListener(e, g)
                    }), d()
                }
            }), () => {
                o = !0, clearTimeout(t), u.forEach(e => {
                    l.window?.removeEventListener(e, p)
                }), c.forEach(e => {
                    l.window?.removeEventListener(e, g)
                })
            })
        }, []), null
    }], 206181)
}, 383924, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(126392),
        n = e.i(981498);
    let o = !1;
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            o || (o = !0, (0, n.trackAppShellCounter)("ShellStart", {
                auth_state: null == (0, r.getCurrentUser)() ? "unauthenticated" : "authenticated"
            }))
        }, []), null
    }])
}, 724385, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        n = e.i(652447),
        o = e.i(432464),
        i = e.i(645180);
    e.s(["default", 0, function() {
        return (0, r.useSyncExternalStore)(i.subscribe, i.getSnapshot, i.getServerSnapshot).map(e => {
            let {
                key: r,
                container: i,
                app: l
            } = e;
            return (0, n.createPortal)((0, t.jsx)(o.ErrorBoundary, {
                children: l
            }), i, String(r))
        })
    }])
}, 834591, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(357355),
        n = e.i(5673);
    let o = () => {
        if (null == r.document || null == r.window) return;
        if ("complete" === r.document.readyState) return void(0, n.preloadSensor)();
        let e = () => {
            (0, n.preloadSensor)()
        };
        return r.window.addEventListener("load", e, {
            once: !0
        }), () => {
            r.window?.removeEventListener("load", e)
        }
    };
    e.s(["default", 0, function() {
        return (0, t.useEffect)(o, []), null
    }], 834591)
}, 910219, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(667903);
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            (0, r.runDeviceProbeInBackground)()
        }, []), null
    }])
}, 925195, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        n = e.i(652447),
        o = e.i(865581),
        i = e.i(432464),
        l = e.i(55336);
    let a = (0, o.default)(() => e.A(80066), {
        loadableGenerated: {
            modules: [391651]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function() {
        return (0, r.useSyncExternalStore)(l.subscribe, l.getSnapshot, l.getServerSnapshot) ? (0, n.createPortal)((0, t.jsx)(i.ErrorBoundary, {
            children: (0, t.jsx)(a, {})
        }), document.body) : null
    }])
}, 162486, e => {
    e.v(t => Promise.all(["static/chunks/16ley1heb0uf~.js"].map(t => e.l(t))).then(() => t(763277)))
}, 860834, e => {
    e.v(t => Promise.all(["static/chunks/04zqpxh28avf3.js", "static/chunks/12obr-5qu0.un.js"].map(t => e.l(t))).then(() => t(60484)))
}, 301475, e => {
    e.v(t => Promise.all(["static/chunks/14.a5.ryoggu9.js"].map(t => e.l(t))).then(() => t(14383)))
}, 80066, e => {
    e.v(t => Promise.all(["static/chunks/1153yq281dx0r.js", "static/chunks/0q4qnajlx1fcy.js", "static/chunks/0glu64~178jek.js"].map(t => e.l(t))).then(() => t(391651)))
}]);

//# debugId=31c0d8d1-1c10-107d-f04c-4c67a63a741b
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/15.3-mlx4vdti.js.map