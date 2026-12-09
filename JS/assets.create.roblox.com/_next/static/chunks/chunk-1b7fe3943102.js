;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "243a4c7e-5453-17b3-100e-9057bf0389f2")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, (() => {
    "use strict";
    return [682017, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var d = {
            default: function() {
                return h
            },
            isEqualNode: function() {
                return g
            }
        };
        for (var e in d) Object.defineProperty(c, e, {
            enumerable: !0,
            get: d[e]
        });
        let f = a.r(62380);

        function g(a, b) {
            if (a instanceof HTMLElement && b instanceof HTMLElement) {
                let c = b.getAttribute("nonce");
                if (c && !a.getAttribute("nonce")) {
                    let d = b.cloneNode(!0);
                    return d.setAttribute("nonce", ""), d.nonce = c, c === a.nonce && a.isEqualNode(d)
                }
            }
            return a.isEqualNode(b)
        }

        function h() {
            return {
                mountedInstances: new Set,
                updateHead: a => {
                    let b = {};
                    a.forEach(a => {
                        if ("link" === a.type && a.props["data-optimized-fonts"])
                            if (document.querySelector('style[data-href="'.concat(a.props["data-href"], '"]'))) return;
                            else a.props.href = a.props["data-href"], a.props["data-href"] = void 0;
                        let c = b[a.type] || [];
                        c.push(a), b[a.type] = c
                    });
                    let c = b.title ? b.title[0] : null,
                        d = "";
                    if (c) {
                        let {
                            children: a
                        } = c.props;
                        d = "string" == typeof a ? a : Array.isArray(a) ? a.join("") : ""
                    }
                    d !== document.title && (document.title = d), ["meta", "base", "link", "style", "script"].forEach(a => {
                        ! function(a, b) {
                            let c = document.querySelector("head");
                            if (!c) return;
                            let d = new Set(c.querySelectorAll("".concat(a, "[data-next-head]")));
                            if ("meta" === a) {
                                let a = c.querySelector("meta[charset]");
                                null !== a && d.add(a)
                            }
                            let e = [];
                            for (let a = 0; a < b.length; a++) {
                                let c = function(a) {
                                    let {
                                        type: b,
                                        props: c
                                    } = a, d = document.createElement(b);
                                    (0, f.setAttributesFromProps)(d, c);
                                    let {
                                        children: e,
                                        dangerouslySetInnerHTML: g
                                    } = c;
                                    return g ? d.innerHTML = g.__html || "" : e && (d.textContent = "string" == typeof e ? e : Array.isArray(e) ? e.join("") : ""), d
                                }(b[a]);
                                c.setAttribute("data-next-head", "");
                                let h = !0;
                                for (let a of d)
                                    if (g(a, c)) {
                                        d.delete(a), h = !1;
                                        break
                                    } h && e.push(c)
                            }
                            for (let a of d) {
                                var h;
                                null == (h = a.parentNode) || h.removeChild(a)
                            }
                            for (let a of e) "meta" === a.tagName.toLowerCase() && null !== a.getAttribute("charset") && c.prepend(a), c.appendChild(a)
                        }(a, b[a] || [])
                    })
                }
            }
        }("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 781062, (a, b, c) => {
        let d, e, f, g, h, i, j, k, l, m, n, o;
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var p = {
            emitter: function() {
                return Q
            },
            hydrate: function() {
                return am
            },
            initialize: function() {
                return T
            },
            router: function() {
                return d
            },
            version: function() {
                return P
            }
        };
        for (var q in p) Object.defineProperty(c, q, {
            enumerable: !0,
            get: p[q]
        });
        let r = a.r(659312),
            s = a.r(785517);
        a.r(946753);
        let t = r._(a.r(643766)),
            u = r._(a.r(312122)),
            v = a.r(626164),
            w = r._(a.r(732018)),
            x = a.r(196387),
            y = a.r(318305),
            z = a.r(695283),
            A = a.r(341404),
            B = a.r(151055),
            C = a.r(916649),
            D = r._(a.r(682017)),
            E = r._(a.r(799207)),
            F = a.r(244383),
            G = a.r(16505),
            H = a.r(251725),
            I = a.r(740516),
            J = a.r(779582),
            K = a.r(673224),
            L = a.r(205361),
            M = a.r(497001),
            N = a.r(228584),
            O = a.r(720033);
        a.r(976758), a.r(919279);
        let P = "16.5.0",
            Q = (0, w.default)(),
            R = !1;
        class S extends t.default.Component {
            componentDidCatch(a, b) {
                this.props.fn(a, b)
            }
            componentDidMount() {
                this.scrollToHash(), d.isSsr && (e.isFallback || e.nextExport && ((0, z.isDynamicRoute)(d.pathname) || location.search || 1) || e.props && e.props.__N_SSG && (location.search || 1)) && d.replace(d.pathname + "?" + String((0, A.assign)((0, A.urlQueryToSearchParams)(d.query), new URLSearchParams(location.search))), f, {
                    _h: 1,
                    shallow: !e.isFallback && !R
                }).catch(a => {
                    if (!a.cancelled) throw a
                })
            }
            componentDidUpdate() {
                this.scrollToHash()
            }
            scrollToHash() {
                let {
                    hash: a
                } = location;
                if (!(a = a && a.substring(1))) return;
                let b = document.getElementById(a);
                b && setTimeout(() => b.scrollIntoView(), 0)
            }
            render() {
                return this.props.children
            }
        }
        async function T() {
            arguments.length > 0 && void 0 !== arguments[0] && arguments[0], e = JSON.parse(document.getElementById("__NEXT_DATA__").textContent), window.__NEXT_DATA__ = e, o = e.defaultLocale;
            let b = e.assetPrefix || "";
            if (self.__next_set_public_path__("".concat(b, "/_next/")), f = (0, B.getURL)(), (0, K.hasBasePath)(f) && (f = (0, J.removeBasePath)(f)), e.scriptLoader) {
                let {
                    initScriptLoader: b
                } = a.r(25113);
                b(e.scriptLoader)
            }
            g = new E.default(e.buildId, b);
            let c = a => {
                let [b, c] = a;
                return g.routeLoader.onEntrypoint(b, c)
            };
            return window.__NEXT_P && window.__NEXT_P.map(a => setTimeout(() => c(a), 0)), window.__NEXT_P = [], window.__NEXT_P.push = c, (i = (0, D.default)()).getIsSsr = () => d.isSsr, h = document.getElementById("__next"), {
                assetPrefix: b
            }
        }

        function U(a, b) {
            return (0, s.jsx)(a, {
                ...b
            })
        }

        function V(a) {
            var b;
            let {
                children: c
            } = a, e = t.default.useMemo(() => (0, M.adaptForAppRouterInstance)(d), []);
            return (0, s.jsx)(S, {
                fn: a => X({
                    App: l,
                    err: a
                }).catch(a => console.error("Error rendering page: ", a)),
                children: (0, s.jsx)(L.AppRouterContext.Provider, {
                    value: e,
                    children: (0, s.jsx)(N.SearchParamsContext.Provider, {
                        value: (0, M.adaptForSearchParams)(d),
                        children: (0, s.jsx)(M.PathnameContextProviderAdapter, {
                            router: d,
                            isAutoExport: null != (b = self.__NEXT_DATA__.autoExport) && b,
                            children: (0, s.jsx)(N.PathParamsContext.Provider, {
                                value: (0, M.adaptForPathParams)(d),
                                children: (0, s.jsx)(x.RouterContext.Provider, {
                                    value: (0, G.makePublicRouterInstance)(d),
                                    children: (0, s.jsx)(v.HeadManagerContext.Provider, {
                                        value: i,
                                        children: (0, s.jsx)(I.ImageConfigContext.Provider, {
                                            value: {
                                                deviceSizes: [640, 750, 828, 1080, 1200, 1920, 2048, 3840],
                                                imageSizes: [32, 48, 64, 96, 128, 256, 384],
                                                qualities: [75],
                                                path: "/_next/image",
                                                loader: "default",
                                                dangerouslyAllowSVG: !1,
                                                unoptimized: !1
                                            },
                                            children: c
                                        })
                                    })
                                })
                            })
                        })
                    })
                })
            })
        }
        let W = a => b => {
            let c = {
                ...b,
                Component: n,
                err: e.err,
                router: d
            };
            return (0, s.jsx)(V, {
                children: U(a, c)
            })
        };

        function X(b) {
            let {
                App: c,
                err: h
            } = b;
            return console.error(h), console.error("A client-side exception has occurred, see here for more info: https://nextjs.org/docs/messages/client-side-exception-occurred"), g.loadPage("/_error").then(d => {
                let {
                    page: e,
                    styleSheets: f
                } = d;
                return (null == j ? void 0 : j.Component) === e ? a.A(303778).then(d => a.A(598059).then(a => (b.App = c = a.default, d))).then(a => ({
                    ErrorComponent: a.default,
                    styleSheets: []
                })) : {
                    ErrorComponent: e,
                    styleSheets: f
                }
            }).then(a => {
                var g;
                let {
                    ErrorComponent: i,
                    styleSheets: j
                } = a, k = W(c), l = {
                    Component: i,
                    AppTree: k,
                    router: d,
                    ctx: {
                        err: h,
                        pathname: e.page,
                        query: e.query,
                        asPath: f,
                        AppTree: k
                    }
                };
                return Promise.resolve((null == (g = b.props) ? void 0 : g.err) ? b.props : (0, B.loadGetInitialProps)(c, l)).then(a => ak({
                    ...b,
                    err: h,
                    Component: i,
                    styleSheets: j,
                    props: a
                }))
            })
        }

        function Y(a) {
            let {
                callback: b
            } = a;
            return t.default.useLayoutEffect(() => b(), [b]), null
        }
        let Z = "beforeRender",
            $ = "afterRender",
            _ = "afterHydrate",
            aa = "routeChange",
            ab = "Next.js-hydration",
            ac = "Next.js-route-change-to-render",
            ad = "Next.js-render",
            ae = null,
            af = !0;

        function ag() {
            [Z, _, $, aa].forEach(a => performance.clearMarks(a))
        }

        function ah() {
            B.ST && (performance.mark(_), performance.getEntriesByName(Z, "mark").length && (performance.measure("Next.js-before-hydration", "navigationStart", Z), performance.measure(ab, Z, _)), m && performance.getEntriesByName(ab).forEach(m), ag())
        }

        function ai() {
            if (!B.ST) return;
            performance.mark($);
            let a = performance.getEntriesByName(aa, "mark");
            a.length && (performance.getEntriesByName(Z, "mark").length && (performance.measure(ac, a[0].name, Z), performance.measure(ad, Z, $), m && (performance.getEntriesByName(ad).forEach(m), performance.getEntriesByName(ac).forEach(m))), ag(), [ac, ad].forEach(a => performance.clearMeasures(a)))
        }

        function aj(a) {
            let {
                callbacks: b,
                children: c
            } = a;
            return t.default.useLayoutEffect(() => b.forEach(a => a()), [b]), c
        }

        function ak(a) {
            var b, c;
            let e, f, {
                    App: g,
                    Component: i,
                    props: l,
                    err: m
                } = a,
                n = "initial" in a ? void 0 : a.styleSheets;
            i = i || j.Component;
            let o = {
                ...l = l || j.props,
                Component: i,
                err: m,
                router: d
            };
            j = o;
            let p = new Promise((a, b) => {
                k && k(), f = () => {
                    k = null, a()
                }, k = () => {
                    k = null;
                    let a = Error("Cancel rendering route");
                    a.cancelled = !0, b(a)
                }
            });

            function q() {
                f()
            }! function() {
                let a;
                if (!n) return;
                let b = new Set((a = document.querySelectorAll("style[data-n-href]"), [].slice.call(a)).map(a => a.getAttribute("data-n-href"))),
                    c = document.querySelector("noscript[data-n-css]"),
                    d = null == c ? void 0 : c.getAttribute("data-n-css");
                n.forEach(a => {
                    let {
                        href: c,
                        text: e
                    } = a;
                    if (!b.has(c)) {
                        let a = document.createElement("style");
                        a.setAttribute("data-n-href", c), a.setAttribute("media", "x"), d && a.setAttribute("nonce", d), document.head.appendChild(a), a.appendChild(document.createTextNode(e))
                    }
                })
            }();
            let r = (0, s.jsxs)(s.Fragment, {
                children: [(0, s.jsx)(Y, {
                    callback: function() {
                        if (a.scroll) {
                            let {
                                x: b,
                                y: c
                            } = a.scroll;
                            (0, y.disableSmoothScrollDuringRouteTransition)(() => {
                                window.scrollTo(b, c)
                            })
                        }
                    }
                }), (0, s.jsxs)(V, {
                    children: [U(g, o), (0, s.jsx)(C.Portal, {
                        type: "next-route-announcer",
                        children: (0, s.jsx)(F.RouteAnnouncer, {})
                    })]
                })]
            });
            return b = h, c = a => (0, s.jsx)(aj, {
                callbacks: [a, q],
                children: r
            }), B.ST && performance.mark(Z), e = c(af ? ah : ai), ae ? (0, t.default.startTransition)(() => {
                ae.render(e)
            }) : (ae = u.default.hydrateRoot(b, e, {
                onRecoverableError: O.onRecoverableError
            }), af = !1), p
        }
        async function al(a) {
            if (a.err && (void 0 === a.Component || !a.isHydratePass)) return void await X(a);
            try {
                await ak(a)
            } catch (c) {
                let b = (0, H.getProperError)(c);
                if (b.cancelled) throw b;
                await X({
                    ...a,
                    err: b
                })
            }
        }
        async function am(a) {
            let b = e.err;
            try {
                let a = await g.routeLoader.whenEntrypoint("/_app");
                if ("error" in a) throw a.error;
                let {
                    component: b,
                    exports: c
                } = a;
                l = b, c && c.reportWebVitals && (m = a => {
                    let b, {
                            id: d,
                            name: e,
                            startTime: f,
                            value: g,
                            duration: h,
                            entryType: i,
                            entries: j,
                            attribution: k
                        } = a,
                        l = "".concat(Date.now(), "-").concat(Math.floor(Math.random() * (9e12 - 1)) + 1e12);
                    j && j.length && (b = j[0].startTime);
                    let m = {
                        id: d || l,
                        name: e,
                        startTime: f || b,
                        value: null == g ? h : g,
                        label: "mark" === i || "measure" === i ? "custom" : "web-vital"
                    };
                    k && (m.attribution = k), c.reportWebVitals(m)
                });
                let d = await g.routeLoader.whenEntrypoint(e.page);
                if ("error" in d) throw d.error;
                n = d.component
            } catch (a) {
                b = (0, H.getProperError)(a)
            }
            window.__NEXT_PRELOADREADY && await window.__NEXT_PRELOADREADY(e.dynamicIds), d = (0, G.createRouter)(e.page, e.query, f, {
                initialProps: e.props,
                pageLoader: g,
                App: l,
                Component: n,
                wrapApp: W,
                err: b,
                isFallback: !!e.isFallback,
                subscription: (a, b, c) => al(Object.assign({}, a, {
                    App: b,
                    scroll: c
                })),
                locale: e.locale,
                locales: e.locales,
                defaultLocale: o,
                domainLocales: e.domainLocales,
                isPreview: e.isPreview
            }), R = await d._initialMatchesMiddlewarePromise;
            let c = {
                App: l,
                initial: !0,
                Component: n,
                props: e.props,
                err: b,
                isHydratePass: !0
            };
            (null == a ? void 0 : a.beforeRender) && await a.beforeRender(), al(c)
        }("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 69393, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), a.r(960069), a.r(739379);
        let d = a.r(781062);
        window.next = {
            version: d.version,
            turbopack: !0,
            get router() {
                return d.router
            },
            emitter: d.emitter
        }, self.__next_set_public_path__ = () => {}, self.__webpack_hash__ = "", (0, d.initialize)({}).then(() => (self.__turbopack_load_page_chunks__ = (b, c) => {
            Promise.all(c.map(b => a.l(b))).catch(a => console.error("failed to load chunks for page " + b, a))
        }, (0, d.hydrate)())).catch(a => {
            console.error("Error was not caught", a)
        }), ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 799207, (a, b, c) => {
        var d = a.i(694612);
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "default", {
            enumerable: !0,
            get: function() {
                return o
            }
        });
        let e = a.r(659312),
            f = a.r(999740),
            g = a.r(626932),
            h = e._(a.r(444105)),
            i = a.r(688118),
            j = a.r(695283),
            k = a.r(84079),
            l = a.r(550220),
            m = a.r(342731);
        a.r(526215);
        let n = a.r(714460);
        class o {
            getPageList() {
                return (0, m.getClientBuildManifest)().then(a => a.sortedPages)
            }
            getMiddleware() {
                if (d.default.env.__NEXT_MIDDLEWARE_MATCHERS) {
                    let a = d.default.env.__NEXT_MIDDLEWARE_MATCHERS;
                    return window.__MIDDLEWARE_MATCHERS = a || void 0, window.__MIDDLEWARE_MATCHERS
                }
                if (window.__MIDDLEWARE_MATCHERS) return window.__MIDDLEWARE_MATCHERS;
                {
                    let a = new Promise(a => {
                        let b = self.__MIDDLEWARE_MATCHERS_CB;
                        self.__MIDDLEWARE_MATCHERS_CB = () => {
                            a(self.__MIDDLEWARE_MATCHERS), b && b()
                        }
                    });
                    return (0, n.resolvePromiseWithTimeout)(a, (0, m.markAssetError)(Error("Failed to load client middleware manifest")), void 0)
                }
            }
            getDataHref(a) {
                var b;
                let c, {
                        asPath: d,
                        href: e,
                        locale: m
                    } = a,
                    {
                        pathname: n,
                        query: o,
                        search: p
                    } = (0, k.parseRelativeUrl)(e),
                    {
                        pathname: q
                    } = (0, k.parseRelativeUrl)(d),
                    r = (0, l.removeTrailingSlash)(n);
                if ("/" !== r[0]) throw Error('Route name should start with a "/", got "'.concat(r, '"'));
                return b = a.skipInterpolation ? q : (0, j.isDynamicRoute)(r) ? (0, g.interpolateAs)(n, q, o).result : r, c = (0, h.default)((0, l.removeTrailingSlash)((0, i.addLocale)(b, m)), ".json"), (0, f.addBasePath)("/_next/data/".concat(this.buildId).concat(c).concat(p), !0)
            }
            _isSsg(a) {
                return this.promisedSsgManifest.then(b => b.has(a))
            }
            loadPage(a) {
                return this.routeLoader.loadRoute(a).then(a => {
                    if ("component" in a) return {
                        page: a.component,
                        mod: a.exports,
                        styleSheets: a.styles.map(a => ({
                            href: a.href,
                            text: a.content
                        }))
                    };
                    throw a.error
                })
            }
            prefetch(a) {
                return this.routeLoader.prefetch(a)
            }
            constructor(a, b) {
                this.routeLoader = (0, m.createRouteLoader)(b), this.buildId = a, this.assetPrefix = b, this.promisedSsgManifest = new Promise(a => {
                    window.__SSG_MANIFEST ? a(window.__SSG_MANIFEST) : window.__SSG_MANIFEST_CB = () => {
                        a(window.__SSG_MANIFEST)
                    }
                })
            }
        }("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 916649, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "Portal", {
            enumerable: !0,
            get: function() {
                return f
            }
        });
        let d = a.r(643766),
            e = a.r(860663),
            f = a => {
                let {
                    children: b,
                    type: c
                } = a, [f, g] = (0, d.useState)(null);
                return (0, d.useEffect)(() => {
                    let a = document.createElement(c);
                    return document.body.appendChild(a), g(a), () => {
                        document.body.removeChild(a)
                    }
                }, [c]), f ? (0, e.createPortal)(b, f) : null
            };
        ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 720033, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var d = {
            isRecoverableError: function() {
                return k
            },
            onRecoverableError: function() {
                return l
            }
        };
        for (var e in d) Object.defineProperty(c, e, {
            enumerable: !0,
            get: d[e]
        });
        let f = a.r(659312),
            g = a.r(314590),
            h = f._(a.r(251725)),
            i = a.r(285932),
            j = new WeakSet;

        function k(a) {
            return j.has(a)
        }
        let l = a => {
            let b = (0, h.default)(a) && "cause" in a ? a.cause : a;
            (0, g.isBailoutToCSRError)(b) || (0, i.reportGlobalError)(b)
        };
        ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 285932, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "reportGlobalError", {
            enumerable: !0,
            get: function() {
                return d
            }
        });
        let d = "function" == typeof reportError ? reportError : a => {
            globalThis.console.error(a)
        };
        ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 960069, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        let d = (0, a.r(761075).getDeploymentId)();
        globalThis.NEXT_DEPLOYMENT_ID = d, ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 244383, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var d = {
            RouteAnnouncer: function() {
                return k
            },
            default: function() {
                return l
            }
        };
        for (var e in d) Object.defineProperty(c, e, {
            enumerable: !0,
            get: d[e]
        });
        let f = a.r(659312),
            g = a.r(785517),
            h = f._(a.r(643766)),
            i = a.r(16505),
            j = {
                border: 0,
                clip: "rect(0 0 0 0)",
                height: "1px",
                margin: "-1px",
                overflow: "hidden",
                padding: 0,
                position: "absolute",
                top: 0,
                width: "1px",
                whiteSpace: "nowrap",
                wordWrap: "normal"
            },
            k = () => {
                let {
                    asPath: a
                } = (0, i.useRouter)(), [b, c] = h.default.useState(""), d = h.default.useRef(a);
                return h.default.useEffect(() => {
                    if (d.current !== a)
                        if (d.current = a, document.title) c(document.title);
                        else {
                            var b;
                            let d = document.querySelector("h1");
                            c((null != (b = null == d ? void 0 : d.innerText) ? b : null == d ? void 0 : d.textContent) || a)
                        }
                }, [a]), (0, g.jsx)("p", {
                    "aria-live": "assertive",
                    id: "__next-route-announcer__",
                    role: "alert",
                    style: j,
                    children: b
                })
            },
            l = k;
        ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 976758, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "default", {
            enumerable: !0,
            get: function() {
                return f
            }
        });
        let d = a.r(659312)._(a.r(732018));
        class e {
            end(a) {
                if ("ended" === this.state.state) throw Error("Span has already ended");
                this.state = {
                    state: "ended",
                    endTime: null != a ? a : Date.now()
                }, this.onSpanEnd(this)
            }
            constructor(a, b, c) {
                var d, e;
                this.name = a, this.attributes = null != (d = b.attributes) ? d : {}, this.startTime = null != (e = b.startTime) ? e : Date.now(), this.onSpanEnd = c, this.state = {
                    state: "inprogress"
                }
            }
        }
        let f = new class {
            startSpan(a, b) {
                return new e(a, b, this.handleSpanEnd)
            }
            onSpanEnd(a) {
                return this._emitter.on("spanend", a), () => {
                    this._emitter.off("spanend", a)
                }
            }
            constructor() {
                this._emitter = (0, d.default)(), this.handleSpanEnd = a => {
                    this._emitter.emit("spanend", a)
                }
            }
        };
        ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 739379, (a, b, c) => {
        {
            let c = a.f(["private-next-instrumentation-client", 171908])("private-next-instrumentation-client");
            b.exports = Array.isArray(c) ? c : [c]
        }
    }, 526215, (a, b, c) => {
        var d, e, f, g = a.i(694612);
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var h = {
            APP_CLIENT_INTERNALS: function() {
                return ag
            },
            APP_PATHS_MANIFEST: function() {
                return w
            },
            APP_PATH_ROUTES_MANIFEST: function() {
                return x
            },
            AdapterOutputType: function() {
                return n
            },
            BARREL_OPTIMIZATION_PREFIX: function() {
                return Z
            },
            BLOCKED_PAGES: function() {
                return U
            },
            BUILD_ID_FILE: function() {
                return T
            },
            BUILD_MANIFEST: function() {
                return y
            },
            CLIENT_PUBLIC_FILES_PATH: function() {
                return V
            },
            CLIENT_REFERENCE_MANIFEST: function() {
                return $
            },
            CLIENT_STATIC_FILES_PATH: function() {
                return W
            },
            CLIENT_STATIC_FILES_RUNTIME_EXTERNAL_BROWSER_RUNTIME: function() {
                return al
            },
            CLIENT_STATIC_FILES_RUNTIME_EXTERNAL_BROWSER_RUNTIME_SYMBOL: function() {
                return am
            },
            CLIENT_STATIC_FILES_RUNTIME_MAIN: function() {
                return ae
            },
            CLIENT_STATIC_FILES_RUNTIME_MAIN_APP: function() {
                return af
            },
            CLIENT_STATIC_FILES_RUNTIME_POLYFILLS: function() {
                return aj
            },
            CLIENT_STATIC_FILES_RUNTIME_POLYFILLS_SYMBOL: function() {
                return ak
            },
            CLIENT_STATIC_FILES_RUNTIME_REACT_REFRESH: function() {
                return ah
            },
            CLIENT_STATIC_FILES_RUNTIME_WEBPACK: function() {
                return ai
            },
            COMPILER_INDEXES: function() {
                return m
            },
            COMPILER_NAMES: function() {
                return l
            },
            CONFIG_FILES: function() {
                return S
            },
            DEFAULT_RUNTIME_WEBPACK: function() {
                return an
            },
            DEFAULT_SANS_SERIF_FONT: function() {
                return as
            },
            DEFAULT_SERIF_FONT: function() {
                return ar
            },
            DEV_CLIENT_MIDDLEWARE_MANIFEST: function() {
                return P
            },
            DEV_CLIENT_PAGES_MANIFEST: function() {
                return K
            },
            DYNAMIC_CSS_MANIFEST: function() {
                return ad
            },
            EDGE_RUNTIME_WEBPACK: function() {
                return ao
            },
            EDGE_UNSUPPORTED_NODE_APIS: function() {
                return ax
            },
            EXPORT_DETAIL: function() {
                return D
            },
            EXPORT_MARKER: function() {
                return C
            },
            FUNCTIONS_CONFIG_MANIFEST: function() {
                return z
            },
            IMAGES_MANIFEST: function() {
                return I
            },
            INTERCEPTION_ROUTE_REWRITE_MANIFEST: function() {
                return ac
            },
            MIDDLEWARE_BUILD_MANIFEST: function() {
                return aa
            },
            MIDDLEWARE_MANIFEST: function() {
                return M
            },
            MIDDLEWARE_REACT_LOADABLE_MANIFEST: function() {
                return ab
            },
            MODERN_BROWSERSLIST_TARGET: function() {
                return j.default
            },
            NEXT_BUILTIN_DOCUMENT: function() {
                return Y
            },
            NEXT_FONT_MANIFEST: function() {
                return B
            },
            PAGES_MANIFEST: function() {
                return v
            },
            PHASE_ANALYZE: function() {
                return p
            },
            PHASE_DEVELOPMENT_SERVER: function() {
                return s
            },
            PHASE_EXPORT: function() {
                return o
            },
            PHASE_INFO: function() {
                return u
            },
            PHASE_PRODUCTION_BUILD: function() {
                return q
            },
            PHASE_PRODUCTION_SERVER: function() {
                return r
            },
            PHASE_TEST: function() {
                return t
            },
            PREFETCH_HINTS: function() {
                return F
            },
            PRERENDER_MANIFEST: function() {
                return E
            },
            PREVIEW_PROPS_MANIFEST: function() {
                return G
            },
            REACT_LOADABLE_MANIFEST: function() {
                return Q
            },
            REQUEST_INSIGHTS_DEV_ENDPOINT: function() {
                return L
            },
            ROUTES_MANIFEST: function() {
                return H
            },
            RSC_MODULE_TYPES: function() {
                return aw
            },
            SERVER_DIRECTORY: function() {
                return R
            },
            SERVER_FILES_MANIFEST: function() {
                return J
            },
            SERVER_PROPS_ID: function() {
                return aq
            },
            SERVER_REFERENCE_MANIFEST: function() {
                return _
            },
            STATIC_PROPS_ID: function() {
                return ap
            },
            STATIC_STATUS_PAGES: function() {
                return at
            },
            STRING_LITERAL_DROP_BUNDLE: function() {
                return X
            },
            SUBRESOURCE_INTEGRITY_MANIFEST: function() {
                return A
            },
            SYSTEM_ENTRYPOINTS: function() {
                return ay
            },
            TRACE_OUTPUT_VERSION: function() {
                return au
            },
            TURBOPACK_CLIENT_BUILD_MANIFEST: function() {
                return O
            },
            TURBOPACK_CLIENT_MIDDLEWARE_MANIFEST: function() {
                return N
            },
            TURBO_TRACE_DEFAULT_MEMORY_LIMIT: function() {
                return av
            },
            UNDERSCORE_GLOBAL_ERROR_ROUTE: function() {
                return k.UNDERSCORE_GLOBAL_ERROR_ROUTE
            },
            UNDERSCORE_GLOBAL_ERROR_ROUTE_ENTRY: function() {
                return k.UNDERSCORE_GLOBAL_ERROR_ROUTE_ENTRY
            },
            UNDERSCORE_NOT_FOUND_ROUTE: function() {
                return k.UNDERSCORE_NOT_FOUND_ROUTE
            },
            UNDERSCORE_NOT_FOUND_ROUTE_ENTRY: function() {
                return k.UNDERSCORE_NOT_FOUND_ROUTE_ENTRY
            }
        };
        for (var i in h) Object.defineProperty(c, i, {
            enumerable: !0,
            get: h[i]
        });
        let j = a.r(659312)._(a.r(683145)),
            k = a.r(666846),
            l = {
                client: "client",
                server: "server",
                edgeServer: "edge-server"
            },
            m = {
                [l.client]: 0,
                [l.server]: 1,
                [l.edgeServer]: 2
            };
        var n = ((d = {}).PAGES = "PAGES", d.PAGES_API = "PAGES_API", d.APP_PAGE = "APP_PAGE", d.APP_ROUTE = "APP_ROUTE", d.PRERENDER = "PRERENDER", d.STATIC_FILE = "STATIC_FILE", d.MIDDLEWARE = "MIDDLEWARE", d);
        let o = "phase-export",
            p = "phase-analyze",
            q = "phase-production-build",
            r = "phase-production-server",
            s = "phase-development-server",
            t = "phase-test",
            u = "phase-info",
            v = "pages-manifest.json",
            w = "app-paths-manifest.json",
            x = "app-path-routes-manifest.json",
            y = "build-manifest.json",
            z = "functions-config-manifest.json",
            A = "subresource-integrity-manifest",
            B = "next-font-manifest",
            C = "export-marker.json",
            D = "export-detail.json",
            E = "prerender-manifest.json",
            F = "prefetch-hints.json",
            G = "preview-props.json",
            H = "routes-manifest.json",
            I = "images-manifest.json",
            J = "required-server-files",
            K = "_devPagesManifest.json",
            L = "/_next/development/request-insights",
            M = "middleware-manifest.json",
            N = "_clientMiddlewareManifest.js",
            O = "client-build-manifest.json",
            P = "_devMiddlewareManifest.json",
            Q = "react-loadable-manifest.json",
            R = "server",
            S = ["next.config.js", "next.config.mjs", "next.config.ts", ...(null == (f = g.default) || null == (e = f.features) ? void 0 : e.typescript) ? ["next.config.mts"] : []],
            T = "BUILD_ID",
            U = ["/_document", "/_app", "/_error"],
            V = "public",
            W = "static",
            X = "__NEXT_DROP_CLIENT_FILE__",
            Y = "__NEXT_BUILTIN_DOCUMENT__",
            Z = "__barrel_optimize__",
            $ = "client-reference-manifest",
            _ = "server-reference-manifest",
            aa = "middleware-build-manifest",
            ab = "middleware-react-loadable-manifest",
            ac = "interception-route-rewrite-manifest",
            ad = "dynamic-css-manifest",
            ae = "main",
            af = "".concat(ae, "-app"),
            ag = "app-pages-internals",
            ah = "react-refresh",
            ai = "webpack",
            aj = "polyfills",
            ak = Symbol(aj),
            al = "external-browser-runtime",
            am = Symbol(al),
            an = "webpack-runtime",
            ao = "edge-runtime-webpack",
            ap = "__N_SSG",
            aq = "__N_SSP",
            ar = {
                name: "Times New Roman",
                xAvgCharWidth: 821,
                azAvgWidth: 854.3953488372093,
                unitsPerEm: 2048
            },
            as = {
                name: "Arial",
                xAvgCharWidth: 904,
                azAvgWidth: 934.5116279069767,
                unitsPerEm: 2048
            },
            at = ["/500"],
            au = 1,
            av = 6e3,
            aw = {
                client: "client",
                server: "server"
            },
            ax = ["clearImmediate", "setImmediate", "BroadcastChannel", "ByteLengthQueuingStrategy", "CompressionStream", "CountQueuingStrategy", "DecompressionStream", "DomException", "MessageChannel", "MessageEvent", "MessagePort", "ReadableByteStreamController", "ReadableStreamBYOBRequest", "ReadableStreamDefaultController", "TransformStreamDefaultController", "WritableStreamDefaultController"],
            ay = new Set([ae, ah, af]);
        ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 666846, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var d = {
            UNDERSCORE_GLOBAL_ERROR_ROUTE: function() {
                return h
            },
            UNDERSCORE_GLOBAL_ERROR_ROUTE_ENTRY: function() {
                return i
            },
            UNDERSCORE_NOT_FOUND_ROUTE: function() {
                return f
            },
            UNDERSCORE_NOT_FOUND_ROUTE_ENTRY: function() {
                return g
            }
        };
        for (var e in d) Object.defineProperty(c, e, {
            enumerable: !0,
            get: d[e]
        });
        let f = "/_not-found",
            g = "".concat(f, "/page"),
            h = "/_global-error",
            i = "".concat(h, "/page")
    }, 740516, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "ImageConfigContext", {
            enumerable: !0,
            get: function() {
                return f
            }
        });
        let d = a.r(659312)._(a.r(643766)),
            e = a.r(368132),
            f = d.default.createContext(e.imageConfigDefault)
    }, 368132, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var d = {
            VALID_LOADERS: function() {
                return f
            },
            imageConfigDefault: function() {
                return j
            },
            prepareImageConfig: function() {
                return i
            }
        };
        for (var e in d) Object.defineProperty(c, e, {
            enumerable: !0,
            get: d[e]
        });
        let f = ["default", "imgix", "cloudinary", "akamai", "custom"],
            g = {},
            h = new WeakMap;

        function i(a, b) {
            let c = null != a ? a : g,
                d = null != b ? b : g,
                e = h.get(c);
            if (e) {
                let a = e.get(d);
                if (a) return a
            }
            let f = a || b || j,
                i = [...f.deviceSizes].sort((a, b) => a - b),
                k = [...f.imageSizes],
                l = {
                    deviceSizes: i,
                    imageSizes: k,
                    allSizes: [...i, ...k].sort((a, b) => a - b),
                    qualities: void 0 === f.qualities ? void 0 : [...f.qualities].sort((a, b) => a - b),
                    path: f.path,
                    loader: f.loader,
                    dangerouslyAllowSVG: f.dangerouslyAllowSVG,
                    unoptimized: f.unoptimized,
                    domains: f.domains,
                    remotePatterns: f.remotePatterns,
                    localPatterns: "u" < typeof window && void 0 !== b ? b.localPatterns : f.localPatterns,
                    output: f.output
                };
            return e || (e = new WeakMap, h.set(c, e)), e.set(d, l), l
        }
        let j = {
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
    }, 683145, (a, b, c) => {
        b.exports = ["chrome 111", "edge 111", "firefox 111", "safari 16.4"]
    }, 497001, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var d = {
            PathnameContextProviderAdapter: function() {
                return p
            },
            adaptForAppRouterInstance: function() {
                return m
            },
            adaptForPathParams: function() {
                return o
            },
            adaptForSearchParams: function() {
                return n
            }
        };
        for (var e in d) Object.defineProperty(c, e, {
            enumerable: !0,
            get: d[e]
        });
        let f = a.r(173376),
            g = a.r(785517),
            h = f._(a.r(643766)),
            i = a.r(228584),
            j = a.r(946156),
            k = a.r(525235),
            l = a.r(513224);

        function m(a) {
            return {
                back() {
                    a.back()
                },
                forward() {
                    a.forward()
                },
                refresh() {
                    a.reload()
                },
                hmrRefresh() {},
                push(b) {
                    let {
                        scroll: c
                    } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    a.push(b, void 0, {
                        scroll: c
                    })
                },
                replace(b) {
                    let {
                        scroll: c
                    } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    a.replace(b, void 0, {
                        scroll: c
                    })
                },
                prefetch(b) {
                    a.prefetch(b)
                },
                bfcacheId: "0"
            }
        }

        function n(a) {
            return a.isReady && a.query ? (0, k.asPathToSearchParams)(a.asPath) : new URLSearchParams
        }

        function o(a) {
            if (!a.isReady || !a.query) return null;
            let b = {};
            for (let c of Object.keys((0, l.getRouteRegex)(a.pathname).groups)) b[c] = a.query[c];
            return b
        }

        function p(a) {
            let {
                children: b,
                router: c,
                ...d
            } = a, e = (0, h.useRef)(d.isAutoExport), f = (0, h.useMemo)(() => {
                let a, b = e.current;
                if (b && (e.current = !1), (0, j.isDynamicRoute)(c.pathname) && (c.isFallback || b && !c.isReady)) return null;
                try {
                    a = new URL(c.asPath, "http://f")
                } catch (a) {
                    return "/"
                }
                return a.pathname
            }, [c.asPath, c.isFallback, c.isReady, c.pathname]);
            return (0, g.jsx)(i.PathnameContext.Provider, {
                value: f,
                children: b
            })
        }
    }, 525235, (a, b, c) => {
        function d(a) {
            return new URL(a, "http://n").searchParams
        }
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "asPathToSearchParams", {
            enumerable: !0,
            get: function() {
                return d
            }
        })
    }, 521366, (a, b, c) => {
        var d, e = a.i(694612),
            f = a.r(787371),
            g = a.r(643766),
            h = a.r(860663);

        function i(a) {
            var b = "https://react.dev/errors/" + a;
            if (1 < arguments.length) {
                b += "?args[]=" + encodeURIComponent(arguments[1]);
                for (var c = 2; c < arguments.length; c++) b += "&args[]=" + encodeURIComponent(arguments[c])
            }
            return "Minified React error #" + a + "; visit " + b + " for the full message or use the non-minified dev environment for full errors and additional helpful warnings."
        }

        function j(a) {
            return !(!a || 1 !== a.nodeType && 9 !== a.nodeType && 11 !== a.nodeType)
        }

        function k(a) {
            var b = a,
                c = a;
            if (a.alternate)
                for (; b.return;) b = b.return;
            else {
                a = b;
                do 0 != (4098 & (b = a).flags) && (c = b.return), a = b.return; while (a)
            }
            return 3 === b.tag ? c : null
        }

        function l(a) {
            if (13 === a.tag) {
                var b = a.memoizedState;
                if (null === b && null !== (a = a.alternate) && (b = a.memoizedState), null !== b) return b.dehydrated
            }
            return null
        }

        function m(a) {
            if (31 === a.tag) {
                var b = a.memoizedState;
                if (null === b && null !== (a = a.alternate) && (b = a.memoizedState), null !== b) return b.dehydrated
            }
            return null
        }

        function n(a) {
            if (k(a) !== a) throw Error(i(188))
        }
        var o = Object.assign,
            p = Symbol.for("react.element"),
            q = Symbol.for("react.transitional.element"),
            r = Symbol.for("react.portal"),
            s = Symbol.for("react.fragment"),
            t = Symbol.for("react.strict_mode"),
            u = Symbol.for("react.profiler"),
            v = Symbol.for("react.consumer"),
            w = Symbol.for("react.context"),
            x = Symbol.for("react.forward_ref"),
            y = Symbol.for("react.suspense"),
            z = Symbol.for("react.suspense_list"),
            A = Symbol.for("react.memo"),
            B = Symbol.for("react.lazy");
        Symbol.for("react.scope");
        var C = Symbol.for("react.activity");
        Symbol.for("react.legacy_hidden"), Symbol.for("react.tracing_marker");
        var D = Symbol.for("react.memo_cache_sentinel");
        Symbol.for("react.view_transition");
        var E = Symbol.iterator;

        function F(a) {
            return null === a || "object" != typeof a ? null : "function" == typeof(a = E && a[E] || a["@@iterator"]) ? a : null
        }
        var G = Symbol.for("react.client.reference"),
            H = Array.isArray,
            I = g.__CLIENT_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE,
            J = h.__DOM_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE,
            K = {
                pending: !1,
                data: null,
                method: null,
                action: null
            },
            L = [],
            M = -1;

        function N(a) {
            return {
                current: a
            }
        }

        function O(a) {
            0 > M || (a.current = L[M], L[M] = null, M--)
        }

        function P(a, b) {
            L[++M] = a.current, a.current = b
        }
        var Q = N(null),
            R = N(null),
            S = N(null),
            T = N(null);

        function U(a, b) {
            switch (P(S, b), P(R, a), P(Q, null), b.nodeType) {
                case 9:
                case 11:
                    a = (a = b.documentElement) && (a = a.namespaceURI) ? jr(a) : 0;
                    break;
                default:
                    if (a = b.tagName, b = b.namespaceURI) a = js(b = jr(b), a);
                    else switch (a) {
                        case "svg":
                            a = 1;
                            break;
                        case "math":
                            a = 2;
                            break;
                        default:
                            a = 0
                    }
            }
            O(Q), P(Q, a)
        }

        function V() {
            O(Q), O(R), O(S)
        }

        function W(a) {
            null !== a.memoizedState && P(T, a);
            var b = Q.current,
                c = js(b, a.type);
            b !== c && (P(R, a), P(Q, c))
        }

        function X(a) {
            R.current === a && (O(Q), O(R)), T.current === a && (O(T), ka._currentValue = K)
        }

        function Y(a) {
            if (void 0 === bJ) try {
                throw Error()
            } catch (a) {
                var b = a.stack.trim().match(/\n( *(at )?)/);
                bJ = b && b[1] || "", bK = -1 < a.stack.indexOf("\n    at") ? " (<anonymous>)" : -1 < a.stack.indexOf("@") ? "@unknown:0:0" : ""
            }
            return "\n" + bJ + a + bK
        }
        var Z = !1;

        function $(a, b) {
            if (!a || Z) return "";
            Z = !0;
            var c = Error.prepareStackTrace;
            Error.prepareStackTrace = void 0;
            try {
                var d = {
                    DetermineComponentFrameRoot: function() {
                        try {
                            if (b) {
                                var c = function() {
                                    throw Error()
                                };
                                if (Object.defineProperty(c.prototype, "props", {
                                        set: function() {
                                            throw Error()
                                        }
                                    }), "object" == typeof Reflect && Reflect.construct) {
                                    try {
                                        Reflect.construct(c, [])
                                    } catch (a) {
                                        var d = a
                                    }
                                    Reflect.construct(a, [], c)
                                } else {
                                    try {
                                        c.call()
                                    } catch (a) {
                                        d = a
                                    }
                                    a.call(c.prototype)
                                }
                            } else {
                                try {
                                    throw Error()
                                } catch (a) {
                                    d = a
                                }(c = a()) && "function" == typeof c.catch && c.catch(function() {})
                            }
                        } catch (a) {
                            if (a && d && "string" == typeof a.stack) return [a.stack, d.stack]
                        }
                        return [null, null]
                    }
                };
                d.DetermineComponentFrameRoot.displayName = "DetermineComponentFrameRoot";
                var e = Object.getOwnPropertyDescriptor(d.DetermineComponentFrameRoot, "name");
                e && e.configurable && Object.defineProperty(d.DetermineComponentFrameRoot, "name", {
                    value: "DetermineComponentFrameRoot"
                });
                var f = d.DetermineComponentFrameRoot(),
                    g = f[0],
                    h = f[1];
                if (g && h) {
                    var i = g.split("\n"),
                        j = h.split("\n");
                    for (e = d = 0; d < i.length && !i[d].includes("DetermineComponentFrameRoot");) d++;
                    for (; e < j.length && !j[e].includes("DetermineComponentFrameRoot");) e++;
                    if (d === i.length || e === j.length)
                        for (d = i.length - 1, e = j.length - 1; 1 <= d && 0 <= e && i[d] !== j[e];) e--;
                    for (; 1 <= d && 0 <= e; d--, e--)
                        if (i[d] !== j[e]) {
                            if (1 !== d || 1 !== e)
                                do
                                    if (d--, e--, 0 > e || i[d] !== j[e]) {
                                        var k = "\n" + i[d].replace(" at new ", " at ");
                                        return a.displayName && k.includes("<anonymous>") && (k = k.replace("<anonymous>", a.displayName)), k
                                    } while (1 <= d && 0 <= e) break
                        }
                }
            } finally {
                Z = !1, Error.prepareStackTrace = c
            }
            return (c = a ? a.displayName || a.name : "") ? Y(c) : ""
        }

        function _(a) {
            try {
                var b = "",
                    c = null;
                do b += function(a, b) {
                    switch (a.tag) {
                        case 26:
                        case 27:
                        case 5:
                            return Y(a.type);
                        case 16:
                            return Y("Lazy");
                        case 13:
                            return a.child !== b && null !== b ? Y("Suspense Fallback") : Y("Suspense");
                        case 19:
                            return Y("SuspenseList");
                        case 0:
                        case 15:
                            return $(a.type, !1);
                        case 11:
                            return $(a.type.render, !1);
                        case 1:
                            return $(a.type, !0);
                        case 31:
                            return Y("Activity");
                        default:
                            return ""
                    }
                }(a, c), c = a, a = a.return; while (a) return b
            } catch (a) {
                return "\nError generating stack: " + a.message + "\n" + a.stack
            }
        }
        var aa = Object.prototype.hasOwnProperty,
            ab = f.unstable_scheduleCallback,
            ac = f.unstable_cancelCallback,
            ad = f.unstable_shouldYield,
            ae = f.unstable_requestPaint,
            af = f.unstable_now,
            ag = f.unstable_getCurrentPriorityLevel,
            ah = f.unstable_ImmediatePriority,
            ai = f.unstable_UserBlockingPriority,
            aj = f.unstable_NormalPriority,
            ak = f.unstable_LowPriority,
            al = f.unstable_IdlePriority,
            am = (f.log, f.unstable_setDisableYieldValue, null),
            an = null,
            ao = Math.clz32 ? Math.clz32 : function(a) {
                return 0 == (a >>>= 0) ? 32 : 31 - (ap(a) / aq | 0) | 0
            },
            ap = Math.log,
            aq = Math.LN2,
            ar = 256,
            as = 262144,
            at = 4194304;

        function au(a) {
            var b = 42 & a;
            if (0 !== b) return b;
            switch (a & -a) {
                case 1:
                    return 1;
                case 2:
                    return 2;
                case 4:
                    return 4;
                case 8:
                    return 8;
                case 16:
                    return 16;
                case 32:
                    return 32;
                case 64:
                    return 64;
                case 128:
                    return 128;
                case 256:
                case 512:
                case 1024:
                case 2048:
                case 4096:
                case 8192:
                case 16384:
                case 32768:
                case 65536:
                case 131072:
                    return 261888 & a;
                case 262144:
                case 524288:
                case 1048576:
                case 2097152:
                    return 3932160 & a;
                case 4194304:
                case 8388608:
                case 0x1000000:
                case 0x2000000:
                    return 0x3c00000 & a;
                case 0x4000000:
                    return 0x4000000;
                case 0x8000000:
                    return 0x8000000;
                case 0x10000000:
                    return 0x10000000;
                case 0x20000000:
                    return 0x20000000;
                case 0x40000000:
                    return 0;
                default:
                    return a
            }
        }

        function av(a, b, c) {
            var d = a.pendingLanes;
            if (0 === d) return 0;
            var e = 0,
                f = a.suspendedLanes,
                g = a.pingedLanes;
            a = a.warmLanes;
            var h = 0x7ffffff & d;
            return 0 !== h ? 0 != (d = h & ~f) ? e = au(d) : 0 != (g &= h) ? e = au(g) : c || 0 != (c = h & ~a) && (e = au(c)) : 0 != (h = d & ~f) ? e = au(h) : 0 !== g ? e = au(g) : c || 0 != (c = d & ~a) && (e = au(c)), 0 === e ? 0 : 0 !== b && b !== e && 0 == (b & f) && ((f = e & -e) >= (c = b & -b) || 32 === f && 0 != (4194048 & c)) ? b : e
        }

        function aw(a, b) {
            return 0 == (a.pendingLanes & ~(a.suspendedLanes & ~a.pingedLanes) & b)
        }

        function ax() {
            var a = at;
            return 0 == (0x3c00000 & (at <<= 1)) && (at = 4194304), a
        }

        function ay(a) {
            for (var b = [], c = 0; 31 > c; c++) b.push(a);
            return b
        }

        function az(a, b) {
            a.pendingLanes |= b, 0x10000000 !== b && (a.suspendedLanes = 0, a.pingedLanes = 0, a.warmLanes = 0)
        }

        function aA(a, b, c) {
            a.pendingLanes |= b, a.suspendedLanes &= ~b;
            var d = 31 - ao(b);
            a.entangledLanes |= b, a.entanglements[d] = 0x40000000 | a.entanglements[d] | 261930 & c
        }

        function aB(a, b) {
            var c = a.entangledLanes |= b;
            for (a = a.entanglements; c;) {
                var d = 31 - ao(c),
                    e = 1 << d;
                e & b | a[d] & b && (a[d] |= b), c &= ~e
            }
        }

        function aC(a, b) {
            var c = b & -b;
            return 0 != ((c = 0 != (42 & c) ? 1 : aD(c)) & (a.suspendedLanes | b)) ? 0 : c
        }

        function aD(a) {
            switch (a) {
                case 2:
                    a = 1;
                    break;
                case 8:
                    a = 4;
                    break;
                case 32:
                    a = 16;
                    break;
                case 256:
                case 512:
                case 1024:
                case 2048:
                case 4096:
                case 8192:
                case 16384:
                case 32768:
                case 65536:
                case 131072:
                case 262144:
                case 524288:
                case 1048576:
                case 2097152:
                case 4194304:
                case 8388608:
                case 0x1000000:
                case 0x2000000:
                    a = 128;
                    break;
                case 0x10000000:
                    a = 0x8000000;
                    break;
                default:
                    a = 0
            }
            return a
        }

        function aE(a) {
            return 2 < (a &= -a) ? 8 < a ? 0 != (0x7ffffff & a) ? 32 : 0x10000000 : 8 : 2
        }

        function aF() {
            var a = J.p;
            return 0 !== a ? a : void 0 === (a = window.event) ? 32 : kp(a.type)
        }

        function aG(a, b) {
            var c = J.p;
            try {
                return J.p = a, b()
            } finally {
                J.p = c
            }
        }
        var aH = Math.random().toString(36).slice(2),
            aI = "__reactFiber$" + aH,
            aJ = "__reactProps$" + aH,
            aK = "__reactContainer$" + aH,
            aL = "__reactEvents$" + aH,
            aM = "__reactListeners$" + aH,
            aN = "__reactHandles$" + aH,
            aO = "__reactResources$" + aH,
            aP = "__reactMarker$" + aH;

        function aQ(a) {
            delete a[aI], delete a[aJ], delete a[aL], delete a[aM], delete a[aN]
        }

        function aR(a) {
            var b = a[aI];
            if (b) return b;
            for (var c = a.parentNode; c;) {
                if (b = c[aK] || c[aI]) {
                    if (c = b.alternate, null !== b.child || null !== c && null !== c.child)
                        for (a = jK(a); null !== a;) {
                            if (c = a[aI]) return c;
                            a = jK(a)
                        }
                    return b
                }
                c = (a = c).parentNode
            }
            return null
        }

        function aS(a) {
            if (a = a[aI] || a[aK]) {
                var b = a.tag;
                if (5 === b || 6 === b || 13 === b || 31 === b || 26 === b || 27 === b || 3 === b) return a
            }
            return null
        }

        function aT(a) {
            var b = a.tag;
            if (5 === b || 26 === b || 27 === b || 6 === b) return a.stateNode;
            throw Error(i(33))
        }

        function aU(a) {
            var b = a[aO];
            return b || (b = a[aO] = {
                hoistableStyles: new Map,
                hoistableScripts: new Map
            }), b
        }

        function aV(a) {
            a[aP] = !0
        }
        var aW = new Set,
            aX = {};

        function aY(a, b) {
            aZ(a, b), aZ(a + "Capture", b)
        }

        function aZ(a, b) {
            for (aX[a] = b, a = 0; a < b.length; a++) aW.add(b[a])
        }
        var a$ = RegExp("^[:A-Z_a-z\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02FF\\u0370-\\u037D\\u037F-\\u1FFF\\u200C-\\u200D\\u2070-\\u218F\\u2C00-\\u2FEF\\u3001-\\uD7FF\\uF900-\\uFDCF\\uFDF0-\\uFFFD][:A-Z_a-z\\u00C0-\\u00D6\\u00D8-\\u00F6\\u00F8-\\u02FF\\u0370-\\u037D\\u037F-\\u1FFF\\u200C-\\u200D\\u2070-\\u218F\\u2C00-\\u2FEF\\u3001-\\uD7FF\\uF900-\\uFDCF\\uFDF0-\\uFFFD\\-.0-9\\u00B7\\u0300-\\u036F\\u203F-\\u2040]*$"),
            a_ = {},
            a0 = {};

        function a1(a, b, c) {
            if (aa.call(a0, b) || !aa.call(a_, b) && (a$.test(b) ? a0[b] = !0 : (a_[b] = !0, !1)))
                if (null === c) a.removeAttribute(b);
                else {
                    switch (typeof c) {
                        case "undefined":
                        case "function":
                        case "symbol":
                            a.removeAttribute(b);
                            return;
                        case "boolean":
                            var d = b.toLowerCase().slice(0, 5);
                            if ("data-" !== d && "aria-" !== d) return void a.removeAttribute(b)
                    }
                    a.setAttribute(b, "" + c)
                }
        }

        function a2(a, b, c) {
            if (null === c) a.removeAttribute(b);
            else {
                switch (typeof c) {
                    case "undefined":
                    case "function":
                    case "symbol":
                    case "boolean":
                        a.removeAttribute(b);
                        return
                }
                a.setAttribute(b, "" + c)
            }
        }

        function a3(a, b, c, d) {
            if (null === d) a.removeAttribute(c);
            else {
                switch (typeof d) {
                    case "undefined":
                    case "function":
                    case "symbol":
                    case "boolean":
                        a.removeAttribute(c);
                        return
                }
                a.setAttributeNS(b, c, "" + d)
            }
        }

        function a4(a) {
            switch (typeof a) {
                case "bigint":
                case "boolean":
                case "number":
                case "string":
                case "undefined":
                case "object":
                    return a;
                default:
                    return ""
            }
        }

        function a5(a) {
            var b = a.type;
            return (a = a.nodeName) && "input" === a.toLowerCase() && ("checkbox" === b || "radio" === b)
        }

        function a6(a) {
            if (!a._valueTracker) {
                var b = a5(a) ? "checked" : "value";
                a._valueTracker = function(a, b, c) {
                    var d = Object.getOwnPropertyDescriptor(a.constructor.prototype, b);
                    if (!a.hasOwnProperty(b) && void 0 !== d && "function" == typeof d.get && "function" == typeof d.set) {
                        var e = d.get,
                            f = d.set;
                        return Object.defineProperty(a, b, {
                            configurable: !0,
                            get: function() {
                                return e.call(this)
                            },
                            set: function(a) {
                                c = "" + a, f.call(this, a)
                            }
                        }), Object.defineProperty(a, b, {
                            enumerable: d.enumerable
                        }), {
                            getValue: function() {
                                return c
                            },
                            setValue: function(a) {
                                c = "" + a
                            },
                            stopTracking: function() {
                                a._valueTracker = null, delete a[b]
                            }
                        }
                    }
                }(a, b, "" + a[b])
            }
        }

        function a7(a) {
            if (!a) return !1;
            var b = a._valueTracker;
            if (!b) return !0;
            var c = b.getValue(),
                d = "";
            return a && (d = a5(a) ? a.checked ? "true" : "false" : a.value), (a = d) !== c && (b.setValue(a), !0)
        }

        function a8(a) {
            if (void 0 === (a = a || ("u" > typeof document ? document : void 0))) return null;
            try {
                return a.activeElement || a.body
            } catch (b) {
                return a.body
            }
        }
        var a9 = /[\n"\\]/g;

        function ba(a) {
            return a.replace(a9, function(a) {
                return "\\" + a.charCodeAt(0).toString(16) + " "
            })
        }

        function bb(a, b, c, d, e, f, g, h) {
            a.name = "", null != g && "function" != typeof g && "symbol" != typeof g && "boolean" != typeof g ? a.type = g : a.removeAttribute("type"), null != b ? "number" === g ? (0 === b && "" === a.value || a.value != b) && (a.value = "" + a4(b)) : a.value !== "" + a4(b) && (a.value = "" + a4(b)) : "submit" !== g && "reset" !== g || a.removeAttribute("value"), null != b ? bd(a, g, a4(b)) : null != c ? bd(a, g, a4(c)) : null != d && a.removeAttribute("value"), null == e && null != f && (a.defaultChecked = !!f), null != e && (a.checked = e && "function" != typeof e && "symbol" != typeof e), null != h && "function" != typeof h && "symbol" != typeof h && "boolean" != typeof h ? a.name = "" + a4(h) : a.removeAttribute("name")
        }

        function bc(a, b, c, d, e, f, g, h) {
            if (null != f && "function" != typeof f && "symbol" != typeof f && "boolean" != typeof f && (a.type = f), null != b || null != c) {
                if (("submit" === f || "reset" === f) && null == b) return void a6(a);
                c = null != c ? "" + a4(c) : "", b = null != b ? "" + a4(b) : c, h || b === a.value || (a.value = b), a.defaultValue = b
            }
            d = "function" != typeof(d = null != d ? d : e) && "symbol" != typeof d && !!d, a.checked = h ? a.checked : !!d, a.defaultChecked = !!d, null != g && "function" != typeof g && "symbol" != typeof g && "boolean" != typeof g && (a.name = g), a6(a)
        }

        function bd(a, b, c) {
            "number" === b && a8(a.ownerDocument) === a || a.defaultValue === "" + c || (a.defaultValue = "" + c)
        }

        function be(a, b, c, d) {
            if (a = a.options, b) {
                b = {};
                for (var e = 0; e < c.length; e++) b["$" + c[e]] = !0;
                for (c = 0; c < a.length; c++) e = b.hasOwnProperty("$" + a[c].value), a[c].selected !== e && (a[c].selected = e), e && d && (a[c].defaultSelected = !0)
            } else {
                for (c = "" + a4(c), b = null, e = 0; e < a.length; e++) {
                    if (a[e].value === c) {
                        a[e].selected = !0, d && (a[e].defaultSelected = !0);
                        return
                    }
                    null !== b || a[e].disabled || (b = a[e])
                }
                null !== b && (b.selected = !0)
            }
        }

        function bf(a, b, c) {
            if (null != b && ((b = "" + a4(b)) !== a.value && (a.value = b), null == c)) {
                a.defaultValue !== b && (a.defaultValue = b);
                return
            }
            a.defaultValue = null != c ? "" + a4(c) : ""
        }

        function bg(a, b, c, d) {
            if (null == b) {
                if (null != d) {
                    if (null != c) throw Error(i(92));
                    if (H(d)) {
                        if (1 < d.length) throw Error(i(93));
                        d = d[0]
                    }
                    c = d
                }
                null == c && (c = ""), b = c
            }
            a.defaultValue = c = a4(b), (d = a.textContent) === c && "" !== d && null !== d && (a.value = d), a6(a)
        }

        function bh(a, b) {
            if (b) {
                var c = a.firstChild;
                if (c && c === a.lastChild && 3 === c.nodeType) {
                    c.nodeValue = b;
                    return
                }
            }
            a.textContent = b
        }
        var bi = new Set("animationIterationCount aspectRatio borderImageOutset borderImageSlice borderImageWidth boxFlex boxFlexGroup boxOrdinalGroup columnCount columns flex flexGrow flexPositive flexShrink flexNegative flexOrder gridArea gridRow gridRowEnd gridRowSpan gridRowStart gridColumn gridColumnEnd gridColumnSpan gridColumnStart fontWeight lineClamp lineHeight opacity order orphans scale tabSize widows zIndex zoom fillOpacity floodOpacity stopOpacity strokeDasharray strokeDashoffset strokeMiterlimit strokeOpacity strokeWidth MozAnimationIterationCount MozBoxFlex MozBoxFlexGroup MozLineClamp msAnimationIterationCount msFlex msZoom msFlexGrow msFlexNegative msFlexOrder msFlexPositive msFlexShrink msGridColumn msGridColumnSpan msGridRow msGridRowSpan WebkitAnimationIterationCount WebkitBoxFlex WebKitBoxFlexGroup WebkitBoxOrdinalGroup WebkitColumnCount WebkitColumns WebkitFlex WebkitFlexGrow WebkitFlexPositive WebkitFlexShrink WebkitLineClamp".split(" "));

        function bj(a, b, c) {
            var d = 0 === b.indexOf("--");
            null == c || "boolean" == typeof c || "" === c ? d ? a.setProperty(b, "") : "float" === b ? a.cssFloat = "" : a[b] = "" : d ? a.setProperty(b, c) : "number" != typeof c || 0 === c || bi.has(b) ? "float" === b ? a.cssFloat = c : a[b] = ("" + c).trim() : a[b] = c + "px"
        }

        function bk(a, b, c) {
            if (null != b && "object" != typeof b) throw Error(i(62));
            if (a = a.style, null != c) {
                for (var d in c) !c.hasOwnProperty(d) || null != b && b.hasOwnProperty(d) || (0 === d.indexOf("--") ? a.setProperty(d, "") : "float" === d ? a.cssFloat = "" : a[d] = "");
                for (var e in b) d = b[e], b.hasOwnProperty(e) && c[e] !== d && bj(a, e, d)
            } else
                for (var f in b) b.hasOwnProperty(f) && bj(a, f, b[f])
        }

        function bl(a) {
            if (-1 === a.indexOf("-")) return !1;
            switch (a) {
                case "annotation-xml":
                case "color-profile":
                case "font-face":
                case "font-face-src":
                case "font-face-uri":
                case "font-face-format":
                case "font-face-name":
                case "missing-glyph":
                    return !1;
                default:
                    return !0
            }
        }
        var bm = new Map([
                ["acceptCharset", "accept-charset"],
                ["htmlFor", "for"],
                ["httpEquiv", "http-equiv"],
                ["crossOrigin", "crossorigin"],
                ["accentHeight", "accent-height"],
                ["alignmentBaseline", "alignment-baseline"],
                ["arabicForm", "arabic-form"],
                ["baselineShift", "baseline-shift"],
                ["capHeight", "cap-height"],
                ["clipPath", "clip-path"],
                ["clipRule", "clip-rule"],
                ["colorInterpolation", "color-interpolation"],
                ["colorInterpolationFilters", "color-interpolation-filters"],
                ["colorProfile", "color-profile"],
                ["colorRendering", "color-rendering"],
                ["dominantBaseline", "dominant-baseline"],
                ["enableBackground", "enable-background"],
                ["fillOpacity", "fill-opacity"],
                ["fillRule", "fill-rule"],
                ["floodColor", "flood-color"],
                ["floodOpacity", "flood-opacity"],
                ["fontFamily", "font-family"],
                ["fontSize", "font-size"],
                ["fontSizeAdjust", "font-size-adjust"],
                ["fontStretch", "font-stretch"],
                ["fontStyle", "font-style"],
                ["fontVariant", "font-variant"],
                ["fontWeight", "font-weight"],
                ["glyphName", "glyph-name"],
                ["glyphOrientationHorizontal", "glyph-orientation-horizontal"],
                ["glyphOrientationVertical", "glyph-orientation-vertical"],
                ["horizAdvX", "horiz-adv-x"],
                ["horizOriginX", "horiz-origin-x"],
                ["imageRendering", "image-rendering"],
                ["letterSpacing", "letter-spacing"],
                ["lightingColor", "lighting-color"],
                ["markerEnd", "marker-end"],
                ["markerMid", "marker-mid"],
                ["markerStart", "marker-start"],
                ["overlinePosition", "overline-position"],
                ["overlineThickness", "overline-thickness"],
                ["paintOrder", "paint-order"],
                ["panose-1", "panose-1"],
                ["pointerEvents", "pointer-events"],
                ["renderingIntent", "rendering-intent"],
                ["shapeRendering", "shape-rendering"],
                ["stopColor", "stop-color"],
                ["stopOpacity", "stop-opacity"],
                ["strikethroughPosition", "strikethrough-position"],
                ["strikethroughThickness", "strikethrough-thickness"],
                ["strokeDasharray", "stroke-dasharray"],
                ["strokeDashoffset", "stroke-dashoffset"],
                ["strokeLinecap", "stroke-linecap"],
                ["strokeLinejoin", "stroke-linejoin"],
                ["strokeMiterlimit", "stroke-miterlimit"],
                ["strokeOpacity", "stroke-opacity"],
                ["strokeWidth", "stroke-width"],
                ["textAnchor", "text-anchor"],
                ["textDecoration", "text-decoration"],
                ["textRendering", "text-rendering"],
                ["transformOrigin", "transform-origin"],
                ["underlinePosition", "underline-position"],
                ["underlineThickness", "underline-thickness"],
                ["unicodeBidi", "unicode-bidi"],
                ["unicodeRange", "unicode-range"],
                ["unitsPerEm", "units-per-em"],
                ["vAlphabetic", "v-alphabetic"],
                ["vHanging", "v-hanging"],
                ["vIdeographic", "v-ideographic"],
                ["vMathematical", "v-mathematical"],
                ["vectorEffect", "vector-effect"],
                ["vertAdvY", "vert-adv-y"],
                ["vertOriginX", "vert-origin-x"],
                ["vertOriginY", "vert-origin-y"],
                ["wordSpacing", "word-spacing"],
                ["writingMode", "writing-mode"],
                ["xmlnsXlink", "xmlns:xlink"],
                ["xHeight", "x-height"]
            ]),
            bn = /^[\u0000-\u001F ]*j[\r\n\t]*a[\r\n\t]*v[\r\n\t]*a[\r\n\t]*s[\r\n\t]*c[\r\n\t]*r[\r\n\t]*i[\r\n\t]*p[\r\n\t]*t[\r\n\t]*:/i;

        function bo(a) {
            return bn.test("" + a) ? "javascript:throw new Error('React has blocked a javascript: URL as a security precaution.')" : a
        }

        function bp() {}
        var bq = null;

        function br(a) {
            return (a = a.target || a.srcElement || window).correspondingUseElement && (a = a.correspondingUseElement), 3 === a.nodeType ? a.parentNode : a
        }
        var bs = null,
            bt = null;

        function bu(a) {
            var b = aS(a);
            if (b && (a = b.stateNode)) {
                var c = a[aJ] || null;
                switch (a = b.stateNode, b.type) {
                    case "input":
                        if (bb(a, c.value, c.defaultValue, c.defaultValue, c.checked, c.defaultChecked, c.type, c.name), b = c.name, "radio" === c.type && null != b) {
                            for (c = a; c.parentNode;) c = c.parentNode;
                            for (c = c.querySelectorAll('input[name="' + ba("" + b) + '"][type="radio"]'), b = 0; b < c.length; b++) {
                                var d = c[b];
                                if (d !== a && d.form === a.form) {
                                    var e = d[aJ] || null;
                                    if (!e) throw Error(i(90));
                                    bb(d, e.value, e.defaultValue, e.defaultValue, e.checked, e.defaultChecked, e.type, e.name)
                                }
                            }
                            for (b = 0; b < c.length; b++)(d = c[b]).form === a.form && a7(d)
                        }
                        break;
                    case "textarea":
                        bf(a, c.value, c.defaultValue);
                        break;
                    case "select":
                        null != (b = c.value) && be(a, !!c.multiple, b, !1)
                }
            }
        }
        var bv = !1;

        function bw(a, b, c) {
            if (bv) return a(b, c);
            bv = !0;
            try {
                return a(b)
            } finally {
                if (bv = !1, (null !== bs || null !== bt) && (ik(), bs && (b = bs, a = bt, bt = bs = null, bu(b), a)))
                    for (b = 0; b < a.length; b++) bu(a[b])
            }
        }

        function bx(a, b) {
            var c = a.stateNode;
            if (null === c) return null;
            var d = c[aJ] || null;
            if (null === d) return null;
            switch (c = d[b], b) {
                case "onClick":
                case "onClickCapture":
                case "onDoubleClick":
                case "onDoubleClickCapture":
                case "onMouseDown":
                case "onMouseDownCapture":
                case "onMouseMove":
                case "onMouseMoveCapture":
                case "onMouseUp":
                case "onMouseUpCapture":
                case "onMouseEnter":
                    (d = !d.disabled) || (d = "button" !== (a = a.type) && "input" !== a && "select" !== a && "textarea" !== a), a = !d;
                    break;
                default:
                    a = !1
            }
            if (a) return null;
            if (c && "function" != typeof c) throw Error(i(231, b, typeof c));
            return c
        }
        var by = "u" > typeof window && void 0 !== window.document && void 0 !== window.document.createElement,
            bz = !1;
        if (by) try {
            var bA = {};
            Object.defineProperty(bA, "passive", {
                get: function() {
                    bz = !0
                }
            }), window.addEventListener("test", bA, bA), window.removeEventListener("test", bA, bA)
        } catch (a) {
            bz = !1
        }
        var bB = null,
            bC = null,
            bD = null;

        function bE() {
            if (bD) return bD;
            var a, b, c = bC,
                d = c.length,
                e = "value" in bB ? bB.value : bB.textContent,
                f = e.length;
            for (a = 0; a < d && c[a] === e[a]; a++);
            var g = d - a;
            for (b = 1; b <= g && c[d - b] === e[f - b]; b++);
            return bD = e.slice(a, 1 < b ? 1 - b : void 0)
        }

        function bF(a) {
            var b = a.keyCode;
            return "charCode" in a ? 0 === (a = a.charCode) && 13 === b && (a = 13) : a = b, 10 === a && (a = 13), 32 <= a || 13 === a ? a : 0
        }

        function bG() {
            return !0
        }

        function bH() {
            return !1
        }

        function bI(a) {
            function b(b, c, d, e, f) {
                for (var g in this._reactName = b, this._targetInst = d, this.type = c, this.nativeEvent = e, this.target = f, this.currentTarget = null, a) a.hasOwnProperty(g) && (b = a[g], this[g] = b ? b(e) : e[g]);
                return this.isDefaultPrevented = (null != e.defaultPrevented ? e.defaultPrevented : !1 === e.returnValue) ? bG : bH, this.isPropagationStopped = bH, this
            }
            return o(b.prototype, {
                preventDefault: function() {
                    this.defaultPrevented = !0;
                    var a = this.nativeEvent;
                    a && (a.preventDefault ? a.preventDefault() : "unknown" != typeof a.returnValue && (a.returnValue = !1), this.isDefaultPrevented = bG)
                },
                stopPropagation: function() {
                    var a = this.nativeEvent;
                    a && (a.stopPropagation ? a.stopPropagation() : "unknown" != typeof a.cancelBubble && (a.cancelBubble = !0), this.isPropagationStopped = bG)
                },
                persist: function() {},
                isPersistent: bG
            }), b
        }
        var bJ, bK, bL, bM, bN, bO = {
                eventPhase: 0,
                bubbles: 0,
                cancelable: 0,
                timeStamp: function(a) {
                    return a.timeStamp || Date.now()
                },
                defaultPrevented: 0,
                isTrusted: 0
            },
            bP = bI(bO),
            bQ = o({}, bO, {
                view: 0,
                detail: 0
            }),
            bR = bI(bQ),
            bS = o({}, bQ, {
                screenX: 0,
                screenY: 0,
                clientX: 0,
                clientY: 0,
                pageX: 0,
                pageY: 0,
                ctrlKey: 0,
                shiftKey: 0,
                altKey: 0,
                metaKey: 0,
                getModifierState: b1,
                button: 0,
                buttons: 0,
                relatedTarget: function(a) {
                    return void 0 === a.relatedTarget ? a.fromElement === a.srcElement ? a.toElement : a.fromElement : a.relatedTarget
                },
                movementX: function(a) {
                    return "movementX" in a ? a.movementX : (a !== bN && (bN && "mousemove" === a.type ? (bL = a.screenX - bN.screenX, bM = a.screenY - bN.screenY) : bM = bL = 0, bN = a), bL)
                },
                movementY: function(a) {
                    return "movementY" in a ? a.movementY : bM
                }
            }),
            bT = bI(bS),
            bU = bI(o({}, bS, {
                dataTransfer: 0
            })),
            bV = bI(o({}, bQ, {
                relatedTarget: 0
            })),
            bW = bI(o({}, bO, {
                animationName: 0,
                elapsedTime: 0,
                pseudoElement: 0
            })),
            bX = bI(o({}, bO, {
                clipboardData: function(a) {
                    return "clipboardData" in a ? a.clipboardData : window.clipboardData
                }
            })),
            bY = bI(o({}, bO, {
                data: 0
            })),
            bZ = {
                Esc: "Escape",
                Spacebar: " ",
                Left: "ArrowLeft",
                Up: "ArrowUp",
                Right: "ArrowRight",
                Down: "ArrowDown",
                Del: "Delete",
                Win: "OS",
                Menu: "ContextMenu",
                Apps: "ContextMenu",
                Scroll: "ScrollLock",
                MozPrintableKey: "Unidentified"
            },
            b$ = {
                8: "Backspace",
                9: "Tab",
                12: "Clear",
                13: "Enter",
                16: "Shift",
                17: "Control",
                18: "Alt",
                19: "Pause",
                20: "CapsLock",
                27: "Escape",
                32: " ",
                33: "PageUp",
                34: "PageDown",
                35: "End",
                36: "Home",
                37: "ArrowLeft",
                38: "ArrowUp",
                39: "ArrowRight",
                40: "ArrowDown",
                45: "Insert",
                46: "Delete",
                112: "F1",
                113: "F2",
                114: "F3",
                115: "F4",
                116: "F5",
                117: "F6",
                118: "F7",
                119: "F8",
                120: "F9",
                121: "F10",
                122: "F11",
                123: "F12",
                144: "NumLock",
                145: "ScrollLock",
                224: "Meta"
            },
            b_ = {
                Alt: "altKey",
                Control: "ctrlKey",
                Meta: "metaKey",
                Shift: "shiftKey"
            };

        function b0(a) {
            var b = this.nativeEvent;
            return b.getModifierState ? b.getModifierState(a) : !!(a = b_[a]) && !!b[a]
        }

        function b1() {
            return b0
        }
        var b2 = bI(o({}, bQ, {
                key: function(a) {
                    if (a.key) {
                        var b = bZ[a.key] || a.key;
                        if ("Unidentified" !== b) return b
                    }
                    return "keypress" === a.type ? 13 === (a = bF(a)) ? "Enter" : String.fromCharCode(a) : "keydown" === a.type || "keyup" === a.type ? b$[a.keyCode] || "Unidentified" : ""
                },
                code: 0,
                location: 0,
                ctrlKey: 0,
                shiftKey: 0,
                altKey: 0,
                metaKey: 0,
                repeat: 0,
                locale: 0,
                getModifierState: b1,
                charCode: function(a) {
                    return "keypress" === a.type ? bF(a) : 0
                },
                keyCode: function(a) {
                    return "keydown" === a.type || "keyup" === a.type ? a.keyCode : 0
                },
                which: function(a) {
                    return "keypress" === a.type ? bF(a) : "keydown" === a.type || "keyup" === a.type ? a.keyCode : 0
                }
            })),
            b3 = bI(o({}, bS, {
                pointerId: 0,
                width: 0,
                height: 0,
                pressure: 0,
                tangentialPressure: 0,
                tiltX: 0,
                tiltY: 0,
                twist: 0,
                pointerType: 0,
                isPrimary: 0
            })),
            b4 = bI(o({}, bQ, {
                touches: 0,
                targetTouches: 0,
                changedTouches: 0,
                altKey: 0,
                metaKey: 0,
                ctrlKey: 0,
                shiftKey: 0,
                getModifierState: b1
            })),
            b5 = bI(o({}, bO, {
                propertyName: 0,
                elapsedTime: 0,
                pseudoElement: 0
            })),
            b6 = bI(o({}, bS, {
                deltaX: function(a) {
                    return "deltaX" in a ? a.deltaX : "wheelDeltaX" in a ? -a.wheelDeltaX : 0
                },
                deltaY: function(a) {
                    return "deltaY" in a ? a.deltaY : "wheelDeltaY" in a ? -a.wheelDeltaY : "wheelDelta" in a ? -a.wheelDelta : 0
                },
                deltaZ: 0,
                deltaMode: 0
            })),
            b7 = bI(o({}, bO, {
                newState: 0,
                oldState: 0
            })),
            b8 = [9, 13, 27, 32],
            b9 = by && "CompositionEvent" in window,
            ca = null;
        by && "documentMode" in document && (ca = document.documentMode);
        var cb = by && "TextEvent" in window && !ca,
            cc = by && (!b9 || ca && 8 < ca && 11 >= ca),
            cd = !1;

        function ce(a, b) {
            switch (a) {
                case "keyup":
                    return -1 !== b8.indexOf(b.keyCode);
                case "keydown":
                    return 229 !== b.keyCode;
                case "keypress":
                case "mousedown":
                case "focusout":
                    return !0;
                default:
                    return !1
            }
        }

        function cf(a) {
            return "object" == typeof(a = a.detail) && "data" in a ? a.data : null
        }
        var cg = !1,
            ch = {
                color: !0,
                date: !0,
                datetime: !0,
                "datetime-local": !0,
                email: !0,
                month: !0,
                number: !0,
                password: !0,
                range: !0,
                search: !0,
                tel: !0,
                text: !0,
                time: !0,
                url: !0,
                week: !0
            };

        function ci(a) {
            var b = a && a.nodeName && a.nodeName.toLowerCase();
            return "input" === b ? !!ch[a.type] : "textarea" === b
        }

        function cj(a, b, c, d) {
            bs ? bt ? bt.push(d) : bt = [d] : bs = d, 0 < (b = jd(b, "onChange")).length && (c = new bP("onChange", "change", null, c, d), a.push({
                event: c,
                listeners: b
            }))
        }
        var ck = null,
            cl = null;

        function cm(a) {
            i5(a, 0)
        }

        function cn(a) {
            if (a7(aT(a))) return a
        }

        function co(a, b) {
            if ("change" === a) return b
        }
        var cp = !1;
        if (by) {
            if (by) {
                var cq = "oninput" in document;
                if (!cq) {
                    var cr = document.createElement("div");
                    cr.setAttribute("oninput", "return;"), cq = "function" == typeof cr.oninput
                }
                d = cq
            } else d = !1;
            cp = d && (!document.documentMode || 9 < document.documentMode)
        }

        function cs() {
            ck && (ck.detachEvent("onpropertychange", ct), cl = ck = null)
        }

        function ct(a) {
            if ("value" === a.propertyName && cn(cl)) {
                var b = [];
                cj(b, cl, a, br(a)), bw(cm, b)
            }
        }

        function cu(a, b, c) {
            "focusin" === a ? (cs(), ck = b, cl = c, ck.attachEvent("onpropertychange", ct)) : "focusout" === a && cs()
        }

        function cv(a) {
            if ("selectionchange" === a || "keyup" === a || "keydown" === a) return cn(cl)
        }

        function cw(a, b) {
            if ("click" === a) return cn(b)
        }

        function cx(a, b) {
            if ("input" === a || "change" === a) return cn(b)
        }
        var cy = "function" == typeof Object.is ? Object.is : function(a, b) {
            return a === b && (0 !== a || 1 / a == 1 / b) || a != a && b != b
        };

        function cz(a, b) {
            if (cy(a, b)) return !0;
            if ("object" != typeof a || null === a || "object" != typeof b || null === b) return !1;
            var c = Object.keys(a),
                d = Object.keys(b);
            if (c.length !== d.length) return !1;
            for (d = 0; d < c.length; d++) {
                var e = c[d];
                if (!aa.call(b, e) || !cy(a[e], b[e])) return !1
            }
            return !0
        }

        function cA(a) {
            for (; a && a.firstChild;) a = a.firstChild;
            return a
        }

        function cB(a, b) {
            var c, d = cA(a);
            for (a = 0; d;) {
                if (3 === d.nodeType) {
                    if (c = a + d.textContent.length, a <= b && c >= b) return {
                        node: d,
                        offset: b - a
                    };
                    a = c
                }
                a: {
                    for (; d;) {
                        if (d.nextSibling) {
                            d = d.nextSibling;
                            break a
                        }
                        d = d.parentNode
                    }
                    d = void 0
                }
                d = cA(d)
            }
        }

        function cC(a) {
            a = null != a && null != a.ownerDocument && null != a.ownerDocument.defaultView ? a.ownerDocument.defaultView : window;
            for (var b = a8(a.document); b instanceof a.HTMLIFrameElement;) {
                try {
                    var c = "string" == typeof b.contentWindow.location.href
                } catch (a) {
                    c = !1
                }
                if (c) a = b.contentWindow;
                else break;
                b = a8(a.document)
            }
            return b
        }

        function cD(a) {
            var b = a && a.nodeName && a.nodeName.toLowerCase();
            return b && ("input" === b && ("text" === a.type || "search" === a.type || "tel" === a.type || "url" === a.type || "password" === a.type) || "textarea" === b || "true" === a.contentEditable)
        }
        var cE = by && "documentMode" in document && 11 >= document.documentMode,
            cF = null,
            cG = null,
            cH = null,
            cI = !1;

        function cJ(a, b, c) {
            var d = c.window === c ? c.document : 9 === c.nodeType ? c : c.ownerDocument;
            cI || null == cF || cF !== a8(d) || (d = "selectionStart" in (d = cF) && cD(d) ? {
                start: d.selectionStart,
                end: d.selectionEnd
            } : {
                anchorNode: (d = (d.ownerDocument && d.ownerDocument.defaultView || window).getSelection()).anchorNode,
                anchorOffset: d.anchorOffset,
                focusNode: d.focusNode,
                focusOffset: d.focusOffset
            }, cH && cz(cH, d) || (cH = d, 0 < (d = jd(cG, "onSelect")).length && (b = new bP("onSelect", "select", null, b, c), a.push({
                event: b,
                listeners: d
            }), b.target = cF)))
        }

        function cK(a, b) {
            var c = {};
            return c[a.toLowerCase()] = b.toLowerCase(), c["Webkit" + a] = "webkit" + b, c["Moz" + a] = "moz" + b, c
        }
        var cL = {
                animationend: cK("Animation", "AnimationEnd"),
                animationiteration: cK("Animation", "AnimationIteration"),
                animationstart: cK("Animation", "AnimationStart"),
                transitionrun: cK("Transition", "TransitionRun"),
                transitionstart: cK("Transition", "TransitionStart"),
                transitioncancel: cK("Transition", "TransitionCancel"),
                transitionend: cK("Transition", "TransitionEnd")
            },
            cM = {},
            cN = {};

        function cO(a) {
            if (cM[a]) return cM[a];
            if (!cL[a]) return a;
            var b, c = cL[a];
            for (b in c)
                if (c.hasOwnProperty(b) && b in cN) return cM[a] = c[b];
            return a
        }
        by && (cN = document.createElement("div").style, "AnimationEvent" in window || (delete cL.animationend.animation, delete cL.animationiteration.animation, delete cL.animationstart.animation), "TransitionEvent" in window || delete cL.transitionend.transition);
        var cP = cO("animationend"),
            cQ = cO("animationiteration"),
            cR = cO("animationstart"),
            cS = cO("transitionrun"),
            cT = cO("transitionstart"),
            cU = cO("transitioncancel"),
            cV = cO("transitionend"),
            cW = new Map,
            cX = "abort auxClick beforeToggle cancel canPlay canPlayThrough click close contextMenu copy cut drag dragEnd dragEnter dragExit dragLeave dragOver dragStart drop durationChange emptied encrypted ended error gotPointerCapture input invalid keyDown keyPress keyUp load loadedData loadedMetadata loadStart lostPointerCapture mouseDown mouseMove mouseOut mouseOver mouseUp paste pause play playing pointerCancel pointerDown pointerMove pointerOut pointerOver pointerUp progress rateChange reset resize seeked seeking stalled submit suspend timeUpdate touchCancel touchEnd touchStart volumeChange scroll toggle touchMove waiting wheel".split(" ");

        function cY(a, b) {
            cW.set(a, b), aY(b, [a])
        }
        cX.push("scrollEnd");
        var cZ = "function" == typeof reportError ? reportError : function(a) {
                if ("object" == typeof window && "function" == typeof window.ErrorEvent) {
                    var b = new window.ErrorEvent("error", {
                        bubbles: !0,
                        cancelable: !0,
                        message: "object" == typeof a && null !== a && "string" == typeof a.message ? String(a.message) : String(a),
                        error: a
                    });
                    if (!window.dispatchEvent(b)) return
                } else if ("object" == typeof e.default && "function" == typeof e.default.emit) return void e.default.emit("uncaughtException", a);
                console.error(a)
            },
            c$ = [],
            c_ = 0,
            c0 = 0;

        function c1() {
            for (var a = c_, b = c0 = c_ = 0; b < a;) {
                var c = c$[b];
                c$[b++] = null;
                var d = c$[b];
                c$[b++] = null;
                var e = c$[b];
                c$[b++] = null;
                var f = c$[b];
                if (c$[b++] = null, null !== d && null !== e) {
                    var g = d.pending;
                    null === g ? e.next = e : (e.next = g.next, g.next = e), d.pending = e
                }
                0 !== f && c5(c, e, f)
            }
        }

        function c2(a, b, c, d) {
            c$[c_++] = a, c$[c_++] = b, c$[c_++] = c, c$[c_++] = d, c0 |= d, a.lanes |= d, null !== (a = a.alternate) && (a.lanes |= d)
        }

        function c3(a, b, c, d) {
            return c2(a, b, c, d), c6(a)
        }

        function c4(a, b) {
            return c2(a, null, null, b), c6(a)
        }

        function c5(a, b, c) {
            a.lanes |= c;
            var d = a.alternate;
            null !== d && (d.lanes |= c);
            for (var e = !1, f = a.return; null !== f;) f.childLanes |= c, null !== (d = f.alternate) && (d.childLanes |= c), 22 === f.tag && (null === (a = f.stateNode) || 1 & a._visibility || (e = !0)), a = f, f = f.return;
            return 3 === a.tag ? (f = a.stateNode, e && null !== b && (e = 31 - ao(c), null === (d = (a = f.hiddenUpdates)[e]) ? a[e] = [b] : d.push(b), b.lane = 0x20000000 | c), f) : null
        }

        function c6(a) {
            if (50 < ib) throw ib = 0, ic = null, Error(i(185));
            for (var b = a.return; null !== b;) b = (a = b).return;
            return 3 === a.tag ? a.stateNode : null
        }
        var c7 = {};

        function c8(a, b, c, d) {
            this.tag = a, this.key = c, this.sibling = this.child = this.return = this.stateNode = this.type = this.elementType = null, this.index = 0, this.refCleanup = this.ref = null, this.pendingProps = b, this.dependencies = this.memoizedState = this.updateQueue = this.memoizedProps = null, this.mode = d, this.subtreeFlags = this.flags = 0, this.deletions = null, this.childLanes = this.lanes = 0, this.alternate = null
        }

        function c9(a, b, c, d) {
            return new c8(a, b, c, d)
        }

        function da(a) {
            return !(!(a = a.prototype) || !a.isReactComponent)
        }

        function db(a, b) {
            var c = a.alternate;
            return null === c ? ((c = c9(a.tag, b, a.key, a.mode)).elementType = a.elementType, c.type = a.type, c.stateNode = a.stateNode, c.alternate = a, a.alternate = c) : (c.pendingProps = b, c.type = a.type, c.flags = 0, c.subtreeFlags = 0, c.deletions = null), c.flags = 0x3e00000 & a.flags, c.childLanes = a.childLanes, c.lanes = a.lanes, c.child = a.child, c.memoizedProps = a.memoizedProps, c.memoizedState = a.memoizedState, c.updateQueue = a.updateQueue, b = a.dependencies, c.dependencies = null === b ? null : {
                lanes: b.lanes,
                firstContext: b.firstContext
            }, c.sibling = a.sibling, c.index = a.index, c.ref = a.ref, c.refCleanup = a.refCleanup, c
        }

        function dc(a, b) {
            a.flags &= 0x3e00002;
            var c = a.alternate;
            return null === c ? (a.childLanes = 0, a.lanes = b, a.child = null, a.subtreeFlags = 0, a.memoizedProps = null, a.memoizedState = null, a.updateQueue = null, a.dependencies = null, a.stateNode = null) : (a.childLanes = c.childLanes, a.lanes = c.lanes, a.child = c.child, a.subtreeFlags = 0, a.deletions = null, a.memoizedProps = c.memoizedProps, a.memoizedState = c.memoizedState, a.updateQueue = c.updateQueue, a.type = c.type, a.dependencies = null === (b = c.dependencies) ? null : {
                lanes: b.lanes,
                firstContext: b.firstContext
            }), a
        }

        function dd(a, b, c, d, e, f) {
            var g = 0;
            if (d = a, "function" == typeof a) da(a) && (g = 1);
            else if ("string" == typeof a) g = ! function(a, b, c) {
                if (1 === c || null != b.itemProp) return !1;
                switch (a) {
                    case "meta":
                    case "title":
                        return !0;
                    case "style":
                        if ("string" != typeof b.precedence || "string" != typeof b.href || "" === b.href) break;
                        return !0;
                    case "link":
                        if ("string" != typeof b.rel || "string" != typeof b.href || "" === b.href || b.onLoad || b.onError) break;
                        if ("stylesheet" === b.rel) return a = b.disabled, "string" == typeof b.precedence && null == a;
                        return !0;
                    case "script":
                        if (b.async && "function" != typeof b.async && "symbol" != typeof b.async && !b.onLoad && !b.onError && b.src && "string" == typeof b.src) return !0
                }
                return !1
            }(a, c, Q.current) ? "html" === a || "head" === a || "body" === a ? 27 : 5 : 26;
            else a: switch (a) {
                case C:
                    return (a = c9(31, c, b, e)).elementType = C, a.lanes = f, a;
                case s:
                    return de(c.children, e, f, b);
                case t:
                    g = 8, e |= 24;
                    break;
                case u:
                    return (a = c9(12, c, b, 2 | e)).elementType = u, a.lanes = f, a;
                case y:
                    return (a = c9(13, c, b, e)).elementType = y, a.lanes = f, a;
                case z:
                    return (a = c9(19, c, b, e)).elementType = z, a.lanes = f, a;
                default:
                    if ("object" == typeof a && null !== a) switch (a.$$typeof) {
                        case w:
                            g = 10;
                            break a;
                        case v:
                            g = 9;
                            break a;
                        case x:
                            g = 11;
                            break a;
                        case A:
                            g = 14;
                            break a;
                        case B:
                            g = 16, d = null;
                            break a
                    }
                    g = 29, c = Error(i(130, null === a ? "null" : typeof a, "")), d = null
            }
            return (b = c9(g, c, b, e)).elementType = a, b.type = d, b.lanes = f, b
        }

        function de(a, b, c, d) {
            return (a = c9(7, a, d, b)).lanes = c, a
        }

        function df(a, b, c) {
            return (a = c9(6, a, null, b)).lanes = c, a
        }

        function dg(a) {
            var b = c9(18, null, null, 0);
            return b.stateNode = a, b
        }

        function dh(a, b, c) {
            return (b = c9(4, null !== a.children ? a.children : [], a.key, b)).lanes = c, b.stateNode = {
                containerInfo: a.containerInfo,
                pendingChildren: null,
                implementation: a.implementation
            }, b
        }
        var di = new WeakMap;

        function dj(a, b) {
            if ("object" == typeof a && null !== a) {
                var c = di.get(a);
                return void 0 !== c ? c : (b = {
                    value: a,
                    source: b,
                    stack: _(b)
                }, di.set(a, b), b)
            }
            return {
                value: a,
                source: b,
                stack: _(b)
            }
        }
        var dk = [],
            dl = 0,
            dm = null,
            dn = 0,
            dp = [],
            dq = 0,
            dr = null,
            ds = 1,
            dt = "";

        function du(a, b) {
            dk[dl++] = dn, dk[dl++] = dm, dm = a, dn = b
        }

        function dv(a, b, c) {
            dp[dq++] = ds, dp[dq++] = dt, dp[dq++] = dr, dr = a;
            var d = ds;
            a = dt;
            var e = 32 - ao(d) - 1;
            d &= ~(1 << e), c += 1;
            var f = 32 - ao(b) + e;
            if (30 < f) {
                var g = e - e % 5;
                f = (d & (1 << g) - 1).toString(32), d >>= g, e -= g, ds = 1 << 32 - ao(b) + e | c << e | d, dt = f + a
            } else ds = 1 << f | c << e | d, dt = a
        }

        function dw(a) {
            null !== a.return && (du(a, 1), dv(a, 1, 0))
        }

        function dx(a) {
            for (; a === dm;) dm = dk[--dl], dk[dl] = null, dn = dk[--dl], dk[dl] = null;
            for (; a === dr;) dr = dp[--dq], dp[dq] = null, dt = dp[--dq], dp[dq] = null, ds = dp[--dq], dp[dq] = null
        }

        function dy(a, b) {
            dp[dq++] = ds, dp[dq++] = dt, dp[dq++] = dr, ds = b.id, dt = b.overflow, dr = a
        }
        var dz = null,
            dA = null,
            dB = !1,
            dC = null,
            dD = !1,
            dE = Error(i(519));

        function dF(a) {
            var b = Error(i(418, 1 < arguments.length && void 0 !== arguments[1] && arguments[1] ? "text" : "HTML", ""));
            throw dL(dj(b, a)), dE
        }

        function dG(a) {
            var b = a.stateNode,
                c = a.type,
                d = a.memoizedProps;
            switch (b[aI] = a, b[aJ] = d, c) {
                case "dialog":
                    i6("cancel", b), i6("close", b);
                    break;
                case "iframe":
                case "object":
                case "embed":
                    i6("load", b);
                    break;
                case "video":
                case "audio":
                    for (c = 0; c < i3.length; c++) i6(i3[c], b);
                    break;
                case "source":
                    i6("error", b);
                    break;
                case "img":
                case "image":
                case "link":
                    i6("error", b), i6("load", b);
                    break;
                case "details":
                    i6("toggle", b);
                    break;
                case "input":
                    i6("invalid", b), bc(b, d.value, d.defaultValue, d.checked, d.defaultChecked, d.type, d.name, !0);
                    break;
                case "select":
                    i6("invalid", b);
                    break;
                case "textarea":
                    i6("invalid", b), bg(b, d.value, d.defaultValue, d.children)
            }
            "string" != typeof(c = d.children) && "number" != typeof c && "bigint" != typeof c || b.textContent === "" + c || !0 === d.suppressHydrationWarning || jj(b.textContent, c) ? (null != d.popover && (i6("beforetoggle", b), i6("toggle", b)), null != d.onScroll && i6("scroll", b), null != d.onScrollEnd && i6("scrollend", b), null != d.onClick && (b.onclick = bp), b = !0) : b = !1, b || dF(a, !0)
        }

        function dH(a) {
            for (dz = a.return; dz;) switch (dz.tag) {
                case 5:
                case 31:
                case 13:
                    dD = !1;
                    return;
                case 27:
                case 3:
                    dD = !0;
                    return;
                default:
                    dz = dz.return
            }
        }

        function dI(a) {
            if (a !== dz) return !1;
            if (!dB) return dH(a), dB = !0, !1;
            var b, c = a.tag;
            if ((b = 3 !== c && 27 !== c) && ((b = 5 === c) && (b = "form" === (b = a.type) || "button" === b || jt(a.type, a.memoizedProps)), b = !b), b && dA && dF(a), dH(a), 13 === c) {
                if (!(a = null !== (a = a.memoizedState) ? a.dehydrated : null)) throw Error(i(317));
                dA = jJ(a)
            } else if (31 === c) {
                if (!(a = null !== (a = a.memoizedState) ? a.dehydrated : null)) throw Error(i(317));
                dA = jJ(a)
            } else 27 === c ? (c = dA, jA(a.type) ? (a = jI, jI = null, dA = a) : dA = c) : dA = dz ? jH(a.stateNode.nextSibling) : null;
            return !0
        }

        function dJ() {
            dA = dz = null, dB = !1
        }

        function dK() {
            var a = dC;
            return null !== a && (null === hZ ? hZ = a : hZ.push.apply(hZ, a), dC = null), a
        }

        function dL(a) {
            null === dC ? dC = [a] : dC.push(a)
        }
        var dM = N(null),
            dN = null,
            dO = null;

        function dP(a, b, c) {
            P(dM, b._currentValue), b._currentValue = c
        }

        function dQ(a) {
            a._currentValue = dM.current, O(dM)
        }

        function dR(a, b, c) {
            for (; null !== a;) {
                var d = a.alternate;
                if ((a.childLanes & b) !== b ? (a.childLanes |= b, null !== d && (d.childLanes |= b)) : null !== d && (d.childLanes & b) !== b && (d.childLanes |= b), a === c) break;
                a = a.return
            }
        }

        function dS(a, b, c, d) {
            var e = a.child;
            for (null !== e && (e.return = a); null !== e;) {
                var f = e.dependencies;
                if (null !== f) {
                    var g = e.child;
                    f = f.firstContext;
                    a: for (; null !== f;) {
                        var h = f;
                        f = e;
                        for (var j = 0; j < b.length; j++)
                            if (h.context === b[j]) {
                                f.lanes |= c, null !== (h = f.alternate) && (h.lanes |= c), dR(f.return, c, a), d || (g = null);
                                break a
                            } f = h.next
                    }
                } else if (18 === e.tag) {
                    if (null === (g = e.return)) throw Error(i(341));
                    g.lanes |= c, null !== (f = g.alternate) && (f.lanes |= c), dR(g, c, a), g = null
                } else g = e.child;
                if (null !== g) g.return = e;
                else
                    for (g = e; null !== g;) {
                        if (g === a) {
                            g = null;
                            break
                        }
                        if (null !== (e = g.sibling)) {
                            e.return = g.return, g = e;
                            break
                        }
                        g = g.return
                    }
                e = g
            }
        }

        function dT(a, b, c, d) {
            a = null;
            for (var e = b, f = !1; null !== e;) {
                if (!f) {
                    if (0 != (524288 & e.flags)) f = !0;
                    else if (0 != (262144 & e.flags)) break
                }
                if (10 === e.tag) {
                    var g = e.alternate;
                    if (null === g) throw Error(i(387));
                    if (null !== (g = g.memoizedProps)) {
                        var h = e.type;
                        cy(e.pendingProps.value, g.value) || (null !== a ? a.push(h) : a = [h])
                    }
                } else if (e === T.current) {
                    if (null === (g = e.alternate)) throw Error(i(387));
                    g.memoizedState.memoizedState !== e.memoizedState.memoizedState && (null !== a ? a.push(ka) : a = [ka])
                }
                e = e.return
            }
            null !== a && dS(b, a, c, d), b.flags |= 262144
        }

        function dU(a) {
            for (a = a.firstContext; null !== a;) {
                if (!cy(a.context._currentValue, a.memoizedValue)) return !0;
                a = a.next
            }
            return !1
        }

        function dV(a) {
            dN = a, dO = null, null !== (a = a.dependencies) && (a.firstContext = null)
        }

        function dW(a) {
            return dY(dN, a)
        }

        function dX(a, b) {
            return null === dN && dV(a), dY(a, b)
        }

        function dY(a, b) {
            var c = b._currentValue;
            if (b = {
                    context: b,
                    memoizedValue: c,
                    next: null
                }, null === dO) {
                if (null === a) throw Error(i(308));
                dO = b, a.dependencies = {
                    lanes: 0,
                    firstContext: b
                }, a.flags |= 524288
            } else dO = dO.next = b;
            return c
        }
        var dZ = "u" > typeof AbortController ? AbortController : function() {
                var a = [],
                    b = this.signal = {
                        aborted: !1,
                        addEventListener: function(b, c) {
                            a.push(c)
                        }
                    };
                this.abort = function() {
                    b.aborted = !0, a.forEach(function(a) {
                        return a()
                    })
                }
            },
            d$ = f.unstable_scheduleCallback,
            d_ = f.unstable_NormalPriority,
            d0 = {
                $$typeof: w,
                Consumer: null,
                Provider: null,
                _currentValue: null,
                _currentValue2: null,
                _threadCount: 0
            };

        function d1() {
            return {
                controller: new dZ,
                data: new Map,
                refCount: 0
            }
        }

        function d2(a) {
            a.refCount--, 0 === a.refCount && d$(d_, function() {
                a.controller.abort()
            })
        }
        var d3 = null,
            d4 = 0,
            d5 = 0,
            d6 = null;

        function d7() {
            if (0 == --d4 && null !== d3) {
                null !== d6 && (d6.status = "fulfilled");
                var a = d3;
                d3 = null, d5 = 0, d6 = null;
                for (var b = 0; b < a.length; b++)(0, a[b])()
            }
        }
        var d8 = I.S;
        I.S = function(a, b) {
            h0 = af(), "object" == typeof b && null !== b && "function" == typeof b.then && function(a) {
                if (null === d3) {
                    var b = d3 = [];
                    d4 = 0, d5 = i$(), d6 = {
                        status: "pending",
                        value: void 0,
                        then: function(a) {
                            b.push(a)
                        }
                    }
                }
                d4++, a.then(d7, d7)
            }(b), null !== d8 && d8(a, b)
        };
        var d9 = N(null);

        function ea() {
            var a = d9.current;
            return null !== a ? a : hJ.pooledCache
        }

        function eb(a, b) {
            null === b ? P(d9, d9.current) : P(d9, b.pool)
        }

        function ec() {
            var a = ea();
            return null === a ? null : {
                parent: d0._currentValue,
                pool: a
            }
        }
        var ed = Error(i(460)),
            ee = Error(i(474)),
            ef = Error(i(542)),
            eg = {
                then: function() {}
            };

        function eh(a) {
            return "fulfilled" === (a = a.status) || "rejected" === a
        }

        function ei(a, b, c) {
            switch (void 0 === (c = a[c]) ? a.push(b) : c !== b && (b.then(bp, bp), b = c), b.status) {
                case "fulfilled":
                    return b.value;
                case "rejected":
                    throw em(a = b.reason), a;
                default:
                    if ("string" == typeof b.status) b.then(bp, bp);
                    else {
                        if (null !== (a = hJ) && 100 < a.shellSuspendCounter) throw Error(i(482));
                        (a = b).status = "pending", a.then(function(a) {
                            if ("pending" === b.status) {
                                var c = b;
                                c.status = "fulfilled", c.value = a
                            }
                        }, function(a) {
                            if ("pending" === b.status) {
                                var c = b;
                                c.status = "rejected", c.reason = a
                            }
                        })
                    }
                    switch (b.status) {
                        case "fulfilled":
                            return b.value;
                        case "rejected":
                            throw em(a = b.reason), a
                    }
                    throw ek = b, ed
            }
        }

        function ej(a) {
            try {
                return (0, a._init)(a._payload)
            } catch (a) {
                if (null !== a && "object" == typeof a && "function" == typeof a.then) throw ek = a, ed;
                throw a
            }
        }
        var ek = null;

        function el() {
            if (null === ek) throw Error(i(459));
            var a = ek;
            return ek = null, a
        }

        function em(a) {
            if (a === ed || a === ef) throw Error(i(483))
        }
        var en = null,
            eo = 0;

        function ep(a) {
            var b = eo;
            return eo += 1, null === en && (en = []), ei(en, a, b)
        }

        function eq(a, b) {
            a.ref = void 0 !== (b = b.props.ref) ? b : null
        }

        function er(a, b) {
            if (b.$$typeof === p) throw Error(i(525));
            throw Error(i(31, "[object Object]" === (a = Object.prototype.toString.call(b)) ? "object with keys {" + Object.keys(b).join(", ") + "}" : a))
        }

        function es(a) {
            function b(b, c) {
                if (a) {
                    var d = b.deletions;
                    null === d ? (b.deletions = [c], b.flags |= 16) : d.push(c)
                }
            }

            function c(c, d) {
                if (!a) return null;
                for (; null !== d;) b(c, d), d = d.sibling;
                return null
            }

            function d(a) {
                for (var b = new Map; null !== a;) null !== a.key ? b.set(a.key, a) : b.set(a.index, a), a = a.sibling;
                return b
            }

            function e(a, b) {
                return (a = db(a, b)).index = 0, a.sibling = null, a
            }

            function f(b, c, d) {
                return (b.index = d, a) ? null !== (d = b.alternate) ? (d = d.index) < c ? (b.flags |= 0x4000002, c) : d : (b.flags |= 0x4000002, c) : (b.flags |= 1048576, c)
            }

            function g(b) {
                return a && null === b.alternate && (b.flags |= 0x4000002), b
            }

            function h(a, b, c, d) {
                return null === b || 6 !== b.tag ? (b = df(c, a.mode, d)).return = a : (b = e(b, c)).return = a, b
            }

            function j(a, b, c, d) {
                var f = c.type;
                return f === s ? l(a, b, c.props.children, d, c.key) : (null !== b && (b.elementType === f || "object" == typeof f && null !== f && f.$$typeof === B && ej(f) === b.type) ? eq(b = e(b, c.props), c) : eq(b = dd(c.type, c.key, c.props, null, a.mode, d), c), b.return = a, b)
            }

            function k(a, b, c, d) {
                return null === b || 4 !== b.tag || b.stateNode.containerInfo !== c.containerInfo || b.stateNode.implementation !== c.implementation ? (b = dh(c, a.mode, d)).return = a : (b = e(b, c.children || [])).return = a, b
            }

            function l(a, b, c, d, f) {
                return null === b || 7 !== b.tag ? (b = de(c, a.mode, d, f)).return = a : (b = e(b, c)).return = a, b
            }

            function m(a, b, c) {
                if ("string" == typeof b && "" !== b || "number" == typeof b || "bigint" == typeof b) return (b = df("" + b, a.mode, c)).return = a, b;
                if ("object" == typeof b && null !== b) {
                    switch (b.$$typeof) {
                        case q:
                            return eq(c = dd(b.type, b.key, b.props, null, a.mode, c), b), c.return = a, c;
                        case r:
                            return (b = dh(b, a.mode, c)).return = a, b;
                        case B:
                            return m(a, b = ej(b), c)
                    }
                    if (H(b) || F(b)) return (b = de(b, a.mode, c, null)).return = a, b;
                    if ("function" == typeof b.then) return m(a, ep(b), c);
                    if (b.$$typeof === w) return m(a, dX(a, b), c);
                    er(a, b)
                }
                return null
            }

            function n(a, b, c, d) {
                var e = null !== b ? b.key : null;
                if ("string" == typeof c && "" !== c || "number" == typeof c || "bigint" == typeof c) return null !== e ? null : h(a, b, "" + c, d);
                if ("object" == typeof c && null !== c) {
                    switch (c.$$typeof) {
                        case q:
                            return c.key === e ? j(a, b, c, d) : null;
                        case r:
                            return c.key === e ? k(a, b, c, d) : null;
                        case B:
                            return n(a, b, c = ej(c), d)
                    }
                    if (H(c) || F(c)) return null !== e ? null : l(a, b, c, d, null);
                    if ("function" == typeof c.then) return n(a, b, ep(c), d);
                    if (c.$$typeof === w) return n(a, b, dX(a, c), d);
                    er(a, c)
                }
                return null
            }

            function o(a, b, c, d, e) {
                if ("string" == typeof d && "" !== d || "number" == typeof d || "bigint" == typeof d) return h(b, a = a.get(c) || null, "" + d, e);
                if ("object" == typeof d && null !== d) {
                    switch (d.$$typeof) {
                        case q:
                            return j(b, a = a.get(null === d.key ? c : d.key) || null, d, e);
                        case r:
                            return k(b, a = a.get(null === d.key ? c : d.key) || null, d, e);
                        case B:
                            return o(a, b, c, d = ej(d), e)
                    }
                    if (H(d) || F(d)) return l(b, a = a.get(c) || null, d, e, null);
                    if ("function" == typeof d.then) return o(a, b, c, ep(d), e);
                    if (d.$$typeof === w) return o(a, b, c, dX(b, d), e);
                    er(b, d)
                }
                return null
            }
            return function(h, j, k, l) {
                try {
                    eo = 0;
                    var p = function h(j, k, l, p) {
                        if ("object" == typeof l && null !== l && l.type === s && null === l.key && (l = l.props.children), "object" == typeof l && null !== l) {
                            switch (l.$$typeof) {
                                case q:
                                    a: {
                                        for (var t = l.key; null !== k;) {
                                            if (k.key === t) {
                                                if ((t = l.type) === s) {
                                                    if (7 === k.tag) {
                                                        c(j, k.sibling), (p = e(k, l.props.children)).return = j, j = p;
                                                        break a
                                                    }
                                                } else if (k.elementType === t || "object" == typeof t && null !== t && t.$$typeof === B && ej(t) === k.type) {
                                                    c(j, k.sibling), eq(p = e(k, l.props), l), p.return = j, j = p;
                                                    break a
                                                }
                                                c(j, k);
                                                break
                                            }
                                            b(j, k), k = k.sibling
                                        }
                                        l.type === s ? (p = de(l.props.children, j.mode, p, l.key)).return = j : (eq(p = dd(l.type, l.key, l.props, null, j.mode, p), l), p.return = j),
                                        j = p
                                    }
                                    return g(j);
                                case r:
                                    a: {
                                        for (t = l.key; null !== k;) {
                                            if (k.key === t)
                                                if (4 === k.tag && k.stateNode.containerInfo === l.containerInfo && k.stateNode.implementation === l.implementation) {
                                                    c(j, k.sibling), (p = e(k, l.children || [])).return = j, j = p;
                                                    break a
                                                } else {
                                                    c(j, k);
                                                    break
                                                } b(j, k), k = k.sibling
                                        }(p = dh(l, j.mode, p)).return = j,
                                        j = p
                                    }
                                    return g(j);
                                case B:
                                    return h(j, k, l = ej(l), p)
                            }
                            if (H(l)) return function(e, g, h, i) {
                                for (var j = null, k = null, l = g, p = g = 0, q = null; null !== l && p < h.length; p++) {
                                    l.index > p ? (q = l, l = null) : q = l.sibling;
                                    var r = n(e, l, h[p], i);
                                    if (null === r) {
                                        null === l && (l = q);
                                        break
                                    }
                                    a && l && null === r.alternate && b(e, l), g = f(r, g, p), null === k ? j = r : k.sibling = r, k = r, l = q
                                }
                                if (p === h.length) return c(e, l), dB && du(e, p), j;
                                if (null === l) {
                                    for (; p < h.length; p++) null !== (l = m(e, h[p], i)) && (g = f(l, g, p), null === k ? j = l : k.sibling = l, k = l);
                                    return dB && du(e, p), j
                                }
                                for (l = d(l); p < h.length; p++) null !== (q = o(l, e, p, h[p], i)) && (a && null !== q.alternate && l.delete(null === q.key ? p : q.key), g = f(q, g, p), null === k ? j = q : k.sibling = q, k = q);
                                return a && l.forEach(function(a) {
                                    return b(e, a)
                                }), dB && du(e, p), j
                            }(j, k, l, p);
                            if (F(l)) {
                                if ("function" != typeof(t = F(l))) throw Error(i(150));
                                return function(e, g, h, j) {
                                    if (null == h) throw Error(i(151));
                                    for (var k = null, l = null, p = g, q = g = 0, r = null, s = h.next(); null !== p && !s.done; q++, s = h.next()) {
                                        p.index > q ? (r = p, p = null) : r = p.sibling;
                                        var t = n(e, p, s.value, j);
                                        if (null === t) {
                                            null === p && (p = r);
                                            break
                                        }
                                        a && p && null === t.alternate && b(e, p), g = f(t, g, q), null === l ? k = t : l.sibling = t, l = t, p = r
                                    }
                                    if (s.done) return c(e, p), dB && du(e, q), k;
                                    if (null === p) {
                                        for (; !s.done; q++, s = h.next()) null !== (s = m(e, s.value, j)) && (g = f(s, g, q), null === l ? k = s : l.sibling = s, l = s);
                                        return dB && du(e, q), k
                                    }
                                    for (p = d(p); !s.done; q++, s = h.next()) null !== (s = o(p, e, q, s.value, j)) && (a && null !== s.alternate && p.delete(null === s.key ? q : s.key), g = f(s, g, q), null === l ? k = s : l.sibling = s, l = s);
                                    return a && p.forEach(function(a) {
                                        return b(e, a)
                                    }), dB && du(e, q), k
                                }(j, k, l = t.call(l), p)
                            }
                            if ("function" == typeof l.then) return h(j, k, ep(l), p);
                            if (l.$$typeof === w) return h(j, k, dX(j, l), p);
                            er(j, l)
                        }
                        return "string" == typeof l && "" !== l || "number" == typeof l || "bigint" == typeof l ? (l = "" + l, null !== k && 6 === k.tag ? (c(j, k.sibling), (p = e(k, l)).return = j) : (c(j, k), (p = df(l, j.mode, p)).return = j), g(j = p)) : c(j, k)
                    }(h, j, k, l);
                    return en = null, p
                } catch (a) {
                    if (a === ed || a === ef) throw a;
                    var t = c9(29, a, null, h.mode);
                    return t.lanes = l, t.return = h, t
                } finally {}
            }
        }
        var et = es(!0),
            eu = es(!1),
            ev = !1;

        function ew(a) {
            a.updateQueue = {
                baseState: a.memoizedState,
                firstBaseUpdate: null,
                lastBaseUpdate: null,
                shared: {
                    pending: null,
                    lanes: 0,
                    hiddenCallbacks: null
                },
                callbacks: null
            }
        }

        function ex(a, b) {
            a = a.updateQueue, b.updateQueue === a && (b.updateQueue = {
                baseState: a.baseState,
                firstBaseUpdate: a.firstBaseUpdate,
                lastBaseUpdate: a.lastBaseUpdate,
                shared: a.shared,
                callbacks: null
            })
        }

        function ey(a) {
            return {
                lane: a,
                tag: 0,
                payload: null,
                callback: null,
                next: null
            }
        }

        function ez(a, b, c) {
            var d = a.updateQueue;
            if (null === d) return null;
            if (d = d.shared, 0 != (2 & hI)) {
                var e = d.pending;
                return null === e ? b.next = b : (b.next = e.next, e.next = b), d.pending = b, b = c6(a), c5(a, null, c), b
            }
            return c2(a, d, b, c), c6(a)
        }

        function eA(a, b, c) {
            if (null !== (b = b.updateQueue) && (b = b.shared, 0 != (4194048 & c))) {
                var d = b.lanes;
                d &= a.pendingLanes, c |= d, b.lanes = c, aB(a, c)
            }
        }

        function eB(a, b) {
            var c = a.updateQueue,
                d = a.alternate;
            if (null !== d && c === (d = d.updateQueue)) {
                var e = null,
                    f = null;
                if (null !== (c = c.firstBaseUpdate)) {
                    do {
                        var g = {
                            lane: c.lane,
                            tag: c.tag,
                            payload: c.payload,
                            callback: null,
                            next: null
                        };
                        null === f ? e = f = g : f = f.next = g, c = c.next
                    } while (null !== c) null === f ? e = f = b : f = f.next = b
                } else e = f = b;
                c = {
                    baseState: d.baseState,
                    firstBaseUpdate: e,
                    lastBaseUpdate: f,
                    shared: d.shared,
                    callbacks: d.callbacks
                }, a.updateQueue = c;
                return
            }
            null === (a = c.lastBaseUpdate) ? c.firstBaseUpdate = b : a.next = b, c.lastBaseUpdate = b
        }
        var eC = !1;

        function eD() {
            if (eC) {
                var a = d6;
                if (null !== a) throw a
            }
        }

        function eE(a, b, c, d) {
            eC = !1;
            var e = a.updateQueue;
            ev = !1;
            var f = e.firstBaseUpdate,
                g = e.lastBaseUpdate,
                h = e.shared.pending;
            if (null !== h) {
                e.shared.pending = null;
                var i = h,
                    j = i.next;
                i.next = null, null === g ? f = j : g.next = j, g = i;
                var k = a.alternate;
                null !== k && (h = (k = k.updateQueue).lastBaseUpdate) !== g && (null === h ? k.firstBaseUpdate = j : h.next = j, k.lastBaseUpdate = i)
            }
            if (null !== f) {
                var l = e.baseState;
                for (g = 0, k = j = i = null, h = f;;) {
                    var m = -0x20000001 & h.lane,
                        n = m !== h.lane;
                    if (n ? (hL & m) === m : (d & m) === m) {
                        0 !== m && m === d5 && (eC = !0), null !== k && (k = k.next = {
                            lane: 0,
                            tag: h.tag,
                            payload: h.payload,
                            callback: null,
                            next: null
                        });
                        a: {
                            var p = a,
                                q = h;
                            switch (m = b, q.tag) {
                                case 1:
                                    if ("function" == typeof(p = q.payload)) {
                                        l = p.call(c, l, m);
                                        break a
                                    }
                                    l = p;
                                    break a;
                                case 3:
                                    p.flags = -65537 & p.flags | 128;
                                case 0:
                                    if (null == (m = "function" == typeof(p = q.payload) ? p.call(c, l, m) : p)) break a;
                                    l = o({}, l, m);
                                    break a;
                                case 2:
                                    ev = !0
                            }
                        }
                        null !== (m = h.callback) && (a.flags |= 64, n && (a.flags |= 8192), null === (n = e.callbacks) ? e.callbacks = [m] : n.push(m))
                    } else n = {
                        lane: m,
                        tag: h.tag,
                        payload: h.payload,
                        callback: h.callback,
                        next: null
                    }, null === k ? (j = k = n, i = l) : k = k.next = n, g |= m;
                    if (null === (h = h.next))
                        if (null === (h = e.shared.pending)) break;
                        else h = (n = h).next, n.next = null, e.lastBaseUpdate = n, e.shared.pending = null
                }
                null === k && (i = l), e.baseState = i, e.firstBaseUpdate = j, e.lastBaseUpdate = k, null === f && (e.shared.lanes = 0), hT |= g, a.lanes = g, a.memoizedState = l
            }
        }

        function eF(a, b) {
            if ("function" != typeof a) throw Error(i(191, a));
            a.call(b)
        }

        function eG(a, b) {
            var c = a.callbacks;
            if (null !== c)
                for (a.callbacks = null, a = 0; a < c.length; a++) eF(c[a], b)
        }
        var eH = N(null),
            eI = N(0);

        function eJ(a, b) {
            P(eI, a = hR), P(eH, b), hR = a | b.baseLanes
        }

        function eK() {
            P(eI, hR), P(eH, eH.current)
        }

        function eL() {
            hR = eI.current, O(eH), O(eI)
        }
        var eM = N(null),
            eN = null;

        function eO(a) {
            var b = a.alternate;
            P(eT, 1 & eT.current), P(eM, a), null === eN && (null === b || null !== eH.current ? eN = a : null !== b.memoizedState && (eN = a))
        }

        function eP(a) {
            P(eT, eT.current), P(eM, a), null === eN && (eN = a)
        }

        function eQ(a) {
            22 === a.tag ? (P(eT, eT.current), P(eM, a), null === eN && (eN = a)) : eR()
        }

        function eR() {
            P(eT, eT.current), P(eM, eM.current)
        }

        function eS(a) {
            O(eM), eN === a && (eN = null), O(eT)
        }
        var eT = N(0);

        function eU(a) {
            for (var b = a; null !== b;) {
                if (13 === b.tag) {
                    var c = b.memoizedState;
                    if (null !== c && (null === (c = c.dehydrated) || jF(c) || jG(c))) return b
                } else if (19 === b.tag && ("forwards" === b.memoizedProps.revealOrder || "backwards" === b.memoizedProps.revealOrder || "unstable_legacy-backwards" === b.memoizedProps.revealOrder || "together" === b.memoizedProps.revealOrder)) {
                    if (0 != (128 & b.flags)) return b
                } else if (null !== b.child) {
                    b.child.return = b, b = b.child;
                    continue
                }
                if (b === a) break;
                for (; null === b.sibling;) {
                    if (null === b.return || b.return === a) return null;
                    b = b.return
                }
                b.sibling.return = b.return, b = b.sibling
            }
            return null
        }
        var eV = 0,
            eW = null,
            eX = null,
            eY = null,
            eZ = !1,
            e$ = !1,
            e_ = !1,
            e0 = 0,
            e1 = 0,
            e2 = null,
            e3 = 0;

        function e4() {
            throw Error(i(321))
        }

        function e5(a, b) {
            if (null === b) return !1;
            for (var c = 0; c < b.length && c < a.length; c++)
                if (!cy(a[c], b[c])) return !1;
            return !0
        }

        function e6(a, b, c, d, e, f) {
            return eV = f, eW = b, b.memoizedState = null, b.updateQueue = null, b.lanes = 0, I.H = null === a || null === a.memoizedState ? gc : gd, e_ = !1, f = c(d, e), e_ = !1, e$ && (f = e8(b, c, d, e)), e7(a), f
        }

        function e7(a) {
            I.H = gb;
            var b = null !== eX && null !== eX.next;
            if (eV = 0, eY = eX = eW = null, eZ = !1, e1 = 0, e2 = null, b) throw Error(i(300));
            null === a || gt || null !== (a = a.dependencies) && dU(a) && (gt = !0)
        }

        function e8(a, b, c, d) {
            eW = a;
            var e = 0;
            do {
                if (e$ && (e2 = null), e1 = 0, e$ = !1, 25 <= e) throw Error(i(301));
                if (e += 1, eY = eX = null, null != a.updateQueue) {
                    var f = a.updateQueue;
                    f.lastEffect = null, f.events = null, f.stores = null, null != f.memoCache && (f.memoCache.index = 0)
                }
                I.H = ge, f = b(c, d)
            } while (e$) return f
        }

        function e9() {
            var a = I.H,
                b = a.useState()[0];
            return b = "function" == typeof b.then ? fg(b) : b, a = a.useState()[0], (null !== eX ? eX.memoizedState : null) !== a && (eW.flags |= 1024), b
        }

        function fa() {
            var a = 0 !== e0;
            return e0 = 0, a
        }

        function fb(a, b, c) {
            b.updateQueue = a.updateQueue, b.flags &= -2053, a.lanes &= ~c
        }

        function fc(a) {
            if (eZ) {
                for (a = a.memoizedState; null !== a;) {
                    var b = a.queue;
                    null !== b && (b.pending = null), a = a.next
                }
                eZ = !1
            }
            eV = 0, eY = eX = eW = null, e$ = !1, e1 = e0 = 0, e2 = null
        }

        function fd() {
            var a = {
                memoizedState: null,
                baseState: null,
                baseQueue: null,
                queue: null,
                next: null
            };
            return null === eY ? eW.memoizedState = eY = a : eY = eY.next = a, eY
        }

        function fe() {
            if (null === eX) {
                var a = eW.alternate;
                a = null !== a ? a.memoizedState : null
            } else a = eX.next;
            var b = null === eY ? eW.memoizedState : eY.next;
            if (null !== b) eY = b, eX = a;
            else {
                if (null === a) {
                    if (null === eW.alternate) throw Error(i(467));
                    throw Error(i(310))
                }
                a = {
                    memoizedState: (eX = a).memoizedState,
                    baseState: eX.baseState,
                    baseQueue: eX.baseQueue,
                    queue: eX.queue,
                    next: null
                }, null === eY ? eW.memoizedState = eY = a : eY = eY.next = a
            }
            return eY
        }

        function ff() {
            return {
                lastEffect: null,
                events: null,
                stores: null,
                memoCache: null
            }
        }

        function fg(a) {
            var b = e1;
            return e1 += 1, null === e2 && (e2 = []), a = ei(e2, a, b), b = eW, null === (null === eY ? b.memoizedState : eY.next) && (I.H = null === (b = b.alternate) || null === b.memoizedState ? gc : gd), a
        }

        function fh(a) {
            if (null !== a && "object" == typeof a) {
                if ("function" == typeof a.then) return fg(a);
                if (a.$$typeof === w) return dW(a)
            }
            throw Error(i(438, String(a)))
        }

        function fi(a) {
            var b = null,
                c = eW.updateQueue;
            if (null !== c && (b = c.memoCache), null == b) {
                var d = eW.alternate;
                null !== d && null !== (d = d.updateQueue) && null != (d = d.memoCache) && (b = {
                    data: d.data.map(function(a) {
                        return a.slice()
                    }),
                    index: 0
                })
            }
            if (null == b && (b = {
                    data: [],
                    index: 0
                }), null === c && (c = ff(), eW.updateQueue = c), c.memoCache = b, void 0 === (c = b.data[b.index]))
                for (c = b.data[b.index] = Array(a), d = 0; d < a; d++) c[d] = D;
            return b.index++, c
        }

        function fj(a, b) {
            return "function" == typeof b ? b(a) : b
        }

        function fk(a) {
            return fl(fe(), eX, a)
        }

        function fl(a, b, c) {
            var d = a.queue;
            if (null === d) throw Error(i(311));
            d.lastRenderedReducer = c;
            var e = a.baseQueue,
                f = d.pending;
            if (null !== f) {
                if (null !== e) {
                    var g = e.next;
                    e.next = f.next, f.next = g
                }
                b.baseQueue = e = f, d.pending = null
            }
            if (f = a.baseState, null === e) a.memoizedState = f;
            else {
                b = e.next;
                var h = g = null,
                    j = null,
                    k = b,
                    l = !1;
                do {
                    var m = -0x20000001 & k.lane;
                    if (m !== k.lane ? (hL & m) === m : (eV & m) === m) {
                        var n = k.revertLane;
                        if (0 === n) null !== j && (j = j.next = {
                            lane: 0,
                            revertLane: 0,
                            gesture: null,
                            action: k.action,
                            hasEagerState: k.hasEagerState,
                            eagerState: k.eagerState,
                            next: null
                        }), m === d5 && (l = !0);
                        else if ((eV & n) === n) {
                            k = k.next, n === d5 && (l = !0);
                            continue
                        } else m = {
                            lane: 0,
                            revertLane: k.revertLane,
                            gesture: null,
                            action: k.action,
                            hasEagerState: k.hasEagerState,
                            eagerState: k.eagerState,
                            next: null
                        }, null === j ? (h = j = m, g = f) : j = j.next = m, eW.lanes |= n, hT |= n;
                        m = k.action, e_ && c(f, m), f = k.hasEagerState ? k.eagerState : c(f, m)
                    } else n = {
                        lane: m,
                        revertLane: k.revertLane,
                        gesture: k.gesture,
                        action: k.action,
                        hasEagerState: k.hasEagerState,
                        eagerState: k.eagerState,
                        next: null
                    }, null === j ? (h = j = n, g = f) : j = j.next = n, eW.lanes |= m, hT |= m;
                    k = k.next
                } while (null !== k && k !== b) if (null === j ? g = f : j.next = h, !cy(f, a.memoizedState) && (gt = !0, l && null !== (c = d6))) throw c;
                a.memoizedState = f, a.baseState = g, a.baseQueue = j, d.lastRenderedState = f
            }
            return null === e && (d.lanes = 0), [a.memoizedState, d.dispatch]
        }

        function fm(a) {
            var b = fe(),
                c = b.queue;
            if (null === c) throw Error(i(311));
            c.lastRenderedReducer = a;
            var d = c.dispatch,
                e = c.pending,
                f = b.memoizedState;
            if (null !== e) {
                c.pending = null;
                var g = e = e.next;
                do f = a(f, g.action), g = g.next; while (g !== e) cy(f, b.memoizedState) || (gt = !0), b.memoizedState = f, null === b.baseQueue && (b.baseState = f), c.lastRenderedState = f
            }
            return [f, d]
        }

        function fn(a, b, c) {
            var d = eW,
                e = fe(),
                f = dB;
            if (f) {
                if (void 0 === c) throw Error(i(407));
                c = c()
            } else c = b();
            var g = !cy((eX || e).memoizedState, c);
            if (g && (e.memoizedState = c, gt = !0), e = e.queue, fM(fq.bind(null, d, e, a), [a]), e.getSnapshot !== b || g || null !== eY && 1 & eY.memoizedState.tag) {
                if (d.flags |= 2048, fH(9, {
                        destroy: void 0
                    }, fp.bind(null, d, e, c, b), null), null === hJ) throw Error(i(349));
                f || 0 != (127 & eV) || fo(d, b, c)
            }
            return c
        }

        function fo(a, b, c) {
            a.flags |= 16384, a = {
                getSnapshot: b,
                value: c
            }, null === (b = eW.updateQueue) ? (b = ff(), eW.updateQueue = b, b.stores = [a]) : null === (c = b.stores) ? b.stores = [a] : c.push(a)
        }

        function fp(a, b, c, d) {
            b.value = c, b.getSnapshot = d, fr(b) && fs(a)
        }

        function fq(a, b, c) {
            return c(function() {
                fr(b) && fs(a)
            })
        }

        function fr(a) {
            var b = a.getSnapshot;
            a = a.value;
            try {
                var c = b();
                return !cy(a, c)
            } catch (a) {
                return !0
            }
        }

        function fs(a) {
            var b = c4(a, 2);
            null !== b && ig(b, a, 2)
        }

        function ft(a) {
            var b = fd();
            return "function" == typeof a && (a = a()), b.memoizedState = b.baseState = a, b.queue = {
                pending: null,
                lanes: 0,
                dispatch: null,
                lastRenderedReducer: fj,
                lastRenderedState: a
            }, b
        }

        function fu(a, b, c, d) {
            return a.baseState = c, fl(a, eX, "function" == typeof d ? d : fj)
        }

        function fv(a, b, c, d, e) {
            if (f8(a)) throw Error(i(485));
            if (null !== (a = b.action)) {
                var f = {
                    payload: e,
                    action: a,
                    next: null,
                    isTransition: !0,
                    status: "pending",
                    value: null,
                    reason: null,
                    listeners: [],
                    then: function(a) {
                        f.listeners.push(a)
                    }
                };
                null !== I.T ? c(!0) : f.isTransition = !1, d(f), null === (c = b.pending) ? (f.next = b.pending = f, fw(b, f)) : (f.next = c.next, b.pending = c.next = f)
            }
        }

        function fw(a, b) {
            var c = b.action,
                d = b.payload,
                e = a.state;
            if (b.isTransition) {
                var f = I.T,
                    g = {};
                I.T = g;
                try {
                    var h = c(e, d),
                        i = I.S;
                    null !== i && i(g, h), fx(a, b, h)
                } catch (c) {
                    fz(a, b, c)
                } finally {
                    null !== f && null !== g.types && (f.types = g.types), I.T = f
                }
            } else try {
                f = c(e, d), fx(a, b, f)
            } catch (c) {
                fz(a, b, c)
            }
        }

        function fx(a, b, c) {
            null !== c && "object" == typeof c && "function" == typeof c.then ? c.then(function(c) {
                fy(a, b, c)
            }, function(c) {
                return fz(a, b, c)
            }) : fy(a, b, c)
        }

        function fy(a, b, c) {
            b.status = "fulfilled", b.value = c, fA(b), a.state = c, null !== (b = a.pending) && ((c = b.next) === b ? a.pending = null : (c = c.next, b.next = c, fw(a, c)))
        }

        function fz(a, b, c) {
            var d = a.pending;
            if (a.pending = null, null !== d) {
                d = d.next;
                do b.status = "rejected", b.reason = c, fA(b), b = b.next; while (b !== d)
            }
            a.action = null
        }

        function fA(a) {
            a = a.listeners;
            for (var b = 0; b < a.length; b++)(0, a[b])()
        }

        function fB(a, b) {
            return b
        }

        function fC(a, b) {
            if (dB) {
                var c = hJ.formState;
                if (null !== c) {
                    a: {
                        var d = eW;
                        if (dB) {
                            if (dA) {
                                b: {
                                    for (var e = dA, f = dD; 8 !== e.nodeType;)
                                        if (!f || null === (e = jH(e.nextSibling))) {
                                            e = null;
                                            break b
                                        } e = "F!" === (f = e.data) || "F" === f ? e : null
                                }
                                if (e) {
                                    dA = jH(e.nextSibling), d = "F!" === e.data;
                                    break a
                                }
                            }
                            dF(d)
                        }
                        d = !1
                    }
                    d && (b = c[0])
                }
            }
            return (c = fd()).memoizedState = c.baseState = b, d = {
                pending: null,
                lanes: 0,
                dispatch: null,
                lastRenderedReducer: fB,
                lastRenderedState: b
            }, c.queue = d, c = f5.bind(null, eW, d), d.dispatch = c, d = ft(!1), f = f7.bind(null, eW, !1, d.queue), d = fd(), e = {
                state: b,
                dispatch: null,
                action: a,
                pending: null
            }, d.queue = e, c = fv.bind(null, eW, e, f, c), e.dispatch = c, d.memoizedState = a, [b, c, !1]
        }

        function fD(a) {
            return fE(fe(), eX, a)
        }

        function fE(a, b, c) {
            if (b = fl(a, b, fB)[0], a = fk(fj)[0], "object" == typeof b && null !== b && "function" == typeof b.then) try {
                var d = fg(b)
            } catch (a) {
                if (a === ed) throw ef;
                throw a
            } else d = b;
            var e = (b = fe()).queue,
                f = e.dispatch;
            return c !== b.memoizedState && (eW.flags |= 2048, fH(9, {
                destroy: void 0
            }, fF.bind(null, e, c), null)), [d, f, a]
        }

        function fF(a, b) {
            a.action = b
        }

        function fG(a) {
            var b = fe(),
                c = eX;
            if (null !== c) return fE(b, c, a);
            fe(), b = b.memoizedState;
            var d = (c = fe()).queue.dispatch;
            return c.memoizedState = a, [b, d, !1]
        }

        function fH(a, b, c, d) {
            return a = {
                tag: a,
                create: c,
                deps: d,
                inst: b,
                next: null
            }, null === (b = eW.updateQueue) && (b = ff(), eW.updateQueue = b), null === (c = b.lastEffect) ? b.lastEffect = a.next = a : (d = c.next, c.next = a, a.next = d, b.lastEffect = a), a
        }

        function fI() {
            return fe().memoizedState
        }

        function fJ(a, b, c, d) {
            var e = fd();
            eW.flags |= a, e.memoizedState = fH(1 | b, {
                destroy: void 0
            }, c, void 0 === d ? null : d)
        }

        function fK(a, b, c, d) {
            var e = fe();
            d = void 0 === d ? null : d;
            var f = e.memoizedState.inst;
            null !== eX && null !== d && e5(d, eX.memoizedState.deps) ? e.memoizedState = fH(b, f, c, d) : (eW.flags |= a, e.memoizedState = fH(1 | b, f, c, d))
        }

        function fL(a, b) {
            fJ(8390656, 8, a, b)
        }

        function fM(a, b) {
            fK(2048, 8, a, b)
        }

        function fN(a) {
            var b = fe().memoizedState,
                c = {
                    ref: b,
                    nextImpl: a
                };
            eW.flags |= 4;
            var d = eW.updateQueue;
            if (null === d) d = ff(), eW.updateQueue = d, d.events = [c];
            else {
                var e = d.events;
                null === e ? d.events = [c] : e.push(c)
            }
            return function() {
                if (0 != (2 & hI)) throw Error(i(440));
                return b.impl.apply(void 0, arguments)
            }
        }

        function fO(a, b) {
            return fK(4, 2, a, b)
        }

        function fP(a, b) {
            return fK(4, 4, a, b)
        }

        function fQ(a, b) {
            if ("function" == typeof b) {
                var c = b(a = a());
                return function() {
                    "function" == typeof c ? c() : b(null)
                }
            }
            if (null != b) return b.current = a = a(),
                function() {
                    b.current = null
                }
        }

        function fR(a, b, c) {
            c = null != c ? c.concat([a]) : null, fK(4, 4, fQ.bind(null, b, a), c)
        }

        function fS() {}

        function fT(a, b) {
            var c = fe();
            b = void 0 === b ? null : b;
            var d = c.memoizedState;
            return null !== b && e5(b, d[1]) ? d[0] : (c.memoizedState = [a, b], a)
        }

        function fU(a, b) {
            var c = fe();
            b = void 0 === b ? null : b;
            var d = c.memoizedState;
            return null !== b && e5(b, d[1]) ? d[0] : (c.memoizedState = [d = a(), b], d)
        }

        function fV(a, b, c) {
            return void 0 === c || 0 != (0x40000000 & eV) && 0 == (261930 & hL) ? a.memoizedState = b : (a.memoizedState = c, a = ie(), eW.lanes |= a, hT |= a, c)
        }

        function fW(a, b, c, d) {
            return cy(c, b) ? c : null !== eH.current ? (cy(a = fV(a, c, d), b) || (gt = !0), a) : 0 == (42 & eV) || 0 != (0x40000000 & eV) && 0 == (261930 & hL) ? (gt = !0, a.memoizedState = c) : (a = ie(), eW.lanes |= a, hT |= a, b)
        }

        function fX(a, b, c, d, e) {
            var f = J.p;
            J.p = 0 !== f && 8 > f ? f : 8;
            var g = I.T,
                h = {};
            I.T = h, f7(a, !1, b, c);
            try {
                var i = e(),
                    j = I.S;
                if (null !== j && j(h, i), null !== i && "object" == typeof i && "function" == typeof i.then) {
                    var k, l, m = (k = [], l = {
                        status: "pending",
                        value: null,
                        reason: null,
                        then: function(a) {
                            k.push(a)
                        }
                    }, i.then(function() {
                        l.status = "fulfilled", l.value = d;
                        for (var a = 0; a < k.length; a++)(0, k[a])(d)
                    }, function(a) {
                        for (l.status = "rejected", l.reason = a, a = 0; a < k.length; a++)(0, k[a])(void 0)
                    }), l);
                    f6(a, b, m, id())
                } else f6(a, b, d, id())
            } catch (c) {
                f6(a, b, {
                    then: function() {},
                    status: "rejected",
                    reason: c
                }, id())
            } finally {
                J.p = f, null !== g && null !== h.types && (g.types = h.types), I.T = g
            }
        }

        function fY() {}

        function fZ(a, b, c, d) {
            if (5 !== a.tag) throw Error(i(476));
            var e = f$(a).queue;
            fX(a, e, b, K, null === c ? fY : function() {
                return f_(a), c(d)
            })
        }

        function f$(a) {
            var b = a.memoizedState;
            if (null !== b) return b;
            var c = {};
            return (b = {
                memoizedState: K,
                baseState: K,
                baseQueue: null,
                queue: {
                    pending: null,
                    lanes: 0,
                    dispatch: null,
                    lastRenderedReducer: fj,
                    lastRenderedState: K
                },
                next: null
            }).next = {
                memoizedState: c,
                baseState: c,
                baseQueue: null,
                queue: {
                    pending: null,
                    lanes: 0,
                    dispatch: null,
                    lastRenderedReducer: fj,
                    lastRenderedState: c
                },
                next: null
            }, a.memoizedState = b, null !== (a = a.alternate) && (a.memoizedState = b), b
        }

        function f_(a) {
            var b = f$(a);
            null === b.next && (b = a.alternate.memoizedState), f6(a, b.next.queue, {}, id())
        }

        function f0() {
            return dW(ka)
        }

        function f1() {
            return fe().memoizedState
        }

        function f2() {
            return fe().memoizedState
        }

        function f3(a) {
            for (var b = a.return; null !== b;) {
                switch (b.tag) {
                    case 24:
                    case 3:
                        var c = id(),
                            d = ez(b, a = ey(c), c);
                        null !== d && (ig(d, b, c), eA(d, b, c)), b = {
                            cache: d1()
                        }, a.payload = b;
                        return
                }
                b = b.return
            }
        }

        function f4(a, b, c) {
            var d = id();
            c = {
                lane: d,
                revertLane: 0,
                gesture: null,
                action: c,
                hasEagerState: !1,
                eagerState: null,
                next: null
            }, f8(a) ? f9(b, c) : null !== (c = c3(a, b, c, d)) && (ig(c, a, d), ga(c, b, d))
        }

        function f5(a, b, c) {
            f6(a, b, c, id())
        }

        function f6(a, b, c, d) {
            var e = {
                lane: d,
                revertLane: 0,
                gesture: null,
                action: c,
                hasEagerState: !1,
                eagerState: null,
                next: null
            };
            if (f8(a)) f9(b, e);
            else {
                var f = a.alternate;
                if (0 === a.lanes && (null === f || 0 === f.lanes) && null !== (f = b.lastRenderedReducer)) try {
                    var g = b.lastRenderedState,
                        h = f(g, c);
                    if (e.hasEagerState = !0, e.eagerState = h, cy(h, g)) return c2(a, b, e, 0), null === hJ && c1(), !1
                } catch (a) {} finally {}
                if (null !== (c = c3(a, b, e, d))) return ig(c, a, d), ga(c, b, d), !0
            }
            return !1
        }

        function f7(a, b, c, d) {
            if (d = {
                    lane: 2,
                    revertLane: i$(),
                    gesture: null,
                    action: d,
                    hasEagerState: !1,
                    eagerState: null,
                    next: null
                }, f8(a)) {
                if (b) throw Error(i(479))
            } else null !== (b = c3(a, c, d, 2)) && ig(b, a, 2)
        }

        function f8(a) {
            var b = a.alternate;
            return a === eW || null !== b && b === eW
        }

        function f9(a, b) {
            e$ = eZ = !0;
            var c = a.pending;
            null === c ? b.next = b : (b.next = c.next, c.next = b), a.pending = b
        }

        function ga(a, b, c) {
            if (0 != (4194048 & c)) {
                var d = b.lanes;
                d &= a.pendingLanes, b.lanes = c |= d, aB(a, c)
            }
        }
        var gb = {
            readContext: dW,
            use: fh,
            useCallback: e4,
            useContext: e4,
            useEffect: e4,
            useImperativeHandle: e4,
            useLayoutEffect: e4,
            useInsertionEffect: e4,
            useMemo: e4,
            useReducer: e4,
            useRef: e4,
            useState: e4,
            useDebugValue: e4,
            useDeferredValue: e4,
            useTransition: e4,
            useSyncExternalStore: e4,
            useId: e4,
            useHostTransitionStatus: e4,
            useFormState: e4,
            useActionState: e4,
            useOptimistic: e4,
            useMemoCache: e4,
            useCacheRefresh: e4
        };
        gb.useEffectEvent = e4;
        var gc = {
                readContext: dW,
                use: fh,
                useCallback: function(a, b) {
                    return fd().memoizedState = [a, void 0 === b ? null : b], a
                },
                useContext: dW,
                useEffect: fL,
                useImperativeHandle: function(a, b, c) {
                    c = null != c ? c.concat([a]) : null, fJ(4194308, 4, fQ.bind(null, b, a), c)
                },
                useLayoutEffect: function(a, b) {
                    return fJ(4194308, 4, a, b)
                },
                useInsertionEffect: function(a, b) {
                    fJ(4, 2, a, b)
                },
                useMemo: function(a, b) {
                    var c = fd();
                    b = void 0 === b ? null : b;
                    var d = a();
                    return c.memoizedState = [d, b], d
                },
                useReducer: function(a, b, c) {
                    var d = fd();
                    if (void 0 !== c) var e = c(b);
                    else e = b;
                    return d.memoizedState = d.baseState = e, d.queue = a = {
                        pending: null,
                        lanes: 0,
                        dispatch: null,
                        lastRenderedReducer: a,
                        lastRenderedState: e
                    }, a = a.dispatch = f4.bind(null, eW, a), [d.memoizedState, a]
                },
                useRef: function(a) {
                    return fd().memoizedState = {
                        current: a
                    }
                },
                useState: function(a) {
                    var b = (a = ft(a)).queue,
                        c = f5.bind(null, eW, b);
                    return b.dispatch = c, [a.memoizedState, c]
                },
                useDebugValue: fS,
                useDeferredValue: function(a, b) {
                    return fV(fd(), a, b)
                },
                useTransition: function() {
                    var a = ft(!1);
                    return a = fX.bind(null, eW, a.queue, !0, !1), fd().memoizedState = a, [!1, a]
                },
                useSyncExternalStore: function(a, b, c) {
                    var d = eW,
                        e = fd();
                    if (dB) {
                        if (void 0 === c) throw Error(i(407));
                        c = c()
                    } else {
                        if (c = b(), null === hJ) throw Error(i(349));
                        0 != (127 & hL) || fo(d, b, c)
                    }
                    e.memoizedState = c;
                    var f = {
                        value: c,
                        getSnapshot: b
                    };
                    return e.queue = f, fL(fq.bind(null, d, f, a), [a]), d.flags |= 2048, fH(9, {
                        destroy: void 0
                    }, fp.bind(null, d, f, c, b), null), c
                },
                useId: function() {
                    var a = fd(),
                        b = hJ.identifierPrefix;
                    if (dB) {
                        var c = dt,
                            d = ds;
                        b = "_" + b + "R_" + (c = (d & ~(1 << 32 - ao(d) - 1)).toString(32) + c), 0 < (c = e0++) && (b += "H" + c.toString(32)), b += "_"
                    } else b = "_" + b + "r_" + (c = e3++).toString(32) + "_";
                    return a.memoizedState = b
                },
                useHostTransitionStatus: f0,
                useFormState: fC,
                useActionState: fC,
                useOptimistic: function(a) {
                    var b = fd();
                    b.memoizedState = b.baseState = a;
                    var c = {
                        pending: null,
                        lanes: 0,
                        dispatch: null,
                        lastRenderedReducer: null,
                        lastRenderedState: null
                    };
                    return b.queue = c, b = f7.bind(null, eW, !0, c), c.dispatch = b, [a, b]
                },
                useMemoCache: fi,
                useCacheRefresh: function() {
                    return fd().memoizedState = f3.bind(null, eW)
                },
                useEffectEvent: function(a) {
                    var b = fd(),
                        c = {
                            impl: a
                        };
                    return b.memoizedState = c,
                        function() {
                            if (0 != (2 & hI)) throw Error(i(440));
                            return c.impl.apply(void 0, arguments)
                        }
                }
            },
            gd = {
                readContext: dW,
                use: fh,
                useCallback: fT,
                useContext: dW,
                useEffect: fM,
                useImperativeHandle: fR,
                useInsertionEffect: fO,
                useLayoutEffect: fP,
                useMemo: fU,
                useReducer: fk,
                useRef: fI,
                useState: function() {
                    return fk(fj)
                },
                useDebugValue: fS,
                useDeferredValue: function(a, b) {
                    return fW(fe(), eX.memoizedState, a, b)
                },
                useTransition: function() {
                    var a = fk(fj)[0],
                        b = fe().memoizedState;
                    return ["boolean" == typeof a ? a : fg(a), b]
                },
                useSyncExternalStore: fn,
                useId: f1,
                useHostTransitionStatus: f0,
                useFormState: fD,
                useActionState: fD,
                useOptimistic: function(a, b) {
                    return fu(fe(), eX, a, b)
                },
                useMemoCache: fi,
                useCacheRefresh: f2
            };
        gd.useEffectEvent = fN;
        var ge = {
            readContext: dW,
            use: fh,
            useCallback: fT,
            useContext: dW,
            useEffect: fM,
            useImperativeHandle: fR,
            useInsertionEffect: fO,
            useLayoutEffect: fP,
            useMemo: fU,
            useReducer: fm,
            useRef: fI,
            useState: function() {
                return fm(fj)
            },
            useDebugValue: fS,
            useDeferredValue: function(a, b) {
                var c = fe();
                return null === eX ? fV(c, a, b) : fW(c, eX.memoizedState, a, b)
            },
            useTransition: function() {
                var a = fm(fj)[0],
                    b = fe().memoizedState;
                return ["boolean" == typeof a ? a : fg(a), b]
            },
            useSyncExternalStore: fn,
            useId: f1,
            useHostTransitionStatus: f0,
            useFormState: fG,
            useActionState: fG,
            useOptimistic: function(a, b) {
                var c = fe();
                return null !== eX ? fu(c, eX, a, b) : (c.baseState = a, [a, c.queue.dispatch])
            },
            useMemoCache: fi,
            useCacheRefresh: f2
        };

        function gf(a, b, c, d) {
            c = null == (c = c(d, b = a.memoizedState)) ? b : o({}, b, c), a.memoizedState = c, 0 === a.lanes && (a.updateQueue.baseState = c)
        }
        ge.useEffectEvent = fN;
        var gg = {
            enqueueSetState: function(a, b, c) {
                a = a._reactInternals;
                var d = id(),
                    e = ey(d);
                e.payload = b, null != c && (e.callback = c), null !== (b = ez(a, e, d)) && (ig(b, a, d), eA(b, a, d))
            },
            enqueueReplaceState: function(a, b, c) {
                a = a._reactInternals;
                var d = id(),
                    e = ey(d);
                e.tag = 1, e.payload = b, null != c && (e.callback = c), null !== (b = ez(a, e, d)) && (ig(b, a, d), eA(b, a, d))
            },
            enqueueForceUpdate: function(a, b) {
                a = a._reactInternals;
                var c = id(),
                    d = ey(c);
                d.tag = 2, null != b && (d.callback = b), null !== (b = ez(a, d, c)) && (ig(b, a, c), eA(b, a, c))
            }
        };

        function gh(a, b, c, d, e, f, g) {
            return "function" == typeof(a = a.stateNode).shouldComponentUpdate ? a.shouldComponentUpdate(d, f, g) : !b.prototype || !b.prototype.isPureReactComponent || !cz(c, d) || !cz(e, f)
        }

        function gi(a, b, c, d) {
            a = b.state, "function" == typeof b.componentWillReceiveProps && b.componentWillReceiveProps(c, d), "function" == typeof b.UNSAFE_componentWillReceiveProps && b.UNSAFE_componentWillReceiveProps(c, d), b.state !== a && gg.enqueueReplaceState(b, b.state, null)
        }

        function gj(a, b) {
            var c = b;
            if ("ref" in b)
                for (var d in c = {}, b) "ref" !== d && (c[d] = b[d]);
            if (a = a.defaultProps)
                for (var e in c === b && (c = o({}, c)), a) void 0 === c[e] && (c[e] = a[e]);
            return c
        }

        function gk(a) {
            cZ(a)
        }

        function gl(a) {
            console.error(a)
        }

        function gm(a) {
            cZ(a)
        }

        function gn(a, b) {
            try {
                (0, a.onUncaughtError)(b.value, {
                    componentStack: b.stack
                })
            } catch (a) {
                setTimeout(function() {
                    throw a
                })
            }
        }

        function go(a, b, c) {
            try {
                (0, a.onCaughtError)(c.value, {
                    componentStack: c.stack,
                    errorBoundary: 1 === b.tag ? b.stateNode : null
                })
            } catch (a) {
                setTimeout(function() {
                    throw a
                })
            }
        }

        function gp(a, b, c) {
            return (c = ey(c)).tag = 3, c.payload = {
                element: null
            }, c.callback = function() {
                gn(a, b)
            }, c
        }

        function gq(a) {
            return (a = ey(a)).tag = 3, a
        }

        function gr(a, b, c, d) {
            var e = c.type.getDerivedStateFromError;
            if ("function" == typeof e) {
                var f = d.value;
                a.payload = function() {
                    return e(f)
                }, a.callback = function() {
                    go(b, c, d)
                }
            }
            var g = c.stateNode;
            null !== g && "function" == typeof g.componentDidCatch && (a.callback = function() {
                go(b, c, d), "function" != typeof e && (null === h3 ? h3 = new Set([this]) : h3.add(this));
                var a = d.stack;
                this.componentDidCatch(d.value, {
                    componentStack: null !== a ? a : ""
                })
            })
        }
        var gs = Error(i(461)),
            gt = !1;

        function gu(a, b, c, d) {
            b.child = null === a ? eu(b, null, c, d) : et(b, a.child, c, d)
        }

        function gv(a, b, c, d, e) {
            c = c.render;
            var f = b.ref;
            if ("ref" in d) {
                var g = {};
                for (var h in d) "ref" !== h && (g[h] = d[h])
            } else g = d;
            return (dV(b), d = e6(a, b, c, g, f, e), h = fa(), null === a || gt) ? (dB && h && dw(b), b.flags |= 1, gu(a, b, d, e), b.child) : (fb(a, b, e), gS(a, b, e))
        }

        function gw(a, b, c, d, e) {
            if (null === a) {
                var f = c.type;
                return "function" != typeof f || da(f) || void 0 !== f.defaultProps || null !== c.compare ? ((a = dd(c.type, null, d, b, b.mode, e)).ref = b.ref, a.return = b, b.child = a) : (b.tag = 15, b.type = f, gx(a, b, f, d, e))
            }
            if (f = a.child, !gT(a, e)) {
                var g = f.memoizedProps;
                if ((c = null !== (c = c.compare) ? c : cz)(g, d) && a.ref === b.ref) return gS(a, b, e)
            }
            return b.flags |= 1, (a = db(f, d)).ref = b.ref, a.return = b, b.child = a
        }

        function gx(a, b, c, d, e) {
            if (null !== a) {
                var f = a.memoizedProps;
                if (cz(f, d) && a.ref === b.ref)
                    if (gt = !1, b.pendingProps = d = f, !gT(a, e)) return b.lanes = a.lanes, gS(a, b, e);
                    else 0 != (131072 & a.flags) && (gt = !0)
            }
            return gE(a, b, c, d, e)
        }

        function gy(a, b, c, d) {
            var e = d.children,
                f = null !== a ? a.memoizedState : null;
            if (null === a && null === b.stateNode && (b.stateNode = {
                    _visibility: 1,
                    _pendingMarkers: null,
                    _retryCache: null,
                    _transitions: null
                }), "hidden" === d.mode) {
                if (0 != (128 & b.flags)) {
                    if (f = null !== f ? f.baseLanes | c : c, null !== a) {
                        for (d = b.child = a.child, e = 0; null !== d;) e = e | d.lanes | d.childLanes, d = d.sibling;
                        d = e & ~f
                    } else d = 0, b.child = null;
                    return gA(a, b, f, c, d)
                }
                if (0 == (0x20000000 & c)) return d = b.lanes = 0x20000000, gA(a, b, null !== f ? f.baseLanes | c : c, c, d);
                b.memoizedState = {
                    baseLanes: 0,
                    cachePool: null
                }, null !== a && eb(b, null !== f ? f.cachePool : null), null !== f ? eJ(b, f) : eK(), eQ(b)
            } else null !== f ? (eb(b, f.cachePool), eJ(b, f), eR(), b.memoizedState = null) : (null !== a && eb(b, null), eK(), eR());
            return gu(a, b, e, c), b.child
        }

        function gz(a, b) {
            return null !== a && 22 === a.tag || null !== b.stateNode || (b.stateNode = {
                _visibility: 1,
                _pendingMarkers: null,
                _retryCache: null,
                _transitions: null
            }), b.sibling
        }

        function gA(a, b, c, d, e) {
            var f = ea();
            return b.memoizedState = {
                baseLanes: c,
                cachePool: f = null === f ? null : {
                    parent: d0._currentValue,
                    pool: f
                }
            }, null !== a && eb(b, null), eK(), eQ(b), null !== a && dT(a, b, d, !0), b.childLanes = e, null
        }

        function gB(a, b) {
            return (b = gN({
                mode: b.mode,
                children: b.children
            }, a.mode)).ref = a.ref, a.child = b, b.return = a, b
        }

        function gC(a, b, c) {
            return et(b, a.child, null, c), a = gB(b, b.pendingProps), a.flags |= 2, eS(b), b.memoizedState = null, a
        }

        function gD(a, b) {
            var c = b.ref;
            if (null === c) null !== a && null !== a.ref && (b.flags |= 4194816);
            else {
                if ("function" != typeof c && "object" != typeof c) throw Error(i(284));
                (null === a || a.ref !== c) && (b.flags |= 4194816)
            }
        }

        function gE(a, b, c, d, e) {
            return (dV(b), c = e6(a, b, c, d, void 0, e), d = fa(), null === a || gt) ? (dB && d && dw(b), b.flags |= 1, gu(a, b, c, e), b.child) : (fb(a, b, e), gS(a, b, e))
        }

        function gF(a, b, c, d, e, f) {
            return (dV(b), b.updateQueue = null, c = e8(b, d, c, e), e7(a), d = fa(), null === a || gt) ? (dB && d && dw(b), b.flags |= 1, gu(a, b, c, f), b.child) : (fb(a, b, f), gS(a, b, f))
        }

        function gG(a, b, c, d, e) {
            if (dV(b), null === b.stateNode) {
                var f = c7,
                    g = c.contextType;
                "object" == typeof g && null !== g && (f = dW(g)), b.memoizedState = null !== (f = new c(d, f)).state && void 0 !== f.state ? f.state : null, f.updater = gg, b.stateNode = f, f._reactInternals = b, (f = b.stateNode).props = d, f.state = b.memoizedState, f.refs = {}, ew(b), g = c.contextType, f.context = "object" == typeof g && null !== g ? dW(g) : c7, f.state = b.memoizedState, "function" == typeof(g = c.getDerivedStateFromProps) && (gf(b, c, g, d), f.state = b.memoizedState), "function" == typeof c.getDerivedStateFromProps || "function" == typeof f.getSnapshotBeforeUpdate || "function" != typeof f.UNSAFE_componentWillMount && "function" != typeof f.componentWillMount || (g = f.state, "function" == typeof f.componentWillMount && f.componentWillMount(), "function" == typeof f.UNSAFE_componentWillMount && f.UNSAFE_componentWillMount(), g !== f.state && gg.enqueueReplaceState(f, f.state, null), eE(b, d, f, e), eD(), f.state = b.memoizedState), "function" == typeof f.componentDidMount && (b.flags |= 4194308), d = !0
            } else if (null === a) {
                f = b.stateNode;
                var h = b.memoizedProps,
                    i = gj(c, h);
                f.props = i;
                var j = f.context,
                    k = c.contextType;
                g = c7, "object" == typeof k && null !== k && (g = dW(k));
                var l = c.getDerivedStateFromProps;
                k = "function" == typeof l || "function" == typeof f.getSnapshotBeforeUpdate, h = b.pendingProps !== h, k || "function" != typeof f.UNSAFE_componentWillReceiveProps && "function" != typeof f.componentWillReceiveProps || (h || j !== g) && gi(b, f, d, g), ev = !1;
                var m = b.memoizedState;
                f.state = m, eE(b, d, f, e), eD(), j = b.memoizedState, h || m !== j || ev ? ("function" == typeof l && (gf(b, c, l, d), j = b.memoizedState), (i = ev || gh(b, c, i, d, m, j, g)) ? (k || "function" != typeof f.UNSAFE_componentWillMount && "function" != typeof f.componentWillMount || ("function" == typeof f.componentWillMount && f.componentWillMount(), "function" == typeof f.UNSAFE_componentWillMount && f.UNSAFE_componentWillMount()), "function" == typeof f.componentDidMount && (b.flags |= 4194308)) : ("function" == typeof f.componentDidMount && (b.flags |= 4194308), b.memoizedProps = d, b.memoizedState = j), f.props = d, f.state = j, f.context = g, d = i) : ("function" == typeof f.componentDidMount && (b.flags |= 4194308), d = !1)
            } else {
                f = b.stateNode, ex(a, b), k = gj(c, g = b.memoizedProps), f.props = k, l = b.pendingProps, m = f.context, j = c.contextType, i = c7, "object" == typeof j && null !== j && (i = dW(j)), (j = "function" == typeof(h = c.getDerivedStateFromProps) || "function" == typeof f.getSnapshotBeforeUpdate) || "function" != typeof f.UNSAFE_componentWillReceiveProps && "function" != typeof f.componentWillReceiveProps || (g !== l || m !== i) && gi(b, f, d, i), ev = !1, m = b.memoizedState, f.state = m, eE(b, d, f, e), eD();
                var n = b.memoizedState;
                g !== l || m !== n || ev || null !== a && null !== a.dependencies && dU(a.dependencies) ? ("function" == typeof h && (gf(b, c, h, d), n = b.memoizedState), (k = ev || gh(b, c, k, d, m, n, i) || null !== a && null !== a.dependencies && dU(a.dependencies)) ? (j || "function" != typeof f.UNSAFE_componentWillUpdate && "function" != typeof f.componentWillUpdate || ("function" == typeof f.componentWillUpdate && f.componentWillUpdate(d, n, i), "function" == typeof f.UNSAFE_componentWillUpdate && f.UNSAFE_componentWillUpdate(d, n, i)), "function" == typeof f.componentDidUpdate && (b.flags |= 4), "function" == typeof f.getSnapshotBeforeUpdate && (b.flags |= 1024)) : ("function" != typeof f.componentDidUpdate || g === a.memoizedProps && m === a.memoizedState || (b.flags |= 4), "function" != typeof f.getSnapshotBeforeUpdate || g === a.memoizedProps && m === a.memoizedState || (b.flags |= 1024), b.memoizedProps = d, b.memoizedState = n), f.props = d, f.state = n, f.context = i, d = k) : ("function" != typeof f.componentDidUpdate || g === a.memoizedProps && m === a.memoizedState || (b.flags |= 4), "function" != typeof f.getSnapshotBeforeUpdate || g === a.memoizedProps && m === a.memoizedState || (b.flags |= 1024), d = !1)
            }
            return f = d, gD(a, b), d = 0 != (128 & b.flags), f || d ? (f = b.stateNode, c = d && "function" != typeof c.getDerivedStateFromError ? null : f.render(), b.flags |= 1, null !== a && d ? (b.child = et(b, a.child, null, e), b.child = et(b, null, c, e)) : gu(a, b, c, e), b.memoizedState = f.state, a = b.child) : a = gS(a, b, e), a
        }

        function gH(a, b, c, d) {
            return dJ(), b.flags |= 256, gu(a, b, c, d), b.child
        }
        var gI = {
            dehydrated: null,
            treeContext: null,
            retryLane: 0,
            hydrationErrors: null
        };

        function gJ(a) {
            return {
                baseLanes: a,
                cachePool: ec()
            }
        }

        function gK(a, b, c) {
            return a = null !== a ? a.childLanes & ~c : 0, b && (a |= hW), a
        }

        function gL(a, b, c) {
            var d, e = b.pendingProps,
                f = !1,
                g = 0 != (128 & b.flags);
            if ((d = g) || (d = (null === a || null !== a.memoizedState) && 0 != (2 & eT.current)), d && (f = !0, b.flags &= -129), d = 0 != (32 & b.flags), b.flags &= -33, null === a) {
                if (dB) {
                    if (f ? eO(b) : eR(), (a = dA) ? null !== (a = null !== (a = jE(a, dD)) && "&" !== a.data ? a : null) && (b.memoizedState = {
                            dehydrated: a,
                            treeContext: null !== dr ? {
                                id: ds,
                                overflow: dt
                            } : null,
                            retryLane: 0x20000000,
                            hydrationErrors: null
                        }, (c = dg(a)).return = b, b.child = c, dz = b, dA = null) : a = null, null === a) throw dF(b);
                    return jG(a) ? b.lanes = 32 : b.lanes = 0x20000000, null
                }
                var h = e.children;
                return (e = e.fallback, f) ? (eR(), h = gN({
                    mode: "hidden",
                    children: h
                }, f = b.mode), e = de(e, f, c, null), h.return = b, e.return = b, h.sibling = e, b.child = h, (e = b.child).memoizedState = gJ(c), e.childLanes = gK(a, d, c), b.memoizedState = gI, gz(null, e)) : (eO(b), gM(b, h))
            }
            var j = a.memoizedState;
            if (null !== j && null !== (h = j.dehydrated)) {
                if (g) 256 & b.flags ? (eO(b), b.flags &= -257, b = gO(a, b, c)) : null !== b.memoizedState ? (eR(), b.child = a.child, b.flags |= 128, b = null) : (eR(), h = e.fallback, f = b.mode, e = gN({
                    mode: "visible",
                    children: e.children
                }, f), h = de(h, f, c, null), h.flags |= 2, e.return = b, h.return = b, e.sibling = h, b.child = e, et(b, a.child, null, c), (e = b.child).memoizedState = gJ(c), e.childLanes = gK(a, d, c), b.memoizedState = gI, b = gz(null, e));
                else if (eO(b), jG(h)) {
                    if (d = h.nextSibling && h.nextSibling.dataset) var k = d.dgst;
                    d = k, (e = Error(i(419))).stack = "", e.digest = d, dL({
                        value: e,
                        source: null,
                        stack: null
                    }), b = gO(a, b, c)
                } else if (gt || dT(a, b, c, !1), d = 0 != (c & a.childLanes), gt || d) {
                    if (null !== (d = hJ) && 0 !== (e = aC(d, c)) && e !== j.retryLane) throw j.retryLane = e, c4(a, e), ig(d, a, e), gs;
                    jF(h) || is(), b = gO(a, b, c)
                } else jF(h) ? (b.flags |= 192, b.child = a.child, b = null) : (a = j.treeContext, dA = jH(h.nextSibling), dz = b, dB = !0, dC = null, dD = !1, null !== a && dy(b, a), b = gM(b, e.children), b.flags |= 4096);
                return b
            }
            return f ? (eR(), h = e.fallback, f = b.mode, k = (j = a.child).sibling, (e = db(j, {
                mode: "hidden",
                children: e.children
            })).subtreeFlags = 0x3e00000 & j.subtreeFlags, null !== k ? h = db(k, h) : (h = de(h, f, c, null), h.flags |= 2), h.return = b, e.return = b, e.sibling = h, b.child = e, gz(null, e), e = b.child, null === (h = a.child.memoizedState) ? h = gJ(c) : (null !== (f = h.cachePool) ? (j = d0._currentValue, f = f.parent !== j ? {
                parent: j,
                pool: j
            } : f) : f = ec(), h = {
                baseLanes: h.baseLanes | c,
                cachePool: f
            }), e.memoizedState = h, e.childLanes = gK(a, d, c), b.memoizedState = gI, gz(a.child, e)) : (eO(b), a = (c = a.child).sibling, (c = db(c, {
                mode: "visible",
                children: e.children
            })).return = b, c.sibling = null, null !== a && (null === (d = b.deletions) ? (b.deletions = [a], b.flags |= 16) : d.push(a)), b.child = c, b.memoizedState = null, c)
        }

        function gM(a, b) {
            return (b = gN({
                mode: "visible",
                children: b
            }, a.mode)).return = a, a.child = b
        }

        function gN(a, b) {
            return (a = c9(22, a, null, b)).lanes = 0, a
        }

        function gO(a, b, c) {
            return et(b, a.child, null, c), a = gM(b, b.pendingProps.children), a.flags |= 2, b.memoizedState = null, a
        }

        function gP(a, b, c) {
            a.lanes |= b;
            var d = a.alternate;
            null !== d && (d.lanes |= b), dR(a.return, b, c)
        }

        function gQ(a, b, c, d, e, f) {
            var g = a.memoizedState;
            null === g ? a.memoizedState = {
                isBackwards: b,
                rendering: null,
                renderingStartTime: 0,
                last: d,
                tail: c,
                tailMode: e,
                treeForkCount: f
            } : (g.isBackwards = b, g.rendering = null, g.renderingStartTime = 0, g.last = d, g.tail = c, g.tailMode = e, g.treeForkCount = f)
        }

        function gR(a, b, c) {
            var d = b.pendingProps,
                e = d.revealOrder,
                f = d.tail;
            d = d.children;
            var g = eT.current,
                h = 0 != (2 & g);
            if (h ? (g = 1 & g | 2, b.flags |= 128) : g &= 1, P(eT, g), gu(a, b, d, c), d = dB ? dn : 0, !h && null !== a && 0 != (128 & a.flags)) a: for (a = b.child; null !== a;) {
                if (13 === a.tag) null !== a.memoizedState && gP(a, c, b);
                else if (19 === a.tag) gP(a, c, b);
                else if (null !== a.child) {
                    a.child.return = a, a = a.child;
                    continue
                }
                if (a === b) break;
                for (; null === a.sibling;) {
                    if (null === a.return || a.return === b) break a;
                    a = a.return
                }
                a.sibling.return = a.return, a = a.sibling
            }
            switch (e) {
                case "forwards":
                    for (c = b.child, e = null; null !== c;) null !== (a = c.alternate) && null === eU(a) && (e = c), c = c.sibling;
                    null === (c = e) ? (e = b.child, b.child = null) : (e = c.sibling, c.sibling = null), gQ(b, !1, e, c, f, d);
                    break;
                case "backwards":
                case "unstable_legacy-backwards":
                    for (c = null, e = b.child, b.child = null; null !== e;) {
                        if (null !== (a = e.alternate) && null === eU(a)) {
                            b.child = e;
                            break
                        }
                        a = e.sibling, e.sibling = c, c = e, e = a
                    }
                    gQ(b, !0, c, null, f, d);
                    break;
                case "together":
                    gQ(b, !1, null, null, void 0, d);
                    break;
                default:
                    b.memoizedState = null
            }
            return b.child
        }

        function gS(a, b, c) {
            if (null !== a && (b.dependencies = a.dependencies), hT |= b.lanes, 0 == (c & b.childLanes)) {
                if (null === a) return null;
                else if (dT(a, b, c, !1), 0 == (c & b.childLanes)) return null
            }
            if (null !== a && b.child !== a.child) throw Error(i(153));
            if (null !== b.child) {
                for (c = db(a = b.child, a.pendingProps), b.child = c, c.return = b; null !== a.sibling;) a = a.sibling, (c = c.sibling = db(a, a.pendingProps)).return = b;
                c.sibling = null
            }
            return b.child
        }

        function gT(a, b) {
            return 0 != (a.lanes & b) || !!(null !== (a = a.dependencies) && dU(a))
        }

        function gU(a, b, c) {
            if (null !== a)
                if (a.memoizedProps !== b.pendingProps) gt = !0;
                else {
                    if (!gT(a, c) && 0 == (128 & b.flags)) return gt = !1,
                        function(a, b, c) {
                            switch (b.tag) {
                                case 3:
                                    U(b, b.stateNode.containerInfo), dP(b, d0, a.memoizedState.cache), dJ();
                                    break;
                                case 27:
                                case 5:
                                    W(b);
                                    break;
                                case 4:
                                    U(b, b.stateNode.containerInfo);
                                    break;
                                case 10:
                                    dP(b, b.type, b.memoizedProps.value);
                                    break;
                                case 31:
                                    if (null !== b.memoizedState) return b.flags |= 128, eP(b), null;
                                    break;
                                case 13:
                                    var d = b.memoizedState;
                                    if (null !== d) {
                                        if (null !== d.dehydrated) return eO(b), b.flags |= 128, null;
                                        if (0 != (c & b.child.childLanes)) return gL(a, b, c);
                                        return eO(b), null !== (a = gS(a, b, c)) ? a.sibling : null
                                    }
                                    eO(b);
                                    break;
                                case 19:
                                    var e = 0 != (128 & a.flags);
                                    if ((d = 0 != (c & b.childLanes)) || (dT(a, b, c, !1), d = 0 != (c & b.childLanes)), e) {
                                        if (d) return gR(a, b, c);
                                        b.flags |= 128
                                    }
                                    if (null !== (e = b.memoizedState) && (e.rendering = null, e.tail = null, e.lastEffect = null), P(eT, eT.current), !d) return null;
                                    break;
                                case 22:
                                    return b.lanes = 0, gy(a, b, c, b.pendingProps);
                                case 24:
                                    dP(b, d0, a.memoizedState.cache)
                            }
                            return gS(a, b, c)
                        }(a, b, c);
                    gt = 0 != (131072 & a.flags)
                }
            else gt = !1, dB && 0 != (1048576 & b.flags) && dv(b, dn, b.index);
            switch (b.lanes = 0, b.tag) {
                case 16:
                    a: {
                        var d = b.pendingProps;
                        if (a = ej(b.elementType), b.type = a, "function" == typeof a) da(a) ? (d = gj(a, d), b.tag = 1, b = gG(null, b, a, d, c)) : (b.tag = 0, b = gE(null, b, a, d, c));
                        else {
                            if (null != a) {
                                var e = a.$$typeof;
                                if (e === x) {
                                    b.tag = 11, b = gv(null, b, a, d, c);
                                    break a
                                }
                                if (e === A) {
                                    b.tag = 14, b = gw(null, b, a, d, c);
                                    break a
                                }
                            }
                            throw Error(i(306, b = function a(b) {
                                if (null == b) return null;
                                if ("function" == typeof b) return b.$$typeof === G ? null : b.displayName || b.name || null;
                                if ("string" == typeof b) return b;
                                switch (b) {
                                    case s:
                                        return "Fragment";
                                    case u:
                                        return "Profiler";
                                    case t:
                                        return "StrictMode";
                                    case y:
                                        return "Suspense";
                                    case z:
                                        return "SuspenseList";
                                    case C:
                                        return "Activity"
                                }
                                if ("object" == typeof b) switch (b.$$typeof) {
                                    case r:
                                        return "Portal";
                                    case w:
                                        return b.displayName || "Context";
                                    case v:
                                        return (b._context.displayName || "Context") + ".Consumer";
                                    case x:
                                        var c = b.render;
                                        return (b = b.displayName) || (b = "" !== (b = c.displayName || c.name || "") ? "ForwardRef(" + b + ")" : "ForwardRef"), b;
                                    case A:
                                        return null !== (c = b.displayName || null) ? c : a(b.type) || "Memo";
                                    case B:
                                        c = b._payload, b = b._init;
                                        try {
                                            return a(b(c))
                                        } catch (a) {}
                                }
                                return null
                            }(a) || a, ""))
                        }
                    }
                    return b;
                case 0:
                    return gE(a, b, b.type, b.pendingProps, c);
                case 1:
                    return e = gj(d = b.type, b.pendingProps), gG(a, b, d, e, c);
                case 3:
                    a: {
                        if (U(b, b.stateNode.containerInfo), null === a) throw Error(i(387));d = b.pendingProps;
                        var f = b.memoizedState;e = f.element,
                        ex(a, b),
                        eE(b, d, null, c);
                        var g = b.memoizedState;
                        if (dP(b, d0, d = g.cache), d !== f.cache && dS(b, [d0], c, !0), eD(), d = g.element, f.isDehydrated)
                            if (f = {
                                    element: d,
                                    isDehydrated: !1,
                                    cache: g.cache
                                }, b.updateQueue.baseState = f, b.memoizedState = f, 256 & b.flags) {
                                b = gH(a, b, d, c);
                                break a
                            } else if (d !== e) {
                            dL(e = dj(Error(i(424)), b)), b = gH(a, b, d, c);
                            break a
                        } else
                            for (dA = jH((a = 9 === (a = b.stateNode.containerInfo).nodeType ? a.body : "HTML" === a.nodeName ? a.ownerDocument.body : a).firstChild), dz = b, dB = !0, dC = null, dD = !0, c = eu(b, null, d, c), b.child = c; c;) c.flags = -3 & c.flags | 4096, c = c.sibling;
                        else {
                            if (dJ(), d === e) {
                                b = gS(a, b, c);
                                break a
                            }
                            gu(a, b, d, c)
                        }
                        b = b.child
                    }
                    return b;
                case 26:
                    return gD(a, b), null === a ? (c = jT(b.type, null, b.pendingProps, null)) ? b.memoizedState = c : dB || (c = b.type, a = b.pendingProps, (d = jq(S.current).createElement(c))[aI] = b, d[aJ] = a, jm(d, c, a), aV(d), b.stateNode = d) : b.memoizedState = jT(b.type, a.memoizedProps, b.pendingProps, a.memoizedState), null;
                case 27:
                    return W(b), null === a && dB && (d = b.stateNode = jL(b.type, b.pendingProps, S.current), dz = b, dD = !0, e = dA, jA(b.type) ? (jI = e, dA = jH(d.firstChild)) : dA = e), gu(a, b, b.pendingProps.children, c), gD(a, b), null === a && (b.flags |= 4194304), b.child;
                case 5:
                    return null === a && dB && ((e = d = dA) && (null !== (d = function(a, b, c, d) {
                        for (; 1 === a.nodeType;) {
                            if (a.nodeName.toLowerCase() !== b.toLowerCase()) {
                                if (!d && ("INPUT" !== a.nodeName || "hidden" !== a.type)) break
                            } else if (d) {
                                if (!a[aP]) switch (b) {
                                    case "meta":
                                        if (!a.hasAttribute("itemprop")) break;
                                        return a;
                                    case "link":
                                        if ("stylesheet" === (e = a.getAttribute("rel")) && a.hasAttribute("data-precedence") || e !== c.rel || a.getAttribute("href") !== (null == c.href || "" === c.href ? null : c.href) || a.getAttribute("crossorigin") !== (null == c.crossOrigin ? null : c.crossOrigin) || a.getAttribute("title") !== (null == c.title ? null : c.title)) break;
                                        return a;
                                    case "style":
                                        if (a.hasAttribute("data-precedence")) break;
                                        return a;
                                    case "script":
                                        if (((e = a.getAttribute("src")) !== (null == c.src ? null : c.src) || a.getAttribute("type") !== (null == c.type ? null : c.type) || a.getAttribute("crossorigin") !== (null == c.crossOrigin ? null : c.crossOrigin)) && e && a.hasAttribute("async") && !a.hasAttribute("itemprop")) break;
                                        return a;
                                    default:
                                        return a
                                }
                            } else {
                                if ("input" !== b || "hidden" !== a.type) return a;
                                var e = null == c.name ? null : "" + c.name;
                                if ("hidden" === c.type && a.getAttribute("name") === e) return a
                            }
                            if (null === (a = jH(a.nextSibling))) break
                        }
                        return null
                    }(d, b.type, b.pendingProps, dD)) ? (b.stateNode = d, dz = b, dA = jH(d.firstChild), dD = !1, e = !0) : e = !1), e || dF(b)), W(b), e = b.type, f = b.pendingProps, g = null !== a ? a.memoizedProps : null, d = f.children, jt(e, f) ? d = null : null !== g && jt(e, g) && (b.flags |= 32), null !== b.memoizedState && (ka._currentValue = e = e6(a, b, e9, null, null, c)), gD(a, b), gu(a, b, d, c), b.child;
                case 6:
                    return null === a && dB && ((a = c = dA) && (null !== (c = function(a, b, c) {
                        if ("" === b) return null;
                        for (; 3 !== a.nodeType;)
                            if ((1 !== a.nodeType || "INPUT" !== a.nodeName || "hidden" !== a.type) && !c || null === (a = jH(a.nextSibling))) return null;
                        return a
                    }(c, b.pendingProps, dD)) ? (b.stateNode = c, dz = b, dA = null, a = !0) : a = !1), a || dF(b)), null;
                case 13:
                    return gL(a, b, c);
                case 4:
                    return U(b, b.stateNode.containerInfo), d = b.pendingProps, null === a ? b.child = et(b, null, d, c) : gu(a, b, d, c), b.child;
                case 11:
                    return gv(a, b, b.type, b.pendingProps, c);
                case 7:
                    return gu(a, b, b.pendingProps, c), b.child;
                case 8:
                case 12:
                    return gu(a, b, b.pendingProps.children, c), b.child;
                case 10:
                    return d = b.pendingProps, dP(b, b.type, d.value), gu(a, b, d.children, c), b.child;
                case 9:
                    return e = b.type._context, d = b.pendingProps.children, dV(b), d = d(e = dW(e)), b.flags |= 1, gu(a, b, d, c), b.child;
                case 14:
                    return gw(a, b, b.type, b.pendingProps, c);
                case 15:
                    return gx(a, b, b.type, b.pendingProps, c);
                case 19:
                    return gR(a, b, c);
                case 31:
                    var h = a,
                        j = b,
                        k = c,
                        l = j.pendingProps,
                        m = 0 != (128 & j.flags);
                    if (j.flags &= -129, null === h) {
                        if (dB) {
                            if ("hidden" === l.mode) return h = gB(j, l), j.lanes = 0x20000000, gz(null, h);
                            if (eP(j), (h = dA) ? null !== (h = null !== (h = jE(h, dD)) && "&" === h.data ? h : null) && (j.memoizedState = {
                                    dehydrated: h,
                                    treeContext: null !== dr ? {
                                        id: ds,
                                        overflow: dt
                                    } : null,
                                    retryLane: 0x20000000,
                                    hydrationErrors: null
                                }, (k = dg(h)).return = j, j.child = k, dz = j, dA = null) : h = null, null === h) throw dF(j);
                            return j.lanes = 0x20000000, null
                        }
                        return gB(j, l)
                    }
                    var n = h.memoizedState;
                    if (null !== n) {
                        var o = n.dehydrated;
                        if (eP(j), m)
                            if (256 & j.flags) j.flags &= -257, j = gC(h, j, k);
                            else if (null !== j.memoizedState) j.child = h.child, j.flags |= 128, j = null;
                        else throw Error(i(558));
                        else if (gt || dT(h, j, k, !1), m = 0 != (k & h.childLanes), gt || m) {
                            if (null !== (l = hJ) && 0 !== (o = aC(l, k)) && o !== n.retryLane) throw n.retryLane = o, c4(h, o), ig(l, h, o), gs;
                            is(), j = gC(h, j, k)
                        } else h = n.treeContext, dA = jH(o.nextSibling), dz = j, dB = !0, dC = null, dD = !1, null !== h && dy(j, h), j = gB(j, l), j.flags |= 4096;
                        return j
                    }
                    return (h = db(h.child, {
                        mode: l.mode,
                        children: l.children
                    })).ref = j.ref, j.child = h, h.return = j, h;
                case 22:
                    return gy(a, b, c, b.pendingProps);
                case 24:
                    return dV(b), d = dW(d0), null === a ? (null === (e = ea()) && (e = hJ, f = d1(), e.pooledCache = f, f.refCount++, null !== f && (e.pooledCacheLanes |= c), e = f), b.memoizedState = {
                        parent: d,
                        cache: e
                    }, ew(b), dP(b, d0, e)) : (0 != (a.lanes & c) && (ex(a, b), eE(b, null, null, c), eD()), e = a.memoizedState, f = b.memoizedState, e.parent !== d ? (e = {
                        parent: d,
                        cache: d
                    }, b.memoizedState = e, 0 === b.lanes && (b.memoizedState = b.updateQueue.baseState = e), dP(b, d0, d)) : (dP(b, d0, d = f.cache), d !== e.cache && dS(b, [d0], c, !0))), gu(a, b, b.pendingProps.children, c), b.child;
                case 29:
                    throw b.pendingProps
            }
            throw Error(i(156, b.tag))
        }

        function gV(a) {
            a.flags |= 4
        }

        function gW(a, b, c, d, e) {
            if ((b = 0 != (32 & a.mode)) && (b = !1), b) {
                if (a.flags |= 0x1000000, (0x13ffff40 & e) === e)
                    if (a.stateNode.complete) a.flags |= 8192;
                    else if (ip()) a.flags |= 8192;
                else throw ek = eg, ee
            } else a.flags &= -0x1000001
        }

        function gX(a, b) {
            if ("stylesheet" !== b.type || 0 != (4 & b.state.loading)) a.flags &= -0x1000001;
            else if (a.flags |= 0x1000000, !j4(b))
                if (ip()) a.flags |= 8192;
                else throw ek = eg, ee
        }

        function gY(a, b) {
            null !== b && (a.flags |= 4), 16384 & a.flags && (b = 22 !== a.tag ? ax() : 0x20000000, a.lanes |= b, hX |= b)
        }

        function gZ(a, b) {
            if (!dB) switch (a.tailMode) {
                case "hidden":
                    b = a.tail;
                    for (var c = null; null !== b;) null !== b.alternate && (c = b), b = b.sibling;
                    null === c ? a.tail = null : c.sibling = null;
                    break;
                case "collapsed":
                    c = a.tail;
                    for (var d = null; null !== c;) null !== c.alternate && (d = c), c = c.sibling;
                    null === d ? b || null === a.tail ? a.tail = null : a.tail.sibling = null : d.sibling = null
            }
        }

        function g$(a) {
            var b = null !== a.alternate && a.alternate.child === a.child,
                c = 0,
                d = 0;
            if (b)
                for (var e = a.child; null !== e;) c |= e.lanes | e.childLanes, d |= 0x3e00000 & e.subtreeFlags, d |= 0x3e00000 & e.flags, e.return = a, e = e.sibling;
            else
                for (e = a.child; null !== e;) c |= e.lanes | e.childLanes, d |= e.subtreeFlags, d |= e.flags, e.return = a, e = e.sibling;
            return a.subtreeFlags |= d, a.childLanes = c, b
        }

        function g_(a, b) {
            switch (dx(b), b.tag) {
                case 3:
                    dQ(d0), V();
                    break;
                case 26:
                case 27:
                case 5:
                    X(b);
                    break;
                case 4:
                    V();
                    break;
                case 31:
                    null !== b.memoizedState && eS(b);
                    break;
                case 13:
                    eS(b);
                    break;
                case 19:
                    O(eT);
                    break;
                case 10:
                    dQ(b.type);
                    break;
                case 22:
                case 23:
                    eS(b), eL(), null !== a && O(d9);
                    break;
                case 24:
                    dQ(d0)
            }
        }

        function g0(a, b) {
            try {
                var c = b.updateQueue,
                    d = null !== c ? c.lastEffect : null;
                if (null !== d) {
                    var e = d.next;
                    c = e;
                    do {
                        if ((c.tag & a) === a) {
                            d = void 0;
                            var f = c.create;
                            c.inst.destroy = d = f()
                        }
                        c = c.next
                    } while (c !== e)
                }
            } catch (a) {
                iH(b, b.return, a)
            }
        }

        function g1(a, b, c) {
            try {
                var d = b.updateQueue,
                    e = null !== d ? d.lastEffect : null;
                if (null !== e) {
                    var f = e.next;
                    d = f;
                    do {
                        if ((d.tag & a) === a) {
                            var g = d.inst,
                                h = g.destroy;
                            if (void 0 !== h) {
                                g.destroy = void 0, e = b;
                                try {
                                    h()
                                } catch (a) {
                                    iH(e, c, a)
                                }
                            }
                        }
                        d = d.next
                    } while (d !== f)
                }
            } catch (a) {
                iH(b, b.return, a)
            }
        }

        function g2(a) {
            var b = a.updateQueue;
            if (null !== b) {
                var c = a.stateNode;
                try {
                    eG(b, c)
                } catch (b) {
                    iH(a, a.return, b)
                }
            }
        }

        function g3(a, b, c) {
            c.props = gj(a.type, a.memoizedProps), c.state = a.memoizedState;
            try {
                c.componentWillUnmount()
            } catch (c) {
                iH(a, b, c)
            }
        }

        function g4(a, b) {
            try {
                var c = a.ref;
                if (null !== c) {
                    switch (a.tag) {
                        case 26:
                        case 27:
                        case 5:
                            var d = a.stateNode;
                            break;
                        default:
                            d = a.stateNode
                    }
                    "function" == typeof c ? a.refCleanup = c(d) : c.current = d
                }
            } catch (c) {
                iH(a, b, c)
            }
        }

        function g5(a, b) {
            var c = a.ref,
                d = a.refCleanup;
            if (null !== c)
                if ("function" == typeof d) try {
                    d()
                } catch (c) {
                    iH(a, b, c)
                } finally {
                    a.refCleanup = null, null != (a = a.alternate) && (a.refCleanup = null)
                } else if ("function" == typeof c) try {
                    c(null)
                } catch (c) {
                    iH(a, b, c)
                } else c.current = null
        }

        function g6(a) {
            var b = a.type,
                c = a.memoizedProps,
                d = a.stateNode;
            try {
                switch (b) {
                    case "button":
                    case "input":
                    case "select":
                    case "textarea":
                        c.autoFocus && d.focus();
                        break;
                    case "img":
                        c.src ? d.src = c.src : c.srcSet && (d.srcset = c.srcSet)
                }
            } catch (b) {
                iH(a, a.return, b)
            }
        }

        function g7(a, b, c) {
            try {
                var d = a.stateNode;
                (function(a, b, c, d) {
                    switch (b) {
                        case "div":
                        case "span":
                        case "svg":
                        case "path":
                        case "a":
                        case "g":
                        case "p":
                        case "li":
                            break;
                        case "input":
                            var e = null,
                                f = null,
                                g = null,
                                h = null,
                                j = null,
                                k = null,
                                l = null;
                            for (o in c) {
                                var m = c[o];
                                if (c.hasOwnProperty(o) && null != m) switch (o) {
                                    case "checked":
                                    case "value":
                                        break;
                                    case "defaultValue":
                                        j = m;
                                    default:
                                        d.hasOwnProperty(o) || jk(a, b, o, null, d, m)
                                }
                            }
                            for (var n in d) {
                                var o = d[n];
                                if (m = c[n], d.hasOwnProperty(n) && (null != o || null != m)) switch (n) {
                                    case "type":
                                        f = o;
                                        break;
                                    case "name":
                                        e = o;
                                        break;
                                    case "checked":
                                        k = o;
                                        break;
                                    case "defaultChecked":
                                        l = o;
                                        break;
                                    case "value":
                                        g = o;
                                        break;
                                    case "defaultValue":
                                        h = o;
                                        break;
                                    case "children":
                                    case "dangerouslySetInnerHTML":
                                        if (null != o) throw Error(i(137, b));
                                        break;
                                    default:
                                        o !== m && jk(a, b, n, o, d, m)
                                }
                            }
                            bb(a, g, h, j, k, l, f, e);
                            return;
                        case "select":
                            for (f in o = g = h = n = null, c)
                                if (j = c[f], c.hasOwnProperty(f) && null != j) switch (f) {
                                    case "value":
                                        break;
                                    case "multiple":
                                        o = j;
                                    default:
                                        d.hasOwnProperty(f) || jk(a, b, f, null, d, j)
                                }
                            for (e in d)
                                if (f = d[e], j = c[e], d.hasOwnProperty(e) && (null != f || null != j)) switch (e) {
                                    case "value":
                                        n = f;
                                        break;
                                    case "defaultValue":
                                        h = f;
                                        break;
                                    case "multiple":
                                        g = f;
                                    default:
                                        f !== j && jk(a, b, e, f, d, j)
                                }
                            b = h, c = g, d = o, null != n ? be(a, !!c, n, !1) : !!d != !!c && (null != b ? be(a, !!c, b, !0) : be(a, !!c, c ? [] : "", !1));
                            return;
                        case "textarea":
                            for (h in o = n = null, c)
                                if (e = c[h], c.hasOwnProperty(h) && null != e && !d.hasOwnProperty(h)) switch (h) {
                                    case "value":
                                    case "children":
                                        break;
                                    default:
                                        jk(a, b, h, null, d, e)
                                }
                            for (g in d)
                                if (e = d[g], f = c[g], d.hasOwnProperty(g) && (null != e || null != f)) switch (g) {
                                    case "value":
                                        n = e;
                                        break;
                                    case "defaultValue":
                                        o = e;
                                        break;
                                    case "children":
                                        break;
                                    case "dangerouslySetInnerHTML":
                                        if (null != e) throw Error(i(91));
                                        break;
                                    default:
                                        e !== f && jk(a, b, g, e, d, f)
                                }
                            bf(a, n, o);
                            return;
                        case "option":
                            for (var p in c) n = c[p], c.hasOwnProperty(p) && null != n && !d.hasOwnProperty(p) && ("selected" === p ? a.selected = !1 : jk(a, b, p, null, d, n));
                            for (j in d) n = d[j], o = c[j], d.hasOwnProperty(j) && n !== o && (null != n || null != o) && ("selected" === j ? a.selected = n && "function" != typeof n && "symbol" != typeof n : jk(a, b, j, n, d, o));
                            return;
                        case "img":
                        case "link":
                        case "area":
                        case "base":
                        case "br":
                        case "col":
                        case "embed":
                        case "hr":
                        case "keygen":
                        case "meta":
                        case "param":
                        case "source":
                        case "track":
                        case "wbr":
                        case "menuitem":
                            for (var q in c) n = c[q], c.hasOwnProperty(q) && null != n && !d.hasOwnProperty(q) && jk(a, b, q, null, d, n);
                            for (k in d)
                                if (n = d[k], o = c[k], d.hasOwnProperty(k) && n !== o && (null != n || null != o)) switch (k) {
                                    case "children":
                                    case "dangerouslySetInnerHTML":
                                        if (null != n) throw Error(i(137, b));
                                        break;
                                    default:
                                        jk(a, b, k, n, d, o)
                                }
                            return;
                        default:
                            if (bl(b)) {
                                for (var r in c) n = c[r], c.hasOwnProperty(r) && void 0 !== n && !d.hasOwnProperty(r) && jl(a, b, r, void 0, d, n);
                                for (l in d) n = d[l], o = c[l], d.hasOwnProperty(l) && n !== o && (void 0 !== n || void 0 !== o) && jl(a, b, l, n, d, o);
                                return
                            }
                    }
                    for (var s in c) n = c[s], c.hasOwnProperty(s) && null != n && !d.hasOwnProperty(s) && jk(a, b, s, null, d, n);
                    for (m in d) n = d[m], o = c[m], d.hasOwnProperty(m) && n !== o && (null != n || null != o) && jk(a, b, m, n, d, o)
                })(d, a.type, c, b), d[aJ] = b
            } catch (b) {
                iH(a, a.return, b)
            }
        }

        function g8(a) {
            return 5 === a.tag || 3 === a.tag || 26 === a.tag || 27 === a.tag && jA(a.type) || 4 === a.tag
        }

        function g9(a) {
            a: for (;;) {
                for (; null === a.sibling;) {
                    if (null === a.return || g8(a.return)) return null;
                    a = a.return
                }
                for (a.sibling.return = a.return, a = a.sibling; 5 !== a.tag && 6 !== a.tag && 18 !== a.tag;) {
                    if (27 === a.tag && jA(a.type) || 2 & a.flags || null === a.child || 4 === a.tag) continue a;
                    a.child.return = a, a = a.child
                }
                if (!(2 & a.flags)) return a.stateNode
            }
        }

        function ha(a, b, c) {
            var d = a.tag;
            if (5 === d || 6 === d) a = a.stateNode, b ? c.insertBefore(a, b) : c.appendChild(a);
            else if (4 !== d && (27 === d && jA(a.type) && (c = a.stateNode), null !== (a = a.child)))
                for (ha(a, b, c), a = a.sibling; null !== a;) ha(a, b, c), a = a.sibling
        }

        function hb(a) {
            var b = a.stateNode,
                c = a.memoizedProps;
            try {
                for (var d = a.type, e = b.attributes; e.length;) b.removeAttributeNode(e[0]);
                jm(b, d, c), b[aI] = a, b[aJ] = c
            } catch (b) {
                iH(a, a.return, b)
            }
        }
        var hc = !1,
            hd = !1,
            he = !1,
            hf = "function" == typeof WeakSet ? WeakSet : Set,
            hg = null;

        function hh(a, b, c) {
            var d = c.flags;
            switch (c.tag) {
                case 0:
                case 11:
                case 15:
                    ht(a, c), 4 & d && g0(5, c);
                    break;
                case 1:
                    if (ht(a, c), 4 & d)
                        if (a = c.stateNode, null === b) try {
                            a.componentDidMount()
                        } catch (a) {
                            iH(c, c.return, a)
                        } else {
                            var e = gj(c.type, b.memoizedProps);
                            b = b.memoizedState;
                            try {
                                a.componentDidUpdate(e, b, a.__reactInternalSnapshotBeforeUpdate)
                            } catch (a) {
                                iH(c, c.return, a)
                            }
                        }
                    64 & d && g2(c), 512 & d && g4(c, c.return);
                    break;
                case 3:
                    if (ht(a, c), 64 & d && null !== (a = c.updateQueue)) {
                        if (b = null, null !== c.child) switch (c.child.tag) {
                            case 27:
                            case 5:
                            case 1:
                                b = c.child.stateNode
                        }
                        try {
                            eG(a, b)
                        } catch (a) {
                            iH(c, c.return, a)
                        }
                    }
                    break;
                case 27:
                    null === b && 4 & d && hb(c);
                case 26:
                case 5:
                    ht(a, c), null === b && 4 & d && g6(c), 512 & d && g4(c, c.return);
                    break;
                case 12:
                default:
                    ht(a, c);
                    break;
                case 31:
                    ht(a, c), 4 & d && hm(a, c);
                    break;
                case 13:
                    ht(a, c), 4 & d && hn(a, c), 64 & d && null !== (a = c.memoizedState) && null !== (a = a.dehydrated) && function(a, b) {
                        var c = a.ownerDocument;
                        if ("$~" === a.data) a._reactRetry = b;
                        else if ("$?" !== a.data || "loading" !== c.readyState) b();
                        else {
                            var d = function() {
                                b(), c.removeEventListener("DOMContentLoaded", d)
                            };
                            c.addEventListener("DOMContentLoaded", d), a._reactRetry = d
                        }
                    }(a, c = iL.bind(null, c));
                    break;
                case 22:
                    if (!(d = null !== c.memoizedState || hc)) {
                        b = null !== b && null !== b.memoizedState || hd, e = hc;
                        var f = hd;
                        hc = d, (hd = b) && !f ? function a(b, c, d) {
                            for (d = d && 0 != (8772 & c.subtreeFlags), c = c.child; null !== c;) {
                                var e = c.alternate,
                                    f = b,
                                    g = c,
                                    h = g.flags;
                                switch (g.tag) {
                                    case 0:
                                    case 11:
                                    case 15:
                                        a(f, g, d), g0(4, g);
                                        break;
                                    case 1:
                                        if (a(f, g, d), "function" == typeof(f = (e = g).stateNode).componentDidMount) try {
                                            f.componentDidMount()
                                        } catch (a) {
                                            iH(e, e.return, a)
                                        }
                                        if (null !== (f = (e = g).updateQueue)) {
                                            var i = e.stateNode;
                                            try {
                                                var j = f.shared.hiddenCallbacks;
                                                if (null !== j)
                                                    for (f.shared.hiddenCallbacks = null, f = 0; f < j.length; f++) eF(j[f], i)
                                            } catch (a) {
                                                iH(e, e.return, a)
                                            }
                                        }
                                        d && 64 & h && g2(g), g4(g, g.return);
                                        break;
                                    case 27:
                                        hb(g);
                                    case 26:
                                    case 5:
                                        a(f, g, d), d && null === e && 4 & h && g6(g), g4(g, g.return);
                                        break;
                                    case 12:
                                    default:
                                        a(f, g, d);
                                        break;
                                    case 31:
                                        a(f, g, d), d && 4 & h && hm(f, g);
                                        break;
                                    case 13:
                                        a(f, g, d), d && 4 & h && hn(f, g);
                                        break;
                                    case 22:
                                        null === g.memoizedState && a(f, g, d), g4(g, g.return);
                                    case 30:
                                }
                                c = c.sibling
                            }
                        }(a, c, 0 != (8772 & c.subtreeFlags)) : ht(a, c), hc = e, hd = f
                    }
                case 30:
            }
        }
        var hi = null,
            hj = !1;

        function hk(a, b, c) {
            for (c = c.child; null !== c;) hl(a, b, c), c = c.sibling
        }

        function hl(a, b, c) {
            if (an && "function" == typeof an.onCommitFiberUnmount) try {
                an.onCommitFiberUnmount(am, c)
            } catch (a) {}
            switch (c.tag) {
                case 26:
                    hd || g5(c, b), hk(a, b, c), c.memoizedState ? c.memoizedState.count-- : c.stateNode && (c = c.stateNode).parentNode.removeChild(c);
                    break;
                case 27:
                    hd || g5(c, b);
                    var d = hi,
                        e = hj;
                    jA(c.type) && (hi = c.stateNode, hj = !1), hk(a, b, c), jM(c.stateNode), hi = d, hj = e;
                    break;
                case 5:
                    hd || g5(c, b);
                case 6:
                    if (d = hi, e = hj, hi = null, hk(a, b, c), hi = d, hj = e, null !== hi)
                        if (hj) try {
                            (9 === hi.nodeType ? hi.body : "HTML" === hi.nodeName ? hi.ownerDocument.body : hi).removeChild(c.stateNode)
                        } catch (a) {
                            iH(c, b, a)
                        } else try {
                            hi.removeChild(c.stateNode)
                        } catch (a) {
                            iH(c, b, a)
                        }
                    break;
                case 18:
                    null !== hi && (hj ? (jB(9 === (a = hi).nodeType ? a.body : "HTML" === a.nodeName ? a.ownerDocument.body : a, c.stateNode), kH(a)) : jB(hi, c.stateNode));
                    break;
                case 4:
                    d = hi, e = hj, hi = c.stateNode.containerInfo, hj = !0, hk(a, b, c), hi = d, hj = e;
                    break;
                case 0:
                case 11:
                case 14:
                case 15:
                    g1(2, c, b), hd || g1(4, c, b), hk(a, b, c);
                    break;
                case 1:
                    hd || (g5(c, b), "function" == typeof(d = c.stateNode).componentWillUnmount && g3(c, b, d)), hk(a, b, c);
                    break;
                case 21:
                default:
                    hk(a, b, c);
                    break;
                case 22:
                    hd = (d = hd) || null !== c.memoizedState, hk(a, b, c), hd = d
            }
        }

        function hm(a, b) {
            if (null === b.memoizedState && null !== (a = b.alternate) && null !== (a = a.memoizedState)) {
                a = a.dehydrated;
                try {
                    kH(a)
                } catch (a) {
                    iH(b, b.return, a)
                }
            }
        }

        function hn(a, b) {
            if (null === b.memoizedState && null !== (a = b.alternate) && null !== (a = a.memoizedState) && null !== (a = a.dehydrated)) try {
                kH(a)
            } catch (a) {
                iH(b, b.return, a)
            }
        }

        function ho(a, b) {
            var c = function(a) {
                switch (a.tag) {
                    case 31:
                    case 13:
                    case 19:
                        var b = a.stateNode;
                        return null === b && (b = a.stateNode = new hf), b;
                    case 22:
                        return null === (b = (a = a.stateNode)._retryCache) && (b = a._retryCache = new hf), b;
                    default:
                        throw Error(i(435, a.tag))
                }
            }(a);
            b.forEach(function(b) {
                if (!c.has(b)) {
                    c.add(b);
                    var d = iM.bind(null, a, b);
                    b.then(d, d)
                }
            })
        }

        function hp(a, b) {
            var c = b.deletions;
            if (null !== c)
                for (var d = 0; d < c.length; d++) {
                    var e = c[d],
                        f = a,
                        g = b,
                        h = g;
                    a: for (; null !== h;) {
                        switch (h.tag) {
                            case 27:
                                if (jA(h.type)) {
                                    hi = h.stateNode, hj = !1;
                                    break a
                                }
                                break;
                            case 5:
                                hi = h.stateNode, hj = !1;
                                break a;
                            case 3:
                            case 4:
                                hi = h.stateNode.containerInfo, hj = !0;
                                break a
                        }
                        h = h.return
                    }
                    if (null === hi) throw Error(i(160));
                    hl(f, g, e), hi = null, hj = !1, null !== (f = e.alternate) && (f.return = null), e.return = null
                }
            if (13886 & b.subtreeFlags)
                for (b = b.child; null !== b;) hr(b, a), b = b.sibling
        }
        var hq = null;

        function hr(a, b) {
            var c = a.alternate,
                d = a.flags;
            switch (a.tag) {
                case 0:
                case 11:
                case 14:
                case 15:
                    hp(b, a), hs(a), 4 & d && (g1(3, a, a.return), g0(3, a), g1(5, a, a.return));
                    break;
                case 1:
                    hp(b, a), hs(a), 512 & d && (hd || null === c || g5(c, c.return)), 64 & d && hc && null !== (a = a.updateQueue) && null !== (d = a.callbacks) && (c = a.shared.hiddenCallbacks, a.shared.hiddenCallbacks = null === c ? d : c.concat(d));
                    break;
                case 26:
                    var e = hq;
                    if (hp(b, a), hs(a), 512 & d && (hd || null === c || g5(c, c.return)), 4 & d) {
                        var f = null !== c ? c.memoizedState : null;
                        if (d = a.memoizedState, null === c)
                            if (null === d)
                                if (null === a.stateNode) {
                                    a: {
                                        d = a.type,
                                        c = a.memoizedProps,
                                        e = e.ownerDocument || e;b: switch (d) {
                                            case "title":
                                                (!(f = e.getElementsByTagName("title")[0]) || f[aP] || f[aI] || "http://www.w3.org/2000/svg" === f.namespaceURI || f.hasAttribute("itemprop")) && (f = e.createElement(d), e.head.insertBefore(f, e.querySelector("head > title"))), jm(f, d, c), f[aI] = a, aV(f), d = f;
                                                break a;
                                            case "link":
                                                var g = j2("link", "href", e).get(d + (c.href || ""));
                                                if (g) {
                                                    for (var h = 0; h < g.length; h++)
                                                        if ((f = g[h]).getAttribute("href") === (null == c.href || "" === c.href ? null : c.href) && f.getAttribute("rel") === (null == c.rel ? null : c.rel) && f.getAttribute("title") === (null == c.title ? null : c.title) && f.getAttribute("crossorigin") === (null == c.crossOrigin ? null : c.crossOrigin)) {
                                                            g.splice(h, 1);
                                                            break b
                                                        }
                                                }
                                                jm(f = e.createElement(d), d, c), e.head.appendChild(f);
                                                break;
                                            case "meta":
                                                if (g = j2("meta", "content", e).get(d + (c.content || ""))) {
                                                    for (h = 0; h < g.length; h++)
                                                        if ((f = g[h]).getAttribute("content") === (null == c.content ? null : "" + c.content) && f.getAttribute("name") === (null == c.name ? null : c.name) && f.getAttribute("property") === (null == c.property ? null : c.property) && f.getAttribute("http-equiv") === (null == c.httpEquiv ? null : c.httpEquiv) && f.getAttribute("charset") === (null == c.charSet ? null : c.charSet)) {
                                                            g.splice(h, 1);
                                                            break b
                                                        }
                                                }
                                                jm(f = e.createElement(d), d, c), e.head.appendChild(f);
                                                break;
                                            default:
                                                throw Error(i(468, d))
                                        }
                                        f[aI] = a,
                                        aV(f),
                                        d = f
                                    }
                                    a.stateNode = d
                                }
                        else j3(e, a.type, a.stateNode);
                        else a.stateNode = jZ(e, d, a.memoizedProps);
                        else f !== d ? (null === f ? null !== c.stateNode && (c = c.stateNode).parentNode.removeChild(c) : f.count--, null === d ? j3(e, a.type, a.stateNode) : jZ(e, d, a.memoizedProps)) : null === d && null !== a.stateNode && g7(a, a.memoizedProps, c.memoizedProps)
                    }
                    break;
                case 27:
                    hp(b, a), hs(a), 512 & d && (hd || null === c || g5(c, c.return)), null !== c && 4 & d && g7(a, a.memoizedProps, c.memoizedProps);
                    break;
                case 5:
                    if (hp(b, a), hs(a), 512 & d && (hd || null === c || g5(c, c.return)), 32 & a.flags) {
                        e = a.stateNode;
                        try {
                            bh(e, "")
                        } catch (b) {
                            iH(a, a.return, b)
                        }
                    }
                    4 & d && null != a.stateNode && (e = a.memoizedProps, g7(a, e, null !== c ? c.memoizedProps : e)), 1024 & d && (he = !0);
                    break;
                case 6:
                    if (hp(b, a), hs(a), 4 & d) {
                        if (null === a.stateNode) throw Error(i(162));
                        d = a.memoizedProps, c = a.stateNode;
                        try {
                            c.nodeValue = d
                        } catch (b) {
                            iH(a, a.return, b)
                        }
                    }
                    break;
                case 3:
                    if (j1 = null, e = hq, hq = jP(b.containerInfo), hp(b, a), hq = e, hs(a), 4 & d && null !== c && c.memoizedState.isDehydrated) try {
                        kH(b.containerInfo)
                    } catch (b) {
                        iH(a, a.return, b)
                    }
                    he && (he = !1, function a(b) {
                        if (1024 & b.subtreeFlags)
                            for (b = b.child; null !== b;) {
                                var c = b;
                                a(c), 5 === c.tag && 1024 & c.flags && c.stateNode.reset(), b = b.sibling
                            }
                    }(a));
                    break;
                case 4:
                    d = hq, hq = jP(a.stateNode.containerInfo), hp(b, a), hs(a), hq = d;
                    break;
                case 12:
                default:
                    hp(b, a), hs(a);
                    break;
                case 31:
                case 19:
                    hp(b, a), hs(a), 4 & d && null !== (d = a.updateQueue) && (a.updateQueue = null, ho(a, d));
                    break;
                case 13:
                    hp(b, a), hs(a), 8192 & a.child.flags && null !== a.memoizedState != (null !== c && null !== c.memoizedState) && (h_ = af()), 4 & d && null !== (d = a.updateQueue) && (a.updateQueue = null, ho(a, d));
                    break;
                case 22:
                    e = null !== a.memoizedState;
                    var j = null !== c && null !== c.memoizedState,
                        k = hc,
                        l = hd;
                    if (hc = k || e, hd = l || j, hp(b, a), hd = l, hc = k, hs(a), 8192 & d) a: for ((b = a.stateNode)._visibility = e ? -2 & b._visibility : 1 | b._visibility, e && (null === c || j || hc || hd || function a(b) {
                            for (b = b.child; null !== b;) {
                                var c = b;
                                switch (c.tag) {
                                    case 0:
                                    case 11:
                                    case 14:
                                    case 15:
                                        g1(4, c, c.return), a(c);
                                        break;
                                    case 1:
                                        g5(c, c.return);
                                        var d = c.stateNode;
                                        "function" == typeof d.componentWillUnmount && g3(c, c.return, d), a(c);
                                        break;
                                    case 27:
                                        jM(c.stateNode);
                                    case 26:
                                    case 5:
                                        g5(c, c.return), a(c);
                                        break;
                                    case 22:
                                        null === c.memoizedState && a(c);
                                        break;
                                    default:
                                        a(c)
                                }
                                b = b.sibling
                            }
                        }(a)), c = null, b = a;;) {
                        if (5 === b.tag || 26 === b.tag) {
                            if (null === c) {
                                j = c = b;
                                try {
                                    if (f = j.stateNode, e) g = f.style, "function" == typeof g.setProperty ? g.setProperty("display", "none", "important") : g.display = "none";
                                    else {
                                        h = j.stateNode;
                                        var m = j.memoizedProps.style,
                                            n = null != m && m.hasOwnProperty("display") ? m.display : null;
                                        h.style.display = null == n || "boolean" == typeof n ? "" : ("" + n).trim()
                                    }
                                } catch (a) {
                                    iH(j, j.return, a)
                                }
                            }
                        } else if (6 === b.tag) {
                            if (null === c) {
                                j = b;
                                try {
                                    j.stateNode.nodeValue = e ? "" : j.memoizedProps
                                } catch (a) {
                                    iH(j, j.return, a)
                                }
                            }
                        } else if (18 === b.tag) {
                            if (null === c) {
                                j = b;
                                try {
                                    var o = j.stateNode;
                                    e ? jC(o, !0) : jC(j.stateNode, !1)
                                } catch (a) {
                                    iH(j, j.return, a)
                                }
                            }
                        } else if ((22 !== b.tag && 23 !== b.tag || null === b.memoizedState || b === a) && null !== b.child) {
                            b.child.return = b, b = b.child;
                            continue
                        }
                        if (b === a) break;
                        for (; null === b.sibling;) {
                            if (null === b.return || b.return === a) break a;
                            c === b && (c = null), b = b.return
                        }
                        c === b && (c = null), b.sibling.return = b.return, b = b.sibling
                    }
                    4 & d && null !== (d = a.updateQueue) && null !== (c = d.retryQueue) && (d.retryQueue = null, ho(a, c));
                case 30:
                case 21:
            }
        }

        function hs(a) {
            var b = a.flags;
            if (2 & b) {
                try {
                    for (var c, d = a.return; null !== d;) {
                        if (g8(d)) {
                            c = d;
                            break
                        }
                        d = d.return
                    }
                    if (null == c) throw Error(i(160));
                    switch (c.tag) {
                        case 27:
                            var e = c.stateNode,
                                f = g9(a);
                            ha(a, f, e);
                            break;
                        case 5:
                            var g = c.stateNode;
                            32 & c.flags && (bh(g, ""), c.flags &= -33);
                            var h = g9(a);
                            ha(a, h, g);
                            break;
                        case 3:
                        case 4:
                            var j = c.stateNode.containerInfo,
                                k = g9(a);
                            ! function a(b, c, d) {
                                var e = b.tag;
                                if (5 === e || 6 === e) b = b.stateNode, c ? (9 === d.nodeType ? d.body : "HTML" === d.nodeName ? d.ownerDocument.body : d).insertBefore(b, c) : ((c = 9 === d.nodeType ? d.body : "HTML" === d.nodeName ? d.ownerDocument.body : d).appendChild(b), null != (d = d._reactRootContainer) || null !== c.onclick || (c.onclick = bp));
                                else if (4 !== e && (27 === e && jA(b.type) && (d = b.stateNode, c = null), null !== (b = b.child)))
                                    for (a(b, c, d), b = b.sibling; null !== b;) a(b, c, d), b = b.sibling
                            }(a, k, j);
                            break;
                        default:
                            throw Error(i(161))
                    }
                } catch (b) {
                    iH(a, a.return, b)
                }
                a.flags &= -3
            }
            4096 & b && (a.flags &= -4097)
        }

        function ht(a, b) {
            if (8772 & b.subtreeFlags)
                for (b = b.child; null !== b;) hh(a, b.alternate, b), b = b.sibling
        }

        function hu(a, b) {
            var c = null;
            null !== a && null !== a.memoizedState && null !== a.memoizedState.cachePool && (c = a.memoizedState.cachePool.pool), a = null, null !== b.memoizedState && null !== b.memoizedState.cachePool && (a = b.memoizedState.cachePool.pool), a !== c && (null != a && a.refCount++, null != c && d2(c))
        }

        function hv(a, b) {
            a = null, null !== b.alternate && (a = b.alternate.memoizedState.cache), (b = b.memoizedState.cache) !== a && (b.refCount++, null != a && d2(a))
        }

        function hw(a, b, c, d) {
            if (10256 & b.subtreeFlags)
                for (b = b.child; null !== b;) hx(a, b, c, d), b = b.sibling
        }

        function hx(a, b, c, d) {
            var e = b.flags;
            switch (b.tag) {
                case 0:
                case 11:
                case 15:
                    hw(a, b, c, d), 2048 & e && g0(9, b);
                    break;
                case 1:
                case 31:
                case 13:
                default:
                    hw(a, b, c, d);
                    break;
                case 3:
                    hw(a, b, c, d), 2048 & e && (a = null, null !== b.alternate && (a = b.alternate.memoizedState.cache), (b = b.memoizedState.cache) !== a && (b.refCount++, null != a && d2(a)));
                    break;
                case 12:
                    if (2048 & e) {
                        hw(a, b, c, d), a = b.stateNode;
                        try {
                            var f = b.memoizedProps,
                                g = f.id,
                                h = f.onPostCommit;
                            "function" == typeof h && h(g, null === b.alternate ? "mount" : "update", a.passiveEffectDuration, -0)
                        } catch (a) {
                            iH(b, b.return, a)
                        }
                    } else hw(a, b, c, d);
                    break;
                case 23:
                    break;
                case 22:
                    f = b.stateNode, g = b.alternate, null !== b.memoizedState ? 2 & f._visibility ? hw(a, b, c, d) : hy(a, b) : 2 & f._visibility ? hw(a, b, c, d) : (f._visibility |= 2, function a(b, c, d, e, f) {
                        for (f = f && 0 != (10256 & c.subtreeFlags), c = c.child; null !== c;) {
                            var g = c,
                                h = g.flags;
                            switch (g.tag) {
                                case 0:
                                case 11:
                                case 15:
                                    a(b, g, d, e, f), g0(8, g);
                                    break;
                                case 23:
                                    break;
                                case 22:
                                    var i = g.stateNode;
                                    null !== g.memoizedState ? 2 & i._visibility ? a(b, g, d, e, f) : hy(b, g) : (i._visibility |= 2, a(b, g, d, e, f)), f && 2048 & h && hu(g.alternate, g);
                                    break;
                                case 24:
                                    a(b, g, d, e, f), f && 2048 & h && hv(g.alternate, g);
                                    break;
                                default:
                                    a(b, g, d, e, f)
                            }
                            c = c.sibling
                        }
                    }(a, b, c, d, 0 != (10256 & b.subtreeFlags))), 2048 & e && hu(g, b);
                    break;
                case 24:
                    hw(a, b, c, d), 2048 & e && hv(b.alternate, b)
            }
        }

        function hy(a, b) {
            if (10256 & b.subtreeFlags)
                for (b = b.child; null !== b;) {
                    var c = b,
                        d = c.flags;
                    switch (c.tag) {
                        case 22:
                            hy(a, c), 2048 & d && hu(c.alternate, c);
                            break;
                        case 24:
                            hy(a, c), 2048 & d && hv(c.alternate, c);
                            break;
                        default:
                            hy(a, c)
                    }
                    b = b.sibling
                }
        }
        var hz = 8192;

        function hA(a, b, c) {
            if (a.subtreeFlags & hz)
                for (a = a.child; null !== a;) hB(a, b, c), a = a.sibling
        }

        function hB(a, b, c) {
            switch (a.tag) {
                case 26:
                    hA(a, b, c), a.flags & hz && null !== a.memoizedState && function(a, b, c, d) {
                        if ("stylesheet" === c.type && ("string" != typeof d.media || !1 !== matchMedia(d.media).matches) && 0 == (4 & c.state.loading)) {
                            if (null === c.instance) {
                                var e = jU(d.href),
                                    f = b.querySelector(jV(e));
                                if (f) {
                                    null !== (b = f._p) && "object" == typeof b && "function" == typeof b.then && (a.count++, a = j6.bind(a), b.then(a, a)), c.state.loading |= 4, c.instance = f, aV(f);
                                    return
                                }
                                f = b.ownerDocument || b, d = jW(d), (e = jN.get(e)) && j_(d, e), aV(f = f.createElement("link"));
                                var g = f;
                                g._p = new Promise(function(a, b) {
                                    g.onload = a, g.onerror = b
                                }), jm(f, "link", d), c.instance = f
                            }
                            null === a.stylesheets && (a.stylesheets = new Map), a.stylesheets.set(c, b), (b = c.state.preload) && 0 == (3 & c.state.loading) && (a.count++, c = j6.bind(a), b.addEventListener("load", c), b.addEventListener("error", c))
                        }
                    }(c, hq, a.memoizedState, a.memoizedProps);
                    break;
                case 5:
                default:
                    hA(a, b, c);
                    break;
                case 3:
                case 4:
                    var d = hq;
                    hq = jP(a.stateNode.containerInfo), hA(a, b, c), hq = d;
                    break;
                case 22:
                    null === a.memoizedState && (null !== (d = a.alternate) && null !== d.memoizedState ? (d = hz, hz = 0x1000000, hA(a, b, c), hz = d) : hA(a, b, c))
            }
        }

        function hC(a) {
            var b = a.alternate;
            if (null !== b && null !== (a = b.child)) {
                b.child = null;
                do b = a.sibling, a.sibling = null, a = b; while (null !== a)
            }
        }

        function hD(a) {
            var b = a.deletions;
            if (0 != (16 & a.flags)) {
                if (null !== b)
                    for (var c = 0; c < b.length; c++) {
                        var d = b[c];
                        hg = d, hF(d, a)
                    }
                hC(a)
            }
            if (10256 & a.subtreeFlags)
                for (a = a.child; null !== a;) hE(a), a = a.sibling
        }

        function hE(a) {
            switch (a.tag) {
                case 0:
                case 11:
                case 15:
                    hD(a), 2048 & a.flags && g1(9, a, a.return);
                    break;
                case 3:
                case 12:
                default:
                    hD(a);
                    break;
                case 22:
                    var b = a.stateNode;
                    null !== a.memoizedState && 2 & b._visibility && (null === a.return || 13 !== a.return.tag) ? (b._visibility &= -3, function a(b) {
                        var c = b.deletions;
                        if (0 != (16 & b.flags)) {
                            if (null !== c)
                                for (var d = 0; d < c.length; d++) {
                                    var e = c[d];
                                    hg = e, hF(e, b)
                                }
                            hC(b)
                        }
                        for (b = b.child; null !== b;) {
                            switch ((c = b).tag) {
                                case 0:
                                case 11:
                                case 15:
                                    g1(8, c, c.return), a(c);
                                    break;
                                case 22:
                                    2 & (d = c.stateNode)._visibility && (d._visibility &= -3, a(c));
                                    break;
                                default:
                                    a(c)
                            }
                            b = b.sibling
                        }
                    }(a)) : hD(a)
            }
        }

        function hF(a, b) {
            for (; null !== hg;) {
                var c = hg;
                switch (c.tag) {
                    case 0:
                    case 11:
                    case 15:
                        g1(8, c, b);
                        break;
                    case 23:
                    case 22:
                        if (null !== c.memoizedState && null !== c.memoizedState.cachePool) {
                            var d = c.memoizedState.cachePool.pool;
                            null != d && d.refCount++
                        }
                        break;
                    case 24:
                        d2(c.memoizedState.cache)
                }
                if (null !== (d = c.child)) d.return = c, hg = d;
                else
                    for (c = a; null !== hg;) {
                        var e = (d = hg).sibling,
                            f = d.return;
                        if (! function a(b) {
                                var c = b.alternate;
                                null !== c && (b.alternate = null, a(c)), b.child = null, b.deletions = null, b.sibling = null, 5 === b.tag && null !== (c = b.stateNode) && aQ(c), b.stateNode = null, b.return = null, b.dependencies = null, b.memoizedProps = null, b.memoizedState = null, b.pendingProps = null, b.stateNode = null, b.updateQueue = null
                            }(d), d === c) {
                            hg = null;
                            break
                        }
                        if (null !== e) {
                            e.return = f, hg = e;
                            break
                        }
                        hg = f
                    }
            }
        }
        var hG = {
                getCacheForType: function(a) {
                    var b = dW(d0),
                        c = b.data.get(a);
                    return void 0 === c && (c = a(), b.data.set(a, c)), c
                },
                cacheSignal: function() {
                    return dW(d0).controller.signal
                }
            },
            hH = "function" == typeof WeakMap ? WeakMap : Map,
            hI = 0,
            hJ = null,
            hK = null,
            hL = 0,
            hM = 0,
            hN = null,
            hO = !1,
            hP = !1,
            hQ = !1,
            hR = 0,
            hS = 0,
            hT = 0,
            hU = 0,
            hV = 0,
            hW = 0,
            hX = 0,
            hY = null,
            hZ = null,
            h$ = !1,
            h_ = 0,
            h0 = 0,
            h1 = 1 / 0,
            h2 = null,
            h3 = null,
            h4 = 0,
            h5 = null,
            h6 = null,
            h7 = 0,
            h8 = 0,
            h9 = null,
            ia = null,
            ib = 0,
            ic = null;

        function id() {
            return 0 != (2 & hI) && 0 !== hL ? hL & -hL : null !== I.T ? i$() : aF()
        }

        function ie() {
            if (0 === hW)
                if (0 == (0x20000000 & hL) || dB) {
                    var a = as;
                    0 == (3932160 & (as <<= 1)) && (as = 262144), hW = a
                } else hW = 0x20000000;
            return null !== (a = eM.current) && (a.flags |= 32), hW
        }

        function ig(a, b, c) {
            (a === hJ && (2 === hM || 9 === hM) || null !== a.cancelPendingCommit) && (im(a, 0), ij(a, hL, hW, !1)), az(a, c), (0 == (2 & hI) || a !== hJ) && (a === hJ && (0 == (2 & hI) && (hU |= c), 4 === hS && ij(a, hL, hW, !1)), iT(a))
        }

        function ih(a, b, c) {
            if (0 != (6 & hI)) throw Error(i(327));
            for (var d = !c && 0 == (127 & b) && 0 == (b & a.expiredLanes) || aw(a, b), e = d ? function(a, b) {
                    var c = hI;
                    hI |= 2;
                    var d = iq(),
                        e = ir();
                    hJ !== a || hL !== b ? (h2 = null, h1 = af() + 500, im(a, b)) : hP = aw(a, b);
                    a: for (;;) try {
                        if (0 !== hM && null !== hK) {
                            b = hK;
                            var f = hN;
                            b: switch (hM) {
                                case 1:
                                    hM = 0, hN = null, iw(a, b, f, 1);
                                    break;
                                case 2:
                                case 9:
                                    if (eh(f)) {
                                        hM = 0, hN = null, iv(b);
                                        break
                                    }
                                    b = function() {
                                        2 !== hM && 9 !== hM || hJ !== a || (hM = 7), iT(a)
                                    }, f.then(b, b);
                                    break a;
                                case 3:
                                    hM = 7;
                                    break a;
                                case 4:
                                    hM = 5;
                                    break a;
                                case 7:
                                    eh(f) ? (hM = 0, hN = null, iv(b)) : (hM = 0, hN = null, iw(a, b, f, 7));
                                    break;
                                case 5:
                                    var g = null;
                                    switch (hK.tag) {
                                        case 26:
                                            g = hK.memoizedState;
                                        case 5:
                                        case 27:
                                            var h = hK;
                                            if (g ? j4(g) : h.stateNode.complete) {
                                                hM = 0, hN = null;
                                                var j = h.sibling;
                                                if (null !== j) hK = j;
                                                else {
                                                    var k = h.return;
                                                    null !== k ? (hK = k, ix(k)) : hK = null
                                                }
                                                break b
                                            }
                                    }
                                    hM = 0, hN = null, iw(a, b, f, 5);
                                    break;
                                case 6:
                                    hM = 0, hN = null, iw(a, b, f, 6);
                                    break;
                                case 8:
                                    il(), hS = 6;
                                    break a;
                                default:
                                    throw Error(i(462))
                            }
                        }
                        for (; null !== hK && !ad();) iu(hK);
                        break
                    } catch (b) {
                        io(a, b)
                    }
                    return (dO = dN = null, I.H = d, I.A = e, hI = c, null !== hK) ? 0 : (hJ = null, hL = 0, c1(), hS)
                }(a, b) : it(a, b, !0), f = d;;) {
                if (0 === e) hP && !d && ij(a, b, 0, !1);
                else {
                    if (c = a.current.alternate, f && ! function(a) {
                            for (var b = a;;) {
                                var c = b.tag;
                                if ((0 === c || 11 === c || 15 === c) && 16384 & b.flags && null !== (c = b.updateQueue) && null !== (c = c.stores))
                                    for (var d = 0; d < c.length; d++) {
                                        var e = c[d],
                                            f = e.getSnapshot;
                                        e = e.value;
                                        try {
                                            if (!cy(f(), e)) return !1
                                        } catch (a) {
                                            return !1
                                        }
                                    }
                                if (c = b.child, 16384 & b.subtreeFlags && null !== c) c.return = b, b = c;
                                else {
                                    if (b === a) break;
                                    for (; null === b.sibling;) {
                                        if (null === b.return || b.return === a) return !0;
                                        b = b.return
                                    }
                                    b.sibling.return = b.return, b = b.sibling
                                }
                            }
                            return !0
                        }(c)) {
                        e = it(a, b, !1), f = !1;
                        continue
                    }
                    if (2 === e) {
                        if (f = b, a.errorRecoveryDisabledLanes & f) var g = 0;
                        else g = 0 != (g = -0x20000001 & a.pendingLanes) ? g : 0x20000000 & g ? 0x20000000 : 0;
                        if (0 !== g) {
                            b = g;
                            a: {
                                e = hY;
                                var h = a.current.memoizedState.isDehydrated;
                                if (h && (im(a, g).flags |= 256), 2 !== (g = it(a, g, !1))) {
                                    if (hQ && !h) {
                                        a.errorRecoveryDisabledLanes |= f, hU |= f, e = 4;
                                        break a
                                    }
                                    f = hZ, hZ = e, null !== f && (null === hZ ? hZ = f : hZ.push.apply(hZ, f))
                                }
                                e = g
                            }
                            if (f = !1, 2 !== e) continue
                        }
                    }
                    if (1 === e) {
                        im(a, 0), ij(a, b, 0, !0);
                        break
                    }
                    a: {
                        switch (d = a, f = e) {
                            case 0:
                            case 1:
                                throw Error(i(345));
                            case 4:
                                if ((4194048 & b) !== b) break;
                            case 6:
                                ij(d, b, hW, !hO);
                                break a;
                            case 2:
                                hZ = null;
                                break;
                            case 3:
                            case 5:
                                break;
                            default:
                                throw Error(i(329))
                        }
                        if ((0x3c00000 & b) === b && 10 < (e = h_ + 300 - af())) {
                            if (ij(d, b, hW, !hO), 0 !== av(d, 0, !0)) break a;
                            h7 = b, d.timeoutHandle = jv(ii.bind(null, d, c, hZ, h2, h$, b, hW, hU, hX, hO, f, "Throttled", -0, 0), e);
                            break a
                        }
                        ii(d, c, hZ, h2, h$, b, hW, hU, hX, hO, f, null, -0, 0)
                    }
                }
                break
            }
            iT(a)
        }

        function ii(a, b, c, d, e, f, g, h, i, j, k, l, m, n) {
            if (a.timeoutHandle = -1, 8192 & (l = b.subtreeFlags) || 0x1002000 == (0x1002000 & l)) {
                hB(b, f, l = {
                    stylesheets: null,
                    count: 0,
                    imgCount: 0,
                    imgBytes: 0,
                    suspenseyImages: [],
                    waitingForImages: !0,
                    waitingForViewTransition: !1,
                    unsuspend: bp
                });
                var o, p, q = (0x3c00000 & f) === f ? h_ - af() : (4194048 & f) === f ? h0 - af() : 0;
                if (null !== (o = l, p = q, o.stylesheets && 0 === o.count && j8(o, o.stylesheets), q = 0 < o.count || 0 < o.imgCount ? function(a) {
                        var b = setTimeout(function() {
                            if (o.stylesheets && j8(o, o.stylesheets), o.unsuspend) {
                                var a = o.unsuspend;
                                o.unsuspend = null, a()
                            }
                        }, 6e4 + p);
                        0 < o.imgBytes && 0 === j5 && (j5 = 62500 * function() {
                            if ("function" == typeof performance.getEntriesByType) {
                                for (var a = 0, b = 0, c = performance.getEntriesByType("resource"), d = 0; d < c.length; d++) {
                                    var e = c[d],
                                        f = e.transferSize,
                                        g = e.initiatorType,
                                        h = e.duration;
                                    if (f && h && jn(g)) {
                                        for (g = 0, h = e.responseEnd, d += 1; d < c.length; d++) {
                                            var i = c[d],
                                                j = i.startTime;
                                            if (j > h) break;
                                            var k = i.transferSize,
                                                l = i.initiatorType;
                                            k && jn(l) && (g += k * ((i = i.responseEnd) < h ? 1 : (h - j) / (i - j)))
                                        }
                                        if (--d, b += 8 * (f + g) / (e.duration / 1e3), 10 < ++a) break
                                    }
                                }
                                if (0 < a) return b / a / 1e6
                            }
                            return navigator.connection && "number" == typeof(a = navigator.connection.downlink) ? a : 5
                        }());
                        var c = setTimeout(function() {
                            if (o.waitingForImages = !1, 0 === o.count && (o.stylesheets && j8(o, o.stylesheets), o.unsuspend)) {
                                var a = o.unsuspend;
                                o.unsuspend = null, a()
                            }
                        }, (o.imgBytes > j5 ? 50 : 800) + p);
                        return o.unsuspend = a,
                            function() {
                                o.unsuspend = null, clearTimeout(b), clearTimeout(c)
                            }
                    } : null)) {
                    h7 = f, a.cancelPendingCommit = q(iz.bind(null, a, b, f, c, d, e, g, h, i, k, l, null, m, n)), ij(a, f, g, !j);
                    return
                }
            }
            iz(a, b, f, c, d, e, g, h, i)
        }

        function ij(a, b, c, d) {
            b &= ~hV, b &= ~hU, a.suspendedLanes |= b, a.pingedLanes &= ~b, d && (a.warmLanes |= b), d = a.expirationTimes;
            for (var e = b; 0 < e;) {
                var f = 31 - ao(e),
                    g = 1 << f;
                d[f] = -1, e &= ~g
            }
            0 !== c && aA(a, c, b)
        }

        function ik() {
            return 0 != (6 & hI) || (iU(0, !1), !1)
        }

        function il() {
            if (null !== hK) {
                if (0 === hM) var a = hK.return;
                else a = hK, dO = dN = null, fc(a), en = null, eo = 0, a = hK;
                for (; null !== a;) g_(a.alternate, a), a = a.return;
                hK = null
            }
        }

        function im(a, b) {
            var c = a.timeoutHandle; - 1 !== c && (a.timeoutHandle = -1, jw(c)), null !== (c = a.cancelPendingCommit) && (a.cancelPendingCommit = null, c()), h7 = 0, il(), hJ = a, hK = c = db(a.current, null), hL = b, hM = 0, hN = null, hO = !1, hP = aw(a, b), hQ = !1, hX = hW = hV = hU = hT = hS = 0, hZ = hY = null, h$ = !1, 0 != (8 & b) && (b |= 32 & b);
            var d = a.entangledLanes;
            if (0 !== d)
                for (a = a.entanglements, d &= b; 0 < d;) {
                    var e = 31 - ao(d),
                        f = 1 << e;
                    b |= a[e], d &= ~f
                }
            return hR = b, c1(), c
        }

        function io(a, b) {
            eW = null, I.H = gb, b === ed || b === ef ? (b = el(), hM = 3) : b === ee ? (b = el(), hM = 4) : hM = b === gs ? 8 : null !== b && "object" == typeof b && "function" == typeof b.then ? 6 : 1, hN = b, null === hK && (hS = 1, gn(a, dj(b, a.current)))
        }

        function ip() {
            var a = eM.current;
            return null === a || ((4194048 & hL) === hL ? null === eN : ((0x3c00000 & hL) === hL || 0 != (0x20000000 & hL)) && a === eN)
        }

        function iq() {
            var a = I.H;
            return I.H = gb, null === a ? gb : a
        }

        function ir() {
            var a = I.A;
            return I.A = hG, a
        }

        function is() {
            hS = 4, hO || (4194048 & hL) !== hL && null !== eM.current || (hP = !0), 0 == (0x7ffffff & hT) && 0 == (0x7ffffff & hU) || null === hJ || ij(hJ, hL, hW, !1)
        }

        function it(a, b, c) {
            var d = hI;
            hI |= 2;
            var e = iq(),
                f = ir();
            (hJ !== a || hL !== b) && (h2 = null, im(a, b)), b = !1;
            var g = hS;
            a: for (;;) try {
                if (0 !== hM && null !== hK) {
                    var h = hK,
                        i = hN;
                    switch (hM) {
                        case 8:
                            il(), g = 6;
                            break a;
                        case 3:
                        case 2:
                        case 9:
                        case 6:
                            null === eM.current && (b = !0);
                            var j = hM;
                            if (hM = 0, hN = null, iw(a, h, i, j), c && hP) {
                                g = 0;
                                break a
                            }
                            break;
                        default:
                            j = hM, hM = 0, hN = null, iw(a, h, i, j)
                    }
                }(function() {
                    for (; null !== hK;) iu(hK)
                })(), g = hS;
                break
            } catch (b) {
                io(a, b)
            }
            return b && a.shellSuspendCounter++, dO = dN = null, hI = d, I.H = e, I.A = f, null === hK && (hJ = null, hL = 0, c1()), g
        }

        function iu(a) {
            var b = gU(a.alternate, a, hR);
            a.memoizedProps = a.pendingProps, null === b ? ix(a) : hK = b
        }

        function iv(a) {
            var b = a,
                c = b.alternate;
            switch (b.tag) {
                case 15:
                case 0:
                    b = gF(c, b, b.pendingProps, b.type, void 0, hL);
                    break;
                case 11:
                    b = gF(c, b, b.pendingProps, b.type.render, b.ref, hL);
                    break;
                case 5:
                    fc(b);
                default:
                    g_(c, b), b = gU(c, b = hK = dc(b, hR), hR)
            }
            a.memoizedProps = a.pendingProps, null === b ? ix(a) : hK = b
        }

        function iw(a, b, c, d) {
            dO = dN = null, fc(b), en = null, eo = 0;
            var e = b.return;
            try {
                if (function(a, b, c, d, e) {
                        if (c.flags |= 32768, null !== d && "object" == typeof d && "function" == typeof d.then) {
                            if (null !== (b = c.alternate) && dT(b, c, e, !0), null !== (c = eM.current)) {
                                switch (c.tag) {
                                    case 31:
                                    case 13:
                                        return null === eN ? is() : null === c.alternate && 0 === hS && (hS = 3), c.flags &= -257, c.flags |= 65536, c.lanes = e, d === eg ? c.flags |= 16384 : (null === (b = c.updateQueue) ? c.updateQueue = new Set([d]) : b.add(d), iI(a, d, e)), !1;
                                    case 22:
                                        return c.flags |= 65536, d === eg ? c.flags |= 16384 : (null === (b = c.updateQueue) ? (b = {
                                            transitions: null,
                                            markerInstances: null,
                                            retryQueue: new Set([d])
                                        }, c.updateQueue = b) : null === (c = b.retryQueue) ? b.retryQueue = new Set([d]) : c.add(d), iI(a, d, e)), !1
                                }
                                throw Error(i(435, c.tag))
                            }
                            return iI(a, d, e), is(), !1
                        }
                        if (dB) return null !== (b = eM.current) ? (0 == (65536 & b.flags) && (b.flags |= 256), b.flags |= 65536, b.lanes = e, d !== dE && dL(dj(a = Error(i(422), {
                            cause: d
                        }), c))) : (d !== dE && dL(dj(b = Error(i(423), {
                            cause: d
                        }), c)), a = a.current.alternate, a.flags |= 65536, e &= -e, a.lanes |= e, d = dj(d, c), e = gp(a.stateNode, d, e), eB(a, e), 4 !== hS && (hS = 2)), !1;
                        var f = Error(i(520), {
                            cause: d
                        });
                        if (f = dj(f, c), null === hY ? hY = [f] : hY.push(f), 4 !== hS && (hS = 2), null === b) return !0;
                        d = dj(d, c), c = b;
                        do {
                            switch (c.tag) {
                                case 3:
                                    return c.flags |= 65536, a = e & -e, c.lanes |= a, a = gp(c.stateNode, d, a), eB(c, a), !1;
                                case 1:
                                    if (b = c.type, f = c.stateNode, 0 == (128 & c.flags) && ("function" == typeof b.getDerivedStateFromError || null !== f && "function" == typeof f.componentDidCatch && (null === h3 || !h3.has(f)))) return c.flags |= 65536, e &= -e, c.lanes |= e, gr(e = gq(e), a, c, d), eB(c, e), !1
                            }
                            c = c.return
                        } while (null !== c) return !1
                    }(a, e, b, c, hL)) {
                    hS = 1, gn(a, dj(c, a.current)), hK = null;
                    return
                }
            } catch (b) {
                if (null !== e) throw hK = e, b;
                hS = 1, gn(a, dj(c, a.current)), hK = null;
                return
            }
            32768 & b.flags ? (dB || 1 === d ? a = !0 : hP || 0 != (0x20000000 & hL) ? a = !1 : (hO = a = !0, (2 === d || 9 === d || 3 === d || 6 === d) && null !== (d = eM.current) && 13 === d.tag && (d.flags |= 16384)), iy(b, a)) : ix(b)
        }

        function ix(a) {
            var b = a;
            do {
                if (0 != (32768 & b.flags)) return void iy(b, hO);
                a = b.return;
                var c = function(a, b, c) {
                    var d = b.pendingProps;
                    switch (dx(b), b.tag) {
                        case 16:
                        case 15:
                        case 0:
                        case 11:
                        case 7:
                        case 8:
                        case 12:
                        case 9:
                        case 14:
                        case 1:
                            return g$(b), null;
                        case 3:
                            return c = b.stateNode, d = null, null !== a && (d = a.memoizedState.cache), b.memoizedState.cache !== d && (b.flags |= 2048), dQ(d0), V(), c.pendingContext && (c.context = c.pendingContext, c.pendingContext = null), (null === a || null === a.child) && (dI(b) ? gV(b) : null === a || a.memoizedState.isDehydrated && 0 == (256 & b.flags) || (b.flags |= 1024, dK())), g$(b), null;
                        case 26:
                            var e = b.type,
                                f = b.memoizedState;
                            return null === a ? (gV(b), null !== f ? (g$(b), gX(b, f)) : (g$(b), gW(b, e, null, d, c))) : f ? f !== a.memoizedState ? (gV(b), g$(b), gX(b, f)) : (g$(b), b.flags &= -0x1000001) : ((a = a.memoizedProps) !== d && gV(b), g$(b), gW(b, e, a, d, c)), null;
                        case 27:
                            if (X(b), c = S.current, e = b.type, null !== a && null != b.stateNode) a.memoizedProps !== d && gV(b);
                            else {
                                if (!d) {
                                    if (null === b.stateNode) throw Error(i(166));
                                    return g$(b), null
                                }
                                a = Q.current, dI(b) ? dG(b) : (b.stateNode = a = jL(e, d, c), gV(b))
                            }
                            return g$(b), null;
                        case 5:
                            if (X(b), e = b.type, null !== a && null != b.stateNode) a.memoizedProps !== d && gV(b);
                            else {
                                if (!d) {
                                    if (null === b.stateNode) throw Error(i(166));
                                    return g$(b), null
                                }
                                if (f = Q.current, dI(b)) dG(b);
                                else {
                                    var g = jq(S.current);
                                    switch (f) {
                                        case 1:
                                            f = g.createElementNS("http://www.w3.org/2000/svg", e);
                                            break;
                                        case 2:
                                            f = g.createElementNS("http://www.w3.org/1998/Math/MathML", e);
                                            break;
                                        default:
                                            switch (e) {
                                                case "svg":
                                                    f = g.createElementNS("http://www.w3.org/2000/svg", e);
                                                    break;
                                                case "math":
                                                    f = g.createElementNS("http://www.w3.org/1998/Math/MathML", e);
                                                    break;
                                                case "script":
                                                    (f = g.createElement("div")).innerHTML = "<script></script>", f = f.removeChild(f.firstChild);
                                                    break;
                                                case "select":
                                                    f = "string" == typeof d.is ? g.createElement("select", {
                                                        is: d.is
                                                    }) : g.createElement("select"), d.multiple ? f.multiple = !0 : d.size && (f.size = d.size);
                                                    break;
                                                default:
                                                    f = "string" == typeof d.is ? g.createElement(e, {
                                                        is: d.is
                                                    }) : g.createElement(e)
                                            }
                                    }
                                    f[aI] = b, f[aJ] = d;
                                    a: for (g = b.child; null !== g;) {
                                        if (5 === g.tag || 6 === g.tag) f.appendChild(g.stateNode);
                                        else if (4 !== g.tag && 27 !== g.tag && null !== g.child) {
                                            g.child.return = g, g = g.child;
                                            continue
                                        }
                                        if (g === b) break;
                                        for (; null === g.sibling;) {
                                            if (null === g.return || g.return === b) break a;
                                            g = g.return
                                        }
                                        g.sibling.return = g.return, g = g.sibling
                                    }
                                    switch (b.stateNode = f, jm(f, e, d), e) {
                                        case "button":
                                        case "input":
                                        case "select":
                                        case "textarea":
                                            d = !!d.autoFocus;
                                            break;
                                        case "img":
                                            d = !0;
                                            break;
                                        default:
                                            d = !1
                                    }
                                    d && gV(b)
                                }
                            }
                            return g$(b), gW(b, b.type, null === a ? null : a.memoizedProps, b.pendingProps, c), null;
                        case 6:
                            if (a && null != b.stateNode) a.memoizedProps !== d && gV(b);
                            else {
                                if ("string" != typeof d && null === b.stateNode) throw Error(i(166));
                                if (a = S.current, dI(b)) {
                                    if (a = b.stateNode, c = b.memoizedProps, d = null, null !== (e = dz)) switch (e.tag) {
                                        case 27:
                                        case 5:
                                            d = e.memoizedProps
                                    }
                                    a[aI] = b, (a = !!(a.nodeValue === c || null !== d && !0 === d.suppressHydrationWarning || jj(a.nodeValue, c))) || dF(b, !0)
                                } else(a = jq(a).createTextNode(d))[aI] = b, b.stateNode = a
                            }
                            return g$(b), null;
                        case 31:
                            if (c = b.memoizedState, null === a || null !== a.memoizedState) {
                                if (d = dI(b), null !== c) {
                                    if (null === a) {
                                        if (!d) throw Error(i(318));
                                        if (!(a = null !== (a = b.memoizedState) ? a.dehydrated : null)) throw Error(i(557));
                                        a[aI] = b
                                    } else dJ(), 0 == (128 & b.flags) && (b.memoizedState = null), b.flags |= 4;
                                    g$(b), a = !1
                                } else c = dK(), null !== a && null !== a.memoizedState && (a.memoizedState.hydrationErrors = c), a = !0;
                                if (!a) {
                                    if (256 & b.flags) return eS(b), b;
                                    return eS(b), null
                                }
                                if (0 != (128 & b.flags)) throw Error(i(558))
                            }
                            return g$(b), null;
                        case 13:
                            if (d = b.memoizedState, null === a || null !== a.memoizedState && null !== a.memoizedState.dehydrated) {
                                if (e = dI(b), null !== d && null !== d.dehydrated) {
                                    if (null === a) {
                                        if (!e) throw Error(i(318));
                                        if (!(e = null !== (e = b.memoizedState) ? e.dehydrated : null)) throw Error(i(317));
                                        e[aI] = b
                                    } else dJ(), 0 == (128 & b.flags) && (b.memoizedState = null), b.flags |= 4;
                                    g$(b), e = !1
                                } else e = dK(), null !== a && null !== a.memoizedState && (a.memoizedState.hydrationErrors = e), e = !0;
                                if (!e) {
                                    if (256 & b.flags) return eS(b), b;
                                    return eS(b), null
                                }
                            }
                            if (eS(b), 0 != (128 & b.flags)) return b.lanes = c, b;
                            return c = null !== d, a = null !== a && null !== a.memoizedState, c && (d = b.child, e = null, null !== d.alternate && null !== d.alternate.memoizedState && null !== d.alternate.memoizedState.cachePool && (e = d.alternate.memoizedState.cachePool.pool), f = null, null !== d.memoizedState && null !== d.memoizedState.cachePool && (f = d.memoizedState.cachePool.pool), f !== e && (d.flags |= 2048)), c !== a && c && (b.child.flags |= 8192), gY(b, b.updateQueue), g$(b), null;
                        case 4:
                            return V(), null === a && i9(b.stateNode.containerInfo), g$(b), null;
                        case 10:
                            return dQ(b.type), g$(b), null;
                        case 19:
                            if (O(eT), null === (d = b.memoizedState)) return g$(b), null;
                            if (e = 0 != (128 & b.flags), null === (f = d.rendering))
                                if (e) gZ(d, !1);
                                else {
                                    if (0 !== hS || null !== a && 0 != (128 & a.flags))
                                        for (a = b.child; null !== a;) {
                                            if (null !== (f = eU(a))) {
                                                for (b.flags |= 128, gZ(d, !1), b.updateQueue = a = f.updateQueue, gY(b, a), b.subtreeFlags = 0, a = c, c = b.child; null !== c;) dc(c, a), c = c.sibling;
                                                return P(eT, 1 & eT.current | 2), dB && du(b, d.treeForkCount), b.child
                                            }
                                            a = a.sibling
                                        }
                                    null !== d.tail && af() > h1 && (b.flags |= 128, e = !0, gZ(d, !1), b.lanes = 4194304)
                                }
                            else {
                                if (!e)
                                    if (null !== (a = eU(f))) {
                                        if (b.flags |= 128, e = !0, b.updateQueue = a = a.updateQueue, gY(b, a), gZ(d, !0), null === d.tail && "hidden" === d.tailMode && !f.alternate && !dB) return g$(b), null
                                    } else 2 * af() - d.renderingStartTime > h1 && 0x20000000 !== c && (b.flags |= 128, e = !0, gZ(d, !1), b.lanes = 4194304);
                                d.isBackwards ? (f.sibling = b.child, b.child = f) : (null !== (a = d.last) ? a.sibling = f : b.child = f, d.last = f)
                            }
                            if (null !== d.tail) return a = d.tail, d.rendering = a, d.tail = a.sibling, d.renderingStartTime = af(), a.sibling = null, c = eT.current, P(eT, e ? 1 & c | 2 : 1 & c), dB && du(b, d.treeForkCount), a;
                            return g$(b), null;
                        case 22:
                        case 23:
                            return eS(b), eL(), d = null !== b.memoizedState, null !== a ? null !== a.memoizedState !== d && (b.flags |= 8192) : d && (b.flags |= 8192), d ? 0 != (0x20000000 & c) && 0 == (128 & b.flags) && (g$(b), 6 & b.subtreeFlags && (b.flags |= 8192)) : g$(b), null !== (c = b.updateQueue) && gY(b, c.retryQueue), c = null, null !== a && null !== a.memoizedState && null !== a.memoizedState.cachePool && (c = a.memoizedState.cachePool.pool), d = null, null !== b.memoizedState && null !== b.memoizedState.cachePool && (d = b.memoizedState.cachePool.pool), d !== c && (b.flags |= 2048), null !== a && O(d9), null;
                        case 24:
                            return c = null, null !== a && (c = a.memoizedState.cache), b.memoizedState.cache !== c && (b.flags |= 2048), dQ(d0), g$(b), null;
                        case 25:
                        case 30:
                            return null
                    }
                    throw Error(i(156, b.tag))
                }(b.alternate, b, hR);
                if (null !== c) {
                    hK = c;
                    return
                }
                if (null !== (b = b.sibling)) {
                    hK = b;
                    return
                }
                hK = b = a
            } while (null !== b) 0 === hS && (hS = 5)
        }

        function iy(a, b) {
            do {
                var c = function(a, b) {
                    switch (dx(b), b.tag) {
                        case 1:
                            return 65536 & (a = b.flags) ? (b.flags = -65537 & a | 128, b) : null;
                        case 3:
                            return dQ(d0), V(), 0 != (65536 & (a = b.flags)) && 0 == (128 & a) ? (b.flags = -65537 & a | 128, b) : null;
                        case 26:
                        case 27:
                        case 5:
                            return X(b), null;
                        case 31:
                            if (null !== b.memoizedState) {
                                if (eS(b), null === b.alternate) throw Error(i(340));
                                dJ()
                            }
                            return 65536 & (a = b.flags) ? (b.flags = -65537 & a | 128, b) : null;
                        case 13:
                            if (eS(b), null !== (a = b.memoizedState) && null !== a.dehydrated) {
                                if (null === b.alternate) throw Error(i(340));
                                dJ()
                            }
                            return 65536 & (a = b.flags) ? (b.flags = -65537 & a | 128, b) : null;
                        case 19:
                            return O(eT), null;
                        case 4:
                            return V(), null;
                        case 10:
                            return dQ(b.type), null;
                        case 22:
                        case 23:
                            return eS(b), eL(), null !== a && O(d9), 65536 & (a = b.flags) ? (b.flags = -65537 & a | 128, b) : null;
                        case 24:
                            return dQ(d0), null;
                        default:
                            return null
                    }
                }(a.alternate, a);
                if (null !== c) {
                    c.flags &= 32767, hK = c;
                    return
                }
                if (null !== (c = a.return) && (c.flags |= 32768, c.subtreeFlags = 0, c.deletions = null), !b && null !== (a = a.sibling)) {
                    hK = a;
                    return
                }
                hK = a = c
            } while (null !== a) hS = 6, hK = null
        }

        function iz(a, b, c, d, e, f, g, h, j) {
            a.cancelPendingCommit = null;
            do iE(); while (0 !== h4) if (0 != (6 & hI)) throw Error(i(327));
            if (null !== b) {
                if (b === a.current) throw Error(i(177));
                if (! function(a, b, c, d, e, f) {
                        var g = a.pendingLanes;
                        a.pendingLanes = c, a.suspendedLanes = 0, a.pingedLanes = 0, a.warmLanes = 0, a.expiredLanes &= c, a.entangledLanes &= c, a.errorRecoveryDisabledLanes &= c, a.shellSuspendCounter = 0;
                        var h = a.entanglements,
                            i = a.expirationTimes,
                            j = a.hiddenUpdates;
                        for (c = g & ~c; 0 < c;) {
                            var k = 31 - ao(c),
                                l = 1 << k;
                            h[k] = 0, i[k] = -1;
                            var m = j[k];
                            if (null !== m)
                                for (j[k] = null, k = 0; k < m.length; k++) {
                                    var n = m[k];
                                    null !== n && (n.lane &= -0x20000001)
                                }
                            c &= ~l
                        }
                        0 !== d && aA(a, d, 0), 0 !== f && 0 === e && 0 !== a.tag && (a.suspendedLanes |= f & ~(g & ~b))
                    }(a, c, f = b.lanes | b.childLanes | c0, g, h, j), a === hJ && (hK = hJ = null, hL = 0), h6 = b, h5 = a, h7 = c, h8 = f, h9 = e, ia = d, 0 != (10256 & b.subtreeFlags) || 0 != (10256 & b.flags) ? (a.callbackNode = null, a.callbackPriority = 0, ab(aj, function() {
                        return iF(), null
                    })) : (a.callbackNode = null, a.callbackPriority = 0), d = 0 != (13878 & b.flags), 0 != (13878 & b.subtreeFlags) || d) {
                    d = I.T, I.T = null, e = J.p, J.p = 2, g = hI, hI |= 4;
                    try {
                        ! function(a, b) {
                            if (a = a.containerInfo, jo = ki, cD(a = cC(a))) {
                                if ("selectionStart" in a) var c = {
                                    start: a.selectionStart,
                                    end: a.selectionEnd
                                };
                                else a: {
                                    var d = (c = (c = a.ownerDocument) && c.defaultView || window).getSelection && c.getSelection();
                                    if (d && 0 !== d.rangeCount) {
                                        c = d.anchorNode;
                                        var e, f = d.anchorOffset,
                                            g = d.focusNode;
                                        d = d.focusOffset;
                                        try {
                                            c.nodeType, g.nodeType
                                        } catch (a) {
                                            c = null;
                                            break a
                                        }
                                        var h = 0,
                                            j = -1,
                                            k = -1,
                                            l = 0,
                                            m = 0,
                                            n = a,
                                            o = null;
                                        b: for (;;) {
                                            for (; n !== c || 0 !== f && 3 !== n.nodeType || (j = h + f), n !== g || 0 !== d && 3 !== n.nodeType || (k = h + d), 3 === n.nodeType && (h += n.nodeValue.length), null !== (e = n.firstChild);) o = n, n = e;
                                            for (;;) {
                                                if (n === a) break b;
                                                if (o === c && ++l === f && (j = h), o === g && ++m === d && (k = h), null !== (e = n.nextSibling)) break;
                                                o = (n = o).parentNode
                                            }
                                            n = e
                                        }
                                        c = -1 === j || -1 === k ? null : {
                                            start: j,
                                            end: k
                                        }
                                    } else c = null
                                }
                                c = c || {
                                    start: 0,
                                    end: 0
                                }
                            } else c = null;
                            for (jp = {
                                    focusedElem: a,
                                    selectionRange: c
                                }, ki = !1, hg = b; null !== hg;)
                                if (a = (b = hg).child, 0 != (1028 & b.subtreeFlags) && null !== a) a.return = b, hg = a;
                                else
                                    for (; null !== hg;) {
                                        switch (g = (b = hg).alternate, a = b.flags, b.tag) {
                                            case 0:
                                                if (0 != (4 & a) && null !== (a = null !== (a = b.updateQueue) ? a.events : null))
                                                    for (c = 0; c < a.length; c++)(f = a[c]).ref.impl = f.nextImpl;
                                                break;
                                            case 11:
                                            case 15:
                                            case 5:
                                            case 26:
                                            case 27:
                                            case 6:
                                            case 4:
                                            case 17:
                                                break;
                                            case 1:
                                                if (0 != (1024 & a) && null !== g) {
                                                    a = void 0, c = b, f = g.memoizedProps, g = g.memoizedState, d = c.stateNode;
                                                    try {
                                                        var p = gj(c.type, f);
                                                        a = d.getSnapshotBeforeUpdate(p, g), d.__reactInternalSnapshotBeforeUpdate = a
                                                    } catch (a) {
                                                        iH(c, c.return, a)
                                                    }
                                                }
                                                break;
                                            case 3:
                                                if (0 != (1024 & a)) {
                                                    if (9 === (c = (a = b.stateNode.containerInfo).nodeType)) jD(a);
                                                    else if (1 === c) switch (a.nodeName) {
                                                        case "HEAD":
                                                        case "HTML":
                                                        case "BODY":
                                                            jD(a);
                                                            break;
                                                        default:
                                                            a.textContent = ""
                                                    }
                                                }
                                                break;
                                            default:
                                                if (0 != (1024 & a)) throw Error(i(163))
                                        }
                                        if (null !== (a = b.sibling)) {
                                            a.return = b.return, hg = a;
                                            break
                                        }
                                        hg = b.return
                                    }
                        }(a, b)
                    } finally {
                        hI = g, J.p = e, I.T = d
                    }
                }
                h4 = 1, iA(), iB(), iC()
            }
        }

        function iA() {
            if (1 === h4) {
                h4 = 0;
                var a = h5,
                    b = h6,
                    c = 0 != (13878 & b.flags);
                if (0 != (13878 & b.subtreeFlags) || c) {
                    c = I.T, I.T = null;
                    var d = J.p;
                    J.p = 2;
                    var e = hI;
                    hI |= 4;
                    try {
                        hr(b, a);
                        var f = jp,
                            g = cC(a.containerInfo),
                            h = f.focusedElem,
                            i = f.selectionRange;
                        if (g !== h && h && h.ownerDocument && function a(b, c) {
                                return !!b && !!c && (b === c || (!b || 3 !== b.nodeType) && (c && 3 === c.nodeType ? a(b, c.parentNode) : "contains" in b ? b.contains(c) : !!b.compareDocumentPosition && !!(16 & b.compareDocumentPosition(c))))
                            }(h.ownerDocument.documentElement, h)) {
                            if (null !== i && cD(h)) {
                                var j = i.start,
                                    k = i.end;
                                if (void 0 === k && (k = j), "selectionStart" in h) h.selectionStart = j, h.selectionEnd = Math.min(k, h.value.length);
                                else {
                                    var l = h.ownerDocument || document,
                                        m = l && l.defaultView || window;
                                    if (m.getSelection) {
                                        var n = m.getSelection(),
                                            o = h.textContent.length,
                                            p = Math.min(i.start, o),
                                            q = void 0 === i.end ? p : Math.min(i.end, o);
                                        !n.extend && p > q && (g = q, q = p, p = g);
                                        var r = cB(h, p),
                                            s = cB(h, q);
                                        if (r && s && (1 !== n.rangeCount || n.anchorNode !== r.node || n.anchorOffset !== r.offset || n.focusNode !== s.node || n.focusOffset !== s.offset)) {
                                            var t = l.createRange();
                                            t.setStart(r.node, r.offset), n.removeAllRanges(), p > q ? (n.addRange(t), n.extend(s.node, s.offset)) : (t.setEnd(s.node, s.offset), n.addRange(t))
                                        }
                                    }
                                }
                            }
                            for (l = [], n = h; n = n.parentNode;) 1 === n.nodeType && l.push({
                                element: n,
                                left: n.scrollLeft,
                                top: n.scrollTop
                            });
                            for ("function" == typeof h.focus && h.focus(), h = 0; h < l.length; h++) {
                                var u = l[h];
                                u.element.scrollLeft = u.left, u.element.scrollTop = u.top
                            }
                        }
                        ki = !!jo, jp = jo = null
                    } finally {
                        hI = e, J.p = d, I.T = c
                    }
                }
                a.current = b, h4 = 2
            }
        }

        function iB() {
            if (2 === h4) {
                h4 = 0;
                var a = h5,
                    b = h6,
                    c = 0 != (8772 & b.flags);
                if (0 != (8772 & b.subtreeFlags) || c) {
                    c = I.T, I.T = null;
                    var d = J.p;
                    J.p = 2;
                    var e = hI;
                    hI |= 4;
                    try {
                        hh(a, b.alternate, b)
                    } finally {
                        hI = e, J.p = d, I.T = c
                    }
                }
                h4 = 3
            }
        }

        function iC() {
            if (4 === h4 || 3 === h4) {
                h4 = 0, ae();
                var a = h5,
                    b = h6,
                    c = h7,
                    d = ia;
                0 != (10256 & b.subtreeFlags) || 0 != (10256 & b.flags) ? h4 = 5 : (h4 = 0, h6 = h5 = null, iD(a, a.pendingLanes));
                var e = a.pendingLanes;
                if (0 === e && (h3 = null), aE(c), b = b.stateNode, an && "function" == typeof an.onCommitFiberRoot) try {
                    an.onCommitFiberRoot(am, b, void 0, 128 == (128 & b.current.flags))
                } catch (a) {}
                if (null !== d) {
                    b = I.T, e = J.p, J.p = 2, I.T = null;
                    try {
                        for (var f = a.onRecoverableError, g = 0; g < d.length; g++) {
                            var h = d[g];
                            f(h.value, {
                                componentStack: h.stack
                            })
                        }
                    } finally {
                        I.T = b, J.p = e
                    }
                }
                0 != (3 & h7) && iE(), iT(a), e = a.pendingLanes, 0 != (261930 & c) && 0 != (42 & e) ? a === ic ? ib++ : (ib = 0, ic = a) : ib = 0, iU(0, !1)
            }
        }

        function iD(a, b) {
            0 == (a.pooledCacheLanes &= b) && null != (b = a.pooledCache) && (a.pooledCache = null, d2(b))
        }

        function iE() {
            return iA(), iB(), iC(), iF()
        }

        function iF() {
            if (5 !== h4) return !1;
            var a = h5,
                b = h8;
            h8 = 0;
            var c = aE(h7),
                d = I.T,
                e = J.p;
            try {
                J.p = 32 > c ? 32 : c, I.T = null, c = h9, h9 = null;
                var f = h5,
                    g = h7;
                if (h4 = 0, h6 = h5 = null, h7 = 0, 0 != (6 & hI)) throw Error(i(331));
                var h = hI;
                if (hI |= 4, hE(f.current), hx(f, f.current, g, c), hI = h, iU(0, !1), an && "function" == typeof an.onPostCommitFiberRoot) try {
                    an.onPostCommitFiberRoot(am, f)
                } catch (a) {}
                return !0
            } finally {
                J.p = e, I.T = d, iD(a, b)
            }
        }

        function iG(a, b, c) {
            b = dj(c, b), b = gp(a.stateNode, b, 2), null !== (a = ez(a, b, 2)) && (az(a, 2), iT(a))
        }

        function iH(a, b, c) {
            if (3 === a.tag) iG(a, a, c);
            else
                for (; null !== b;) {
                    if (3 === b.tag) {
                        iG(b, a, c);
                        break
                    }
                    if (1 === b.tag) {
                        var d = b.stateNode;
                        if ("function" == typeof b.type.getDerivedStateFromError || "function" == typeof d.componentDidCatch && (null === h3 || !h3.has(d))) {
                            a = dj(c, a), null !== (d = ez(b, c = gq(2), 2)) && (gr(c, d, b, a), az(d, 2), iT(d));
                            break
                        }
                    }
                    b = b.return
                }
        }

        function iI(a, b, c) {
            var d = a.pingCache;
            if (null === d) {
                d = a.pingCache = new hH;
                var e = new Set;
                d.set(b, e)
            } else void 0 === (e = d.get(b)) && (e = new Set, d.set(b, e));
            e.has(c) || (hQ = !0, e.add(c), a = iJ.bind(null, a, b, c), b.then(a, a))
        }

        function iJ(a, b, c) {
            var d = a.pingCache;
            null !== d && d.delete(b), a.pingedLanes |= a.suspendedLanes & c, a.warmLanes &= ~c, hJ === a && (hL & c) === c && (4 === hS || 3 === hS && (0x3c00000 & hL) === hL && 300 > af() - h_ ? 0 == (2 & hI) && im(a, 0) : hV |= c, hX === hL && (hX = 0)), iT(a)
        }

        function iK(a, b) {
            0 === b && (b = ax()), null !== (a = c4(a, b)) && (az(a, b), iT(a))
        }

        function iL(a) {
            var b = a.memoizedState,
                c = 0;
            null !== b && (c = b.retryLane), iK(a, c)
        }

        function iM(a, b) {
            var c = 0;
            switch (a.tag) {
                case 31:
                case 13:
                    var d = a.stateNode,
                        e = a.memoizedState;
                    null !== e && (c = e.retryLane);
                    break;
                case 19:
                    d = a.stateNode;
                    break;
                case 22:
                    d = a.stateNode._retryCache;
                    break;
                default:
                    throw Error(i(314))
            }
            null !== d && d.delete(b), iK(a, c)
        }
        var iN = null,
            iO = null,
            iP = !1,
            iQ = !1,
            iR = !1,
            iS = 0;

        function iT(a) {
            a !== iO && null === a.next && (null === iO ? iN = iO = a : iO = iO.next = a), iQ = !0, iP || (iP = !0, jy(function() {
                0 != (6 & hI) ? ab(ah, iV) : iW()
            }))
        }

        function iU(a, b) {
            if (!iR && iQ) {
                iR = !0;
                do
                    for (var c = !1, d = iN; null !== d;) {
                        if (!b)
                            if (0 !== a) {
                                var e = d.pendingLanes;
                                if (0 === e) var f = 0;
                                else {
                                    var g = d.suspendedLanes,
                                        h = d.pingedLanes;
                                    f = 0xc000095 & (f = (1 << 31 - ao(42 | a) + 1) - 1 & (e & ~(g & ~h))) ? 0xc000095 & f | 1 : f ? 2 | f : 0
                                }
                                0 !== f && (c = !0, iZ(d, f))
                            } else f = hL, 0 == (3 & (f = av(d, d === hJ ? f : 0, null !== d.cancelPendingCommit || -1 !== d.timeoutHandle))) || aw(d, f) || (c = !0, iZ(d, f));
                        d = d.next
                    }
                while (c) iR = !1
            }
        }

        function iV() {
            iW()
        }

        function iW() {
            iQ = iP = !1;
            var a, b = 0;
            0 === iS || ((a = window.event) && "popstate" === a.type ? a === ju || (ju = a, 0) : (ju = null, 1)) || (b = iS);
            for (var c = af(), d = null, e = iN; null !== e;) {
                var f = e.next,
                    g = iX(e, c);
                0 === g ? (e.next = null, null === d ? iN = f : d.next = f, null === f && (iO = d)) : (d = e, (0 !== b || 0 != (3 & g)) && (iQ = !0)), e = f
            }
            0 !== h4 && 5 !== h4 || iU(b, !1), 0 !== iS && (iS = 0)
        }

        function iX(a, b) {
            for (var c = a.suspendedLanes, d = a.pingedLanes, e = a.expirationTimes, f = -0x3c00001 & a.pendingLanes; 0 < f;) {
                var g = 31 - ao(f),
                    h = 1 << g,
                    i = e[g]; - 1 === i ? (0 == (h & c) || 0 != (h & d)) && (e[g] = function(a, b) {
                    switch (a) {
                        case 1:
                        case 2:
                        case 4:
                        case 8:
                        case 64:
                            return b + 250;
                        case 16:
                        case 32:
                        case 128:
                        case 256:
                        case 512:
                        case 1024:
                        case 2048:
                        case 4096:
                        case 8192:
                        case 16384:
                        case 32768:
                        case 65536:
                        case 131072:
                        case 262144:
                        case 524288:
                        case 1048576:
                        case 2097152:
                            return b + 5e3;
                        default:
                            return -1
                    }
                }(h, b)) : i <= b && (a.expiredLanes |= h), f &= ~h
            }
            if (b = hJ, c = hL, c = av(a, a === b ? c : 0, null !== a.cancelPendingCommit || -1 !== a.timeoutHandle), d = a.callbackNode, 0 === c || a === b && (2 === hM || 9 === hM) || null !== a.cancelPendingCommit) return null !== d && null !== d && ac(d), a.callbackNode = null, a.callbackPriority = 0;
            if (0 == (3 & c) || aw(a, c)) {
                if ((b = c & -c) === a.callbackPriority) return b;
                switch (null !== d && ac(d), aE(c)) {
                    case 2:
                    case 8:
                        c = ai;
                        break;
                    case 32:
                    default:
                        c = aj;
                        break;
                    case 0x10000000:
                        c = al
                }
                return c = ab(c, d = iY.bind(null, a)), a.callbackPriority = b, a.callbackNode = c, b
            }
            return null !== d && null !== d && ac(d), a.callbackPriority = 2, a.callbackNode = null, 2
        }

        function iY(a, b) {
            if (0 !== h4 && 5 !== h4) return a.callbackNode = null, a.callbackPriority = 0, null;
            var c = a.callbackNode;
            if (iE() && a.callbackNode !== c) return null;
            var d = hL;
            return 0 === (d = av(a, a === hJ ? d : 0, null !== a.cancelPendingCommit || -1 !== a.timeoutHandle)) ? null : (ih(a, d, b), iX(a, af()), null != a.callbackNode && a.callbackNode === c ? iY.bind(null, a) : null)
        }

        function iZ(a, b) {
            if (iE()) return null;
            ih(a, b, !0)
        }

        function i$() {
            if (0 === iS) {
                var a = d5;
                0 === a && (a = ar, 0 == (261888 & (ar <<= 1)) && (ar = 256)), iS = a
            }
            return iS
        }

        function i_(a) {
            return null == a || "symbol" == typeof a || "boolean" == typeof a ? null : "function" == typeof a ? a : bo("" + a)
        }

        function i0(a, b) {
            var c = b.ownerDocument.createElement("input");
            return c.name = b.name, c.value = b.value, a.id && c.setAttribute("form", a.id), b.parentNode.insertBefore(c, b), a = new FormData(a), c.parentNode.removeChild(c), a
        }
        for (var i1 = 0; i1 < cX.length; i1++) {
            var i2 = cX[i1];
            cY(i2.toLowerCase(), "on" + (i2[0].toUpperCase() + i2.slice(1)))
        }
        cY(cP, "onAnimationEnd"), cY(cQ, "onAnimationIteration"), cY(cR, "onAnimationStart"), cY("dblclick", "onDoubleClick"), cY("focusin", "onFocus"), cY("focusout", "onBlur"), cY(cS, "onTransitionRun"), cY(cT, "onTransitionStart"), cY(cU, "onTransitionCancel"), cY(cV, "onTransitionEnd"), aZ("onMouseEnter", ["mouseout", "mouseover"]), aZ("onMouseLeave", ["mouseout", "mouseover"]), aZ("onPointerEnter", ["pointerout", "pointerover"]), aZ("onPointerLeave", ["pointerout", "pointerover"]), aY("onChange", "change click focusin focusout input keydown keyup selectionchange".split(" ")), aY("onSelect", "focusout contextmenu dragend focusin keydown keyup mousedown mouseup selectionchange".split(" ")), aY("onBeforeInput", ["compositionend", "keypress", "textInput", "paste"]), aY("onCompositionEnd", "compositionend focusout keydown keypress keyup mousedown".split(" ")), aY("onCompositionStart", "compositionstart focusout keydown keypress keyup mousedown".split(" ")), aY("onCompositionUpdate", "compositionupdate focusout keydown keypress keyup mousedown".split(" "));
        var i3 = "abort canplay canplaythrough durationchange emptied encrypted ended error loadeddata loadedmetadata loadstart pause play playing progress ratechange resize seeked seeking stalled suspend timeupdate volumechange waiting".split(" "),
            i4 = new Set("beforetoggle cancel close invalid load scroll scrollend toggle".split(" ").concat(i3));

        function i5(a, b) {
            b = 0 != (4 & b);
            for (var c = 0; c < a.length; c++) {
                var d = a[c],
                    e = d.event;
                d = d.listeners;
                a: {
                    var f = void 0;
                    if (b)
                        for (var g = d.length - 1; 0 <= g; g--) {
                            var h = d[g],
                                i = h.instance,
                                j = h.currentTarget;
                            if (h = h.listener, i !== f && e.isPropagationStopped()) break a;
                            f = h, e.currentTarget = j;
                            try {
                                f(e)
                            } catch (a) {
                                cZ(a)
                            }
                            e.currentTarget = null, f = i
                        } else
                            for (g = 0; g < d.length; g++) {
                                if (i = (h = d[g]).instance, j = h.currentTarget, h = h.listener, i !== f && e.isPropagationStopped()) break a;
                                f = h, e.currentTarget = j;
                                try {
                                    f(e)
                                } catch (a) {
                                    cZ(a)
                                }
                                e.currentTarget = null, f = i
                            }
                }
            }
        }

        function i6(a, b) {
            var c = b[aL];
            void 0 === c && (c = b[aL] = new Set);
            var d = a + "__bubble";
            c.has(d) || (ja(b, a, 2, !1), c.add(d))
        }

        function i7(a, b, c) {
            var d = 0;
            b && (d |= 4), ja(c, a, d, b)
        }
        var i8 = "_reactListening" + Math.random().toString(36).slice(2);

        function i9(a) {
            if (!a[i8]) {
                a[i8] = !0, aW.forEach(function(b) {
                    "selectionchange" !== b && (i4.has(b) || i7(b, !1, a), i7(b, !0, a))
                });
                var b = 9 === a.nodeType ? a : a.ownerDocument;
                null === b || b[i8] || (b[i8] = !0, i7("selectionchange", !1, b))
            }
        }

        function ja(a, b, c, d) {
            switch (kp(b)) {
                case 2:
                    var e = kj;
                    break;
                case 8:
                    e = kk;
                    break;
                default:
                    e = kl
            }
            c = e.bind(null, b, c, a), e = void 0, bz && ("touchstart" === b || "touchmove" === b || "wheel" === b) && (e = !0), d ? void 0 !== e ? a.addEventListener(b, c, {
                capture: !0,
                passive: e
            }) : a.addEventListener(b, c, !0) : void 0 !== e ? a.addEventListener(b, c, {
                passive: e
            }) : a.addEventListener(b, c, !1)
        }

        function jb(a, b, c, d, e) {
            var f = d;
            if (0 == (1 & b) && 0 == (2 & b) && null !== d) a: for (;;) {
                if (null === d) return;
                var g = d.tag;
                if (3 === g || 4 === g) {
                    var h = d.stateNode.containerInfo;
                    if (h === e) break;
                    if (4 === g)
                        for (g = d.return; null !== g;) {
                            var i = g.tag;
                            if ((3 === i || 4 === i) && g.stateNode.containerInfo === e) return;
                            g = g.return
                        }
                    for (; null !== h;) {
                        if (null === (g = aR(h))) return;
                        if (5 === (i = g.tag) || 6 === i || 26 === i || 27 === i) {
                            d = f = g;
                            continue a
                        }
                        h = h.parentNode
                    }
                }
                d = d.return
            }
            bw(function() {
                var d = f,
                    e = br(c),
                    g = [];
                a: {
                    var h = cW.get(a);
                    if (void 0 !== h) {
                        var i = bP,
                            j = a;
                        switch (a) {
                            case "keypress":
                                if (0 === bF(c)) break a;
                            case "keydown":
                            case "keyup":
                                i = b2;
                                break;
                            case "focusin":
                                j = "focus", i = bV;
                                break;
                            case "focusout":
                                j = "blur", i = bV;
                                break;
                            case "beforeblur":
                            case "afterblur":
                                i = bV;
                                break;
                            case "click":
                                if (2 === c.button) break a;
                            case "auxclick":
                            case "dblclick":
                            case "mousedown":
                            case "mousemove":
                            case "mouseup":
                            case "mouseout":
                            case "mouseover":
                            case "contextmenu":
                                i = bT;
                                break;
                            case "drag":
                            case "dragend":
                            case "dragenter":
                            case "dragexit":
                            case "dragleave":
                            case "dragover":
                            case "dragstart":
                            case "drop":
                                i = bU;
                                break;
                            case "touchcancel":
                            case "touchend":
                            case "touchmove":
                            case "touchstart":
                                i = b4;
                                break;
                            case cP:
                            case cQ:
                            case cR:
                                i = bW;
                                break;
                            case cV:
                                i = b5;
                                break;
                            case "scroll":
                            case "scrollend":
                                i = bR;
                                break;
                            case "wheel":
                                i = b6;
                                break;
                            case "copy":
                            case "cut":
                            case "paste":
                                i = bX;
                                break;
                            case "gotpointercapture":
                            case "lostpointercapture":
                            case "pointercancel":
                            case "pointerdown":
                            case "pointermove":
                            case "pointerout":
                            case "pointerover":
                            case "pointerup":
                                i = b3;
                                break;
                            case "toggle":
                            case "beforetoggle":
                                i = b7
                        }
                        var l = 0 != (4 & b),
                            m = !l && ("scroll" === a || "scrollend" === a),
                            n = l ? null !== h ? h + "Capture" : null : h;
                        l = [];
                        for (var o, p = d; null !== p;) {
                            var q = p;
                            if (o = q.stateNode, 5 !== (q = q.tag) && 26 !== q && 27 !== q || null === o || null === n || null != (q = bx(p, n)) && l.push(jc(p, q, o)), m) break;
                            p = p.return
                        }
                        0 < l.length && (h = new i(h, j, null, c, e), g.push({
                            event: h,
                            listeners: l
                        }))
                    }
                }
                if (0 == (7 & b)) {
                    if ((h = "mouseover" === a || "pointerover" === a, i = "mouseout" === a || "pointerout" === a, !(h && c !== bq && (j = c.relatedTarget || c.fromElement) && (aR(j) || j[aK]))) && (i || h) && (h = e.window === e ? e : (h = e.ownerDocument) ? h.defaultView || h.parentWindow : window, i ? (j = c.relatedTarget || c.toElement, i = d, null !== (j = j ? aR(j) : null) && (m = k(j), l = j.tag, j !== m || 5 !== l && 27 !== l && 6 !== l) && (j = null)) : (i = null, j = d), i !== j)) {
                        if (l = bT, q = "onMouseLeave", n = "onMouseEnter", p = "mouse", ("pointerout" === a || "pointerover" === a) && (l = b3, q = "onPointerLeave", n = "onPointerEnter", p = "pointer"), m = null == i ? h : aT(i), o = null == j ? h : aT(j), (h = new l(q, p + "leave", i, c, e)).target = m, h.relatedTarget = o, q = null, aR(e) === d && ((l = new l(n, p + "enter", j, c, e)).target = o, l.relatedTarget = m, q = l), m = q, i && j) b: {
                            for (l = je, n = i, p = j, o = 0, q = n; q; q = l(q)) o++;q = 0;
                            for (var r, s = p; s; s = l(s)) q++;
                            for (; 0 < o - q;) n = l(n),
                            o--;
                            for (; 0 < q - o;) p = l(p),
                            q--;
                            for (; o--;) {
                                if (n === p || null !== p && n === p.alternate) {
                                    l = n;
                                    break b
                                }
                                n = l(n), p = l(p)
                            }
                            l = null
                        }
                        else l = null;
                        null !== i && jf(g, h, i, l, !1), null !== j && null !== m && jf(g, m, j, l, !0)
                    }
                    a: {
                        if ("select" === (i = (h = d ? aT(d) : window).nodeName && h.nodeName.toLowerCase()) || "input" === i && "file" === h.type) var t = co;
                        else if (ci(h))
                            if (cp) t = cx;
                            else {
                                t = cv;
                                var u = cu
                            }
                        else(i = h.nodeName) && "input" === i.toLowerCase() && ("checkbox" === h.type || "radio" === h.type) ? t = cw : d && bl(d.elementType) && (t = co);
                        if (t && (t = t(a, d))) {
                            cj(g, t, c, e);
                            break a
                        }
                        u && u(a, h, d),
                        "focusout" === a && d && "number" === h.type && null != d.memoizedProps.value && bd(h, "number", h.value)
                    }
                    switch (u = d ? aT(d) : window, a) {
                        case "focusin":
                            (ci(u) || "true" === u.contentEditable) && (cF = u, cG = d, cH = null);
                            break;
                        case "focusout":
                            cH = cG = cF = null;
                            break;
                        case "mousedown":
                            cI = !0;
                            break;
                        case "contextmenu":
                        case "mouseup":
                        case "dragend":
                            cI = !1, cJ(g, c, e);
                            break;
                        case "selectionchange":
                            if (cE) break;
                        case "keydown":
                        case "keyup":
                            cJ(g, c, e)
                    }
                    if (b9) b: {
                        switch (a) {
                            case "compositionstart":
                                var v = "onCompositionStart";
                                break b;
                            case "compositionend":
                                v = "onCompositionEnd";
                                break b;
                            case "compositionupdate":
                                v = "onCompositionUpdate";
                                break b
                        }
                        v = void 0
                    }
                    else cg ? ce(a, c) && (v = "onCompositionEnd") : "keydown" === a && 229 === c.keyCode && (v = "onCompositionStart");
                    v && (cc && "ko" !== c.locale && (cg || "onCompositionStart" !== v ? "onCompositionEnd" === v && cg && (r = bE()) : (bC = "value" in (bB = e) ? bB.value : bB.textContent, cg = !0)), 0 < (u = jd(d, v)).length && (v = new bY(v, a, null, c, e), g.push({
                        event: v,
                        listeners: u
                    }), r ? v.data = r : null !== (r = cf(c)) && (v.data = r))), (r = cb ? function(a, b) {
                        switch (a) {
                            case "compositionend":
                                return cf(b);
                            case "keypress":
                                if (32 !== b.which) return null;
                                return cd = !0, " ";
                            case "textInput":
                                return " " === (a = b.data) && cd ? null : a;
                            default:
                                return null
                        }
                    }(a, c) : function(a, b) {
                        if (cg) return "compositionend" === a || !b9 && ce(a, b) ? (a = bE(), bD = bC = bB = null, cg = !1, a) : null;
                        switch (a) {
                            case "paste":
                            default:
                                return null;
                            case "keypress":
                                if (!(b.ctrlKey || b.altKey || b.metaKey) || b.ctrlKey && b.altKey) {
                                    if (b.char && 1 < b.char.length) return b.char;
                                    if (b.which) return String.fromCharCode(b.which)
                                }
                                return null;
                            case "compositionend":
                                return cc && "ko" !== b.locale ? null : b.data
                        }
                    }(a, c)) && 0 < (v = jd(d, "onBeforeInput")).length && (u = new bY("onBeforeInput", "beforeinput", null, c, e), g.push({
                        event: u,
                        listeners: v
                    }), u.data = r);
                    var w = a;
                    if ("submit" === w && d && d.stateNode === e) {
                        var x = i_((e[aJ] || null).action),
                            y = c.submitter;
                        y && null !== (w = (w = y[aJ] || null) ? i_(w.formAction) : y.getAttribute("formAction")) && (x = w, y = null);
                        var z = new bP("action", "action", null, c, e);
                        g.push({
                            event: z,
                            listeners: [{
                                instance: null,
                                listener: function() {
                                    if (c.defaultPrevented) {
                                        if (0 !== iS) {
                                            var a = y ? i0(e, y) : new FormData(e);
                                            fZ(d, {
                                                pending: !0,
                                                data: a,
                                                method: e.method,
                                                action: x
                                            }, null, a)
                                        }
                                    } else "function" == typeof x && (z.preventDefault(), fZ(d, {
                                        pending: !0,
                                        data: a = y ? i0(e, y) : new FormData(e),
                                        method: e.method,
                                        action: x
                                    }, x, a))
                                },
                                currentTarget: e
                            }]
                        })
                    }
                }
                i5(g, b)
            })
        }

        function jc(a, b, c) {
            return {
                instance: a,
                listener: b,
                currentTarget: c
            }
        }

        function jd(a, b) {
            for (var c = b + "Capture", d = []; null !== a;) {
                var e = a,
                    f = e.stateNode;
                if (5 !== (e = e.tag) && 26 !== e && 27 !== e || null === f || (null != (e = bx(a, c)) && d.unshift(jc(a, e, f)), null != (e = bx(a, b)) && d.push(jc(a, e, f))), 3 === a.tag) return d;
                a = a.return
            }
            return []
        }

        function je(a) {
            if (null === a) return null;
            do a = a.return; while (a && 5 !== a.tag && 27 !== a.tag) return a || null
        }

        function jf(a, b, c, d, e) {
            for (var f = b._reactName, g = []; null !== c && c !== d;) {
                var h = c,
                    i = h.alternate,
                    j = h.stateNode;
                if (h = h.tag, null !== i && i === d) break;
                5 !== h && 26 !== h && 27 !== h || null === j || (i = j, e ? null != (j = bx(c, f)) && g.unshift(jc(c, j, i)) : e || null != (j = bx(c, f)) && g.push(jc(c, j, i))), c = c.return
            }
            0 !== g.length && a.push({
                event: b,
                listeners: g
            })
        }
        var jg = /\r\n?/g,
            jh = /\u0000|\uFFFD/g;

        function ji(a) {
            return ("string" == typeof a ? a : "" + a).replace(jg, "\n").replace(jh, "")
        }

        function jj(a, b) {
            return b = ji(b), ji(a) === b
        }

        function jk(a, b, c, d, e, f) {
            switch (c) {
                case "children":
                    "string" == typeof d ? "body" === b || "textarea" === b && "" === d || bh(a, d) : ("number" == typeof d || "bigint" == typeof d) && "body" !== b && bh(a, "" + d);
                    break;
                case "className":
                    a2(a, "class", d);
                    break;
                case "tabIndex":
                    a2(a, "tabindex", d);
                    break;
                case "dir":
                case "role":
                case "viewBox":
                case "width":
                case "height":
                    a2(a, c, d);
                    break;
                case "style":
                    bk(a, d, f);
                    break;
                case "data":
                    if ("object" !== b) {
                        a2(a, "data", d);
                        break
                    }
                case "src":
                case "href":
                    if ("" === d && ("a" !== b || "href" !== c) || null == d || "function" == typeof d || "symbol" == typeof d || "boolean" == typeof d) {
                        a.removeAttribute(c);
                        break
                    }
                    d = bo("" + d), a.setAttribute(c, d);
                    break;
                case "action":
                case "formAction":
                    if ("function" == typeof d) {
                        a.setAttribute(c, "javascript:throw new Error('A React form was unexpectedly submitted. If you called form.submit() manually, consider using form.requestSubmit() instead. If you\\'re trying to use event.stopPropagation() in a submit event handler, consider also calling event.preventDefault().')");
                        break
                    }
                    if ("function" == typeof f && ("formAction" === c ? ("input" !== b && jk(a, b, "name", e.name, e, null), jk(a, b, "formEncType", e.formEncType, e, null), jk(a, b, "formMethod", e.formMethod, e, null), jk(a, b, "formTarget", e.formTarget, e, null)) : (jk(a, b, "encType", e.encType, e, null), jk(a, b, "method", e.method, e, null), jk(a, b, "target", e.target, e, null))), null == d || "symbol" == typeof d || "boolean" == typeof d) {
                        a.removeAttribute(c);
                        break
                    }
                    d = bo("" + d), a.setAttribute(c, d);
                    break;
                case "onClick":
                    null != d && (a.onclick = bp);
                    break;
                case "onScroll":
                    null != d && i6("scroll", a);
                    break;
                case "onScrollEnd":
                    null != d && i6("scrollend", a);
                    break;
                case "dangerouslySetInnerHTML":
                    if (null != d) {
                        if ("object" != typeof d || !("__html" in d)) throw Error(i(61));
                        if (null != (c = d.__html)) {
                            if (null != e.children) throw Error(i(60));
                            a.innerHTML = c
                        }
                    }
                    break;
                case "multiple":
                    a.multiple = d && "function" != typeof d && "symbol" != typeof d;
                    break;
                case "muted":
                    a.muted = d && "function" != typeof d && "symbol" != typeof d;
                    break;
                case "suppressContentEditableWarning":
                case "suppressHydrationWarning":
                case "defaultValue":
                case "defaultChecked":
                case "innerHTML":
                case "ref":
                case "autoFocus":
                case "innerText":
                case "textContent":
                    break;
                case "xlinkHref":
                    if (null == d || "function" == typeof d || "boolean" == typeof d || "symbol" == typeof d) {
                        a.removeAttribute("xlink:href");
                        break
                    }
                    c = bo("" + d), a.setAttributeNS("http://www.w3.org/1999/xlink", "xlink:href", c);
                    break;
                case "contentEditable":
                case "spellCheck":
                case "draggable":
                case "value":
                case "autoReverse":
                case "externalResourcesRequired":
                case "focusable":
                case "preserveAlpha":
                    null != d && "function" != typeof d && "symbol" != typeof d ? a.setAttribute(c, "" + d) : a.removeAttribute(c);
                    break;
                case "inert":
                case "allowFullScreen":
                case "async":
                case "autoPlay":
                case "controls":
                case "default":
                case "defer":
                case "disabled":
                case "disablePictureInPicture":
                case "disableRemotePlayback":
                case "formNoValidate":
                case "hidden":
                case "loop":
                case "noModule":
                case "noValidate":
                case "open":
                case "playsInline":
                case "readOnly":
                case "required":
                case "reversed":
                case "scoped":
                case "seamless":
                case "itemScope":
                    d && "function" != typeof d && "symbol" != typeof d ? a.setAttribute(c, "") : a.removeAttribute(c);
                    break;
                case "capture":
                case "download":
                    !0 === d ? a.setAttribute(c, "") : !1 !== d && null != d && "function" != typeof d && "symbol" != typeof d ? a.setAttribute(c, d) : a.removeAttribute(c);
                    break;
                case "cols":
                case "rows":
                case "size":
                case "span":
                    null != d && "function" != typeof d && "symbol" != typeof d && !isNaN(d) && 1 <= d ? a.setAttribute(c, d) : a.removeAttribute(c);
                    break;
                case "rowSpan":
                case "start":
                    null == d || "function" == typeof d || "symbol" == typeof d || isNaN(d) ? a.removeAttribute(c) : a.setAttribute(c, d);
                    break;
                case "popover":
                    i6("beforetoggle", a), i6("toggle", a), a1(a, "popover", d);
                    break;
                case "xlinkActuate":
                    a3(a, "http://www.w3.org/1999/xlink", "xlink:actuate", d);
                    break;
                case "xlinkArcrole":
                    a3(a, "http://www.w3.org/1999/xlink", "xlink:arcrole", d);
                    break;
                case "xlinkRole":
                    a3(a, "http://www.w3.org/1999/xlink", "xlink:role", d);
                    break;
                case "xlinkShow":
                    a3(a, "http://www.w3.org/1999/xlink", "xlink:show", d);
                    break;
                case "xlinkTitle":
                    a3(a, "http://www.w3.org/1999/xlink", "xlink:title", d);
                    break;
                case "xlinkType":
                    a3(a, "http://www.w3.org/1999/xlink", "xlink:type", d);
                    break;
                case "xmlBase":
                    a3(a, "http://www.w3.org/XML/1998/namespace", "xml:base", d);
                    break;
                case "xmlLang":
                    a3(a, "http://www.w3.org/XML/1998/namespace", "xml:lang", d);
                    break;
                case "xmlSpace":
                    a3(a, "http://www.w3.org/XML/1998/namespace", "xml:space", d);
                    break;
                case "is":
                    a1(a, "is", d);
                    break;
                default:
                    2 < c.length && ("o" === c[0] || "O" === c[0]) && ("n" === c[1] || "N" === c[1]) || a1(a, c = bm.get(c) || c, d)
            }
        }

        function jl(a, b, c, d, e, f) {
            switch (c) {
                case "style":
                    bk(a, d, f);
                    break;
                case "dangerouslySetInnerHTML":
                    if (null != d) {
                        if ("object" != typeof d || !("__html" in d)) throw Error(i(61));
                        if (null != (c = d.__html)) {
                            if (null != e.children) throw Error(i(60));
                            a.innerHTML = c
                        }
                    }
                    break;
                case "children":
                    "string" == typeof d ? bh(a, d) : ("number" == typeof d || "bigint" == typeof d) && bh(a, "" + d);
                    break;
                case "onScroll":
                    null != d && i6("scroll", a);
                    break;
                case "onScrollEnd":
                    null != d && i6("scrollend", a);
                    break;
                case "onClick":
                    null != d && (a.onclick = bp);
                    break;
                case "suppressContentEditableWarning":
                case "suppressHydrationWarning":
                case "innerHTML":
                case "ref":
                case "innerText":
                case "textContent":
                    break;
                default:
                    if (!aX.hasOwnProperty(c)) a: {
                        if ("o" === c[0] && "n" === c[1] && (e = c.endsWith("Capture"), b = c.slice(2, e ? c.length - 7 : void 0), "function" == typeof(f = null != (f = a[aJ] || null) ? f[c] : null) && a.removeEventListener(b, f, e), "function" == typeof d)) {
                            "function" != typeof f && null !== f && (c in a ? a[c] = null : a.hasAttribute(c) && a.removeAttribute(c)), a.addEventListener(b, d, e);
                            break a
                        }
                        c in a ? a[c] = d : !0 === d ? a.setAttribute(c, "") : a1(a, c, d)
                    }
            }
        }

        function jm(a, b, c) {
            switch (b) {
                case "div":
                case "span":
                case "svg":
                case "path":
                case "a":
                case "g":
                case "p":
                case "li":
                    break;
                case "img":
                    i6("error", a), i6("load", a);
                    var d, e = !1,
                        f = !1;
                    for (d in c)
                        if (c.hasOwnProperty(d)) {
                            var g = c[d];
                            if (null != g) switch (d) {
                                case "src":
                                    e = !0;
                                    break;
                                case "srcSet":
                                    f = !0;
                                    break;
                                case "children":
                                case "dangerouslySetInnerHTML":
                                    throw Error(i(137, b));
                                default:
                                    jk(a, b, d, g, c, null)
                            }
                        } f && jk(a, b, "srcSet", c.srcSet, c, null), e && jk(a, b, "src", c.src, c, null);
                    return;
                case "input":
                    i6("invalid", a);
                    var h = d = g = f = null,
                        j = null,
                        k = null;
                    for (e in c)
                        if (c.hasOwnProperty(e)) {
                            var l = c[e];
                            if (null != l) switch (e) {
                                case "name":
                                    f = l;
                                    break;
                                case "type":
                                    g = l;
                                    break;
                                case "checked":
                                    j = l;
                                    break;
                                case "defaultChecked":
                                    k = l;
                                    break;
                                case "value":
                                    d = l;
                                    break;
                                case "defaultValue":
                                    h = l;
                                    break;
                                case "children":
                                case "dangerouslySetInnerHTML":
                                    if (null != l) throw Error(i(137, b));
                                    break;
                                default:
                                    jk(a, b, e, l, c, null)
                            }
                        } bc(a, d, h, j, k, g, f, !1);
                    return;
                case "select":
                    for (f in i6("invalid", a), e = g = d = null, c)
                        if (c.hasOwnProperty(f) && null != (h = c[f])) switch (f) {
                            case "value":
                                d = h;
                                break;
                            case "defaultValue":
                                g = h;
                                break;
                            case "multiple":
                                e = h;
                            default:
                                jk(a, b, f, h, c, null)
                        }
                    b = d, c = g, a.multiple = !!e, null != b ? be(a, !!e, b, !1) : null != c && be(a, !!e, c, !0);
                    return;
                case "textarea":
                    for (g in i6("invalid", a), d = f = e = null, c)
                        if (c.hasOwnProperty(g) && null != (h = c[g])) switch (g) {
                            case "value":
                                e = h;
                                break;
                            case "defaultValue":
                                f = h;
                                break;
                            case "children":
                                d = h;
                                break;
                            case "dangerouslySetInnerHTML":
                                if (null != h) throw Error(i(91));
                                break;
                            default:
                                jk(a, b, g, h, c, null)
                        }
                    bg(a, e, f, d);
                    return;
                case "option":
                    for (j in c) c.hasOwnProperty(j) && null != (e = c[j]) && ("selected" === j ? a.selected = e && "function" != typeof e && "symbol" != typeof e : jk(a, b, j, e, c, null));
                    return;
                case "dialog":
                    i6("beforetoggle", a), i6("toggle", a), i6("cancel", a), i6("close", a);
                    break;
                case "iframe":
                case "object":
                    i6("load", a);
                    break;
                case "video":
                case "audio":
                    for (e = 0; e < i3.length; e++) i6(i3[e], a);
                    break;
                case "image":
                    i6("error", a), i6("load", a);
                    break;
                case "details":
                    i6("toggle", a);
                    break;
                case "embed":
                case "source":
                case "link":
                    i6("error", a), i6("load", a);
                case "area":
                case "base":
                case "br":
                case "col":
                case "hr":
                case "keygen":
                case "meta":
                case "param":
                case "track":
                case "wbr":
                case "menuitem":
                    for (k in c)
                        if (c.hasOwnProperty(k) && null != (e = c[k])) switch (k) {
                            case "children":
                            case "dangerouslySetInnerHTML":
                                throw Error(i(137, b));
                            default:
                                jk(a, b, k, e, c, null)
                        }
                    return;
                default:
                    if (bl(b)) {
                        for (l in c) c.hasOwnProperty(l) && void 0 !== (e = c[l]) && jl(a, b, l, e, c, void 0);
                        return
                    }
            }
            for (h in c) c.hasOwnProperty(h) && null != (e = c[h]) && jk(a, b, h, e, c, null)
        }

        function jn(a) {
            switch (a) {
                case "css":
                case "script":
                case "font":
                case "img":
                case "image":
                case "input":
                case "link":
                    return !0;
                default:
                    return !1
            }
        }
        var jo = null,
            jp = null;

        function jq(a) {
            return 9 === a.nodeType ? a : a.ownerDocument
        }

        function jr(a) {
            switch (a) {
                case "http://www.w3.org/2000/svg":
                    return 1;
                case "http://www.w3.org/1998/Math/MathML":
                    return 2;
                default:
                    return 0
            }
        }

        function js(a, b) {
            if (0 === a) switch (b) {
                case "svg":
                    return 1;
                case "math":
                    return 2;
                default:
                    return 0
            }
            return 1 === a && "foreignObject" === b ? 0 : a
        }

        function jt(a, b) {
            return "textarea" === a || "noscript" === a || "string" == typeof b.children || "number" == typeof b.children || "bigint" == typeof b.children || "object" == typeof b.dangerouslySetInnerHTML && null !== b.dangerouslySetInnerHTML && null != b.dangerouslySetInnerHTML.__html
        }
        var ju = null,
            jv = "function" == typeof setTimeout ? setTimeout : void 0,
            jw = "function" == typeof clearTimeout ? clearTimeout : void 0,
            jx = "function" == typeof Promise ? Promise : void 0,
            jy = "function" == typeof queueMicrotask ? queueMicrotask : void 0 !== jx ? function(a) {
                return jx.resolve(null).then(a).catch(jz)
            } : jv;

        function jz(a) {
            setTimeout(function() {
                throw a
            })
        }

        function jA(a) {
            return "head" === a
        }

        function jB(a, b) {
            var c = b,
                d = 0;
            do {
                var e = c.nextSibling;
                if (a.removeChild(c), e && 8 === e.nodeType)
                    if ("/$" === (c = e.data) || "/&" === c) {
                        if (0 === d) {
                            a.removeChild(e), kH(b);
                            return
                        }
                        d--
                    } else if ("$" === c || "$?" === c || "$~" === c || "$!" === c || "&" === c) d++;
                else if ("html" === c) jM(a.ownerDocument.documentElement);
                else if ("head" === c) {
                    jM(c = a.ownerDocument.head);
                    for (var f = c.firstChild; f;) {
                        var g = f.nextSibling,
                            h = f.nodeName;
                        f[aP] || "SCRIPT" === h || "STYLE" === h || "LINK" === h && "stylesheet" === f.rel.toLowerCase() || c.removeChild(f), f = g
                    }
                } else "body" === c && jM(a.ownerDocument.body);
                c = e
            } while (c) kH(b)
        }

        function jC(a, b) {
            var c = a;
            a = 0;
            do {
                var d = c.nextSibling;
                if (1 === c.nodeType ? b ? (c._stashedDisplay = c.style.display, c.style.display = "none") : (c.style.display = c._stashedDisplay || "", "" === c.getAttribute("style") && c.removeAttribute("style")) : 3 === c.nodeType && (b ? (c._stashedText = c.nodeValue, c.nodeValue = "") : c.nodeValue = c._stashedText || ""), d && 8 === d.nodeType)
                    if ("/$" === (c = d.data))
                        if (0 === a) break;
                        else a--;
                else "$" !== c && "$?" !== c && "$~" !== c && "$!" !== c || a++;
                c = d
            } while (c)
        }

        function jD(a) {
            var b = a.firstChild;
            for (b && 10 === b.nodeType && (b = b.nextSibling); b;) {
                var c = b;
                switch (b = b.nextSibling, c.nodeName) {
                    case "HTML":
                    case "HEAD":
                    case "BODY":
                        jD(c), aQ(c);
                        continue;
                    case "SCRIPT":
                    case "STYLE":
                        continue;
                    case "LINK":
                        if ("stylesheet" === c.rel.toLowerCase()) continue
                }
                a.removeChild(c)
            }
        }

        function jE(a, b) {
            for (; 8 !== a.nodeType;)
                if ((1 !== a.nodeType || "INPUT" !== a.nodeName || "hidden" !== a.type) && !b || null === (a = jH(a.nextSibling))) return null;
            return a
        }

        function jF(a) {
            return "$?" === a.data || "$~" === a.data
        }

        function jG(a) {
            return "$!" === a.data || "$?" === a.data && "loading" !== a.ownerDocument.readyState
        }

        function jH(a) {
            for (; null != a; a = a.nextSibling) {
                var b = a.nodeType;
                if (1 === b || 3 === b) break;
                if (8 === b) {
                    if ("$" === (b = a.data) || "$!" === b || "$?" === b || "$~" === b || "&" === b || "F!" === b || "F" === b) break;
                    if ("/$" === b || "/&" === b) return null
                }
            }
            return a
        }
        var jI = null;

        function jJ(a) {
            a = a.nextSibling;
            for (var b = 0; a;) {
                if (8 === a.nodeType) {
                    var c = a.data;
                    if ("/$" === c || "/&" === c) {
                        if (0 === b) return jH(a.nextSibling);
                        b--
                    } else "$" !== c && "$!" !== c && "$?" !== c && "$~" !== c && "&" !== c || b++
                }
                a = a.nextSibling
            }
            return null
        }

        function jK(a) {
            a = a.previousSibling;
            for (var b = 0; a;) {
                if (8 === a.nodeType) {
                    var c = a.data;
                    if ("$" === c || "$!" === c || "$?" === c || "$~" === c || "&" === c) {
                        if (0 === b) return a;
                        b--
                    } else "/$" !== c && "/&" !== c || b++
                }
                a = a.previousSibling
            }
            return null
        }

        function jL(a, b, c) {
            switch (b = jq(c), a) {
                case "html":
                    if (!(a = b.documentElement)) throw Error(i(452));
                    return a;
                case "head":
                    if (!(a = b.head)) throw Error(i(453));
                    return a;
                case "body":
                    if (!(a = b.body)) throw Error(i(454));
                    return a;
                default:
                    throw Error(i(451))
            }
        }

        function jM(a) {
            for (var b = a.attributes; b.length;) a.removeAttributeNode(b[0]);
            aQ(a)
        }
        var jN = new Map,
            jO = new Set;

        function jP(a) {
            return "function" == typeof a.getRootNode ? a.getRootNode() : 9 === a.nodeType ? a : a.ownerDocument
        }
        var jQ = J.d;
        J.d = {
            f: function() {
                var a = jQ.f(),
                    b = ik();
                return a || b
            },
            r: function(a) {
                var b = aS(a);
                null !== b && 5 === b.tag && "form" === b.type ? f_(b) : jQ.r(a)
            },
            D: function(a) {
                jQ.D(a), jS("dns-prefetch", a, null)
            },
            C: function(a, b) {
                jQ.C(a, b), jS("preconnect", a, b)
            },
            L: function(a, b, c) {
                if (jQ.L(a, b, c), jR && a && b) {
                    var d = 'link[rel="preload"][as="' + ba(b) + '"]';
                    "image" === b && c && c.imageSrcSet ? (d += '[imagesrcset="' + ba(c.imageSrcSet) + '"]', "string" == typeof c.imageSizes && (d += '[imagesizes="' + ba(c.imageSizes) + '"]')) : d += '[href="' + ba(a) + '"]';
                    var e = d;
                    switch (b) {
                        case "style":
                            e = jU(a);
                            break;
                        case "script":
                            e = jX(a)
                    }
                    jN.has(e) || (a = o({
                        rel: "preload",
                        href: "image" === b && c && c.imageSrcSet ? void 0 : a,
                        as: b
                    }, c), jN.set(e, a), null !== jR.querySelector(d) || "style" === b && jR.querySelector(jV(e)) || "script" === b && jR.querySelector(jY(e)) || (jm(b = jR.createElement("link"), "link", a), aV(b), jR.head.appendChild(b)))
                }
            },
            m: function(a, b) {
                if (jQ.m(a, b), jR && a) {
                    var c = b && "string" == typeof b.as ? b.as : "script",
                        d = 'link[rel="modulepreload"][as="' + ba(c) + '"][href="' + ba(a) + '"]',
                        e = d;
                    switch (c) {
                        case "audioworklet":
                        case "paintworklet":
                        case "serviceworker":
                        case "sharedworker":
                        case "worker":
                        case "script":
                            e = jX(a)
                    }
                    if (!jN.has(e) && (a = o({
                            rel: "modulepreload",
                            href: a
                        }, b), jN.set(e, a), null === jR.querySelector(d))) {
                        switch (c) {
                            case "audioworklet":
                            case "paintworklet":
                            case "serviceworker":
                            case "sharedworker":
                            case "worker":
                            case "script":
                                if (jR.querySelector(jY(e))) return
                        }
                        jm(c = jR.createElement("link"), "link", a), aV(c), jR.head.appendChild(c)
                    }
                }
            },
            X: function(a, b) {
                if (jQ.X(a, b), jR && a) {
                    var c = aU(jR).hoistableScripts,
                        d = jX(a),
                        e = c.get(d);
                    e || ((e = jR.querySelector(jY(d))) || (a = o({
                        src: a,
                        async: !0
                    }, b), (b = jN.get(d)) && j0(a, b), aV(e = jR.createElement("script")), jm(e, "link", a), jR.head.appendChild(e)), e = {
                        type: "script",
                        instance: e,
                        count: 1,
                        state: null
                    }, c.set(d, e))
                }
            },
            S: function(a, b, c) {
                if (jQ.S(a, b, c), jR && a) {
                    var d = aU(jR).hoistableStyles,
                        e = jU(a);
                    b = b || "default";
                    var f = d.get(e);
                    if (!f) {
                        var g = {
                            loading: 0,
                            preload: null
                        };
                        if (f = jR.querySelector(jV(e))) g.loading = 5;
                        else {
                            a = o({
                                rel: "stylesheet",
                                href: a,
                                "data-precedence": b
                            }, c), (c = jN.get(e)) && j_(a, c);
                            var h = f = jR.createElement("link");
                            aV(h), jm(h, "link", a), h._p = new Promise(function(a, b) {
                                h.onload = a, h.onerror = b
                            }), h.addEventListener("load", function() {
                                g.loading |= 1
                            }), h.addEventListener("error", function() {
                                g.loading |= 2
                            }), g.loading |= 4, j$(f, b, jR)
                        }
                        f = {
                            type: "stylesheet",
                            instance: f,
                            count: 1,
                            state: g
                        }, d.set(e, f)
                    }
                }
            },
            M: function(a, b) {
                if (jQ.M(a, b), jR && a) {
                    var c = aU(jR).hoistableScripts,
                        d = jX(a),
                        e = c.get(d);
                    e || ((e = jR.querySelector(jY(d))) || (a = o({
                        src: a,
                        async: !0,
                        type: "module"
                    }, b), (b = jN.get(d)) && j0(a, b), aV(e = jR.createElement("script")), jm(e, "link", a), jR.head.appendChild(e)), e = {
                        type: "script",
                        instance: e,
                        count: 1,
                        state: null
                    }, c.set(d, e))
                }
            }
        };
        var jR = "u" < typeof document ? null : document;

        function jS(a, b, c) {
            if (jR && "string" == typeof b && b) {
                var d = ba(b);
                d = 'link[rel="' + a + '"][href="' + d + '"]', "string" == typeof c && (d += '[crossorigin="' + c + '"]'), jO.has(d) || (jO.add(d), a = {
                    rel: a,
                    crossOrigin: c,
                    href: b
                }, null === jR.querySelector(d) && (jm(b = jR.createElement("link"), "link", a), aV(b), jR.head.appendChild(b)))
            }
        }

        function jT(a, b, c, d) {
            var e = (e = S.current) ? jP(e) : null;
            if (!e) throw Error(i(446));
            switch (a) {
                case "meta":
                case "title":
                    return null;
                case "style":
                    return "string" == typeof c.precedence && "string" == typeof c.href ? (b = jU(c.href), (d = (c = aU(e).hoistableStyles).get(b)) || (d = {
                        type: "style",
                        instance: null,
                        count: 0,
                        state: null
                    }, c.set(b, d)), d) : {
                        type: "void",
                        instance: null,
                        count: 0,
                        state: null
                    };
                case "link":
                    if ("stylesheet" === c.rel && "string" == typeof c.href && "string" == typeof c.precedence) {
                        a = jU(c.href);
                        var f, g, h, j, k = aU(e).hoistableStyles,
                            l = k.get(a);
                        if (l || (e = e.ownerDocument || e, l = {
                                type: "stylesheet",
                                instance: null,
                                count: 0,
                                state: {
                                    loading: 0,
                                    preload: null
                                }
                            }, k.set(a, l), (k = e.querySelector(jV(a))) && !k._p && (l.instance = k, l.state.loading = 5), jN.has(a) || (c = {
                                rel: "preload",
                                as: "style",
                                href: c.href,
                                crossOrigin: c.crossOrigin,
                                integrity: c.integrity,
                                media: c.media,
                                hrefLang: c.hrefLang,
                                referrerPolicy: c.referrerPolicy
                            }, jN.set(a, c), k || (f = e, g = a, h = c, j = l.state, f.querySelector('link[rel="preload"][as="style"][' + g + "]") ? j.loading = 1 : (j.preload = g = f.createElement("link"), g.addEventListener("load", function() {
                                return j.loading |= 1
                            }), g.addEventListener("error", function() {
                                return j.loading |= 2
                            }), jm(g, "link", h), aV(g), f.head.appendChild(g))))), b && null === d) throw Error(i(528, ""));
                        return l
                    }
                    if (b && null !== d) throw Error(i(529, ""));
                    return null;
                case "script":
                    return b = c.async, "string" == typeof(c = c.src) && b && "function" != typeof b && "symbol" != typeof b ? (b = jX(c), (d = (c = aU(e).hoistableScripts).get(b)) || (d = {
                        type: "script",
                        instance: null,
                        count: 0,
                        state: null
                    }, c.set(b, d)), d) : {
                        type: "void",
                        instance: null,
                        count: 0,
                        state: null
                    };
                default:
                    throw Error(i(444, a))
            }
        }

        function jU(a) {
            return 'href="' + ba(a) + '"'
        }

        function jV(a) {
            return 'link[rel="stylesheet"][' + a + "]"
        }

        function jW(a) {
            return o({}, a, {
                "data-precedence": a.precedence,
                precedence: null
            })
        }

        function jX(a) {
            return '[src="' + ba(a) + '"]'
        }

        function jY(a) {
            return "script[async]" + a
        }

        function jZ(a, b, c) {
            if (b.count++, null === b.instance) switch (b.type) {
                case "style":
                    var d = a.querySelector('style[data-href~="' + ba(c.href) + '"]');
                    if (d) return b.instance = d, aV(d), d;
                    var e = o({}, c, {
                        "data-href": c.href,
                        "data-precedence": c.precedence,
                        href: null,
                        precedence: null
                    });
                    return aV(d = (a.ownerDocument || a).createElement("style")), jm(d, "style", e), j$(d, c.precedence, a), b.instance = d;
                case "stylesheet":
                    e = jU(c.href);
                    var f = a.querySelector(jV(e));
                    if (f) return b.state.loading |= 4, b.instance = f, aV(f), f;
                    d = jW(c), (e = jN.get(e)) && j_(d, e), aV(f = (a.ownerDocument || a).createElement("link"));
                    var g = f;
                    return g._p = new Promise(function(a, b) {
                        g.onload = a, g.onerror = b
                    }), jm(f, "link", d), b.state.loading |= 4, j$(f, c.precedence, a), b.instance = f;
                case "script":
                    if (f = jX(c.src), e = a.querySelector(jY(f))) return b.instance = e, aV(e), e;
                    return d = c, (e = jN.get(f)) && j0(d = o({}, c), e), aV(e = (a = a.ownerDocument || a).createElement("script")), jm(e, "link", d), a.head.appendChild(e), b.instance = e;
                case "void":
                    return null;
                default:
                    throw Error(i(443, b.type))
            }
            return "stylesheet" === b.type && 0 == (4 & b.state.loading) && (d = b.instance, b.state.loading |= 4, j$(d, c.precedence, a)), b.instance
        }

        function j$(a, b, c) {
            for (var d = c.querySelectorAll('link[rel="stylesheet"][data-precedence],style[data-precedence]'), e = d.length ? d[d.length - 1] : null, f = e, g = 0; g < d.length; g++) {
                var h = d[g];
                if (h.dataset.precedence === b) f = h;
                else if (f !== e) break
            }
            f ? f.parentNode.insertBefore(a, f.nextSibling) : (b = 9 === c.nodeType ? c.head : c).insertBefore(a, b.firstChild)
        }

        function j_(a, b) {
            null == a.crossOrigin && (a.crossOrigin = b.crossOrigin), null == a.referrerPolicy && (a.referrerPolicy = b.referrerPolicy), null == a.title && (a.title = b.title)
        }

        function j0(a, b) {
            null == a.crossOrigin && (a.crossOrigin = b.crossOrigin), null == a.referrerPolicy && (a.referrerPolicy = b.referrerPolicy), null == a.integrity && (a.integrity = b.integrity)
        }
        var j1 = null;

        function j2(a, b, c) {
            if (null === j1) {
                var d = new Map,
                    e = j1 = new Map;
                e.set(c, d)
            } else(d = (e = j1).get(c)) || (d = new Map, e.set(c, d));
            if (d.has(a)) return d;
            for (d.set(a, null), c = c.getElementsByTagName(a), e = 0; e < c.length; e++) {
                var f = c[e];
                if (!(f[aP] || f[aI] || "link" === a && "stylesheet" === f.getAttribute("rel")) && "http://www.w3.org/2000/svg" !== f.namespaceURI) {
                    var g = f.getAttribute(b) || "";
                    g = a + g;
                    var h = d.get(g);
                    h ? h.push(f) : d.set(g, [f])
                }
            }
            return d
        }

        function j3(a, b, c) {
            (a = a.ownerDocument || a).head.insertBefore(c, "title" === b ? a.querySelector("head > title") : null)
        }

        function j4(a) {
            return "stylesheet" !== a.type || 0 != (3 & a.state.loading)
        }
        var j5 = 0;

        function j6() {
            if (this.count--, 0 === this.count && (0 === this.imgCount || !this.waitingForImages)) {
                if (this.stylesheets) j8(this, this.stylesheets);
                else if (this.unsuspend) {
                    var a = this.unsuspend;
                    this.unsuspend = null, a()
                }
            }
        }
        var j7 = null;

        function j8(a, b) {
            a.stylesheets = null, null !== a.unsuspend && (a.count++, j7 = new Map, b.forEach(j9, a), j7 = null, j6.call(a))
        }

        function j9(a, b) {
            if (!(4 & b.state.loading)) {
                var c = j7.get(a);
                if (c) var d = c.get(null);
                else {
                    c = new Map, j7.set(a, c);
                    for (var e = a.querySelectorAll("link[data-precedence],style[data-precedence]"), f = 0; f < e.length; f++) {
                        var g = e[f];
                        ("LINK" === g.nodeName || "not all" !== g.getAttribute("media")) && (c.set(g.dataset.precedence, g), d = g)
                    }
                    d && c.set(null, d)
                }
                g = (e = b.instance).getAttribute("data-precedence"), (f = c.get(g) || d) === d && c.set(null, e), c.set(g, e), this.count++, d = j6.bind(this), e.addEventListener("load", d), e.addEventListener("error", d), f ? f.parentNode.insertBefore(e, f.nextSibling) : (a = 9 === a.nodeType ? a.head : a).insertBefore(e, a.firstChild), b.state.loading |= 4
            }
        }
        var ka = {
            $$typeof: w,
            Provider: null,
            Consumer: null,
            _currentValue: K,
            _currentValue2: K,
            _threadCount: 0
        };

        function kb(a, b, c, d, e, f, g, h, i) {
            this.tag = 1, this.containerInfo = a, this.pingCache = this.current = this.pendingChildren = null, this.timeoutHandle = -1, this.callbackNode = this.next = this.pendingContext = this.context = this.cancelPendingCommit = null, this.callbackPriority = 0, this.expirationTimes = ay(-1), this.entangledLanes = this.shellSuspendCounter = this.errorRecoveryDisabledLanes = this.expiredLanes = this.warmLanes = this.pingedLanes = this.suspendedLanes = this.pendingLanes = 0, this.entanglements = ay(0), this.hiddenUpdates = ay(null), this.identifierPrefix = d, this.onUncaughtError = e, this.onCaughtError = f, this.onRecoverableError = g, this.pooledCache = null, this.pooledCacheLanes = 0, this.formState = i, this.incompleteTransitions = new Map
        }

        function kc(a, b, c, d, e, f, g, h, i, j, k, l) {
            return a = new kb(a, b, c, g, i, j, k, l, h), b = 1, !0 === f && (b |= 24), f = c9(3, null, null, b), a.current = f, f.stateNode = a, b = d1(), b.refCount++, a.pooledCache = b, b.refCount++, f.memoizedState = {
                element: d,
                isDehydrated: c,
                cache: b
            }, ew(f), a
        }

        function kd(a, b, c, d, e, f) {
            e = e ? c7 : c7, null === d.context ? d.context = e : d.pendingContext = e, (d = ey(b)).payload = {
                element: c
            }, null !== (f = void 0 === f ? null : f) && (d.callback = f), null !== (c = ez(a, d, b)) && (ig(c, a, b), eA(c, a, b))
        }

        function ke(a, b) {
            if (null !== (a = a.memoizedState) && null !== a.dehydrated) {
                var c = a.retryLane;
                a.retryLane = 0 !== c && c < b ? c : b
            }
        }

        function kf(a, b) {
            ke(a, b), (a = a.alternate) && ke(a, b)
        }

        function kg(a) {
            if (13 === a.tag || 31 === a.tag) {
                var b = c4(a, 0x4000000);
                null !== b && ig(b, a, 0x4000000), kf(a, 0x4000000)
            }
        }

        function kh(a) {
            if (13 === a.tag || 31 === a.tag) {
                var b = id(),
                    c = c4(a, b = aD(b));
                null !== c && ig(c, a, b), kf(a, b)
            }
        }
        var ki = !0;

        function kj(a, b, c, d) {
            var e = I.T;
            I.T = null;
            var f = J.p;
            try {
                J.p = 2, kl(a, b, c, d)
            } finally {
                J.p = f, I.T = e
            }
        }

        function kk(a, b, c, d) {
            var e = I.T;
            I.T = null;
            var f = J.p;
            try {
                J.p = 8, kl(a, b, c, d)
            } finally {
                J.p = f, I.T = e
            }
        }

        function kl(a, b, c, d) {
            if (ki) {
                var e = km(d);
                if (null === e) jb(a, b, d, kn, c), ky(a, d);
                else if (function(a, b, c, d, e) {
                        switch (b) {
                            case "focusin":
                                return kr = kz(kr, a, b, c, d, e), !0;
                            case "dragenter":
                                return ks = kz(ks, a, b, c, d, e), !0;
                            case "mouseover":
                                return kt = kz(kt, a, b, c, d, e), !0;
                            case "pointerover":
                                var f = e.pointerId;
                                return ku.set(f, kz(ku.get(f) || null, a, b, c, d, e)), !0;
                            case "gotpointercapture":
                                return f = e.pointerId, kv.set(f, kz(kv.get(f) || null, a, b, c, d, e)), !0
                        }
                        return !1
                    }(e, a, b, c, d)) d.stopPropagation();
                else if (ky(a, d), 4 & b && -1 < kx.indexOf(a)) {
                    for (; null !== e;) {
                        var f = aS(e);
                        if (null !== f) switch (f.tag) {
                            case 3:
                                if ((f = f.stateNode).current.memoizedState.isDehydrated) {
                                    var g = au(f.pendingLanes);
                                    if (0 !== g) {
                                        var h = f;
                                        for (h.pendingLanes |= 2, h.entangledLanes |= 2; g;) {
                                            var i = 1 << 31 - ao(g);
                                            h.entanglements[1] |= i, g &= ~i
                                        }
                                        iT(f), 0 == (6 & hI) && (h1 = af() + 500, iU(0, !1))
                                    }
                                }
                                break;
                            case 31:
                            case 13:
                                null !== (h = c4(f, 2)) && ig(h, f, 2), ik(), kf(f, 2)
                        }
                        if (null === (f = km(d)) && jb(a, b, d, kn, c), f === e) break;
                        e = f
                    }
                    null !== e && d.stopPropagation()
                } else jb(a, b, d, null, c)
            }
        }

        function km(a) {
            return ko(a = br(a))
        }
        var kn = null;

        function ko(a) {
            if (kn = null, null !== (a = aR(a))) {
                var b = k(a);
                if (null === b) a = null;
                else {
                    var c = b.tag;
                    if (13 === c) {
                        if (null !== (a = l(b))) return a;
                        a = null
                    } else if (31 === c) {
                        if (null !== (a = m(b))) return a;
                        a = null
                    } else if (3 === c) {
                        if (b.stateNode.current.memoizedState.isDehydrated) return 3 === b.tag ? b.stateNode.containerInfo : null;
                        a = null
                    } else b !== a && (a = null)
                }
            }
            return kn = a, null
        }

        function kp(a) {
            switch (a) {
                case "beforetoggle":
                case "cancel":
                case "click":
                case "close":
                case "contextmenu":
                case "copy":
                case "cut":
                case "auxclick":
                case "dblclick":
                case "dragend":
                case "dragstart":
                case "drop":
                case "focusin":
                case "focusout":
                case "input":
                case "invalid":
                case "keydown":
                case "keypress":
                case "keyup":
                case "mousedown":
                case "mouseup":
                case "paste":
                case "pause":
                case "play":
                case "pointercancel":
                case "pointerdown":
                case "pointerup":
                case "ratechange":
                case "reset":
                case "resize":
                case "seeked":
                case "submit":
                case "toggle":
                case "touchcancel":
                case "touchend":
                case "touchstart":
                case "volumechange":
                case "change":
                case "selectionchange":
                case "textInput":
                case "compositionstart":
                case "compositionend":
                case "compositionupdate":
                case "beforeblur":
                case "afterblur":
                case "beforeinput":
                case "blur":
                case "fullscreenchange":
                case "focus":
                case "hashchange":
                case "popstate":
                case "select":
                case "selectstart":
                    return 2;
                case "drag":
                case "dragenter":
                case "dragexit":
                case "dragleave":
                case "dragover":
                case "mousemove":
                case "mouseout":
                case "mouseover":
                case "pointermove":
                case "pointerout":
                case "pointerover":
                case "scroll":
                case "touchmove":
                case "wheel":
                case "mouseenter":
                case "mouseleave":
                case "pointerenter":
                case "pointerleave":
                    return 8;
                case "message":
                    switch (ag()) {
                        case ah:
                            return 2;
                        case ai:
                            return 8;
                        case aj:
                        case ak:
                            return 32;
                        case al:
                            return 0x10000000;
                        default:
                            return 32
                    }
                default:
                    return 32
            }
        }
        var kq = !1,
            kr = null,
            ks = null,
            kt = null,
            ku = new Map,
            kv = new Map,
            kw = [],
            kx = "mousedown mouseup touchcancel touchend touchstart auxclick dblclick pointercancel pointerdown pointerup dragend dragstart drop compositionend compositionstart keydown keypress keyup input textInput copy cut paste click change contextmenu reset".split(" ");

        function ky(a, b) {
            switch (a) {
                case "focusin":
                case "focusout":
                    kr = null;
                    break;
                case "dragenter":
                case "dragleave":
                    ks = null;
                    break;
                case "mouseover":
                case "mouseout":
                    kt = null;
                    break;
                case "pointerover":
                case "pointerout":
                    ku.delete(b.pointerId);
                    break;
                case "gotpointercapture":
                case "lostpointercapture":
                    kv.delete(b.pointerId)
            }
        }

        function kz(a, b, c, d, e, f) {
            return null === a || a.nativeEvent !== f ? (a = {
                blockedOn: b,
                domEventName: c,
                eventSystemFlags: d,
                nativeEvent: f,
                targetContainers: [e]
            }, null !== b && null !== (b = aS(b)) && kg(b)) : (a.eventSystemFlags |= d, b = a.targetContainers, null !== e && -1 === b.indexOf(e) && b.push(e)), a
        }

        function kA(a) {
            var b = aR(a.target);
            if (null !== b) {
                var c = k(b);
                if (null !== c) {
                    if (13 === (b = c.tag)) {
                        if (null !== (b = l(c))) {
                            a.blockedOn = b, aG(a.priority, function() {
                                kh(c)
                            });
                            return
                        }
                    } else if (31 === b) {
                        if (null !== (b = m(c))) {
                            a.blockedOn = b, aG(a.priority, function() {
                                kh(c)
                            });
                            return
                        }
                    } else if (3 === b && c.stateNode.current.memoizedState.isDehydrated) {
                        a.blockedOn = 3 === c.tag ? c.stateNode.containerInfo : null;
                        return
                    }
                }
            }
            a.blockedOn = null
        }

        function kB(a) {
            if (null !== a.blockedOn) return !1;
            for (var b = a.targetContainers; 0 < b.length;) {
                var c = km(a.nativeEvent);
                if (null !== c) return null !== (b = aS(c)) && kg(b), a.blockedOn = c, !1;
                var d = new(c = a.nativeEvent).constructor(c.type, c);
                bq = d, c.target.dispatchEvent(d), bq = null, b.shift()
            }
            return !0
        }

        function kC(a, b, c) {
            kB(a) && c.delete(b)
        }

        function kD() {
            kq = !1, null !== kr && kB(kr) && (kr = null), null !== ks && kB(ks) && (ks = null), null !== kt && kB(kt) && (kt = null), ku.forEach(kC), kv.forEach(kC)
        }

        function kE(a, b) {
            a.blockedOn === b && (a.blockedOn = null, kq || (kq = !0, f.unstable_scheduleCallback(f.unstable_NormalPriority, kD)))
        }
        var kF = null;

        function kG(a) {
            kF !== a && (kF = a, f.unstable_scheduleCallback(f.unstable_NormalPriority, function() {
                kF === a && (kF = null);
                for (var b = 0; b < a.length; b += 3) {
                    var c = a[b],
                        d = a[b + 1],
                        e = a[b + 2];
                    if ("function" != typeof d)
                        if (null === ko(d || c)) continue;
                        else break;
                    var f = aS(c);
                    null !== f && (a.splice(b, 3), b -= 3, fZ(f, {
                        pending: !0,
                        data: e,
                        method: c.method,
                        action: d
                    }, d, e))
                }
            }))
        }

        function kH(a) {
            function b(b) {
                return kE(b, a)
            }
            null !== kr && kE(kr, a), null !== ks && kE(ks, a), null !== kt && kE(kt, a), ku.forEach(b), kv.forEach(b);
            for (var c = 0; c < kw.length; c++) {
                var d = kw[c];
                d.blockedOn === a && (d.blockedOn = null)
            }
            for (; 0 < kw.length && null === (c = kw[0]).blockedOn;) kA(c), null === c.blockedOn && kw.shift();
            if (null != (c = (a.ownerDocument || a).$$reactFormReplay))
                for (d = 0; d < c.length; d += 3) {
                    var e = c[d],
                        f = c[d + 1],
                        g = e[aJ] || null;
                    if ("function" == typeof f) g || kG(c);
                    else if (g) {
                        var h = null;
                        if (f && f.hasAttribute("formAction")) {
                            if (e = f, g = f[aJ] || null) h = g.formAction;
                            else if (null !== ko(e)) continue
                        } else h = g.action;
                        "function" == typeof h ? c[d + 1] = h : (c.splice(d, 3), d -= 3), kG(c)
                    }
                }
        }

        function kI() {
            function a(a) {
                a.canIntercept && "react-transition" === a.info && a.intercept({
                    handler: function() {
                        return new Promise(function(a) {
                            return e = a
                        })
                    },
                    focusReset: "manual",
                    scroll: "manual"
                })
            }

            function b() {
                null !== e && (e(), e = null), d || setTimeout(c, 20)
            }

            function c() {
                if (!d && !navigation.transition) {
                    var a = navigation.currentEntry;
                    a && null != a.url && navigation.navigate(a.url, {
                        state: a.getState(),
                        info: "react-transition",
                        history: "replace"
                    })
                }
            }
            if ("object" == typeof navigation) {
                var d = !1,
                    e = null;
                return navigation.addEventListener("navigate", a), navigation.addEventListener("navigatesuccess", b), navigation.addEventListener("navigateerror", b), setTimeout(c, 100),
                    function() {
                        d = !0, navigation.removeEventListener("navigate", a), navigation.removeEventListener("navigatesuccess", b), navigation.removeEventListener("navigateerror", b), null !== e && (e(), e = null)
                    }
            }
        }

        function kJ(a) {
            this._internalRoot = a
        }

        function kK(a) {
            this._internalRoot = a
        }
        kK.prototype.render = kJ.prototype.render = function(a) {
            var b = this._internalRoot;
            if (null === b) throw Error(i(409));
            kd(b.current, id(), a, b, null, null)
        }, kK.prototype.unmount = kJ.prototype.unmount = function() {
            var a = this._internalRoot;
            if (null !== a) {
                this._internalRoot = null;
                var b = a.containerInfo;
                kd(a.current, 2, null, a, null, null), ik(), b[aK] = null
            }
        }, kK.prototype.unstable_scheduleHydration = function(a) {
            if (a) {
                var b = aF();
                a = {
                    blockedOn: null,
                    target: a,
                    priority: b
                };
                for (var c = 0; c < kw.length && 0 !== b && b < kw[c].priority; c++);
                kw.splice(c, 0, a), 0 === c && kA(a)
            }
        };
        var kL = g.version;
        if ("19.2.6" !== kL) throw Error(i(527, kL, "19.2.6"));
        if (J.findDOMNode = function(a) {
                var b = a._reactInternals;
                if (void 0 === b) {
                    if ("function" == typeof a.render) throw Error(i(188));
                    throw Error(i(268, a = Object.keys(a).join(",")))
                }
                return null === (a = null !== (a = function(a) {
                    var b = a.alternate;
                    if (!b) {
                        if (null === (b = k(a))) throw Error(i(188));
                        return b !== a ? null : a
                    }
                    for (var c = a, d = b;;) {
                        var e = c.return;
                        if (null === e) break;
                        var f = e.alternate;
                        if (null === f) {
                            if (null !== (d = e.return)) {
                                c = d;
                                continue
                            }
                            break
                        }
                        if (e.child === f.child) {
                            for (f = e.child; f;) {
                                if (f === c) return n(e), a;
                                if (f === d) return n(e), b;
                                f = f.sibling
                            }
                            throw Error(i(188))
                        }
                        if (c.return !== d.return) c = e, d = f;
                        else {
                            for (var g = !1, h = e.child; h;) {
                                if (h === c) {
                                    g = !0, c = e, d = f;
                                    break
                                }
                                if (h === d) {
                                    g = !0, d = e, c = f;
                                    break
                                }
                                h = h.sibling
                            }
                            if (!g) {
                                for (h = f.child; h;) {
                                    if (h === c) {
                                        g = !0, c = f, d = e;
                                        break
                                    }
                                    if (h === d) {
                                        g = !0, d = f, c = e;
                                        break
                                    }
                                    h = h.sibling
                                }
                                if (!g) throw Error(i(189))
                            }
                        }
                        if (c.alternate !== d) throw Error(i(190))
                    }
                    if (3 !== c.tag) throw Error(i(188));
                    return c.stateNode.current === c ? a : b
                }(b)) ? function a(b) {
                    var c = b.tag;
                    if (5 === c || 26 === c || 27 === c || 6 === c) return b;
                    for (b = b.child; null !== b;) {
                        if (null !== (c = a(b))) return c;
                        b = b.sibling
                    }
                    return null
                }(a) : null) ? null : a.stateNode
            }, "u" > typeof __REACT_DEVTOOLS_GLOBAL_HOOK__) {
            var kM = __REACT_DEVTOOLS_GLOBAL_HOOK__;
            if (!kM.isDisabled && kM.supportsFiber) try {
                am = kM.inject({
                    bundleType: 0,
                    version: "19.2.6",
                    rendererPackageName: "react-dom",
                    currentDispatcherRef: I,
                    reconcilerVersion: "19.2.6"
                }), an = kM
            } catch (a) {}
        }
        c.createRoot = function(a, b) {
            if (!j(a)) throw Error(i(299));
            var c = !1,
                d = "",
                e = gk,
                f = gl,
                g = gm;
            return null != b && (!0 === b.unstable_strictMode && (c = !0), void 0 !== b.identifierPrefix && (d = b.identifierPrefix), void 0 !== b.onUncaughtError && (e = b.onUncaughtError), void 0 !== b.onCaughtError && (f = b.onCaughtError), void 0 !== b.onRecoverableError && (g = b.onRecoverableError)), b = kc(a, 1, !1, null, null, c, d, null, e, f, g, kI), a[aK] = b.current, i9(a), new kJ(b)
        }, c.hydrateRoot = function(a, b, c) {
            if (!j(a)) throw Error(i(299));
            var d, e = !1,
                f = "",
                g = gk,
                h = gl,
                k = gm,
                l = null;
            return null != c && (!0 === c.unstable_strictMode && (e = !0), void 0 !== c.identifierPrefix && (f = c.identifierPrefix), void 0 !== c.onUncaughtError && (g = c.onUncaughtError), void 0 !== c.onCaughtError && (h = c.onCaughtError), void 0 !== c.onRecoverableError && (k = c.onRecoverableError), void 0 !== c.formState && (l = c.formState)), (b = kc(a, 1, !0, b, null != c ? c : null, e, f, l, g, h, k, kI)).context = (d = null, c7), c = b.current, (f = ey(e = aD(e = id()))).callback = null, ez(c, f, e), c = e, b.current.lanes = c, az(b, c), iT(b), a[aK] = b.current, i9(a), new kK(b)
        }, c.version = "19.2.6"
    }, 312122, (a, b, c) => {
        ! function a() {
            if ("u" > typeof __REACT_DEVTOOLS_GLOBAL_HOOK__ && "function" == typeof __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE) try {
                __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE(a)
            } catch (a) {
                console.error(a)
            }
        }(), b.exports = a.r(521366)
    }, 237947, (a, b, c) => {
        function d(a, b) {
            var c = a.length;
            for (a.push(b); 0 < c;) {
                var d = c - 1 >>> 1,
                    e = a[d];
                if (0 < g(e, b)) a[d] = b, a[c] = e, c = d;
                else break
            }
        }

        function e(a) {
            return 0 === a.length ? null : a[0]
        }

        function f(a) {
            if (0 === a.length) return null;
            var b = a[0],
                c = a.pop();
            if (c !== b) {
                a[0] = c;
                for (var d = 0, e = a.length, f = e >>> 1; d < f;) {
                    var h = 2 * (d + 1) - 1,
                        i = a[h],
                        j = h + 1,
                        k = a[j];
                    if (0 > g(i, c)) j < e && 0 > g(k, i) ? (a[d] = k, a[j] = c, d = j) : (a[d] = i, a[h] = c, d = h);
                    else if (j < e && 0 > g(k, c)) a[d] = k, a[j] = c, d = j;
                    else break
                }
            }
            return b
        }

        function g(a, b) {
            var c = a.sortIndex - b.sortIndex;
            return 0 !== c ? c : a.id - b.id
        }
        if (c.unstable_now = void 0, "object" == typeof performance && "function" == typeof performance.now) {
            var h, i = performance;
            c.unstable_now = function() {
                return i.now()
            }
        } else {
            var j = Date,
                k = j.now();
            c.unstable_now = function() {
                return j.now() - k
            }
        }
        var l = [],
            m = [],
            n = 1,
            o = null,
            p = 3,
            q = !1,
            r = !1,
            s = !1,
            t = !1,
            u = "function" == typeof setTimeout ? setTimeout : null,
            v = "function" == typeof clearTimeout ? clearTimeout : null,
            w = "u" > typeof setImmediate ? setImmediate : null;

        function x(a) {
            for (var b = e(m); null !== b;) {
                if (null === b.callback) f(m);
                else if (b.startTime <= a) f(m), b.sortIndex = b.expirationTime, d(l, b);
                else break;
                b = e(m)
            }
        }

        function y(a) {
            if (s = !1, x(a), !r)
                if (null !== e(l)) r = !0, z || (z = !0, h());
                else {
                    var b = e(m);
                    null !== b && H(y, b.startTime - a)
                }
        }
        var z = !1,
            A = -1,
            B = 5,
            C = -1;

        function D() {
            return !!t || !(c.unstable_now() - C < B)
        }

        function E() {
            if (t = !1, z) {
                var a = c.unstable_now();
                C = a;
                var b = !0;
                try {
                    a: {
                        r = !1,
                        s && (s = !1, v(A), A = -1),
                        q = !0;
                        var d = p;
                        try {
                            b: {
                                for (x(a), o = e(l); null !== o && !(o.expirationTime > a && D());) {
                                    var g = o.callback;
                                    if ("function" == typeof g) {
                                        o.callback = null, p = o.priorityLevel;
                                        var i = g(o.expirationTime <= a);
                                        if (a = c.unstable_now(), "function" == typeof i) {
                                            o.callback = i, x(a), b = !0;
                                            break b
                                        }
                                        o === e(l) && f(l), x(a)
                                    } else f(l);
                                    o = e(l)
                                }
                                if (null !== o) b = !0;
                                else {
                                    var j = e(m);
                                    null !== j && H(y, j.startTime - a), b = !1
                                }
                            }
                            break a
                        }
                        finally {
                            o = null, p = d, q = !1
                        }
                    }
                }
                finally {
                    b ? h() : z = !1
                }
            }
        }
        if ("function" == typeof w) h = function() {
            w(E)
        };
        else if ("u" > typeof MessageChannel) {
            var F = new MessageChannel,
                G = F.port2;
            F.port1.onmessage = E, h = function() {
                G.postMessage(null)
            }
        } else h = function() {
            u(E, 0)
        };

        function H(a, b) {
            A = u(function() {
                a(c.unstable_now())
            }, b)
        }
        c.unstable_IdlePriority = 5, c.unstable_ImmediatePriority = 1, c.unstable_LowPriority = 4, c.unstable_NormalPriority = 3, c.unstable_Profiling = null, c.unstable_UserBlockingPriority = 2, c.unstable_cancelCallback = function(a) {
            a.callback = null
        }, c.unstable_forceFrameRate = function(a) {
            0 > a || 125 < a ? console.error("forceFrameRate takes a positive int between 0 and 125, forcing frame rates higher than 125 fps is not supported") : B = 0 < a ? Math.floor(1e3 / a) : 5
        }, c.unstable_getCurrentPriorityLevel = function() {
            return p
        }, c.unstable_next = function(a) {
            switch (p) {
                case 1:
                case 2:
                case 3:
                    var b = 3;
                    break;
                default:
                    b = p
            }
            var c = p;
            p = b;
            try {
                return a()
            } finally {
                p = c
            }
        }, c.unstable_requestPaint = function() {
            t = !0
        }, c.unstable_runWithPriority = function(a, b) {
            switch (a) {
                case 1:
                case 2:
                case 3:
                case 4:
                case 5:
                    break;
                default:
                    a = 3
            }
            var c = p;
            p = a;
            try {
                return b()
            } finally {
                p = c
            }
        }, c.unstable_scheduleCallback = function(a, b, f) {
            var g = c.unstable_now();
            switch (f = "object" == typeof f && null !== f && "number" == typeof(f = f.delay) && 0 < f ? g + f : g, a) {
                case 1:
                    var i = -1;
                    break;
                case 2:
                    i = 250;
                    break;
                case 5:
                    i = 0x3fffffff;
                    break;
                case 4:
                    i = 1e4;
                    break;
                default:
                    i = 5e3
            }
            return i = f + i, a = {
                id: n++,
                callback: b,
                priorityLevel: a,
                startTime: f,
                expirationTime: i,
                sortIndex: -1
            }, f > g ? (a.sortIndex = f, d(m, a), null === e(l) && a === e(m) && (s ? (v(A), A = -1) : s = !0, H(y, f - g))) : (a.sortIndex = i, d(l, a), r || q || (r = !0, z || (z = !0, h()))), a
        }, c.unstable_shouldYield = D, c.unstable_wrapCallback = function(a) {
            var b = p;
            return function() {
                var c = p;
                p = b;
                try {
                    return a.apply(this, arguments)
                } finally {
                    p = c
                }
            }
        }
    }, 787371, (a, b, c) => {
        b.exports = a.r(237947)
    }, 171908, a => {
        let b, c, d, e, f, g, h, i, j, k, l, m, n;
        var o = a.i(505099),
            p = a.i(33098),
            q = a.i(750672),
            r = a.i(973716),
            s = a.i(191329),
            t = a.i(334006),
            u = a.i(46870),
            v = a.i(706854),
            w = a.i(825142),
            x = a.i(439470),
            y = a.i(774959),
            z = a.i(882086),
            A = a.i(27472),
            B = a.i(929559);
        let C = {
            idleTimeout: 1e3,
            finalTimeout: 3e4,
            childSpanTimeout: 15e3
        };

        function D(a) {
            var b;
            let c, d, e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                f = new Map,
                g = !1,
                h = "externalFinish",
                i = !e.disableAutoFinish,
                j = [],
                {
                    idleTimeout: k = C.idleTimeout,
                    finalTimeout: l = C.finalTimeout,
                    childSpanTimeout: m = C.childSpanTimeout,
                    beforeSpanEnd: n,
                    trimIdleSpanEndTimestamp: D = !0
                } = e,
                E = (0, o.l)();
            if (!E || !(0, s.f)()) {
                let a = new y.f,
                    b = {
                        sample_rate: "0",
                        sampled: "false",
                        ...(0, x.O)(a)
                    };
                return (0, x.m)(a, b), a
            }
            let F = (0, o.d)(),
                G = (0, v.j)(),
                H = (b = a, c = (0, B.e)(b), (0, u._)((0, o.d)(), c), p.f && r.h.log("[Tracing] Started span is an idle span"), c);

            function I() {
                d && (clearTimeout(d), d = void 0)
            }

            function J(a) {
                I(), d = setTimeout(() => {
                    !g && 0 === f.size && i && (h = "idleTimeout", H.end(a))
                }, k)
            }

            function K(a) {
                d = setTimeout(() => {
                    !g && i && (h = "heartbeatFailed", H.end(a))
                }, m)
            }

            function L(a) {
                g = !0, f.clear(), j.forEach(a => a()), (0, u._)(F, G);
                let b = (0, v.l)(H),
                    {
                        start_timestamp: c
                    } = b;
                if (!c) return;
                b.data[q.i] || H.setAttribute(q.i, h);
                let d = b.status;
                d && "unknown" !== d || H.setStatus({
                    code: A.b
                }), r.h.log('[Tracing] Idle span "'.concat(b.op, '" finished'));
                let e = (0, v.D)(H).filter(a => a !== H),
                    i = 0;
                e.forEach(b => {
                    b.isRecording() && (b.setStatus({
                        code: A.r,
                        message: "cancelled"
                    }), b.end(a), p.f && r.h.log("[Tracing] Cancelling span since span ended early", JSON.stringify(b, void 0, 2)));
                    let {
                        timestamp: c = 0,
                        start_timestamp: d = 0
                    } = (0, v.l)(b), e = d <= a, f = c - d <= (l + k) / 1e3;
                    if (p.f) {
                        let a = JSON.stringify(b, void 0, 2);
                        e ? f || r.h.log("[Tracing] Discarding span since it finished after idle span final timeout", a) : r.h.log("[Tracing] Discarding span since it happened after idle span was finished", a)
                    }(!f || !e) && ((0, v.V)(H, b), i++)
                }), i > 0 && H.setAttribute("sentry.idle_span_discarded_spans", i)
            }
            return H.end = new Proxy(H.end, {
                apply(a, b, c) {
                    if (n && n(H), b instanceof y.f) return;
                    let [d, ...e] = c, f = d || (0, w.R)(), g = (0, v.k)(f), h = (0, v.D)(H).filter(a => a !== H), i = (0, v.l)(H);
                    if (!h.length || !D) return L(g), Reflect.apply(a, b, [g, ...e]);
                    let j = E.getOptions().ignoreSpans,
                        k = null == h ? void 0 : h.reduce((a, b) => {
                            let c = (0, v.l)(b);
                            return !c.timestamp || j && (0, t.s)({
                                description: c.description,
                                op: c.op,
                                attributes: c.data
                            }, j) ? a : a ? Math.max(a, c.timestamp) : c.timestamp
                        }, void 0),
                        m = i.start_timestamp,
                        o = Math.min(m ? m + l / 1e3 : 1 / 0, Math.max(m || -1 / 0, Math.min(g, k || 1 / 0)));
                    return L(o), Reflect.apply(a, b, [o, ...e])
                }
            }), j.push(E.on("spanStart", a => {
                var b;
                !(g || a === H || (0, v.l)(a).timestamp || a instanceof z.f && a.isStandaloneSpan()) && (0, v.D)(H).includes(a) && (b = a.spanContext().spanId, I(), f.set(b, !0), K((0, w.R)() + m / 1e3))
            })), j.push(E.on("spanEnd", a => {
                if (!g) {
                    var b;
                    b = a.spanContext().spanId, f.has(b) && f.delete(b), 0 === f.size && J((0, w.R)() + k / 1e3)
                }
            })), j.push(E.on("idleSpanEnableAutoFinish", a => {
                a === H && (i = !0, J(), f.size && K())
            })), e.disableAutoFinish || J(), setTimeout(() => {
                g || (H.setStatus({
                    code: A.r,
                    message: "deadline_exceeded"
                }), h = "finalTimeout", H.end())
            }, l), H
        }
        var E = a.i(981676);

        function F(a) {
            return "isRelative" in a
        }

        function G(a, b) {
            let c = 0 >= a.indexOf("://") && 0 !== a.indexOf("//"),
                d = null != b ? b : c ? "thismessage:/" : void 0;
            try {
                if ("canParse" in URL && !URL.canParse(a, d)) return;
                let b = new URL(a, d);
                if (c) return {
                    isRelative: c,
                    pathname: b.pathname,
                    search: b.search,
                    hash: b.hash
                };
                return b
            } catch (a) {}
        }

        function H(a) {
            if (!a) return {};
            let b = a.match(/^(([^:/?#]+):)?(\/\/([^/?#]*))?([^?#]*)(\?([^#]*))?(#(.*))?$/);
            if (!b) return {};
            let c = b[6] || "",
                d = b[8] || "";
            return {
                host: b[4],
                path: b[5],
                protocol: b[2],
                search: c,
                hash: d,
                relative: b[5] + c + d
            }
        }

        function I(a) {
            return a.split(/[?#]/, 1)[0]
        }

        function J(a) {
            let b = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1];
            if (a.startsWith("data:")) {
                let c = a.match(/^data:([^;,]+)/),
                    d = c ? c[1] : "text/plain",
                    e = a.includes(";base64,"),
                    f = a.indexOf(","),
                    g = "";
                if (b && -1 !== f) {
                    let b = a.slice(f + 1);
                    g = b.length > 10 ? "".concat(b.slice(0, 10), "... [truncated]") : b
                }
                return "data:".concat(d).concat(e ? ",base64" : "").concat(g ? ",".concat(g) : "")
            }
            return a
        }
        var K = a.i(242734),
            L = a.i(900403);
        let M = {},
            N = {};

        function O(a, b) {
            return M[a] = M[a] || [], M[a].push(b), () => {
                let c = M[a];
                if (c) {
                    let a = c.indexOf(b); - 1 !== a && c.splice(a, 1)
                }
            }
        }

        function P(a, b) {
            if (!N[a]) {
                N[a] = !0;
                try {
                    b()
                } catch (b) {
                    p.f && r.h.error("Error while instrumenting ".concat(a), b)
                }
            }
        }

        function Q(a, b) {
            let c = a && M[a];
            if (c)
                for (let d of c) try {
                    d(b)
                } catch (b) {
                    p.f && r.h.error("Error while triggering instrumentation handler.\nType: ".concat(a, "\nName: ").concat((0, L.n)(d), "\nError:"), b)
                }
        }
        let R = null;

        function S(a) {
            let b = "error";
            O(b, a), P(b, T)
        }

        function T() {
            R = K.f.onerror, K.f.onerror = function(a, b, c, d, e) {
                return Q("error", {
                    column: d,
                    error: e,
                    line: c,
                    msg: a,
                    url: b
                }), !!R && R.apply(this, arguments)
            }, K.f.onerror.__SENTRY_INSTRUMENTED__ = !0
        }
        let U = null;

        function V(a) {
            let b = "unhandledrejection";
            O(b, a), P(b, W)
        }

        function W() {
            U = K.f.onunhandledrejection, K.f.onunhandledrejection = function(a) {
                return Q("unhandledrejection", a), !U || U.apply(this, arguments)
            }, K.f.onunhandledrejection.__SENTRY_INSTRUMENTED__ = !0
        }
        let X = !1;
        var Y = a.i(603820),
            Z = a.i(329282),
            $ = a.i(445809),
            _ = a.i(506929);
        let aa = K.f;

        function ab(a) {
            return a && /^function\s+\w+\(\)\s+\{\s+\[native code\]\s+\}$/.test(a.toString())
        }
        let ac = K.f;

        function ad(a) {
            let b = "history";
            O(b, a), P(b, ae)
        }

        function ae() {
            function a(a) {
                return function() {
                    for (var c = arguments.length, d = Array(c), e = 0; e < c; e++) d[e] = arguments[e];
                    let f = d.length > 2 ? d[2] : void 0;
                    if (f) {
                        let c = b,
                            e = function(a) {
                                try {
                                    return new URL(a, ac.location.origin).toString()
                                } catch (b) {
                                    return a
                                }
                            }(String(f));
                        if (b = e, c === e) return a.apply(this, d);
                        Q("history", {
                            from: c,
                            to: e
                        })
                    }
                    return a.apply(this, d)
                }
            }
            ac.addEventListener("popstate", () => {
                let a = ac.location.href,
                    c = b;
                b = a, c === a || Q("history", {
                    from: c,
                    to: a
                })
            }), "history" in aa && aa.history && ((0, _.Q)(ac.history, "pushState", a), (0, _.Q)(ac.history, "replaceState", a))
        }
        var af = a.i(694612);

        function ag() {
            let a;
            return "u" > typeof window && (!(!("u" > typeof __SENTRY_BROWSER_BUNDLE__ && __SENTRY_BROWSER_BUNDLE__) && "[object process]" === Object.prototype.toString.call(void 0 !== af.default ? af.default : 0)) || (null == (a = K.f.process) ? void 0 : a.type) === "renderer")
        }
        let ah = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__,
            ai = (a, b, c, d) => {
                let e, f;
                return g => {
                    if (b.value >= 0 && (g || d) && ((f = b.value - (null != e ? e : 0)) || void 0 === e)) {
                        var h;
                        e = b.value, b.delta = f, h = b.value, b.rating = h > c[1] ? "poor" : h > c[0] ? "needs-improvement" : "good", a(b)
                    }
                }
            },
            aj = function() {
                var a, b;
                let c = !(arguments.length > 0) || void 0 === arguments[0] || arguments[0],
                    d = null == (b = ac.performance) || null == (a = b.getEntriesByType) ? void 0 : a.call(b, "navigation")[0];
                if (!c || d && d.responseStart > 0 && d.responseStart < performance.now()) return d
            },
            ak = () => {
                var a;
                let b = aj();
                return null != (a = null == b ? void 0 : b.activationStart) ? a : 0
            };

        function al(a, b, c) {
            ac.document && ac.addEventListener(a, b, c)
        }

        function am(a, b, c) {
            ac.document && ac.removeEventListener(a, b, c)
        }
        let an = -1,
            ao = new Set,
            ap = a => {
                var b;
                if (("pagehide" === a.type || (null == (b = ac.document) ? void 0 : b.visibilityState) === "hidden") && an > -1) {
                    if ("visibilitychange" === a.type || "pagehide" === a.type)
                        for (let a of ao) a();
                    isFinite(an) || (an = "visibilitychange" === a.type ? a.timeStamp : 0, am("prerenderingchange", ap, !0))
                }
            },
            aq = () => {
                if (ac.document && an < 0) {
                    var a, b, c;
                    let d = ak(),
                        e = ac.document.prerendering || null == (a = globalThis.performance.getEntriesByType("visibility-state").filter(a => "hidden" === a.name && a.startTime > d)[0]) ? void 0 : a.startTime;
                    an = null != e ? e : (null == (b = ac.document) ? void 0 : b.visibilityState) !== "hidden" || (null == (c = ac.document) ? void 0 : c.prerendering) ? 1 / 0 : 0, al("visibilitychange", ap, !0), al("pagehide", ap, !0), al("prerenderingchange", ap, !0)
                }
                return {
                    get firstHiddenTime() {
                        return an
                    },
                    onHidden(a) {
                        ao.add(a)
                    }
                }
            },
            ar = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : -1,
                    c = aj(),
                    d = "navigate";
                if (c) {
                    var e, f;
                    (null == (e = ac.document) ? void 0 : e.prerendering) || ak() > 0 ? d = "prerender" : (null == (f = ac.document) ? void 0 : f.wasDiscarded) ? d = "restore" : c.type && (d = c.type.replace(/_/g, "-"))
                }
                return {
                    name: a,
                    value: b,
                    rating: "good",
                    delta: 0,
                    entries: [],
                    id: "v5-".concat(Date.now(), "-").concat(Math.floor(Math.random() * (9e12 - 1)) + 1e12),
                    navigationType: d
                }
            },
            as = new WeakMap;

        function at(a, b) {
            try {
                return as.get(a) || as.set(a, new b), as.get(a)
            } catch (a) {
                return new b
            }
        }
        class au {
            __init() {
                this._sessionValue = 0
            }
            __init2() {
                this._sessionEntries = []
            }
            _processEntry(a) {
                var b;
                if (a.hadRecentInput) return;
                let c = this._sessionEntries[0],
                    d = this._sessionEntries[this._sessionEntries.length - 1];
                this._sessionValue && c && d && a.startTime - d.startTime < 1e3 && a.startTime - c.startTime < 5e3 ? (this._sessionValue += a.value, this._sessionEntries.push(a)) : (this._sessionValue = a.value, this._sessionEntries = [a]), null == (b = this._onAfterProcessingUnexpectedShift) || b.call(this, a)
            }
            constructor() {
                au.prototype.__init.call(this), au.prototype.__init2.call(this)
            }
        }
        let av = function(a, b) {
                let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                try {
                    if (PerformanceObserver.supportedEntryTypes.includes(a)) {
                        let d = new PerformanceObserver(a => {
                            Promise.resolve().then(() => {
                                b(a.getEntries())
                            })
                        });
                        return d.observe({
                            type: a,
                            buffered: !0,
                            ...c
                        }), d
                    }
                } catch (a) {}
            },
            aw = a => {
                let b = !1;
                return () => {
                    b || (a(), b = !0)
                }
            },
            ax = a => {
                var b;
                (null == (b = ac.document) ? void 0 : b.prerendering) ? addEventListener("prerenderingchange", () => a(), !0): a()
            },
            ay = [1800, 3e3],
            az = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                ax(() => {
                    let c, d = aq(),
                        e = ar("FCP"),
                        f = av("paint", a => {
                            for (let b of a) "first-contentful-paint" === b.name && (f.disconnect(), b.startTime < d.firstHiddenTime && (e.value = Math.max(b.startTime - ak(), 0), e.entries.push(b), c(!0)))
                        });
                    f && (c = ai(a, e, ay, b.reportAllChanges))
                })
            },
            aA = [.1, .25],
            aB = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                az(aw(() => {
                    let c, d = ar("CLS", 0),
                        e = aq(),
                        f = at(b, au),
                        g = a => {
                            for (let b of a) f._processEntry(b);
                            f._sessionValue > d.value && (d.value = f._sessionValue, d.entries = f._sessionEntries, c())
                        },
                        h = av("layout-shift", g);
                    if (h) {
                        var i;
                        c = ai(a, d, aA, b.reportAllChanges), e.onHidden(() => {
                            g(h.takeRecords()), c(!0)
                        }), null == ac || null == (i = ac.setTimeout) || i.call(ac, c)
                    }
                }))
            },
            aC = 0,
            aD = 1 / 0,
            aE = 0,
            aF = a => {
                a.forEach(a => {
                    a.interactionId && (aD = Math.min(aD, a.interactionId), aC = (aE = Math.max(aE, a.interactionId)) ? (aE - aD) / 7 + 1 : 0)
                })
            },
            aG = () => c ? aC : performance.interactionCount || 0,
            aH = 0;
        class aI {
            __init() {
                this._longestInteractionList = []
            }
            __init2() {
                this._longestInteractionMap = new Map
            }
            _resetInteractions() {
                aH = aG(), this._longestInteractionList.length = 0, this._longestInteractionMap.clear()
            }
            _estimateP98LongestInteraction() {
                let a = Math.min(this._longestInteractionList.length - 1, Math.floor((aG() - aH) / 50));
                return this._longestInteractionList[a]
            }
            _processEntry(a) {
                var b, c;
                if (null == (b = this._onBeforeProcessingEntry) || b.call(this, a), !(a.interactionId || "first-input" === a.entryType)) return;
                let d = this._longestInteractionList.at(-1),
                    e = this._longestInteractionMap.get(a.interactionId);
                if (e || this._longestInteractionList.length < 10 || a.duration > d._latency) {
                    if (e ? a.duration > e._latency ? (e.entries = [a], e._latency = a.duration) : a.duration === e._latency && a.startTime === e.entries[0].startTime && e.entries.push(a) : (e = {
                            id: a.interactionId,
                            entries: [a],
                            _latency: a.duration
                        }, this._longestInteractionMap.set(e.id, e), this._longestInteractionList.push(e)), this._longestInteractionList.sort((a, b) => b._latency - a._latency), this._longestInteractionList.length > 10)
                        for (let a of this._longestInteractionList.splice(10)) this._longestInteractionMap.delete(a.id);
                    null == (c = this._onAfterProcessingINPCandidate) || c.call(this, e)
                }
            }
            constructor() {
                aI.prototype.__init.call(this), aI.prototype.__init2.call(this)
            }
        }
        let aJ = a => {
                var b;
                let c = ac.requestIdleCallback || ac.setTimeout;
                (null == (b = ac.document) ? void 0 : b.visibilityState) === "hidden" ? a(): (al("visibilitychange", a = aw(a), {
                    once: !0,
                    capture: !0
                }), al("pagehide", a, {
                    once: !0,
                    capture: !0
                }), c(() => {
                    a(), am("visibilitychange", a, {
                        capture: !0
                    }), am("pagehide", a, {
                        capture: !0
                    })
                }))
            },
            aK = [200, 500],
            aL = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                if (!(globalThis.PerformanceEventTiming && "interactionId" in PerformanceEventTiming.prototype)) return;
                let d = aq();
                ax(() => {
                    var e;
                    let f;
                    "interactionCount" in performance || c || (c = av("event", aF, {
                        type: "event",
                        buffered: !0,
                        durationThreshold: 0
                    }));
                    let g = ar("INP"),
                        h = at(b, aI),
                        i = a => {
                            aJ(() => {
                                for (let b of a) h._processEntry(b);
                                let b = h._estimateP98LongestInteraction();
                                b && b._latency !== g.value && (g.value = b._latency, g.entries = b.entries, f())
                            })
                        },
                        j = av("event", i, {
                            durationThreshold: null != (e = b.durationThreshold) ? e : 40
                        });
                    f = ai(a, g, aK, b.reportAllChanges), j && (j.observe({
                        type: "first-input",
                        buffered: !0
                    }), d.onHidden(() => {
                        i(j.takeRecords()), f(!0)
                    }))
                })
            };
        class aM {
            _processEntry(a) {
                var b;
                null == (b = this._onBeforeProcessingEntry) || b.call(this, a)
            }
        }
        let aN = [2500, 4e3],
            aO = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                ax(() => {
                    let c, d = aq(),
                        e = ar("LCP"),
                        f = at(b, aM),
                        g = a => {
                            for (let g of (b.reportAllChanges || (a = a.slice(-1)), a)) f._processEntry(g), g.startTime < d.firstHiddenTime && (e.value = Math.max(g.startTime - ak(), 0), e.entries = [g], c())
                        },
                        h = av("largest-contentful-paint", g);
                    if (h) {
                        c = ai(a, e, aN, b.reportAllChanges);
                        let d = aw(() => {
                                g(h.takeRecords()), h.disconnect(), c(!0)
                            }),
                            f = a => {
                                a.isTrusted && (aJ(d), am(a.type, f, {
                                    capture: !0
                                }))
                            };
                        for (let a of ["keydown", "click", "visibilitychange"]) al(a, f, {
                            capture: !0
                        })
                    }
                })
            },
            aP = [800, 1800],
            aQ = a => {
                var b, c;
                (null == (b = ac.document) ? void 0 : b.prerendering) ? ax(() => aQ(a)): (null == (c = ac.document) ? void 0 : c.readyState) !== "complete" ? addEventListener("load", () => aQ(a), !0) : setTimeout(a)
            },
            aR = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    c = ar("TTFB"),
                    d = ai(a, c, aP, b.reportAllChanges);
                aQ(() => {
                    let a = aj();
                    a && (c.value = Math.max(a.responseStart - ak(), 0), c.entries = [a], d(!0))
                })
            },
            aS = {},
            aT = {};

        function aU(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return a1("cls", a, aZ, d, b)
        }

        function aV(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return a1("lcp", a, a$, e, b)
        }

        function aW(a) {
            return a1("inp", a, a0, g)
        }

        function aX(a, b) {
            var c;
            let d;
            return a2(a, b), aT[a] || (d = {}, "event" === (c = a) && (d.durationThreshold = 0), av(c, a => {
                aY(c, {
                    entries: a
                })
            }, d), aT[a] = !0), a3(a, b)
        }

        function aY(a, b) {
            let c = aS[a];
            if (null == c ? void 0 : c.length)
                for (let d of c) try {
                    d(b)
                } catch (b) {
                    ah && r.h.error("Error while triggering instrumentation handler.\nType: ".concat(a, "\nName: ").concat((0, L.n)(d), "\nError:"), b)
                }
        }

        function aZ() {
            return aB(a => {
                aY("cls", {
                    metric: a
                }), d = a
            }, {
                reportAllChanges: !0
            })
        }

        function a$() {
            return aO(a => {
                aY("lcp", {
                    metric: a
                }), e = a
            }, {
                reportAllChanges: !0
            })
        }

        function a_() {
            return aR(a => {
                aY("ttfb", {
                    metric: a
                }), f = a
            })
        }

        function a0() {
            return aL(a => {
                aY("inp", {
                    metric: a
                }), g = a
            })
        }

        function a1(a, b, c, d) {
            let e, f = arguments.length > 4 && void 0 !== arguments[4] && arguments[4];
            return a2(a, b), aT[a] || (e = c(), aT[a] = !0), d && b({
                metric: d
            }), a3(a, b, f ? e : void 0)
        }

        function a2(a, b) {
            aS[a] = aS[a] || [], aS[a].push(b)
        }

        function a3(a, b, c) {
            return () => {
                c && c();
                let d = aS[a];
                if (!d) return;
                let e = d.indexOf(b); - 1 !== e && d.splice(e, 1)
            }
        }

        function a4(a) {
            return "number" == typeof a && isFinite(a)
        }

        function a5(a, b, c, d) {
            let {
                ...e
            } = d, f = (0, v.l)(a).start_timestamp;
            return f && f > b && "function" == typeof a.updateStartTime && a.updateStartTime(b), (0, B.D)(a, () => {
                let a = (0, B.e)({
                    startTime: b,
                    ...e
                });
                return a && a.end(c), a
            })
        }

        function a6(a) {
            var b;
            let c, d = (0, o.l)();
            if (!d) return;
            let {
                name: e,
                transaction: f,
                attributes: g,
                startTime: h
            } = a, {
                release: i,
                environment: j,
                sendDefaultPii: k
            } = d.getOptions(), l = d.getIntegrationByName("Replay"), m = null == l ? void 0 : l.getReplayId(), n = (0, o.d)(), p = n.getUser(), q = void 0 !== p ? p.email || p.id || p.ip_address : void 0;
            try {
                c = n.getScopeData().contexts.profile.profile_id
            } catch (a) {}
            let r = {
                release: i,
                environment: j,
                user: q || void 0,
                profile_id: c || void 0,
                replay_id: m || void 0,
                transaction: f,
                "user_agent.original": null == (b = ac.navigator) ? void 0 : b.userAgent,
                "client.address": k ? "{{auto}}" : void 0,
                ...g
            };
            return (0, B.e)({
                name: e,
                attributes: r,
                startTime: h,
                experimental: {
                    standalone: !0
                }
            })
        }

        function a7() {
            return ac.addEventListener && ac.performance
        }

        function a8(a) {
            return a / 1e3
        }

        function a9(a) {
            try {
                return PerformanceObserver.supportedEntryTypes.includes(a)
            } catch (a) {
                return !1
            }
        }

        function ba(a, b) {
            let c, d, e = !1;

            function f(a) {
                !e && d && b(a, d.spanContext().spanId, d), e = !0
            }
            al("visibilitychange", c = a => {
                var b;
                ("pagehide" === a.type || (null == (b = ac.document) ? void 0 : b.visibilityState) === "hidden") && (() => {
                    f("pagehide")
                })()
            }, {
                capture: !0,
                once: !0
            }), al("pagehide", c, {
                capture: !0,
                once: !0
            });
            let g = a.on("beforeStartNavigationSpan", (a, b) => {
                    (null == b ? void 0 : b.isRedirect) || (f("navigation"), g(), h())
                }),
                h = a.on("afterStartPageLoadSpan", a => {
                    d = a, h()
                })
        }
        let bb = [],
            bc = new Map,
            bd = new Map,
            be = {
                click: "click",
                pointerdown: "click",
                pointerup: "click",
                mousedown: "click",
                mouseup: "click",
                touchstart: "click",
                touchend: "click",
                mouseover: "hover",
                mouseout: "hover",
                mouseenter: "hover",
                mouseleave: "hover",
                pointerover: "hover",
                pointerout: "hover",
                pointerenter: "hover",
                pointerleave: "hover",
                dragstart: "drag",
                dragend: "drag",
                drag: "drag",
                dragenter: "drag",
                dragleave: "drag",
                dragover: "drag",
                drop: "drag",
                keydown: "press",
                keyup: "press",
                keypress: "press",
                input: "press"
            },
            bf = a => {
                let {
                    metric: b
                } = a;
                if (void 0 == b.value) return;
                let c = a8(b.value);
                if (c > 60) return;
                let d = b.entries.find(a => a.duration === b.value && be[a.name]);
                if (!d) return;
                let {
                    interactionId: e
                } = d, f = be[d.name], g = a8((0, w.D)() + d.startTime), h = (0, v.j)(), i = h ? (0, v.e)(h) : void 0, j = null != e ? bc.get(e) : void 0, k = (null == j ? void 0 : j.span) || i, l = k ? (0, v.l)(k).description : (0, o.d)().getScopeData().transactionName, m = a6({
                    name: (null == j ? void 0 : j.elementName) || (0, E.I)(d.target),
                    transaction: l,
                    attributes: {
                        [q.u]: "auto.http.browser.inp",
                        [q.o]: "ui.interaction.".concat(f),
                        [q._]: d.duration
                    },
                    startTime: g
                });
                m && (m.addEvent("inp", {
                    [q.B]: "millisecond",
                    [q.x]: b.value
                }), m.end(g + c))
            };
        var bg = a.i(624695),
            bh = a.i(182133),
            bi = a.i(53341);

        function bj(a) {
            return null != a && a > 0 && a <= 6e4
        }

        function bk(a) {
            return a ? (((0, w.D)() || performance.timeOrigin) + a) / 1e3 : a
        }

        function bl(a) {
            var b;
            let c = {};
            if (void 0 != a.nextHopProtocol) {
                let {
                    name: b,
                    version: d
                } = function(a) {
                    let b = "unknown",
                        c = "unknown",
                        d = "";
                    for (let e of a) {
                        if ("/" === e) {
                            [b, c] = a.split("/");
                            break
                        }
                        if (!isNaN(Number(e))) {
                            b = "h" === d ? "http" : d, c = a.split(d)[1];
                            break
                        }
                        d += e
                    }
                    return d === a && (b = d), {
                        name: b,
                        version: c
                    }
                }(a.nextHopProtocol);
                c["network.protocol.version"] = d, c["network.protocol.name"] = b
            }
            return (0, w.D)() || (null == (b = a7()) ? void 0 : b.timeOrigin) ? Object.fromEntries(Object.entries({
                ...c,
                "http.request.redirect_start": bk(a.redirectStart),
                "http.request.redirect_end": bk(a.redirectEnd),
                "http.request.worker_start": bk(a.workerStart),
                "http.request.fetch_start": bk(a.fetchStart),
                "http.request.domain_lookup_start": bk(a.domainLookupStart),
                "http.request.domain_lookup_end": bk(a.domainLookupEnd),
                "http.request.connect_start": bk(a.connectStart),
                "http.request.secure_connection_start": bk(a.secureConnectionStart),
                "http.request.connection_end": bk(a.connectEnd),
                "http.request.request_start": bk(a.requestStart),
                "http.request.response_start": bk(a.responseStart),
                "http.request.response_end": bk(a.responseEnd),
                "http.request.time_to_first_byte": null != a.responseStart ? a.responseStart / 1e3 : void 0
            }).filter(a => {
                let [, b] = a;
                return null != b
            })) : c
        }
        let bm = 0,
            bn = {};

        function bo(a, b, c, d) {
            var e;
            let f = arguments.length > 4 && void 0 !== arguments[4] ? arguments[4] : c,
                g = b["secureConnection" === (e = c) ? "connectEnd" : "fetch" === e ? "domainLookupStart" : "".concat(e, "End")],
                h = b["".concat(c, "Start")];
            h && g && a5(a, d + a8(h), d + a8(g), {
                op: "browser.".concat(f),
                name: b.name,
                attributes: {
                    [q.u]: "auto.ui.browser.metrics",
                    ..."redirect" === c && null != b.redirectCount ? {
                        "http.redirect_count": b.redirectCount
                    } : {}
                }
            })
        }

        function bp(a) {
            var b, c;
            let {
                name: d,
                op: e,
                origin: f,
                metricName: g,
                value: h,
                attributes: i,
                parentSpan: j,
                reportEvent: k,
                startTime: l,
                endTime: m
            } = a, n = (0, o.d)().getScopeData().transactionName, p = {
                [q.u]: f,
                [q.o]: e,
                [q._]: 0,
                ["browser.web_vital.".concat(g, ".value")]: h,
                "sentry.transaction": n,
                "user_agent.original": null == (b = ac.navigator) ? void 0 : b.userAgent,
                ...i
            };
            j && (null == (c = (0, v.Z)(j).attributes) ? void 0 : c[q.o]) === "pageload" && (p["sentry.pageload.span_id"] = j.spanContext().spanId), k && (p["browser.web_vital.".concat(g, ".report_event")] = k);
            let r = (0, B.e)({
                name: d,
                attributes: p,
                startTime: l,
                parentSpan: j
            });
            r && r.end(null != m ? m : l)
        }
        var bq = a.i(571582),
            br = a.i(377563);
        let bs = "sentry_previous_trace";

        function bt(a) {
            return 1 === a.traceFlags
        }

        function bu(a, b) {
            let c = "fetch",
                d = O(c, a);
            return P(c, () => bv(void 0, b)), d
        }

        function bv(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            (!b || function() {
                if ("string" == typeof EdgeRuntime) return !0;
                if (! function() {
                        if (!("fetch" in aa)) return !1;
                        try {
                            return new Headers, new Request("data:,"), new Response, !0
                        } catch (a) {
                            return !1
                        }
                    }()) return !1;
                if (ab(aa.fetch)) return !0;
                let a = !1,
                    b = aa.document;
                if (b && "function" == typeof b.createElement) try {
                    var c;
                    let d = b.createElement("iframe");
                    d.hidden = !0, b.head.appendChild(d), (null == (c = d.contentWindow) ? void 0 : c.fetch) && (a = ab(d.contentWindow.fetch)), b.head.removeChild(d)
                } catch (a) {
                    p.f && r.h.warn("Could not create sandbox iframe for pure fetch check, bailing to window.fetch: ", a)
                }
                return a
            }()) && (0, _.Q)(K.f, "fetch", function(b) {
                return function() {
                    for (var c = arguments.length, d = Array(c), e = 0; e < c; e++) d[e] = arguments[e];
                    let f = Error(),
                        {
                            method: g,
                            url: h
                        } = function(a) {
                            if (0 === a.length) return {
                                method: "GET",
                                url: ""
                            };
                            if (2 === a.length) {
                                let [b, c] = a;
                                return {
                                    url: by(b),
                                    method: bx(c, "method") ? String(c.method).toUpperCase() : (0, bi.G)(b) && bx(b, "method") ? String(b.method).toUpperCase() : "GET"
                                }
                            }
                            let b = a[0];
                            return {
                                url: by(b),
                                method: bx(b, "method") ? String(b.method).toUpperCase() : "GET"
                            }
                        }(d),
                        i = {
                            args: d,
                            fetchData: {
                                method: g,
                                url: h
                            },
                            startTimestamp: 1e3 * (0, w.R)(),
                            virtualError: f,
                            headers: function(a) {
                                let [b, c] = a;
                                try {
                                    if ("object" == typeof c && null !== c && "headers" in c && c.headers) return new Headers(c.headers);
                                    if ((0, bi.G)(b)) return new Headers(b.headers)
                                } catch (a) {}
                            }(d)
                        };
                    return a || Q("fetch", {
                        ...i
                    }), b.apply(K.f, d).then(async b => (a ? a(b) : Q("fetch", {
                        ...i,
                        endTimestamp: 1e3 * (0, w.R)(),
                        response: b
                    }), b), a => {
                        var b;
                        Q("fetch", {
                            ...i,
                            endTimestamp: 1e3 * (0, w.R)(),
                            error: a
                        }), (0, bi.b)(a) && void 0 === a.stack && (a.stack = f.stack, (0, _.O)(a, "framesToPop", 1));
                        let c = (0, o.l)(),
                            d = null != (b = null == c ? void 0 : c.getOptions().enhanceFetchErrorMessages) ? b : "always";
                        if (!1 !== d && a instanceof TypeError && ("Failed to fetch" === a.message || "Load failed" === a.message || "NetworkError when attempting to fetch resource." === a.message)) try {
                            let b = new URL(i.fetchData.url).host;
                            "always" === d ? a.message = "".concat(a.message, " (").concat(b, ")") : (0, _.O)(a, "__sentry_fetch_url_host__", b)
                        } catch (a) {}
                        throw a
                    })
                }
            })
        }

        function bw(a) {
            let b;
            try {
                b = a.clone()
            } catch (a) {
                return
            }!async function(a, b) {
                if (null == a ? void 0 : a.body) {
                    let c = a.body,
                        d = c.getReader(),
                        e = setTimeout(() => {
                            c.cancel().then(null, () => {})
                        }, 9e4),
                        f = !0;
                    for (; f;) {
                        let a;
                        try {
                            a = setTimeout(() => {
                                c.cancel().then(null, () => {})
                            }, 5e3);
                            let {
                                done: e
                            } = await d.read();
                            clearTimeout(a), e && (b(), f = !1)
                        } catch (a) {
                            f = !1
                        } finally {
                            clearTimeout(a)
                        }
                    }
                    clearTimeout(e), d.releaseLock(), c.cancel().then(null, () => {})
                }
            }(b, () => {
                Q("fetch-body-resolved", {
                    endTimestamp: 1e3 * (0, w.R)(),
                    response: a
                })
            })
        }

        function bx(a, b) {
            return !!a && "object" == typeof a && !!a[b]
        }

        function by(a) {
            return "string" == typeof a ? a : a ? bx(a, "url") ? a.url : a.toString ? a.toString() : "" : ""
        }
        var bz = a.i(179423),
            bA = a.i(754177),
            bB = a.i(813705),
            bC = a.i(209754);

        function bD() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                b = a.client || (0, o.l)();
            if (!(0, bC.B)() || !b) return {};
            let c = (0, bB.t)(),
                d = (0, bA.f)(c);
            if (d.getTraceData) return d.getTraceData(a);
            let e = a.scope || (0, o.d)(),
                f = a.span || (0, v.j)();
            if (!f && (0, o.K)()) return {};
            let g = f ? (0, v.N)(f) : function(a) {
                    let {
                        traceId: b,
                        sampled: c,
                        propagationSpanId: d
                    } = a.getPropagationContext();
                    return (0, $.J)(b, d, c)
                }(e),
                h = f ? (0, x.O)(f) : (0, x.H)(b, e),
                i = (0, bz.N)(h);
            if (!$.v.test(g)) return r.h.warn("Invalid sentry-trace data. Cannot generate trace data"), {};
            let j = {
                "sentry-trace": g,
                baggage: i
            };
            return a.propagateTraceparent && (j.traceparent = f ? (0, v.o)(f) : function(a) {
                let {
                    traceId: b,
                    sampled: c,
                    propagationSpanId: d
                } = a.getPropagationContext();
                return (0, $.z)(b, d, c)
            }(e)), j
        }

        function bE(a) {
            return "string" == typeof a && a.split(",").some(a => a.trim().startsWith(bz.p))
        }

        function bF(a, b, c, d) {
            let e = {
                url: J(a),
                type: "fetch",
                "http.method": c,
                [q.u]: d,
                [q.o]: "http.client"
            };
            return b && (F(b) || (e["http.url"] = J(b.href), e["server.address"] = b.host), b.search && (e["http.query"] = b.search), b.hash && (e["http.fragment"] = b.hash)), e
        }
        let bG = "__sentry_xhr_v3__";

        function bH(a) {
            O("xhr", a), P("xhr", bI)
        }

        function bI() {
            if (!ac.XMLHttpRequest) return;
            let a = XMLHttpRequest.prototype;
            a.open = new Proxy(a.open, {
                apply(a, b, c) {
                    let d = Error(),
                        e = 1e3 * (0, w.R)(),
                        f = (0, bi.Z)(c[0]) ? c[0].toUpperCase() : void 0,
                        g = function(a) {
                            if ((0, bi.Z)(a)) return a;
                            try {
                                return a.toString()
                            } catch (a) {}
                        }(c[1]);
                    if (!f || !g) return a.apply(b, c);
                    b[bG] = {
                        method: f,
                        url: g,
                        request_headers: {}
                    }, "POST" === f && g.match(/sentry_key/) && (b.__sentry_own_request__ = !0);
                    let h = () => {
                        let a = b[bG];
                        if (a && 4 === b.readyState) {
                            try {
                                a.status_code = b.status
                            } catch (a) {}
                            Q("xhr", {
                                endTimestamp: 1e3 * (0, w.R)(),
                                startTimestamp: e,
                                xhr: b,
                                virtualError: d
                            })
                        }
                    };
                    return "onreadystatechange" in b && "function" == typeof b.onreadystatechange ? b.onreadystatechange = new Proxy(b.onreadystatechange, {
                        apply: (a, b, c) => (h(), a.apply(b, c))
                    }) : b.addEventListener("readystatechange", h), b.setRequestHeader = new Proxy(b.setRequestHeader, {
                        apply(a, b, c) {
                            let [d, e] = c, f = b[bG];
                            return f && (0, bi.Z)(d) && (0, bi.Z)(e) && (f.request_headers[d.toLowerCase()] = e), a.apply(b, c)
                        }
                    }), a.apply(b, c)
                }
            }), a.send = new Proxy(a.send, {
                apply(a, b, c) {
                    let d = b[bG];
                    return d && (void 0 !== c[0] && (d.body = c[0]), Q("xhr", {
                        startTimestamp: 1e3 * (0, w.R)(),
                        xhr: b
                    })), a.apply(b, c)
                }
            })
        }

        function bJ(a) {
            try {
                return new URL(a, br.b.location.origin).href
            } catch (a) {
                return
            }
        }

        function bK(a) {
            try {
                return new Headers(a)
            } catch (a) {
                return
            }
        }
        Symbol.for("sentry__originalRequestBody");
        let bL = new WeakMap,
            bM = new Map,
            bN = {
                traceFetch: !0,
                traceXHR: !0,
                enableHTTPTimings: !0,
                trackFetchStreamPerformance: !1
            };

        function bO(a, b) {
            let {
                url: c
            } = (0, v.l)(a).data;
            if (!c || "string" != typeof c) return;
            let d = () => void setTimeout(e);
            if ((0, Y.f)(b)) {
                let b = a.end.bind(a);
                a.end = a => {
                    let c = null != a ? a : (0, w.R)(),
                        f = !1,
                        g = () => {
                            f || (f = !0, setTimeout(e), b(c), clearTimeout(h))
                        };
                    d = g;
                    let h = setTimeout(g, 300)
                }
            }
            let e = aX("resource", b => {
                let {
                    entries: e
                } = b;
                e.forEach(b => {
                    "resource" === b.entryType && "initiatorType" in b && "string" == typeof b.nextHopProtocol && ("fetch" === b.initiatorType || "xmlhttprequest" === b.initiatorType) && b.name.endsWith(c) && (a.setAttributes(bl(b)), d())
                })
            })
        }
        let bP = /Googlebot|Google-InspectionTool|Storebot-Google|Bingbot|Slurp|DuckDuckBot|Baiduspider|YandexBot|Facebot|facebookexternalhit|LinkedInBot|Twitterbot|Applebot/i;

        function bQ() {
            let a = br.b.navigator;
            return !!(null == a ? void 0 : a.userAgent) && bP.test(a.userAgent)
        }
        let bR = {
                ...C,
                instrumentNavigation: !0,
                instrumentPageLoad: !0,
                markBackgroundSpan: !0,
                enableLongTask: !0,
                enableLongAnimationFrame: !0,
                enableInp: !0,
                ignoreResourceSpans: [],
                ignorePerformanceApiSpans: [],
                detectRedirects: !0,
                linkPreviousTrace: "in-memory",
                consistentTraceSampling: !1,
                enableReportPageLoaded: !1,
                _experiments: {},
                ...bN
            },
            bS = function() {
                let a, b, c, d = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                "enableElementTiming" in d && (0, r.D)(() => {
                    console.warn("[Sentry] `enableElementTiming` is deprecated and no longer has any effect. Use the standalone `elementTimingIntegration` instead.")
                });
                let e = {
                        name: void 0,
                        source: void 0
                    },
                    g = br.b.document,
                    {
                        enableInp: j,
                        enableLongTask: k,
                        enableLongAnimationFrame: l,
                        _experiments: {
                            enableInteractions: m,
                            enableStandaloneClsSpans: n,
                            enableStandaloneLcpSpans: t
                        },
                        beforeStartSpan: u,
                        idleTimeout: z,
                        finalTimeout: C,
                        childSpanTimeout: L,
                        markBackgroundSpan: M,
                        traceFetch: N,
                        traceXHR: Q,
                        trackFetchStreamPerformance: R,
                        shouldCreateSpanForRequest: T,
                        enableHTTPTimings: U,
                        ignoreResourceSpans: W,
                        ignorePerformanceApiSpans: aa,
                        instrumentPageLoad: ab,
                        instrumentNavigation: ae,
                        detectRedirects: af,
                        linkPreviousTrace: ai,
                        consistentTraceSampling: al,
                        enableReportPageLoaded: am,
                        onRequestSpanStart: an,
                        onRequestSpanEnd: ao
                    } = {
                        ...bR,
                        ...d
                    },
                    ap = bQ();

                function ar(b, d) {
                    var f, j;
                    let k = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2],
                        l = "pageload" === d.op,
                        m = d.name,
                        p = u ? u(d) : d,
                        s = p.attributes || {};
                    if (m !== p.name && (s[q.U] = "custom", p.attributes = s), !k) {
                        let a = (0, w.i)();
                        (0, B.e)({
                            ...p,
                            startTime: a
                        }).end(a);
                        return
                    }
                    e.name = p.name, e.source = s[q.U];
                    let y = D(p, {
                        idleTimeout: z,
                        finalTimeout: C,
                        childSpanTimeout: L,
                        disableAutoFinish: l,
                        beforeSpanEnd: d => {
                            var e, f;
                            null == a || a();
                            let g = (0, Y.f)(b);
                            ! function(a, b) {
                                let c = a7(),
                                    d = (0, w.D)();
                                if (!(null == c ? void 0 : c.getEntries) || !d) return;
                                let {
                                    spanStreamingEnabled: e,
                                    ignorePerformanceApiSpans: f,
                                    ignoreResourceSpans: g,
                                    recordClsOnPageloadSpan: j,
                                    recordLcpOnPageloadSpan: k
                                } = b, l = a8(d), m = c.getEntries(), {
                                    op: n,
                                    start_timestamp: o
                                } = (0, v.l)(a);
                                if (m.slice(bm).forEach(b => {
                                        let c = a8(b.startTime),
                                            d = a8(Math.max(0, b.duration));
                                        if ("navigation" !== n || !o || !(l + c < o)) switch (b.entryType) {
                                            case "navigation":
                                                var e, h, i, j, k, m;
                                                let p, r, s;
                                                e = a, h = b, i = l, ["unloadEvent", "redirect", "domContentLoadedEvent", "loadEvent", "connect"].forEach(a => {
                                                    bo(e, h, a, i)
                                                }), bo(e, h, "secureConnection", i, "TLS/SSL"), bo(e, h, "fetch", i, "cache"), bo(e, h, "domainLookup", i, "DNS"), j = e, k = h, p = (m = i) + a8(k.requestStart), r = m + a8(k.responseEnd), s = m + a8(k.responseStart), k.responseEnd && (a5(j, p, r, {
                                                    op: "browser.request",
                                                    name: k.name,
                                                    attributes: {
                                                        [q.u]: "auto.ui.browser.metrics"
                                                    }
                                                }), a5(j, s, r, {
                                                    op: "browser.response",
                                                    name: k.name,
                                                    attributes: {
                                                        [q.u]: "auto.ui.browser.metrics"
                                                    }
                                                }));
                                                break;
                                            case "mark":
                                            case "paint":
                                            case "measure": {
                                                ! function(a, b, c, d, e, f) {
                                                    if (function(a) {
                                                            if ((null == a ? void 0 : a.entryType) === "measure") try {
                                                                return "Components ⚛" === a.detail.devtools.track
                                                            } catch (a) {
                                                                return
                                                            }
                                                        }(b) || ["mark", "measure"].includes(b.entryType) && (0, bh.$)(b.name, f)) return;
                                                    let g = aj(!1),
                                                        h = e + Math.max(c, a8(g ? g.requestStart : 0)),
                                                        i = e + c,
                                                        j = i + d,
                                                        k = {
                                                            [q.u]: "auto.resource.browser.metrics"
                                                        };
                                                    h !== i && (k["sentry.browser.measure_happened_before_request"] = !0, k["sentry.browser.measure_start_time"] = h),
                                                        function(a, b) {
                                                            try {
                                                                let c = b.detail;
                                                                if (!c) return;
                                                                if ("object" == typeof c) {
                                                                    for (let [b, d] of Object.entries(c))
                                                                        if (d && (0, bi.n)(d)) a["sentry.browser.measure.detail.".concat(b)] = d;
                                                                        else if (void 0 !== d) try {
                                                                        a["sentry.browser.measure.detail.".concat(b)] = JSON.stringify(d)
                                                                    } catch (a) {}
                                                                    return
                                                                }
                                                                if ((0, bi.n)(c)) {
                                                                    a["sentry.browser.measure.detail"] = c;
                                                                    return
                                                                }
                                                                try {
                                                                    a["sentry.browser.measure.detail"] = JSON.stringify(c)
                                                                } catch (a) {}
                                                            } catch (a) {}
                                                        }(k, b), h <= j && a5(a, h, j, {
                                                            name: b.name,
                                                            op: b.entryType,
                                                            attributes: k
                                                        })
                                                }(a, b, c, d, l, f);
                                                let e = aq(),
                                                    g = b.startTime < e.firstHiddenTime;
                                                "first-paint" === b.name && g && (bn.fp = {
                                                    value: b.startTime,
                                                    unit: "millisecond"
                                                }), "first-contentful-paint" === b.name && g && (bn.fcp = {
                                                    value: b.startTime,
                                                    unit: "millisecond"
                                                });
                                                break
                                            }
                                            case "resource":
                                                ! function(a, b, c, d, e, f, g) {
                                                    var h, i;
                                                    if ("xmlhttprequest" === b.initiatorType || "fetch" === b.initiatorType) return;
                                                    let j = b.initiatorType ? "resource.".concat(b.initiatorType) : "resource.other";
                                                    if (null == g ? void 0 : g.includes(j)) return;
                                                    let k = {
                                                            [q.u]: "auto.resource.browser.metrics"
                                                        },
                                                        l = H(c);
                                                    l.protocol && (k["url.scheme"] = l.protocol.split(":").pop()), l.host && (k["server.address"] = l.host), k["url.same_origin"] = c.includes(ac.location.origin), h = b, i = k, [
                                                        ["responseStatus", "http.response.status_code"],
                                                        ["transferSize", "http.response_transfer_size"],
                                                        ["encodedBodySize", "http.response_content_length"],
                                                        ["decodedBodySize", "http.decoded_response_content_length"],
                                                        ["renderBlockingStatus", "resource.render_blocking_status"],
                                                        ["deliveryType", "http.response_delivery_type"]
                                                    ].forEach(a => {
                                                        let [b, c] = a, d = h[b];
                                                        null != d && ("number" == typeof d && d < 0x7fffffff || "string" == typeof d) && (i[c] = d)
                                                    });
                                                    let m = {
                                                            ...k,
                                                            ...bl(b)
                                                        },
                                                        n = f + d;
                                                    a5(a, n, n + e, {
                                                        name: c.replace(ac.location.origin, ""),
                                                        op: j,
                                                        attributes: m
                                                    })
                                                }(a, b, b.name, c, d, l, g)
                                        }
                                    }), bm = Math.max(m.length - 1, 0), function(a, b) {
                                        let c = ac.navigator;
                                        if (!c) return;
                                        let d = c.connection;
                                        d && (d.effectiveType && a.setAttribute(b ? "network.connection.effective_type" : "effectiveConnectionType", d.effectiveType), d.type && a.setAttribute(b ? "network.connection.type" : "connectionType", d.type), a4(d.rtt) && (bn["connection.rtt"] = {
                                            value: d.rtt,
                                            unit: "millisecond"
                                        }, b && a.setAttribute("network.connection.rtt", d.rtt))), a4(c.deviceMemory) && (b ? a.setAttribute("device.memory.estimated_capacity", c.deviceMemory) : a.setAttribute("deviceMemory", "".concat(c.deviceMemory, " GB"))), a4(c.hardwareConcurrency) && (b ? a.setAttribute("device.processor_count", c.hardwareConcurrency) : a.setAttribute("hardwareConcurrency", String(c.hardwareConcurrency)))
                                    }(a, e), "pageload" === n) {
                                    if (function(a) {
                                            let b = aj(!1);
                                            if (!b) return;
                                            let {
                                                responseStart: c,
                                                requestStart: d
                                            } = b;
                                            d <= c && (a["ttfb.requestTime"] = {
                                                value: c - d,
                                                unit: "millisecond"
                                            })
                                        }(bn), e) {
                                        let b = (b, c, d) => {
                                            let e = null != d ? d : "browser.web_vital.".concat(b, ".value");
                                            a.setAttribute(e, c), ah && r.h.log("Setting web vital attribute", {
                                                [e]: c
                                            }, "on pageload span")
                                        };
                                        ["ttfb", "fp", "fcp"].forEach(a => {
                                            bn[a] && b(a, bn[a].value)
                                        }), bn["ttfb.requestTime"] && b("ttfb.requestTime", bn["ttfb.requestTime"].value, "browser.web_vital.ttfb.request_time")
                                    } else {
                                        var p, s;
                                        j || delete bn.cls, k || delete bn.lcp, Object.entries(bn).forEach(a => {
                                            let [b, c] = a;
                                            (0, bg.Y)(b, c.value, c.unit)
                                        }), p = a, s = b, h && s.recordLcpOnPageloadSpan && (h.element && p.setAttribute("lcp.element", (0, E.I)(h.element)), h.id && p.setAttribute("lcp.id", h.id), h.url && p.setAttribute("lcp.url", h.url.trim().slice(0, 200)), null != h.loadTime && p.setAttribute("lcp.loadTime", h.loadTime), null != h.renderTime && p.setAttribute("lcp.renderTime", h.renderTime), p.setAttribute("lcp.size", h.size)), (null == i ? void 0 : i.sources) && s.recordClsOnPageloadSpan && i.sources.forEach((a, b) => p.setAttribute("cls.source.".concat(b + 1), (0, E.I)(a.node)))
                                    }
                                    a.setAttribute(e ? "browser.performance.time_origin" : "performance.timeOrigin", l), a.setAttribute(e ? "browser.performance.navigation.activation_start" : "performance.activationStart", ak())
                                }
                                h = void 0, i = void 0, bn = {}
                            }(d, {
                                recordClsOnPageloadSpan: !g && !n,
                                recordLcpOnPageloadSpan: !g && !t,
                                ignoreResourceSpans: W,
                                ignorePerformanceApiSpans: aa,
                                spanStreamingEnabled: g
                            }), e = b, f = void 0, (0, _.O)(e, bX, f);
                            let j = (0, o.d)(),
                                k = j.getPropagationContext();
                            j.setPropagationContext({
                                ...k,
                                traceId: y.spanContext().traceId,
                                sampled: (0, v.S)(y),
                                dsc: (0, x.O)(d)
                            }), l && (c = void 0)
                        },
                        trimIdleSpanEndTimestamp: !am
                    });

                    function A() {
                        g && ["interactive", "complete"].includes(g.readyState) && b.emit("idleSpanEnableAutoFinish", y)
                    }
                    l && am && (c = y), f = b, j = y, (0, _.O)(f, bX, j), l && !am && g && (g.addEventListener("readystatechange", () => {
                        A()
                    }), A())
                }
                return {
                    name: "BrowserTracing",
                    setup(d) {
                        var e;
                        if (ap) {
                            bq.f && r.h.log("[Tracing] Skipping browserTracingIntegration setup for bot user agent.");
                            return
                        }

                        function u() {
                            let a = (0, v.j)(),
                                b = a && (0, v.e)(a);
                            if (b) {
                                let a = "internal_error";
                                p.f && r.h.log("[Tracing] Root span: ".concat(a, " -> Global error occurred")), b.setStatus({
                                    code: A.r,
                                    message: a
                                })
                            }
                        }
                        X || (u.tag = "sentry_tracingErrorCallback", X = !0, S(u), V(u));
                        let x = (0, Y.f)(d);
                        if (a = function(a) {
                                let {
                                    recordClsStandaloneSpans: b,
                                    recordLcpStandaloneSpans: c,
                                    client: d
                                } = a, e = a7();
                                if (e && (0, w.D)()) {
                                    e.mark && ac.performance.mark("sentry-tracing-init");
                                    let a = c ? function(a) {
                                            let b, c = 0;
                                            if (!a9("largest-contentful-paint")) return;
                                            let d = aV(a => {
                                                let {
                                                    metric: d
                                                } = a, e = d.entries[d.entries.length - 1];
                                                e && bj(d.value) && (c = d.value, b = e)
                                            }, !0);
                                            ba(a, (a, e) => {
                                                (function(a, b, c, d) {
                                                    if (!bj(a)) return;
                                                    ah && r.h.log("Sending LCP span (".concat(a, ")"));
                                                    let e = a8(((0, w.D)() || 0) + ((null == b ? void 0 : b.startTime) || 0)),
                                                        f = (0, o.d)().getScopeData().transactionName,
                                                        g = b ? (0, E.I)(b.element) : "Largest contentful paint",
                                                        h = {
                                                            [q.u]: "auto.http.browser.lcp",
                                                            [q.o]: "ui.webvital.lcp",
                                                            [q._]: 0,
                                                            "sentry.pageload.span_id": c,
                                                            "sentry.report_event": d
                                                        };
                                                    b && (b.element && (h["lcp.element"] = (0, E.I)(b.element)), b.id && (h["lcp.id"] = b.id), b.url && (h["lcp.url"] = b.url), null != b.loadTime && (h["lcp.loadTime"] = b.loadTime), null != b.renderTime && (h["lcp.renderTime"] = b.renderTime), null != b.size && (h["lcp.size"] = b.size));
                                                    let i = a6({
                                                        name: g,
                                                        transaction: f,
                                                        attributes: h,
                                                        startTime: e
                                                    });
                                                    i && (i.addEvent("lcp", {
                                                        [q.B]: "millisecond",
                                                        [q.x]: a
                                                    }), i.end(e))
                                                })(c, b, e, a), d()
                                            })
                                        }(d) : !1 === c ? aV(a => {
                                            let {
                                                metric: b
                                            } = a, c = b.entries[b.entries.length - 1];
                                            c && bj(b.value) && (bn.lcp = {
                                                value: b.value,
                                                unit: "millisecond"
                                            }, h = c)
                                        }, !0) : void 0,
                                        g = b ? function(a) {
                                            let b, c = 0;
                                            if (!a9("layout-shift")) return;
                                            let d = aU(a => {
                                                let {
                                                    metric: d
                                                } = a, e = d.entries[d.entries.length - 1];
                                                e && (c = d.value, b = e)
                                            }, !0);
                                            ba(a, (a, e) => {
                                                var f, g, h, i, j;
                                                let k, l, m, n, p;
                                                f = c, g = b, h = e, i = a, ah && r.h.log("Sending CLS span (".concat(f, ")")), k = g ? a8(((0, w.D)() || 0) + g.startTime) : (0, w.R)(), l = (0, o.d)().getScopeData().transactionName, m = g ? (0, E.I)(null == (j = g.sources[0]) ? void 0 : j.node) : "Layout shift", n = {
                                                    [q.u]: "auto.http.browser.cls",
                                                    [q.o]: "ui.webvital.cls",
                                                    [q._]: 0,
                                                    "sentry.pageload.span_id": h,
                                                    "sentry.report_event": i
                                                }, (null == g ? void 0 : g.sources) && g.sources.forEach((a, b) => {
                                                    n["cls.source.".concat(b + 1)] = (0, E.I)(a.node)
                                                }), (p = a6({
                                                    name: m,
                                                    transaction: l,
                                                    attributes: n,
                                                    startTime: k
                                                })) && (p.addEvent("cls", {
                                                    [q.B]: "",
                                                    [q.x]: f
                                                }), p.end(k)), d()
                                            })
                                        }(d) : !1 === b ? aU(a => {
                                            let {
                                                metric: b
                                            } = a, c = b.entries[b.entries.length - 1];
                                            c && (bn.cls = {
                                                value: b.value,
                                                unit: ""
                                            }, i = c)
                                        }, !0) : void 0,
                                        j = a1("ttfb", a => {
                                            let {
                                                metric: b
                                            } = a;
                                            b.entries[b.entries.length - 1] && (bn.ttfb = {
                                                value: b.value,
                                                unit: "millisecond"
                                            })
                                        }, a_, f);
                                    return () => {
                                        j(), null == a || a(), null == g || g()
                                    }
                                }
                                return () => void 0
                            }({
                                recordClsStandaloneSpans: x ? void 0 : n || !1,
                                recordLcpStandaloneSpans: x ? void 0 : t || !1,
                                client: d
                            }), x ? (! function(a) {
                                let b, c = 0;
                                if (!a9("largest-contentful-paint")) return;
                                let d = aV(a => {
                                    let {
                                        metric: d
                                    } = a, e = d.entries[d.entries.length - 1];
                                    e && bj(d.value) && (c = d.value, b = e)
                                }, !0);
                                ba(a, (a, e, f) => {
                                    (function(a, b, c, d) {
                                        if (!bj(a)) return;
                                        ah && r.h.log("Sending LCP span (".concat(a, ")"));
                                        let e = (0, w.D)() || 0,
                                            f = a8(e),
                                            g = a8(e + ((null == b ? void 0 : b.startTime) || 0)),
                                            h = b ? (0, E.I)(b.element) : "Largest contentful paint",
                                            i = {};
                                        (null == b ? void 0 : b.element) && (i["browser.web_vital.lcp.element"] = (0, E.I)(b.element)), (null == b ? void 0 : b.id) && (i["browser.web_vital.lcp.id"] = b.id), (null == b ? void 0 : b.url) && (i["browser.web_vital.lcp.url"] = b.url), (null == b ? void 0 : b.loadTime) != null && (i["browser.web_vital.lcp.load_time"] = b.loadTime), (null == b ? void 0 : b.renderTime) != null && (i["browser.web_vital.lcp.render_time"] = b.renderTime), (null == b ? void 0 : b.size) != null && (i["browser.web_vital.lcp.size"] = b.size), bp({
                                            name: h,
                                            op: "ui.webvital.lcp",
                                            origin: "auto.http.browser.lcp",
                                            metricName: "lcp",
                                            value: a,
                                            attributes: i,
                                            parentSpan: c,
                                            reportEvent: d,
                                            startTime: f,
                                            endTime: g
                                        })
                                    })(c, b, f, a), d()
                                })
                            }(d), ! function(a) {
                                let b, c = 0;
                                if (!a9("layout-shift")) return;
                                let d = aU(a => {
                                    let {
                                        metric: d
                                    } = a, e = d.entries[d.entries.length - 1];
                                    e && (c = d.value, b = e)
                                }, !0);
                                ba(a, (a, e, f) => {
                                    var g, h, i, j, k;
                                    let l, m, n;
                                    g = c, h = b, i = f, j = a, ah && r.h.log("Sending CLS span (".concat(g, ")")), l = h ? a8(((0, w.D)() || 0) + h.startTime) : (0, w.R)(), m = h ? (0, E.I)(null == (k = h.sources[0]) ? void 0 : k.node) : "Layout shift", n = {}, (null == h ? void 0 : h.sources) && h.sources.forEach((a, b) => {
                                        n["browser.web_vital.cls.source.".concat(b + 1)] = (0, E.I)(a.node)
                                    }), bp({
                                        name: m,
                                        op: "ui.webvital.cls",
                                        origin: "auto.http.browser.cls",
                                        metricName: "cls",
                                        value: g,
                                        attributes: n,
                                        parentSpan: i,
                                        reportEvent: j,
                                        startTime: l
                                    }), d()
                                })
                            }(d), j && a7() && (0, w.D)() && aW(a => {
                                var b, c, d;
                                let e, f, g, h, i, j, k, l, {
                                    metric: m
                                } = a;
                                if (null == m.value || a8(m.value) > 60) return;
                                let n = m.entries.find(a => a.duration === m.value && be[a.name]);
                                n && (b = m.value, c = n, ah && r.h.log("Sending INP span (".concat(b, ")")), e = a8((0, w.D)() + c.startTime), f = a8(b), g = be[c.name], h = null != (d = c.interactionId) ? bc.get(d) : void 0, j = (i = (0, v.j)()) ? (0, v.e)(i) : void 0, l = (k = (null == h ? void 0 : h.span) || j) ? (0, v.Z)(k).name : (0, o.d)().getScopeData().transactionName, bp({
                                    name: (null == h ? void 0 : h.elementName) || (0, E.I)(c.target),
                                    op: "ui.interaction.".concat(g),
                                    origin: "auto.http.browser.inp",
                                    metricName: "inp",
                                    value: b,
                                    attributes: {
                                        [q._]: c.duration,
                                        "sentry.transaction": l
                                    },
                                    startTime: e,
                                    endTime: e + f,
                                    parentSpan: k
                                }))
                            })) : j && function() {
                                if (a7() && (0, w.D)()) {
                                    let a = aW(bf);
                                    () => {
                                        a()
                                    }
                                }
                            }(), l && K.f.PerformanceObserver && (null == (e = PerformanceObserver.supportedEntryTypes) ? void 0 : e.includes("long-animation-frame")) ? new PerformanceObserver(a => {
                                let b = (0, v.j)();
                                if (b)
                                    for (let c of a.getEntries()) {
                                        if (!c.scripts[0]) continue;
                                        let a = a8((0, w.D)() + c.startTime),
                                            {
                                                start_timestamp: d,
                                                op: e
                                            } = (0, v.l)(b);
                                        if ("navigation" === e && d && a < d) continue;
                                        let f = a8(c.duration),
                                            g = {
                                                [q.u]: "auto.ui.browser.metrics"
                                            },
                                            {
                                                invoker: h,
                                                invokerType: i,
                                                sourceURL: j,
                                                sourceFunctionName: k,
                                                sourceCharPosition: l
                                            } = c.scripts[0];
                                        g["browser.script.invoker"] = h, g["browser.script.invoker_type"] = i, j && (g["code.filepath"] = j), k && (g["code.function"] = k), -1 !== l && (g["browser.script.source_char_position"] = l), a5(b, a, a + f, {
                                            name: "Main UI thread blocked",
                                            op: "ui.long-animation-frame",
                                            attributes: g
                                        })
                                    }
                            }).observe({
                                type: "long-animation-frame",
                                buffered: !0
                            }) : k && aX("longtask", a => {
                                let {
                                    entries: b
                                } = a, c = (0, v.j)();
                                if (!c) return;
                                let {
                                    op: d,
                                    start_timestamp: e
                                } = (0, v.l)(c);
                                for (let a of b) {
                                    let b = a8((0, w.D)() + a.startTime),
                                        f = a8(a.duration);
                                    "navigation" === d && e && b < e || a5(c, b, b + f, {
                                        name: "Main UI thread blocked",
                                        op: "ui.long-task",
                                        attributes: {
                                            [q.u]: "auto.ui.browser.metrics"
                                        }
                                    })
                                }
                            }), m && aX("event", a => {
                                let {
                                    entries: b
                                } = a, c = (0, v.j)();
                                if (c) {
                                    for (let a of b)
                                        if ("click" === a.name) {
                                            let b = a8((0, w.D)() + a.startTime),
                                                d = a8(a.duration),
                                                e = {
                                                    name: (0, E.I)(a.target),
                                                    op: "ui.interaction.".concat(a.name),
                                                    startTime: b,
                                                    attributes: {
                                                        [q.u]: "auto.ui.browser.metrics"
                                                    }
                                                },
                                                f = (0, E.w)(a.target);
                                            f && (e.attributes["ui.component_name"] = f), a5(c, b, b + d, e)
                                        }
                                }
                            }), af && g) {
                            let a = () => {
                                b = (0, w.R)()
                            };
                            addEventListener("click", a, {
                                capture: !0
                            }), addEventListener("keydown", a, {
                                capture: !0,
                                passive: !0
                            })
                        }

                        function y() {
                            let a = d[bX];
                            a && !(0, v.l)(a).timestamp && (bq.f && r.h.log("[Tracing] Finishing current active span with op: ".concat((0, v.l)(a).op)), a.setAttribute(q.i, "cancelled"), a.end())
                        }
                        d.on("startNavigationSpan", (a, c) => {
                            if ((0, o.l)() !== d) return;
                            if (null == c ? void 0 : c.isRedirect) {
                                bq.f && r.h.warn("[Tracing] Detected redirect, navigation span will not be the root span, but a child span."), ar(d, {
                                    op: "navigation.redirect",
                                    ...a
                                }, !1);
                                return
                            }
                            b = void 0, y(), (0, o.V)().setPropagationContext({
                                traceId: (0, Z.u)(),
                                sampleRand: Math.random(),
                                propagationSpanId: (0, s.f)() ? void 0 : (0, Z.d)()
                            });
                            let e = (0, o.d)();
                            e.setPropagationContext({
                                traceId: (0, Z.u)(),
                                sampleRand: Math.random(),
                                propagationSpanId: (0, s.f)() ? void 0 : (0, Z.d)()
                            }), e.setSDKProcessingMetadata({
                                normalizedRequest: void 0
                            }), ar(d, {
                                op: "navigation",
                                ...a,
                                parentSpan: null,
                                forceTransaction: !0
                            })
                        }), d.on("startPageLoadSpan", function(a) {
                            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                            if ((0, o.l)() !== d) return;
                            y();
                            let c = b.sentryTrace || bV("sentry-trace") || bW("sentry-trace"),
                                e = b.baggage || bV("baggage") || bW("baggage"),
                                f = (0, $.C)(c, e),
                                g = (0, o.d)();
                            g.setPropagationContext(f), (0, s.f)() || (g.getPropagationContext().propagationSpanId = (0, Z.d)()), g.setSDKProcessingMetadata({
                                normalizedRequest: (0, br.J)()
                            }), ar(d, {
                                op: "pageload",
                                ...a
                            })
                        }), d.on("endPageloadSpan", () => {
                            am && c && (c.setAttribute(q.i, "reportPageLoaded"), c.end())
                        })
                    },
                    afterAllSetup(a) {
                        var c, d, f, g, h;
                        let i;
                        if (ap) return;
                        let k = (0, E.s)();
                        if ("off" !== ai && function(a, b) {
                                let {
                                    linkPreviousTrace: c,
                                    consistentTraceSampling: d
                                } = b, e = "session-storage" === c, f = e ? function() {
                                    try {
                                        var a;
                                        let b = null == (a = br.b.sessionStorage) ? void 0 : a.getItem(bs);
                                        return JSON.parse(b)
                                    } catch (a) {
                                        return
                                    }
                                }() : void 0;
                                a.on("spanStart", a => {
                                    if ((0, v.e)(a) !== a) return;
                                    let b = (0, o.d)().getPropagationContext();
                                    f = function(a, b, c) {
                                        let d = (0, v.l)(b),
                                            e = {
                                                spanContext: b.spanContext(),
                                                startTimestamp: d.start_timestamp,
                                                sampleRate: function() {
                                                    try {
                                                        var a, b, e;
                                                        return null != (a = Number(null == (b = c.dsc) ? void 0 : b.sample_rate)) ? a : Number(null == (e = d.data) ? void 0 : e[q.s])
                                                    } catch (a) {
                                                        return 0
                                                    }
                                                }(),
                                                sampleRand: c.sampleRand
                                            };
                                        if (!a) return e;
                                        let f = a.spanContext;
                                        return f.traceId === d.trace_id ? a : (Date.now() / 1e3 - a.startTimestamp <= 3600 && (bq.f && r.h.log("Adding previous_trace `".concat(JSON.stringify(f), "` link to span `").concat(JSON.stringify({
                                            op: d.op,
                                            ...b.spanContext()
                                        }), "`")), b.addLink({
                                            context: f,
                                            attributes: {
                                                [q.S]: "previous_trace"
                                            }
                                        }), b.setAttribute("sentry.previous_trace", "".concat(f.traceId, "-").concat(f.spanId, "-").concat(+!!bt(f)))), e)
                                    }(f, a, b), e && function(a) {
                                        try {
                                            br.b.sessionStorage.setItem(bs, JSON.stringify(a))
                                        } catch (a) {
                                            bq.f && r.h.warn("Could not store previous trace in sessionStorage", a)
                                        }
                                    }(f)
                                });
                                let g = !0;
                                d && a.on("beforeSampling", a => {
                                    if (!f) return;
                                    let b = (0, o.d)(),
                                        c = b.getPropagationContext();
                                    if (g && c.parentSpanId) {
                                        g = !1;
                                        return
                                    }
                                    b.setPropagationContext({
                                        ...c,
                                        dsc: {
                                            ...c.dsc,
                                            sample_rate: String(f.sampleRate),
                                            sampled: String(bt(f.spanContext))
                                        },
                                        sampleRand: f.sampleRand
                                    }), a.parentSampled = bt(f.spanContext), a.parentSampleRate = f.sampleRate, a.spanAttributes = {
                                        ...a.spanAttributes,
                                        [q.t]: f.sampleRate
                                    }
                                })
                            }(a, {
                                linkPreviousTrace: ai,
                                consistentTraceSampling: al
                            }), br.b.location) {
                            if (ab) {
                                let b = (0, w.D)();
                                bT(a, {
                                    name: br.b.location.pathname,
                                    startTime: b ? b / 1e3 : void 0,
                                    attributes: {
                                        [q.U]: "url",
                                        [q.u]: "auto.pageload.browser"
                                    }
                                })
                            }
                            ae && ad(c => {
                                var d, e;
                                let f, g, {
                                    to: h,
                                    from: i
                                } = c;
                                if (void 0 === i && (null == k ? void 0 : k.indexOf(h)) !== -1) {
                                    k = void 0;
                                    return
                                }
                                k = void 0;
                                let j = G(h),
                                    l = a[bX],
                                    m = l && af && (d = l, e = b, f = (0, v.l)(d), !((g = (0, w.i)()) - f.start_timestamp > 1.5) && (!e || !(g - e <= 1.5)));
                                bU(a, {
                                    name: (null == j ? void 0 : j.pathname) || br.b.location.pathname,
                                    attributes: {
                                        [q.U]: "url",
                                        [q.u]: "auto.navigation.browser"
                                    }
                                }, {
                                    url: h,
                                    isRedirect: m
                                })
                            })
                        }
                        M && (br.b.document ? br.b.document.addEventListener("visibilitychange", () => {
                                let a = (0, v.j)();
                                if (!a) return;
                                let b = (0, v.e)(a);
                                if (br.b.document.hidden && b) {
                                    let a = "cancelled",
                                        {
                                            op: c,
                                            status: d
                                        } = (0, v.l)(b);
                                    bq.f && r.h.log("[Tracing] Transaction: ".concat(a, " -> since tab moved to the background, op: ").concat(c)), d || b.setStatus({
                                        code: A.r,
                                        message: a
                                    }), b.setAttribute("sentry.cancellation_reason", "document.hidden"), b.end()
                                }
                            }) : bq.f && r.h.warn("[Tracing] Could not set up background tab detection due to lack of global document")), m && (c = a, d = z, f = C, g = L, h = e, br.b.document && addEventListener("click", () => {
                                let a = "ui.action.click",
                                    b = function(a) {
                                        return a[bX]
                                    }(c);
                                if (b && ["navigation", "pageload"].includes((0, v.l)(b).op)) {
                                    bq.f && r.h.warn("[Tracing] Did not create ".concat(a, " span because a pageload or navigation span is in progress."));
                                    return
                                }
                                if (i && (i.setAttribute(q.i, "interactionInterrupted"), i.end(), i = void 0), !h.name) {
                                    bq.f && r.h.warn("[Tracing] Did not create ".concat(a, " transaction because _latestRouteName is missing."));
                                    return
                                }
                                i = D({
                                    name: h.name,
                                    op: a,
                                    attributes: {
                                        [q.U]: h.source || "url"
                                    }
                                }, {
                                    idleTimeout: d,
                                    finalTimeout: f,
                                    childSpanTimeout: g
                                })
                            }, {
                                capture: !0
                            })), j && function() {
                                let a = Object.keys(be);

                                function b(a) {
                                    let b = a.target;
                                    if (!b) return;
                                    let c = (0, E.I)(b),
                                        d = Math.round(a.timeStamp);
                                    if (bd.set(d, c), bd.size > 50) {
                                        let a = bd.keys().next().value;
                                        void 0 !== a && bd.delete(a)
                                    }
                                }
                                ag() && a.forEach(a => {
                                    ac.addEventListener(a, b, {
                                        capture: !0,
                                        passive: !0
                                    })
                                });
                                let c = a => {
                                    let {
                                        entries: b
                                    } = a, c = (0, v.j)(), d = c && (0, v.e)(c);
                                    b.forEach(a => {
                                        if (!("duration" in a)) return;
                                        let b = a.interactionId;
                                        if (null == b || bc.has(b)) return;
                                        let c = a.target ? (0, E.I)(a.target) : function(a) {
                                            let b = Math.round(a.startTime),
                                                c = bd.get(b);
                                            if (!c)
                                                for (let a = -5; a <= 5; a++) {
                                                    let d = bd.get(b + a);
                                                    if (d) {
                                                        c = d;
                                                        break
                                                    }
                                                }
                                            return c || "<unknown>"
                                        }(a);
                                        if (bb.length > 10) {
                                            let a = bb.shift();
                                            bc.delete(a)
                                        }
                                        bb.push(b), bc.set(b, {
                                            span: d,
                                            elementName: c
                                        })
                                    })
                                };
                                aX("event", c), aX("first-input", c)
                            }(),
                            function(a, b) {
                                let {
                                    traceFetch: c,
                                    traceXHR: d,
                                    trackFetchStreamPerformance: e,
                                    shouldCreateSpanForRequest: f,
                                    enableHTTPTimings: g,
                                    tracePropagationTargets: h,
                                    onRequestSpanStart: i,
                                    onRequestSpanEnd: j
                                } = {
                                    ...bN,
                                    ...b
                                }, k = "function" == typeof f ? f : a => !0, l = a => (function(a, b) {
                                    let c = (0, E.s)();
                                    if (c) {
                                        let d, e;
                                        try {
                                            d = new URL(a, c), e = new URL(c).origin
                                        } catch (a) {
                                            return !1
                                        }
                                        let f = d.origin === e;
                                        return b ? (0, bh.$)(d.toString(), b) || f && (0, bh.$)(d.pathname, b) : f
                                    } {
                                        let c = !!a.match(/^\/(?!\/)/);
                                        return b ? (0, bh.$)(a, b) : c
                                    }
                                })(a, h), m = {}, n = a.getOptions().propagateTraceparent;
                                if (c) {
                                    let b;
                                    a.addEventProcessor(a => ("transaction" === a.type && a.spans && a.spans.forEach(a => {
                                        if ("http.client" === a.op) {
                                            let b = bM.get(a.span_id);
                                            b && (a.timestamp = b / 1e3, bM.delete(a.span_id))
                                        }
                                    }), a)), e && (O(b = "fetch-body-resolved", a => {
                                        if (a.response) {
                                            let b = bL.get(a.response);
                                            b && a.endTimestamp && bM.set(b, a.endTimestamp)
                                        }
                                    }), P(b, () => bv(bw))), bu(b => {
                                        let c = function(a, b, c, d, e) {
                                            if (!a.fetchData) return;
                                            let {
                                                method: f,
                                                url: g
                                            } = a.fetchData, h = (0, s.f)() && b(g);
                                            if (a.endTimestamp) {
                                                var i, j, k, l;
                                                let b, c = a.fetchData.__span;
                                                if (!c) return;
                                                let f = d[c];
                                                f && (h && (function(a, b) {
                                                    if (b.response) {
                                                        var c, d;
                                                        (0, A.x)(a, b.response.status);
                                                        let e = null == (d = b.response) || null == (c = d.headers) ? void 0 : c.get("content-length");
                                                        if (e) {
                                                            let b = parseInt(e);
                                                            b > 0 && a.setAttribute("http.response_content_length", b)
                                                        }
                                                    } else b.error && a.setStatus({
                                                        code: A.r,
                                                        message: "internal_error"
                                                    });
                                                    a.end()
                                                }(f, a), i = f, j = a, null == (b = "object" == typeof(k = e) && null !== k ? k.onRequestSpanEnd : void 0) || b(i, {
                                                    headers: null == (l = j.response) ? void 0 : l.headers,
                                                    error: j.error
                                                })), delete d[c]);
                                                return
                                            }
                                            let {
                                                spanOrigin: m = "auto.http.browser",
                                                propagateTraceparent: n = !1
                                            } = "object" == typeof e ? e : {
                                                spanOrigin: e
                                            }, p = (0, o.l)(), q = !!(0, v.j)() || !!p && (0, Y.f)(p), r = h && q ? (0, B.e)(function(a, b, c) {
                                                if (a.startsWith("data:")) {
                                                    let d = J(a);
                                                    return {
                                                        name: "".concat(b, " ").concat(d),
                                                        attributes: bF(a, void 0, b, c)
                                                    }
                                                }
                                                let d = G(a),
                                                    e = d ? function(a) {
                                                        if (F(a)) return a.pathname;
                                                        let b = new URL(a);
                                                        return b.search = "", b.hash = "", ["80", "443"].includes(b.port) && (b.port = ""), b.password && (b.password = "%filtered%"), b.username && (b.username = "%filtered%"), b.toString()
                                                    }(d) : a;
                                                return {
                                                    name: "".concat(b, " ").concat(e),
                                                    attributes: bF(a, d, b, c)
                                                }
                                            }(g, f, m)) : new y.f;
                                            if (h && !q && (null == p || p.recordDroppedEvent("no_parent_span", "span")), a.fetchData.__span = r.spanContext().spanId, d[r.spanContext().spanId] = r, c(a.fetchData.url)) {
                                                let b = a.args[0],
                                                    c = {
                                                        ...a.args[1] || {}
                                                    },
                                                    d = function(a, b, c, d) {
                                                        var e, f;
                                                        let g = bD({
                                                                span: c,
                                                                propagateTraceparent: d
                                                            }),
                                                            h = g["sentry-trace"],
                                                            i = g.baggage,
                                                            j = g.traceparent;
                                                        if (!h) return;
                                                        let k = b.headers || ((0, bi.G)(a) ? a.headers : void 0);
                                                        if (!k) return {
                                                            ...g
                                                        };
                                                        if (e = k, "u" > typeof Headers && (0, bi.v)(e, Headers)) {
                                                            let a = new Headers(k);
                                                            if (a.get("sentry-trace") || a.set("sentry-trace", h), d && j && !a.get("traceparent") && a.set("traceparent", j), i) {
                                                                let b = a.get("baggage");
                                                                b ? bE(b) || a.set("baggage", "".concat(b, ",").concat(i)) : a.set("baggage", i)
                                                            }
                                                            return a
                                                        }
                                                        if (Array.isArray(f = k) && f.every(a => Array.isArray(a) && 2 === a.length && "string" == typeof a[0])) {
                                                            let a = [...k];
                                                            a.find(a => "sentry-trace" === a[0]) || a.push(["sentry-trace", h]), d && j && !a.find(a => "traceparent" === a[0]) && a.push(["traceparent", j]);
                                                            let b = k.find(a => "baggage" === a[0] && "string" == typeof a[1] && bE(a[1]));
                                                            return i && !b && a.push(["baggage", i]), a
                                                        } {
                                                            let a = "sentry-trace" in k ? k["sentry-trace"] : void 0,
                                                                b = "traceparent" in k ? k.traceparent : void 0,
                                                                c = "baggage" in k ? k.baggage : void 0,
                                                                e = c ? Array.isArray(c) ? [...c] : [c] : [],
                                                                f = c && (Array.isArray(c) ? c.find(a => bE(a)) : bE(c));
                                                            i && !f && e.push(i);
                                                            let g = Object.assign({}, k, {
                                                                "sentry-trace": null != a ? a : h,
                                                                baggage: e.length > 0 ? e.join(",") : void 0
                                                            });
                                                            return d && j && !b && (g.traceparent = j), g
                                                        }
                                                    }(b, c, (0, s.f)() && q ? r : void 0, n);
                                                d && (a.args[1] = c, c.headers = d)
                                            }
                                            if (p) {
                                                let b = {
                                                    input: a.args,
                                                    response: a.response,
                                                    startTimestamp: a.startTimestamp,
                                                    endTimestamp: a.endTimestamp
                                                };
                                                p.emit("beforeOutgoingRequestSpan", r, b)
                                            }
                                            return r
                                        }(b, k, l, m, {
                                            propagateTraceparent: n,
                                            onRequestSpanEnd: j
                                        });
                                        if (b.response && b.fetchData.__span && bL.set(b.response, b.fetchData.__span), c) {
                                            let d = bJ(b.fetchData.url),
                                                e = d ? H(d).host : void 0;
                                            c.setAttributes({
                                                "http.url": d ? J(d) : void 0,
                                                "server.address": e
                                            }), g && bO(c, a), null == i || i(c, {
                                                headers: b.headers
                                            })
                                        }
                                    })
                                }
                                d && bH(b => {
                                    let c = function(a, b, c, d, e, f) {
                                        let g = a.xhr,
                                            h = null == g ? void 0 : g[bG];
                                        if (!g || g.__sentry_own_request__ || !h) return;
                                        let {
                                            url: i,
                                            method: j
                                        } = h, k = (0, s.f)() && b(i);
                                        if (a.endTimestamp) {
                                            let b = g.__sentry_xhr_span_id__;
                                            if (!b) return;
                                            let c = d[b];
                                            c && (k && void 0 !== h.status_code && ((0, A.x)(c, h.status_code), c.end(), null == f || f(c, {
                                                headers: bK(function(a) {
                                                    let b;
                                                    try {
                                                        b = a.getAllResponseHeaders()
                                                    } catch (b) {
                                                        return ah && r.h.error(b, "Failed to get xhr response headers", a), {}
                                                    }
                                                    return b ? b.split("\r\n").reduce((a, b) => {
                                                        let [c, d] = b.split(": ");
                                                        return d && (a[c.toLowerCase()] = d), a
                                                    }, {}) : {}
                                                }(g)),
                                                error: a.error
                                            })), delete d[b]);
                                            return
                                        }
                                        let l = bJ(i),
                                            m = l ? H(l) : H(i),
                                            n = J(I(i)),
                                            p = (0, o.l)(),
                                            t = !!(0, v.j)() || !!p && (0, Y.f)(p),
                                            u = k && t ? (0, B.e)({
                                                name: "".concat(j, " ").concat(n),
                                                attributes: {
                                                    url: J(i),
                                                    type: "xhr",
                                                    "http.method": j,
                                                    "http.url": l ? J(l) : void 0,
                                                    "server.address": null == m ? void 0 : m.host,
                                                    [q.u]: "auto.http.browser",
                                                    [q.o]: "http.client",
                                                    ...(null == m ? void 0 : m.search) && {
                                                        "http.query": null == m ? void 0 : m.search
                                                    },
                                                    ...(null == m ? void 0 : m.hash) && {
                                                        "http.fragment": null == m ? void 0 : m.hash
                                                    }
                                                }
                                            }) : new y.f;
                                        return k && !t && (null == p || p.recordDroppedEvent("no_parent_span", "span")), g.__sentry_xhr_span_id__ = u.spanContext().spanId, d[g.__sentry_xhr_span_id__] = u, c(i) && function(a, b, c) {
                                            let {
                                                "sentry-trace": d,
                                                baggage: e,
                                                traceparent: f
                                            } = bD({
                                                span: b,
                                                propagateTraceparent: c
                                            });
                                            d && function(a, b, c, d) {
                                                var e;
                                                let f = null == (e = a.__sentry_xhr_v3__) ? void 0 : e.request_headers;
                                                if ((null == f || !f["sentry-trace"]) && a.setRequestHeader) try {
                                                    if (a.setRequestHeader("sentry-trace", b), !d || (null == f ? void 0 : f.traceparent) || a.setRequestHeader("traceparent", d), c) {
                                                        let b = null == f ? void 0 : f.baggage;
                                                        b && b.split(",").some(a => a.trim().startsWith("sentry-")) || a.setRequestHeader("baggage", c)
                                                    }
                                                } catch (a) {}
                                            }(a, d, e, f)
                                        }(g, (0, s.f)() && t ? u : void 0, e), p && p.emit("beforeOutgoingRequestSpan", u, a), u
                                    }(b, k, l, m, n, j);
                                    if (c) {
                                        var d;
                                        g && bO(c, a), null == i || i(c, {
                                            headers: bK(null == (d = b.xhr.__sentry_xhr_v3__) ? void 0 : d.request_headers)
                                        })
                                    }
                                })
                            }(a, {
                                traceFetch: N,
                                traceXHR: Q,
                                trackFetchStreamPerformance: R,
                                tracePropagationTargets: a.getOptions().tracePropagationTargets,
                                shouldCreateSpanForRequest: T,
                                enableHTTPTimings: U,
                                onRequestSpanStart: an,
                                onRequestSpanEnd: ao
                            })
                    }
                }
            };

        function bT(a, b, c) {
            a.emit("startPageLoadSpan", b, c), (0, o.d)().setTransactionName(b.name);
            let d = a[bX];
            return d && a.emit("afterStartPageLoadSpan", d), d
        }

        function bU(a, b, c) {
            let {
                url: d,
                isRedirect: e
            } = c || {};
            a.emit("beforeStartNavigationSpan", b, {
                isRedirect: e
            }), a.emit("startNavigationSpan", b, {
                isRedirect: e
            });
            let f = (0, o.d)();
            return f.setTransactionName(b.name), d && !e && f.setSDKProcessingMetadata({
                normalizedRequest: {
                    ...(0, br.J)(),
                    url: d
                }
            }), a[bX]
        }

        function bV(a) {
            let b = br.b.document,
                c = null == b ? void 0 : b.querySelector("meta[name=".concat(a, "]"));
            return (null == c ? void 0 : c.getAttribute("content")) || void 0
        }

        function bW(a) {
            var b, c, d;
            let e = null == (c = br.b.performance) || null == (b = c.getEntriesByType) ? void 0 : b.call(c, "navigation")[0],
                f = null == e || null == (d = e.serverTiming) ? void 0 : d.find(b => b.name === a);
            return null == f ? void 0 : f.description
        }
        let bX = "_sentry_idleSpan",
            bY = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__,
            bZ = K.f,
            b$ = null,
            b_ = new Map,
            b0 = new Map;

        function b1(a) {
            let b = a.split("/").filter(Boolean),
                c = 0;
            for (let a of b)
                if (a.startsWith(":")) {
                    let b = a.substring(1);
                    b.endsWith("*?") ? c += 1e3 : b.endsWith("*") ? c += 100 : c += 10
                } return b.length > 0 && (c += 1 / b.length), c
        }

        function b2(a) {
            if (b_.has(a)) {
                var b;
                return null != (b = b_.get(a)) ? b : null
            }
            try {
                let b = new RegExp(a);
                return b_.set(a, b), b
            } catch (b) {
                return bY && r.h.warn("Could not compile regex", {
                    regexString: a,
                    error: b
                }), null
            }
        }

        function b3() {
            if (!(null == bZ ? void 0 : bZ._sentryRouteManifest) || "string" != typeof bZ._sentryRouteManifest) return null;
            let a = bZ._sentryRouteManifest;
            if (b$ && n === a) return b$;
            b_.clear(), b0.clear();
            let b = {
                staticRoutes: [],
                dynamicRoutes: [],
                isrRoutes: []
            };
            try {
                if (b = JSON.parse(a), !Array.isArray(b.staticRoutes) || !Array.isArray(b.dynamicRoutes)) return null;
                return b$ = b, n = a, b
            } catch (a) {
                return bY && r.h.warn("Could not extract route manifest"), null
            }
        }
        let b4 = a => {
            let b = b3();
            if (!b) return;
            let c = a.length > 1 && a.endsWith("/") ? a.slice(0, -1) : a;
            if (b0.has(c)) return b0.get(c);
            let {
                staticRoutes: d,
                dynamicRoutes: e
            } = b;
            if (!Array.isArray(d) || !Array.isArray(e)) return;
            let f = (function(a, b, c) {
                let d = [];
                if (b.some(b => b.path === a)) return d;
                for (let b of c)
                    if (b.regex) {
                        let c = b2(b.regex);
                        (null == c ? void 0 : c.test(a)) && d.push(b.path)
                    } if (!a.startsWith("/:")) {
                    for (let b of c)
                        if (b.hasOptionalPrefix && b.regex) {
                            let c = "/" === a ? "/SENTRY_OPTIONAL_PREFIX" : "/SENTRY_OPTIONAL_PREFIX".concat(a),
                                e = b2(b.regex);
                            (null == e ? void 0 : e.test(c)) && d.push(b.path)
                        }
                }
                return d
            })(c, d, e).sort((a, b) => b1(a) - b1(b))[0];
            return b0.set(c, f), f
        };

        function b5(a) {
            return a.length > 1 && a.endsWith("/") ? a.slice(0, -1) : a
        }
        let b6 = "incomplete-app-router-transaction",
            b7 = {
                current: void 0
            },
            b8 = K.f,
            b9 = K.f;

        function ca(a) {
            try {
                return new URL(a, "http://example.com/").pathname
            } catch (a) {
                return "/"
            }
        }
        let cb = new WeakSet;

        function cc(a, b, c) {
            cb.has(b) || (cb.add(b), ["back", "forward", "push", "replace"].forEach(d => {
                (null == b ? void 0 : b[d]) && (b[d] = new Proxy(b[d], {
                    apply(b, e, f) {
                        var g;
                        !1;
                        let h = b6,
                            i = {
                                [q.o]: "navigation",
                                [q.u]: "auto.navigation.nextjs.app_router_instrumentation",
                                [q.U]: "url"
                            },
                            j = f[0],
                            k = null != (g = af.default.env._sentryBasePath) ? g : b9._sentryBasePath,
                            l = k && "string" == typeof j && !j.startsWith(k) ? "".concat(k).concat(j) : j;
                        "push" === d ? (h = b5(ca(l)), i["navigation.type"] = "router.push") : "replace" === d ? (h = b5(ca(l)), i["navigation.type"] = "router.replace") : "back" === d ? i["navigation.type"] = "router.back" : "forward" === d && (i["navigation.type"] = "router.forward");
                        let m = b4(h);
                        return c.current = bU(a, {
                            name: null != m ? m : h,
                            attributes: {
                                ...i,
                                [q.U]: m ? "route" : "url"
                            }
                        }), b.apply(e, f)
                    }
                }))
            }))
        }
        var cd = a.i(128252);
        let ce = cd.default.events ? cd.default : cd.default.default,
            cf = br.b;

        function cg() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                b = bS({
                    ...a,
                    instrumentNavigation: !1,
                    instrumentPageLoad: !1,
                    onRequestSpanStart() {
                        for (var b, c = arguments.length, d = Array(c), e = 0; e < c; e++) d[e] = arguments[e];
                        let [f, {
                            headers: g
                        }] = d;
                        return (null == g ? void 0 : g.get("next-router-prefetch")) && (null == f || f.setAttribute("http.request.prefetch", !0)), null == (b = a.onRequestSpanStart) ? void 0 : b.call(a, ...d)
                    }
                }),
                {
                    instrumentPageLoad: c = !0,
                    instrumentNavigation: d = !0
                } = a;
            return {
                ...b,
                afterAllSetup(a) {
                    !bQ() && (d && function(a) {
                        if (br.b.document.getElementById("__NEXT_DATA__")) ce.events.on("routeChangeStart", b => {
                            let c, d, e = I(b),
                                f = function(a) {
                                    var b;
                                    let c = null == (b = cf.__BUILD_MANIFEST) ? void 0 : b.sortedPages;
                                    if (c) return c.find(b => {
                                        var c;
                                        let d, e, f, g = (d = b.split("/"), e = "", (null == (c = d[d.length - 1]) ? void 0 : c.match(/^\[\[\.\.\..+\]\]$/)) && (d.pop(), e = "(?:/(.+?))?"), f = d.map(a => a.replace(/^\[\.\.\..+\]$/, "(.+?)").replace(/^\[.*\]$/, "([^/]+?)")).join("/"), new RegExp("^".concat(f).concat(e, "(?:/)?$")));
                                        return a.match(g)
                                    })
                                }(e);
                            f ? (c = f, d = "route") : (c = e, d = "url"), bU(a, {
                                name: c,
                                attributes: {
                                    [q.o]: "navigation",
                                    [q.u]: "auto.navigation.nextjs.pages_router_instrumentation",
                                    [q.U]: d
                                }
                            })
                        });
                        else {
                            let b, c, d;
                            br.b.addEventListener("popstate", () => {
                                var b;
                                let c = b5(br.b.location.pathname),
                                    d = b4(c);
                                (null == (b = b7.current) ? void 0 : b.isRecording()) ? (b7.current.updateName(null != d ? d : c), b7.current.setAttribute(q.U, d ? "route" : "url")) : b7.current = bU(a, {
                                    name: null != d ? d : c,
                                    attributes: {
                                        [q.u]: "auto.navigation.nextjs.app_router_instrumentation",
                                        [q.U]: d ? "route" : "url",
                                        "navigation.type": "browser.popstate"
                                    }
                                })
                            }), b = !1, c = 0, d = setInterval(() => {
                                var e, f, g;
                                c++;
                                let h = null != (e = null == b8 || null == (f = b8.next) ? void 0 : f.router) ? e : null == b8 || null == (g = b8.nd) ? void 0 : g.router;
                                b || c > 500 ? clearInterval(d) : h && (clearInterval(d), b = !0, cc(a, h, b7), ["nd", "next"].forEach(b => {
                                    let c = b8[b];
                                    c && (b8[b] = new Proxy(c, {
                                        set: (b, c, d) => ("router" === c && "object" == typeof d && null !== d && cc(a, d, b7), b[c] = d, !0)
                                    }))
                                }))
                            }, 20)
                        }
                    }(a), b.afterAllSetup(a), c && function(a) {
                        if (br.b.document.getElementById("__NEXT_DATA__")) ! function(a) {
                            let {
                                route: b,
                                params: c,
                                sentryTrace: d,
                                baggage: e
                            } = function() {
                                let a, b = cf.document.getElementById("__NEXT_DATA__");
                                if (null == b ? void 0 : b.innerHTML) try {
                                    a = JSON.parse(b.innerHTML)
                                } catch (a) {
                                    bY && r.h.warn("Could not extract __NEXT_DATA__")
                                }
                                if (!a) return {};
                                let c = {},
                                    {
                                        page: d,
                                        query: e,
                                        props: f
                                    } = a;
                                return c.route = d, c.params = e, (null == f ? void 0 : f.pageProps) && (c.sentryTrace = f.pageProps._sentryTraceData, c.baggage = f.pageProps._sentryBaggage), c
                            }(), f = (0, bz.O)(e), g = b || cf.location.pathname;
                            (null == f ? void 0 : f["sentry-transaction"]) && "/_error" === g && (g = (g = f["sentry-transaction"]).replace(/^(GET|POST|PUT|DELETE|PATCH|HEAD|OPTIONS|TRACE|CONNECT)\s+/i, ""));
                            let h = (0, w.D)();
                            bT(a, {
                                name: g,
                                startTime: h ? h / 1e3 : void 0,
                                attributes: {
                                    [q.o]: "pageload",
                                    [q.u]: "auto.pageload.nextjs.pages_router_instrumentation",
                                    [q.U]: b ? "route" : "url",
                                    ...c && a.getOptions().sendDefaultPii && {
                                        ...c
                                    }
                                }
                            }, {
                                sentryTrace: d,
                                baggage: e
                            })
                        }(a);
                        else {
                            let b, c, d;
                            c = b4(b = b5(br.b.location.pathname)), bT(a, {
                                name: null != c ? c : b,
                                startTime: (d = (0, w.D)()) ? d / 1e3 : void 0,
                                attributes: {
                                    [q.o]: "pageload",
                                    [q.u]: "auto.pageload.nextjs.app_router_instrumentation",
                                    [q.U]: c ? "route" : "url"
                                }
                            })
                        }
                    }(a))
                }
            }
        }
        let ch = new Set([]);

        function ci(a) {
            let b = "console",
                c = O(b, a);
            return P(b, cj), c
        }

        function cj() {
            "console" in K.f && r.u.forEach(function(a) {
                a in K.f.console && (0, _.Q)(K.f.console, a, function(b) {
                    return r.r[a] = b,
                        function() {
                            for (var b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                            let e = c[0],
                                f = r.r[a],
                                g = ch.size && "string" == typeof e && (0, bh.$)(e, ch);
                            g || Q("console", {
                                args: c,
                                level: a
                            }), (!g || p.f && r.h.isEnabled()) && (null == f || f.apply(K.f.console, c))
                        }
                })
            })
        }
        let ck = [];

        function cl(a, b) {
            for (let c of b)(null == c ? void 0 : c.afterAllSetup) && c.afterAllSetup(a)
        }

        function cm(a, b, c) {
            if (c[b.name]) {
                p.f && r.h.log("Integration skipped because it was already installed: ".concat(b.name));
                return
            }
            if (c[b.name] = b, ck.includes(b.name) || "function" != typeof b.setupOnce || (b.setupOnce(), ck.push(b.name)), b.setup && "function" == typeof b.setup && b.setup(a), "function" == typeof b.preprocessEvent) {
                let c = b.preprocessEvent.bind(b);
                a.on("preprocessEvent", (b, d) => c(b, d, a))
            }
            if ("function" == typeof b.processEvent) {
                let c = b.processEvent.bind(b),
                    d = Object.assign((b, d) => c(b, d, a), {
                        id: b.name
                    });
                a.addEventProcessor(d)
            } ["processSpan", "processSegmentSpan"].forEach(c => {
                let d = b[c];
                "function" == typeof d && a.on(c, c => d.call(b, c, a))
            }), p.f && r.h.log("Integration installed: ".concat(b.name))
        }
        var cn = a.i(669043);

        function co(a) {
            return "warn" === a ? "warning" : ["fatal", "error", "warning", "log", "info", "debug"].includes(a) ? a : "log"
        }
        var cp = a.i(106408);

        function cq(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : [b],
                d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : "npm",
                e = (a._metadata = a._metadata || {}).sdk = a._metadata.sdk || {};
            e.name || (e.name = "sentry.javascript.".concat(b), e.packages = c.map(a => ({
                name: "".concat(d, ":@sentry/").concat(a),
                version: cp.f
            })), e.version = cp.f)
        }

        function cr(a) {
            let b = [];
            a.message && b.push(a.message);
            try {
                let c = a.exception.values[a.exception.values.length - 1];
                (null == c ? void 0 : c.value) && (b.push(c.value), c.type && b.push("".concat(c.type, ": ").concat(c.value)))
            } catch (a) {}
            return b
        }
        let cs = [/^Script error\.?$/, /^Javascript error: Script error\.? on line 0$/, /^ResizeObserver loop completed with undelivered notifications.$/, /^Cannot redefine property: googletag$/, /^Can't find variable: gmo$/, /^undefined is not an object \(evaluating 'a\.[A-Z]'\)$/, /can't redefine non-configurable property "solana"/, /vv\(\)\.getRestrictions is not a function/, /Can't find variable: _AutofillCallbackHandler/, /Object Not Found Matching Id:\d+, MethodName:simulateEvent/, /^Java exception was raised during method invocation$/],
            ct = function() {
                let a, b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                return {
                    name: "EventFilters",
                    setup(c) {
                        a = cv(b, c.getOptions())
                    },
                    processEvent: (c, d, e) => (a || (a = cv(b, e.getOptions())), ! function(a, b) {
                        if (a.type) {
                            if ("transaction" === a.type && function(a, b) {
                                    if (!(null == b ? void 0 : b.length)) return !1;
                                    let c = a.transaction;
                                    return !!c && (0, bh.$)(c, b)
                                }(a, b.ignoreTransactions)) return p.f && r.h.warn("Event dropped due to being matched by `ignoreTransactions` option.\nEvent: ".concat((0, cn.N)(a))), !0
                        } else {
                            var c, d, e, f, g;
                            if (c = a, (null == (d = b.ignoreErrors) ? void 0 : d.length) && cr(c).some(a => (0, bh.$)(a, d))) return p.f && r.h.warn("Event dropped due to being matched by `ignoreErrors` option.\nEvent: ".concat((0, cn.N)(a))), !0;
                            if ((null == (g = (e = a).exception) || null == (f = g.values) ? void 0 : f.length) && !e.message && !e.exception.values.some(a => a.stacktrace || a.type && "Error" !== a.type || a.value)) return p.f && r.h.warn("Event dropped due to not having an error message, error type or stacktrace.\nEvent: ".concat((0, cn.N)(a))), !0;
                            if (function(a, b) {
                                    if (!(null == b ? void 0 : b.length)) return !1;
                                    let c = cw(a);
                                    return !!c && (0, bh.$)(c, b)
                                }(a, b.denyUrls)) return p.f && r.h.warn("Event dropped due to being matched by `denyUrls` option.\nEvent: ".concat((0, cn.N)(a), ".\nUrl: ").concat(cw(a))), !0;
                            if (! function(a, b) {
                                    if (!(null == b ? void 0 : b.length)) return !0;
                                    let c = cw(a);
                                    return !c || (0, bh.$)(c, b)
                                }(a, b.allowUrls)) return p.f && r.h.warn("Event dropped due to not being matched by `allowUrls` option.\nEvent: ".concat((0, cn.N)(a), ".\nUrl: ").concat(cw(a))), !0
                        }
                        return !1
                    }(c, a) ? c : null)
                }
            },
            cu = function() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                return {
                    ...ct(a),
                    name: "InboundFilters"
                }
            };

        function cv() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return {
                allowUrls: [...a.allowUrls || [], ...b.allowUrls || []],
                denyUrls: [...a.denyUrls || [], ...b.denyUrls || []],
                ignoreErrors: [...a.ignoreErrors || [], ...b.ignoreErrors || [], ...a.disableErrorDefaults ? [] : cs],
                ignoreTransactions: [...a.ignoreTransactions || [], ...b.ignoreTransactions || []]
            }
        }

        function cw(a) {
            try {
                var b, c, d;
                let e = [...null != (b = null == (c = a.exception) ? void 0 : c.values) ? b : []].reverse().find(a => {
                        var b, c, d;
                        return (null == (b = a.mechanism) ? void 0 : b.parent_id) === void 0 && (null == (d = a.stacktrace) || null == (c = d.frames) ? void 0 : c.length)
                    }),
                    f = null == e || null == (d = e.stacktrace) ? void 0 : d.frames;
                return f ? function() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [];
                    for (let b = a.length - 1; b >= 0; b--) {
                        let c = a[b];
                        if (c && "<anonymous>" !== c.filename && "[native code]" !== c.filename) return c.filename || null
                    }
                    return null
                }(f) : null
            } catch (b) {
                return p.f && r.h.error("Cannot extract url for event ".concat((0, cn.N)(a))), null
            }
        }
        let cx = new WeakMap;

        function cy(a, b) {
            let c = (0, L.s)(a),
                d = (0, L.s)(b);
            if (!c && !d) return !0;
            if (c && !d || !c && d || d.length !== c.length) return !1;
            for (let a = 0; a < d.length; a++) {
                let b = d[a],
                    e = c[a];
                if (b.filename !== e.filename || b.lineno !== e.lineno || b.colno !== e.colno || b.function !== e.function) return !1
            }
            return !0
        }

        function cz(a, b) {
            let c = a.fingerprint,
                d = b.fingerprint;
            if (!c && !d) return !0;
            if (c && !d || !c && d) return !1;
            try {
                return c.join("") === d.join("")
            } catch (a) {
                return !1
            }
        }

        function cA(a) {
            var b, c;
            return null == (c = a.exception) || null == (b = c.values) ? void 0 : b[0]
        }
        var cB = a.i(168741),
            cC = a.i(284207),
            cD = a.i(284612);
        a.i(531428), a.i(310586);
        var cE = a.i(589699),
            cF = a.i(322375);

        function cG(a, b) {
            var c, d, e, f, g, h;
            let i, j, k = null != (c = null != b ? b : (h = a, cH().get(h))) ? c : [];
            if (0 === k.length) return;
            let l = a.getOptions(),
                m = (d = l._metadata, e = l.tunnel, f = a.getDsn(), g = l.sendDefaultPii, i = {}, (null == d ? void 0 : d.sdk) && (i.sdk = {
                    name: d.sdk.name,
                    version: d.sdk.version
                }), e && f && (i.dsn = (0, cE._)(f)), (0, cF.H)(i, [(j = g ? "auto" : "never", [{
                    type: "log",
                    item_count: k.length,
                    content_type: "application/vnd.sentry.items.log+json"
                }, {
                    version: 2,
                    ...ag() && {
                        ingest_settings: {
                            infer_ip: j,
                            infer_user_agent: j
                        }
                    },
                    items: k
                }])]));
            cH().set(a, []), a.emit("flushLogs"), a.sendEnvelope(m)
        }

        function cH() {
            return (0, bB.u)("clientToLogBufferMap", () => new WeakMap)
        }

        function cI(a, b) {
            var c, d, e, f, g, h;
            let i, j, k = null != (c = null != b ? b : (h = a, cJ().get(h))) ? c : [];
            if (0 === k.length) return;
            let l = a.getOptions(),
                m = (d = l._metadata, e = l.tunnel, f = a.getDsn(), g = l.sendDefaultPii, i = {}, (null == d ? void 0 : d.sdk) && (i.sdk = {
                    name: d.sdk.name,
                    version: d.sdk.version
                }), e && f && (i.dsn = (0, cE._)(f)), (0, cF.H)(i, [(j = g ? "auto" : "never", [{
                    type: "trace_metric",
                    item_count: k.length,
                    content_type: "application/vnd.sentry.items.trace-metric+json"
                }, {
                    version: 2,
                    ...ag() && {
                        ingest_settings: {
                            infer_ip: j,
                            infer_user_agent: j
                        }
                    },
                    items: k
                }])]));
            cJ().set(a, []), a.emit("flushMetrics"), a.sendEnvelope(m)
        }

        function cJ() {
            return (0, bB.u)("clientToMetricBufferMap", () => new WeakMap)
        }
        var cK = a.i(812268),
            cL = a.i(633015),
            cM = a.i(147540);

        function cN(a) {
            return "object" == typeof a && "function" == typeof a.unref && a.unref(), a
        }
        let cO = Symbol.for("SentryBufferFullError");

        function cP() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 100,
                b = new Set;
            return {
                get $() {
                    return Array.from(b)
                },
                add: function(c) {
                    if (!(b.size < a)) return (0, cM.K)(cO);
                    let d = c();
                    return b.add(d), d.then(() => {
                        b.delete(d)
                    }, () => {
                        b.delete(d)
                    }), d
                },
                drain: function(a) {
                    if (!b.size) return (0, cM.Y)(!0);
                    let c = Promise.allSettled(Array.from(b)).then(() => !0);
                    return a ? Promise.race([c, new Promise(b => cN(setTimeout(() => b(!1), a)))]) : c
                }
            }
        }
        var cQ = a.i(167178),
            cR = a.i(445228),
            cS = a.i(236716),
            cT = a.i(351591);
        let cU = "Not capturing exception because it's already been captured.",
            cV = "Discarded session because of missing or non-string release",
            cW = Symbol.for("SentryInternalError"),
            cX = Symbol.for("SentryDoNotSendEventError");

        function cY(a) {
            return {
                message: a,
                [cW]: !0
            }
        }

        function cZ(a) {
            return {
                message: a,
                [cX]: !0
            }
        }

        function c$(a) {
            return !!a && "object" == typeof a && cW in a
        }

        function c_(a) {
            return !!a && "object" == typeof a && cX in a
        }

        function c0(a, b, c, d, e) {
            let f, g = 0,
                h = !1;
            a.on(c, () => {
                g = 0, clearTimeout(f), h = !1
            }), a.on(b, b => {
                (g += d(b)) >= 8e5 ? e(a) : h || (h = !0, f = cN(setTimeout(() => {
                    e(a)
                }, 5e3)))
            }), a.on("flush", () => {
                e(a)
            })
        }
        class c1 {
            captureException(a, b, c) {
                let d = (0, cn.c)();
                if ((0, cn.n)(a)) return p.f && r.h.log(cU), d;
                let e = {
                    event_id: d,
                    ...b
                };
                return this._process(() => this.eventFromException(a, e).then(a => this._captureEvent(a, e, c)).then(a => a), "error"), e.event_id
            }
            captureMessage(a, b, c, d) {
                let e = {
                        event_id: (0, cn.c)(),
                        ...c
                    },
                    f = (0, bi.S)(a) ? a : String(a),
                    g = (0, bi.n)(a),
                    h = g ? this.eventFromMessage(f, b, e) : this.eventFromException(a, e);
                return this._process(() => h.then(a => this._captureEvent(a, e, d)), g ? "unknown" : "error"), e.event_id
            }
            captureEvent(a, b, c) {
                let d = (0, cn.c)();
                if ((null == b ? void 0 : b.originalException) && (0, cn.n)(b.originalException)) return p.f && r.h.log(cU), d;
                let e = {
                        event_id: d,
                        ...b
                    },
                    f = a.sdkProcessingMetadata || {},
                    g = f.capturedSpanScope,
                    h = f.capturedSpanIsolationScope,
                    i = c2(a.type);
                return this._process(() => this._captureEvent(a, e, g || c, h), i), e.event_id
            }
            captureSession(a) {
                this.sendSession(a), (0, cK.d)(a, {
                    init: !1
                })
            }
            getDsn() {
                return this._dsn
            }
            getOptions() {
                return this._options
            }
            getSdkMetadata() {
                return this._options._metadata
            }
            getTransport() {
                return this._transport
            }
            async flush(a) {
                let b = this._transport;
                if (this.emit("flush"), !b) return !0;
                let c = await this._isClientDoneProcessing(a),
                    d = await b.flush(a);
                return c && d
            }
            async close(a) {
                cG(this);
                let b = await this.flush(a);
                return this.getOptions().enabled = !1, this.emit("close"), b
            }
            getEventProcessors() {
                return this._eventProcessors
            }
            addEventProcessor(a) {
                this._eventProcessors.push(a)
            }
            init() {
                (this._isEnabled() || this._options.integrations.some(a => {
                    let {
                        name: b
                    } = a;
                    return b.startsWith("Spotlight")
                })) && this._setupIntegrations()
            }
            getIntegrationByName(a) {
                return this._integrations[a]
            }
            addIntegration(a) {
                let b = this._integrations[a.name];
                !b && a.beforeSetup && a.beforeSetup(this), cm(this, a, this._integrations), b || cl(this, [a])
            }
            sendEvent(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                this.emit("beforeSendEvent", a, b);
                let c = function(a, b) {
                        var c, d, e;
                        if ("transaction" !== a.type || !(null == (c = a.spans) ? void 0 : c.length) || !(null == (d = a.sdkProcessingMetadata) ? void 0 : d.hasGenAiSpans) || !b.getOptions().streamGenAiSpans || (0, Y.f)(b)) return;
                        let f = [],
                            g = [];
                        for (let b of a.spans)(null == (e = b.op) ? void 0 : e.startsWith("gen_ai.")) ? f.push(function(a) {
                            let b = {
                                trace_id: a.trace_id,
                                span_id: a.span_id,
                                parent_span_id: a.parent_span_id,
                                name: a.description || "",
                                start_timestamp: a.start_timestamp,
                                end_timestamp: a.timestamp || a.start_timestamp,
                                status: a.status && "ok" !== a.status && "cancelled" !== a.status ? "error" : "ok",
                                is_segment: !1,
                                attributes: {
                                    ...a.data
                                },
                                links: a.links
                            };
                            return (0, v.g)(b)
                        }(b)) : g.push(b);
                        if (0 === f.length) return;
                        a.spans = g;
                        let h = b.getOptions().sendDefaultPii ? "auto" : "never";
                        return [{
                            type: "span",
                            item_count: f.length,
                            content_type: "application/vnd.sentry.items.span.v2+json"
                        }, {
                            version: 2,
                            ...ag() && {
                                ingest_settings: {
                                    infer_ip: h,
                                    infer_user_agent: h
                                }
                            },
                            items: f
                        }]
                    }(a, this),
                    d = (0, cD.D)(a, this._dsn, this._options._metadata, this._options.tunnel);
                for (let a of b.attachments || []) d = (0, cF.S)(d, (0, cF.i)(a));
                c && (d = (0, cF.S)(d, c)), this.sendEnvelope(d).then(b => this.emit("afterSendEvent", a, b))
            }
            sendSession(a) {
                let {
                    release: b,
                    environment: c = cC.f
                } = this._options;
                if ("aggregates" in a) {
                    let d = a.attrs || {};
                    if (!d.release && !b) {
                        p.f && r.h.warn(cV);
                        return
                    }
                    d.release = d.release || b, d.environment = d.environment || c, a.attrs = d
                } else {
                    if (!a.release && !b) {
                        p.f && r.h.warn(cV);
                        return
                    }
                    a.release = a.release || b, a.environment = a.environment || c
                }
                this.emit("beforeSendSession", a);
                let d = (0, cD.E)(a, this._dsn, this._options._metadata, this._options.tunnel);
                this.sendEnvelope(d)
            }
            recordDroppedEvent(a, b) {
                let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 1;
                if (this._options.sendClientReports) {
                    let d = "".concat(a, ":").concat(b);
                    p.f && r.h.log('Recording outcome: "'.concat(d, '"').concat(c > 1 ? " (".concat(c, " times)") : "")), this._outcomes[d] = (this._outcomes[d] || 0) + c
                }
            }
            on(a, b) {
                let c = this._hooks[a] = this._hooks[a] || new Set,
                    d = function() {
                        for (var a = arguments.length, c = Array(a), d = 0; d < a; d++) c[d] = arguments[d];
                        return b(...c)
                    };
                return c.add(d), () => {
                    c.delete(d)
                }
            }
            emit(a) {
                for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
                let e = this._hooks[a];
                e && e.forEach(a => a(...c))
            }
            async sendEnvelope(a) {
                if (this.emit("beforeEnvelope", a), this._isEnabled() && this._transport) try {
                    return await this._transport.send(a)
                } catch (a) {
                    return p.f && r.h.error("Error while sending envelope:", a), {}
                }
                return p.f && r.h.error("Transport disabled"), {}
            }
            registerCleanup(a) {}
            dispose() {}
            _setupIntegrations() {
                var a;
                let b, {
                    integrations: c
                } = this._options;
                this._integrations = (a = this, b = {}, c.forEach(b => {
                    (null == b ? void 0 : b.beforeSetup) && b.beforeSetup(a)
                }), c.forEach(c => {
                    c && cm(a, c, b)
                }), b), cl(this, c)
            }
            _updateSessionFromEvent(a, b) {
                var c, d;
                let e = "fatal" === b.level,
                    f = !1,
                    g = null == (c = b.exception) ? void 0 : c.values;
                if (g) {
                    for (let a of (f = !0, e = !1, g))
                        if ((null == (d = a.mechanism) ? void 0 : d.handled) === !1) {
                            e = !0;
                            break
                        }
                }
                let h = "ok" === a.status;
                (h && 0 === a.errors || h && e) && ((0, cK.d)(a, {
                    ...e && {
                        status: "crashed"
                    },
                    errors: a.errors || Number(f || e)
                }), this.captureSession(a))
            }
            async _isClientDoneProcessing(a) {
                let b = 0;
                for (; !a || b < a;) {
                    if (await new Promise(a => setTimeout(a, 1)), !this._numProcessing) return !0;
                    b++
                }
                return !1
            }
            _isEnabled() {
                return !1 !== this.getOptions().enabled && void 0 !== this._transport
            }
            _prepareEvent(a, b, c, d) {
                let e = this.getOptions(),
                    f = Object.keys(this._integrations);
                return !b.integrations && (null == f ? void 0 : f.length) && (b.integrations = f), this.emit("preprocessEvent", a, b), a.type || d.setLastEventId(a.event_id || b.event_id), (0, cT.H)(e, a, b, c, this, d).then(a => {
                    var d;
                    return null === a || (this.emit("postprocessEvent", a, b), a.contexts = {
                        trace: {
                            ...null == (d = a.contexts) ? void 0 : d.trace,
                            ...(0, o.i)(c)
                        },
                        ...a.contexts
                    }, a.sdkProcessingMetadata = {
                        dynamicSamplingContext: (0, x.H)(this, c),
                        ...a.sdkProcessingMetadata
                    }), a
                })
            }
            _captureEvent(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : (0, o.d)(),
                    d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : (0, o.V)();
                return p.f && c3(a) && r.h.log("Captured error event `".concat(cr(a)[0] || "<unknown>", "`")), this._processEvent(a, b, c, d).then(a => a.event_id, a => {
                    p.f && (c_(a) ? r.h.log(a.message) : c$(a) ? r.h.warn(a.message) : r.h.warn(a))
                })
            }
            _processEvent(a, b, c, d) {
                let e = this.getOptions(),
                    {
                        sampleRate: f
                    } = e,
                    g = c4(a),
                    h = c3(a),
                    i = a.type || "error",
                    j = "before send for type `".concat(i, "`"),
                    k = void 0 === f ? void 0 : (0, cS.f)(f);
                if (h && "number" == typeof k && (0, cQ.T)() > k) return this.recordDroppedEvent("sample_rate", "error"), (0, cM.K)(cZ("Discarding event because it's not included in the random sample (sampling rate = ".concat(f, ")")));
                let l = c2(a.type);
                return this._prepareEvent(a, b, c, d).then(a => {
                    var c;
                    if (null === a) throw this.recordDroppedEvent("event_processor", l), cZ("An event processor returned `null`, will not send event.");
                    return (null == (c = b.data) ? void 0 : c.__sentry__) === !0 ? a : function(a, b) {
                        let c = "".concat(b, " must return `null` or a valid event.");
                        if ((0, bi.l)(a)) return a.then(a => {
                            if (!(0, bi.d)(a) && null !== a) throw cY(c);
                            return a
                        }, a => {
                            throw cY("".concat(b, " rejected with ").concat(a))
                        });
                        if (!(0, bi.d)(a) && null !== a) throw cY(c);
                        return a
                    }(function(a, b, c, d) {
                        let {
                            beforeSend: e,
                            beforeSendTransaction: f,
                            ignoreSpans: g
                        } = b, h = !(0, cL.f)(b.beforeSendSpan) && b.beforeSendSpan, i = c;
                        if (c3(i) && e) return e(i, d);
                        if (c4(i)) {
                            if (h || g) {
                                let b = function(a) {
                                    var b, c, d;
                                    let {
                                        trace_id: e,
                                        parent_span_id: f,
                                        span_id: g,
                                        status: h,
                                        origin: i,
                                        data: j,
                                        op: k
                                    } = null != (b = null == (d = a.contexts) ? void 0 : d.trace) ? b : {};
                                    return {
                                        data: null != j ? j : {},
                                        description: a.transaction,
                                        op: k,
                                        parent_span_id: f,
                                        span_id: null != g ? g : "",
                                        start_timestamp: null != (c = a.start_timestamp) ? c : 0,
                                        status: h,
                                        timestamp: a.timestamp,
                                        trace_id: null != e ? e : "",
                                        origin: i,
                                        profile_id: null == j ? void 0 : j[q.q],
                                        exclusive_time: null == j ? void 0 : j[q._],
                                        measurements: a.measurements,
                                        is_segment: !0
                                    }
                                }(i);
                                if ((null == g ? void 0 : g.length) && (0, t.s)({
                                        description: b.description,
                                        op: b.op,
                                        attributes: b.data
                                    }, g)) return null;
                                if (h) {
                                    let a = h(b);
                                    if (a) i = (0, cR.f)(c, {
                                        type: "transaction",
                                        timestamp: a.timestamp,
                                        start_timestamp: a.start_timestamp,
                                        transaction: a.description,
                                        contexts: {
                                            trace: {
                                                trace_id: a.trace_id,
                                                span_id: a.span_id,
                                                parent_span_id: a.parent_span_id,
                                                op: a.op,
                                                status: a.status,
                                                origin: a.origin,
                                                data: {
                                                    ...a.data,
                                                    ...a.profile_id && {
                                                        [q.q]: a.profile_id
                                                    },
                                                    ...a.exclusive_time && {
                                                        [q._]: a.exclusive_time
                                                    }
                                                }
                                            }
                                        },
                                        measurements: a.measurements
                                    });
                                    else(0, v.x)()
                                }
                                if (i.spans) {
                                    let b = [],
                                        c = i.spans;
                                    for (let a of c) {
                                        if ((null == g ? void 0 : g.length) && (0, t.s)({
                                                description: a.description,
                                                op: a.op,
                                                attributes: a.data
                                            }, g)) {
                                            (0, t.v)(c, a);
                                            continue
                                        }
                                        if (h) {
                                            let c = h(a);
                                            c ? b.push(c) : ((0, v.x)(), b.push(a))
                                        } else b.push(a)
                                    }
                                    let d = i.spans.length - b.length;
                                    d && a.recordDroppedEvent("before_send", "span", d), i.spans = b
                                }
                            }
                            if (f) {
                                if (i.spans) {
                                    let a = i.spans.length;
                                    i.sdkProcessingMetadata = {
                                        ...c.sdkProcessingMetadata,
                                        spanCountBeforeProcessing: a
                                    }
                                }
                                return f(i, d)
                            }
                        }
                        return i
                    }(this, e, a, b), j)
                }).then(e => {
                    if (null === e) {
                        if (this.recordDroppedEvent("before_send", l), g) {
                            let b = 1 + (a.spans || []).length;
                            this.recordDroppedEvent("before_send", "span", b)
                        }
                        throw cZ("".concat(j, " returned `null`, will not send event."))
                    }
                    let f = c.getSession() || d.getSession();
                    if (h && f && this._updateSessionFromEvent(f, e), g) {
                        var i;
                        let a = ((null == (i = e.sdkProcessingMetadata) ? void 0 : i.spanCountBeforeProcessing) || 0) - (e.spans ? e.spans.length : 0);
                        a > 0 && this.recordDroppedEvent("before_send", "span", a)
                    }
                    let k = e.transaction_info;
                    return g && k && e.transaction !== a.transaction && (e.transaction_info = {
                        ...k,
                        source: "custom"
                    }), this.sendEvent(e, b), e
                }).then(null, a => {
                    if (c_(a) || c$(a)) throw a;
                    throw this.captureException(a, {
                        mechanism: {
                            handled: !1,
                            type: "internal"
                        },
                        data: {
                            __sentry__: !0
                        },
                        originalException: a
                    }), cY("Event processing pipeline threw an error, original event will not be sent. Details have been sent as a new event.\nReason: ".concat(a))
                })
            }
            _process(a, b) {
                this._numProcessing++, this._promiseBuffer.add(a).then(a => (this._numProcessing--, a), a => (this._numProcessing--, a === cO && this.recordDroppedEvent("queue_overflow", b), a))
            }
            _clearOutcomes() {
                let a = this._outcomes;
                return this._outcomes = {}, Object.entries(a).map(a => {
                    let [b, c] = a, [d, e] = b.split(":");
                    return {
                        reason: d,
                        category: e,
                        quantity: c
                    }
                })
            }
            _flushOutcomes() {
                var a;
                let b;
                p.f && r.h.log("Flushing outcomes...");
                let c = this._clearOutcomes();
                if (0 === c.length) {
                    p.f && r.h.log("No outcomes to send");
                    return
                }
                if (!this._dsn) {
                    p.f && r.h.log("No dsn provided, will not send outcomes");
                    return
                }
                p.f && r.h.log("Sending outcomes:", c);
                let d = (a = this._options.tunnel && (0, cE._)(this._dsn), b = [{
                    type: "client_report"
                }, {
                    timestamp: (0, w.i)(),
                    discarded_events: c
                }], (0, cF.H)(a ? {
                    dsn: a
                } : {}, [b]));
                this.sendEnvelope(d)
            }
            constructor(a) {
                var b, c, d, e, f, g, h;
                if (this._options = a, this._integrations = {}, this._numProcessing = 0, this._outcomes = {}, this._hooks = {}, this._eventProcessors = [], this._promiseBuffer = cP(null != (b = null == (f = a.transportOptions) ? void 0 : f.bufferSize) ? b : 64), a.dsn ? this._dsn = (0, cE.p)(a.dsn) : p.f && r.h.warn("No DSN provided, client will not send events."), this._dsn) {
                    let b = (0, cB.y)(this._dsn, a.tunnel, a._metadata ? a._metadata.sdk : void 0);
                    this._transport = a.transport({
                        tunnel: this._options.tunnel,
                        recordDroppedEvent: this.recordDroppedEvent.bind(this),
                        ...a.transportOptions,
                        url: b
                    })
                }
                this._options.enableLogs = null != (c = this._options.enableLogs) ? c : null == (g = this._options._experiments) ? void 0 : g.enableLogs, this._options.enableLogs && c0(this, "afterCaptureLog", "flushLogs", c6, cG), (null == (d = null != (e = this._options.enableMetrics) ? e : null == (h = this._options._experiments) ? void 0 : h.enableMetrics) || d) && c0(this, "afterCaptureMetric", "flushMetrics", c5, cI)
            }
        }

        function c2(a) {
            return "replay_event" === a ? "replay" : a || "error"
        }

        function c3(a) {
            return void 0 === a.type
        }

        function c4(a) {
            return "transaction" === a.type
        }

        function c5(a) {
            let b = 0;
            return a.name && (b += 2 * a.name.length), (b += 8) + c7(a.attributes)
        }

        function c6(a) {
            let b = 0;
            return a.message && (b += 2 * a.message.length), b + c7(a.attributes)
        }

        function c7(a) {
            if (!a) return 0;
            let b = 0;
            return Object.values(a).forEach(a => {
                Array.isArray(a) ? b += a.length * c8(a[0]) : (0, bi.n)(a) ? b += c8(a) : b += 100
            }), b
        }

        function c8(a) {
            return "string" == typeof a ? 2 * a.length : "number" == typeof a ? 8 : 4 * ("boolean" == typeof a)
        }

        function c9(a) {
            if ("aggregates" in a) {
                var b;
                (null == (b = a.attrs) ? void 0 : b.ip_address) === void 0 && (a.attrs = {
                    ...a.attrs,
                    ip_address: "{{auto}}"
                })
            } else void 0 === a.ipAddress && (a.ipAddress = "{{auto}}")
        }
        var da = a.i(521196);

        function db(a) {
            return (0, bi.b)(a) && "__sentry_fetch_url_host__" in a && "string" == typeof a.__sentry_fetch_url_host__ ? "".concat(a.message, " (").concat(a.__sentry_fetch_url_host__, ")") : a.message
        }

        function dc(a, b) {
            var c, d;
            let e, f, g = de(a, b),
                h = {
                    type: !(e = null == (c = b) ? void 0 : c.name) && dg(c) ? c.message && Array.isArray(c.message) && 2 == c.message.length ? c.message[0] : "WebAssembly.Exception" : e,
                    value: (f = null == (d = b) ? void 0 : d.message, dg(d) ? Array.isArray(d.message) && 2 == d.message.length ? d.message[1] : "wasm exception" : f ? f.error && "string" == typeof f.error.message ? db(f.error) : db(d) : "No error message")
                };
            return g.length && (h.stacktrace = {
                frames: g
            }), void 0 === h.type && "" === h.value && (h.value = "Unrecoverable error caught"), h
        }

        function dd(a, b) {
            return {
                exception: {
                    values: [dc(a, b)]
                }
            }
        }

        function de(a, b) {
            var c, d;
            let e = b.stacktrace || b.stack || "",
                f = (c = b) && df.test(c.message) ? 1 : 0,
                g = "number" == typeof(d = b).framesToPop ? d.framesToPop : 0;
            try {
                return a(e, f, g)
            } catch (a) {}
            return []
        }
        let df = /Minified React error #\d+;/i;

        function dg(a) {
            return "u" > typeof WebAssembly && void 0 !== WebAssembly.Exception && a instanceof WebAssembly.Exception
        }

        function dh(a, b, c, d, e) {
            let f;
            if ((0, bi.u)(b) && b.error) return dd(a, b.error);
            if ((0, bi.U)(b) || (0, bi.a)(b)) {
                if ("stack" in b) f = dd(a, b);
                else {
                    let e = b.name || ((0, bi.U)(b) ? "DOMError" : "DOMException"),
                        g = b.message ? "".concat(e, ": ").concat(b.message) : e;
                    f = di(a, g, c, d), (0, cn.T)(f, g)
                }
                return "code" in b && (f.tags = {
                    ...f.tags,
                    "DOMException.code": "".concat(b.code)
                }), f
            }
            return (0, bi.b)(b) ? dd(a, b) : ((0, bi.d)(b) || (0, bi.z)(b) ? f = function(a, b, c, d) {
                let e = (0, o.l)(),
                    f = null == e ? void 0 : e.getOptions().normalizeDepth,
                    g = Object.values(b).find(a => a instanceof Error),
                    h = {
                        __serialized__: (0, da.B)(b, f)
                    };
                if (g) return {
                    exception: {
                        values: [dc(a, g)]
                    },
                    extra: h
                };
                let i = {
                    exception: {
                        values: [{
                            type: (0, bi.z)(b) ? b.constructor.name : d ? "UnhandledRejection" : "Error",
                            value: function(a, b) {
                                let {
                                    isUnhandledRejection: c
                                } = b, d = (0, _.v)(a), e = c ? "promise rejection" : "exception";
                                if ((0, bi.u)(a)) return "Event `ErrorEvent` captured as ".concat(e, " with message `").concat(a.message, "`");
                                if ((0, bi.z)(a)) {
                                    let b = function(a) {
                                        try {
                                            let b = Object.getPrototypeOf(a);
                                            return b ? b.constructor.name : void 0
                                        } catch (a) {}
                                    }(a);
                                    return "Event `".concat(b, "` (type=").concat(a.type, ") captured as ").concat(e)
                                }
                                return "Object captured as ".concat(e, " with keys: ").concat(d)
                            }(b, {
                                isUnhandledRejection: d
                            })
                        }]
                    },
                    extra: h
                };
                if (c) {
                    let b = de(a, c);
                    b.length && (i.exception.values[0].stacktrace = {
                        frames: b
                    })
                }
                return i
            }(a, b, c, e) : (f = di(a, b, c, d), (0, cn.T)(f, "".concat(b), void 0)), (0, cn.o)(f, {
                synthetic: !0
            }), f)
        }

        function di(a, b, c, d) {
            let e = {};
            if (d && c) {
                let d = de(a, c);
                d.length && (e.exception = {
                    values: [{
                        value: b,
                        stacktrace: {
                            frames: d
                        }
                    }]
                }), (0, cn.o)(e, {
                    synthetic: !0
                })
            }
            if ((0, bi.S)(b)) {
                let {
                    __sentry_template_string__: a,
                    __sentry_template_values__: c
                } = b;
                return e.logentry = {
                    message: a,
                    params: c
                }, e
            }
            return e.message = b, e
        }
        class dj extends c1 {
            eventFromException(a, b) {
                var c, d;
                let e;
                return c = this._options.stackParser, d = this._options.attachStacktrace, e = dh(c, a, (null == b ? void 0 : b.syntheticException) || void 0, d), (0, cn.o)(e), e.level = "error", (null == b ? void 0 : b.event_id) && (e.event_id = b.event_id), (0, cM.Y)(e)
            }
            eventFromMessage(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "info",
                    c = arguments.length > 2 ? arguments[2] : void 0;
                return function(a, b) {
                    let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "info",
                        d = arguments.length > 3 ? arguments[3] : void 0,
                        e = arguments.length > 4 ? arguments[4] : void 0,
                        f = di(a, b, (null == d ? void 0 : d.syntheticException) || void 0, e);
                    return f.level = c, (null == d ? void 0 : d.event_id) && (f.event_id = d.event_id), (0, cM.Y)(f)
                }(this._options.stackParser, a, b, c, this._options.attachStacktrace)
            }
            _prepareEvent(a, b, c, d) {
                return a.platform = a.platform || "javascript", super._prepareEvent(a, b, c, d)
            }
            constructor(a) {
                var b, c, d, e;
                let f = (d = a, {
                    release: "string" == typeof __SENTRY_RELEASE__ ? __SENTRY_RELEASE__ : null == (e = br.b.SENTRY_RELEASE) ? void 0 : e.id,
                    sendClientReports: !0,
                    parentSpanIsAlwaysRootSpan: !0,
                    ...d
                });
                cq(f, "browser", ["browser"], br.b.SENTRY_SDK_SOURCE || "npm"), (null == (c = f._metadata) ? void 0 : c.sdk) && (f._metadata.sdk.settings = {
                    infer_ip: f.sendDefaultPii ? "auto" : "never",
                    ...f._metadata.sdk.settings
                }), super(f);
                let {
                    sendDefaultPii: g,
                    sendClientReports: h,
                    enableLogs: i,
                    _experiments: j,
                    enableMetrics: k
                } = this._options, l = null == (b = null != k ? k : null == j ? void 0 : j.enableMetrics) || b;
                br.b.document && (h || i || l) && br.b.document.addEventListener("visibilitychange", () => {
                    "hidden" === br.b.document.visibilityState && (h && this._flushOutcomes(), i && cG(this), l && cI(this))
                }), g && this.on("beforeSendSession", c9)
            }
        }

        function dk(a, b) {
            let c = (0, o.l)(),
                d = (0, o.V)();
            if (!c) return;
            let {
                beforeBreadcrumb: e = null,
                maxBreadcrumbs: f = 100
            } = c.getOptions();
            if (f <= 0) return;
            let g = {
                    timestamp: (0, w.i)(),
                    ...a
                },
                h = e ? (0, r.D)(() => e(g, b)) : g;
            null !== h && (c.emit && c.emit("beforeAddBreadcrumb", h, b), d.addBreadcrumb(h, f))
        }

        function dl(a) {
            if (void 0 !== a) return a >= 400 && a < 500 ? "warning" : a >= 500 ? "error" : void 0
        }

        function dm() {
            if (!ac.document) return;
            let a = Q.bind(null, "dom"),
                b = dn(a, !0);
            ac.document.addEventListener("click", b, !1), ac.document.addEventListener("keypress", b, !1), ["EventTarget", "Node"].forEach(b => {
                var c, d;
                let e = null == (c = ac[b]) ? void 0 : c.prototype;
                (null == e || null == (d = e.hasOwnProperty) ? void 0 : d.call(e, "addEventListener")) && ((0, _.Q)(e, "addEventListener", function(b) {
                    return function(c, d, e) {
                        if ("click" === c || "keypress" == c) try {
                            let d = this.__sentry_instrumentation_handlers__ = this.__sentry_instrumentation_handlers__ || {},
                                f = d[c] = d[c] || {
                                    refCount: 0
                                };
                            if (!f.handler) {
                                let d = dn(a);
                                f.handler = d, b.call(this, c, d, e)
                            }
                            f.refCount++
                        } catch (a) {}
                        return b.call(this, c, d, e)
                    }
                }), (0, _.Q)(e, "removeEventListener", function(a) {
                    return function(b, c, d) {
                        if ("click" === b || "keypress" == b) try {
                            let c = this.__sentry_instrumentation_handlers__ || {},
                                e = c[b];
                            e && (e.refCount--, e.refCount <= 0 && (a.call(this, b, e.handler, d), e.handler = void 0, delete c[b]), 0 === Object.keys(c).length && delete this.__sentry_instrumentation_handlers__)
                        } catch (a) {}
                        return a.call(this, b, c, d)
                    }
                }))
            })
        }

        function dn(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return c => {
                var d;
                if (!c || c._sentryCaptured) return;
                let e = function(a) {
                    try {
                        return a.target
                    } catch (a) {
                        return null
                    }
                }(c);
                if (d = c.type, "keypress" === d && (null == e || !e.tagName || "INPUT" !== e.tagName && "TEXTAREA" !== e.tagName && !e.isContentEditable && 1)) return;
                (0, _.O)(c, "_sentryCaptured", !0), e && !e._sentryId && (0, _.O)(e, "_sentryId", (0, cn.c)());
                let f = "keypress" === c.type ? "input" : c.type;
                ! function(a) {
                    if (a.type !== l) return !1;
                    try {
                        if (!a.target || a.target._sentryId !== m) return !1
                    } catch (a) {}
                    return !0
                }(c) && (a({
                    event: c,
                    name: f,
                    global: b
                }), l = c.type, m = e ? e._sentryId : void 0), clearTimeout(k), k = ac.setTimeout(() => {
                    m = void 0, l = void 0
                }, 1e3)
            }
        }
        let dp = function() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    b = {
                        console: !0,
                        dom: !0,
                        fetch: !0,
                        history: !0,
                        sentry: !0,
                        xhr: !0,
                        ...a
                    };
                return {
                    name: "Breadcrumbs",
                    setup(a) {
                        var c, d, e, f, g, h, i;
                        b.console && ci((c = a, function(a) {
                            if ((0, o.l)() !== c) return;
                            let b = {
                                category: "console",
                                data: {
                                    arguments: a.args,
                                    logger: "console"
                                },
                                level: co(a.level),
                                message: (0, bh.c)(a.args, " ")
                            };
                            if ("assert" === a.level)
                                if (!1 !== a.args[0]) return;
                                else b.message = "Assertion failed: ".concat((0, bh.c)(a.args.slice(1), " ") || "console.assert"), b.data.arguments = a.args.slice(1);
                            dk(b, {
                                input: a.args,
                                level: a.level
                            })
                        })), b.dom && (O("dom", (d = a, e = b.dom, function(a) {
                            let b, c;
                            if ((0, o.l)() !== d) return;
                            let f = "object" == typeof e ? e.serializeAttribute : void 0,
                                g = "object" == typeof e && "number" == typeof e.maxStringLength ? e.maxStringLength : void 0;
                            g && g > 1024 && (bq.f && r.h.warn("`dom.maxStringLength` cannot exceed ".concat(1024, ", but a value of ").concat(g, " was configured. Sentry will use ").concat(1024, " instead.")), g = 1024), "string" == typeof f && (f = [f]);
                            try {
                                var h;
                                let d = a.event,
                                    e = (h = d) && h.target ? d.target : d;
                                b = (0, E.I)(e, {
                                    keyAttrs: f,
                                    maxStringLength: g
                                }), c = (0, E.w)(e)
                            } catch (a) {
                                b = "<unknown>"
                            }
                            if (0 === b.length) return;
                            let i = {
                                category: "ui.".concat(a.name),
                                message: b
                            };
                            c && (i.data = {
                                "ui.component_name": c
                            }), dk(i, {
                                event: a.event,
                                name: a.name,
                                global: a.global
                            })
                        })), P("dom", dm)), b.xhr && bH((f = a, function(a) {
                            if ((0, o.l)() !== f) return;
                            let {
                                startTimestamp: b,
                                endTimestamp: c
                            } = a, d = a.xhr[bG];
                            if (!b || !c || !d) return;
                            let {
                                method: e,
                                url: g,
                                status_code: h,
                                body: i
                            } = d, j = {
                                xhr: a.xhr,
                                input: i,
                                startTimestamp: b,
                                endTimestamp: c
                            }, k = {
                                category: "xhr",
                                data: {
                                    method: e,
                                    url: g,
                                    status_code: h
                                },
                                type: "http",
                                level: dl(h)
                            };
                            f.emit("beforeOutgoingRequestBreadcrumb", k, j), dk(k, j)
                        })), b.fetch && bu((g = a, function(a) {
                            if ((0, o.l)() !== g) return;
                            let {
                                startTimestamp: b,
                                endTimestamp: c
                            } = a;
                            if (c && (!a.fetchData.url.match(/sentry_key/) || "POST" !== a.fetchData.method))
                                if (a.error) {
                                    let d = {
                                            data: a.error,
                                            input: a.args,
                                            startTimestamp: b,
                                            endTimestamp: c
                                        },
                                        e = {
                                            category: "fetch",
                                            data: a.fetchData,
                                            level: "error",
                                            type: "http"
                                        };
                                    g.emit("beforeOutgoingRequestBreadcrumb", e, d), dk(e, d)
                                } else {
                                    let d = a.response,
                                        e = {
                                            ...a.fetchData,
                                            status_code: null == d ? void 0 : d.status
                                        },
                                        f = {
                                            input: a.args,
                                            response: d,
                                            startTimestamp: b,
                                            endTimestamp: c
                                        },
                                        h = {
                                            category: "fetch",
                                            data: e,
                                            type: "http",
                                            level: dl(e.status_code)
                                        };
                                    g.emit("beforeOutgoingRequestBreadcrumb", h, f), dk(h, f)
                                }
                        })), b.history && ad((h = a, function(a) {
                            if ((0, o.l)() !== h) return;
                            let b = a.from,
                                c = a.to,
                                d = H(br.b.location.href),
                                e = b ? H(b) : void 0,
                                f = H(c);
                            (null == e ? void 0 : e.path) || (e = d), d.protocol === f.protocol && d.host === f.host && (c = f.relative), d.protocol === e.protocol && d.host === e.host && (b = e.relative), dk({
                                category: "navigation",
                                data: {
                                    from: b,
                                    to: c
                                }
                            })
                        })), b.sentry && a.on("beforeSendEvent", (i = a, function(a) {
                            (0, o.l)() === i && dk({
                                category: "sentry.".concat("transaction" === a.type ? "transaction" : "event"),
                                event_id: a.event_id,
                                level: a.level,
                                message: (0, cn.N)(a)
                            }, {
                                event: a
                            })
                        }))
                    }
                }
            },
            dq = "EventTarget,Window,Node,ApplicationCache,AudioTrackList,BroadcastChannel,ChannelMergerNode,CryptoOperation,EventSource,FileReader,HTMLUnknownElement,IDBDatabase,IDBRequest,IDBTransaction,KeyOperation,MediaController,MessagePort,ModalWindow,Notification,SVGElementInstance,Screen,SharedWorker,TextTrack,TextTrackCue,TextTrackList,WebSocket,WebSocketWorker,Worker,XMLHttpRequest,XMLHttpRequestEventTarget,XMLHttpRequestUpload".split(","),
            dr = function() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    b = {
                        XMLHttpRequest: !0,
                        eventTarget: !0,
                        requestAnimationFrame: !0,
                        setInterval: !0,
                        setTimeout: !0,
                        unregisterOriginalCallbacks: !1,
                        ...a
                    };
                return {
                    name: "BrowserApiErrors",
                    setupOnce() {
                        b.setTimeout && (0, _.Q)(br.b, "setTimeout", ds), b.setInterval && (0, _.Q)(br.b, "setInterval", ds), b.requestAnimationFrame && (0, _.Q)(br.b, "requestAnimationFrame", dt), b.XMLHttpRequest && "XMLHttpRequest" in br.b && (0, _.Q)(XMLHttpRequest.prototype, "send", du);
                        let a = b.eventTarget;
                        a && (Array.isArray(a) ? a : dq).forEach(a => {
                            var c, d, e, f;
                            let g;
                            c = a, d = b, void((null == (g = null == (e = br.b[c]) ? void 0 : e.prototype) || null == (f = g.hasOwnProperty) ? void 0 : f.call(g, "addEventListener")) && ((0, _.Q)(g, "addEventListener", function(a) {
                                return function(b, e, f) {
                                    var g, h, i, j;
                                    try {
                                        g = e, "function" == typeof g.handleEvent && (e.handleEvent = (0, br.$)(e.handleEvent, {
                                            mechanism: {
                                                data: {
                                                    handler: (0, L.n)(e),
                                                    target: c
                                                },
                                                handled: !1,
                                                type: "auto.browser.browserapierrors.handleEvent"
                                            }
                                        }))
                                    } catch (a) {}
                                    return d.unregisterOriginalCallbacks && (h = this, i = b, j = e, h && "object" == typeof h && "removeEventListener" in h && "function" == typeof h.removeEventListener && h.removeEventListener(i, j)), a.apply(this, [b, (0, br.$)(e, {
                                        mechanism: {
                                            data: {
                                                handler: (0, L.n)(e),
                                                target: c
                                            },
                                            handled: !1,
                                            type: "auto.browser.browserapierrors.addEventListener"
                                        }
                                    }), f])
                                }
                            }), (0, _.Q)(g, "removeEventListener", function(a) {
                                return function(b, c, d) {
                                    try {
                                        let e = c.__sentry_wrapped__;
                                        e && a.call(this, b, e, d)
                                    } catch (a) {}
                                    return a.call(this, b, c, d)
                                }
                            })))
                        })
                    }
                }
            };

        function ds(a) {
            return function() {
                for (var b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                let e = c[0];
                return c[0] = (0, br.$)(e, {
                    mechanism: {
                        handled: !1,
                        type: "auto.browser.browserapierrors.".concat((0, L.n)(a))
                    }
                }), a.apply(this, c)
            }
        }

        function dt(a) {
            return function(b) {
                return a.apply(this, [(0, br.$)(b, {
                    mechanism: {
                        data: {
                            handler: (0, L.n)(a)
                        },
                        handled: !1,
                        type: "auto.browser.browserapierrors.requestAnimationFrame"
                    }
                })])
            }
        }

        function du(a) {
            return function() {
                for (var b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                let e = this;
                return ["onload", "onerror", "onprogress", "onreadystatechange"].forEach(a => {
                    a in e && "function" == typeof e[a] && (0, _.Q)(e, a, function(b) {
                        let c = {
                                mechanism: {
                                    data: {
                                        handler: (0, L.n)(b)
                                    },
                                    handled: !1,
                                    type: "auto.browser.browserapierrors.xhr.".concat(a)
                                }
                            },
                            d = (0, _.R)(b);
                        return d && (c.mechanism.data.handler = (0, L.n)(d)), (0, br.$)(b, c)
                    })
                }), a.apply(this, c)
            }
        }
        let dv = function() {
            var a;
            let b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                c = null != (a = b.lifecycle) ? a : "route";
            return {
                name: "BrowserSession",
                setupOnce() {
                    if (void 0 === br.b.document) {
                        bq.f && r.h.warn("Using the `browserSessionIntegration` in non-browser environments is not supported.");
                        return
                    }(0, bC.M)({
                        ignoreDuration: !0
                    }), (0, bC.L)();
                    let a = (0, o.V)(),
                        b = a.getUser();
                    a.addScopeListener(a => {
                        let c = a.getUser();
                        ((null == b ? void 0 : b.id) !== (null == c ? void 0 : c.id) || (null == b ? void 0 : b.ip_address) !== (null == c ? void 0 : c.ip_address)) && ((0, bC.L)(), b = c)
                    }), "route" === c && ad(a => {
                        let {
                            from: b,
                            to: c
                        } = a;
                        b !== c && ((0, bC.M)({
                            ignoreDuration: !0
                        }), (0, bC.L)())
                    })
                }
            }
        };

        function dw(a, b) {
            var c;
            let d = null != (c = a.attributes) ? c : a.attributes = {};
            Object.entries(b).forEach(a => {
                let [b, c] = a;
                null == c || b in d || (d[b] = c)
            })
        }

        function dx() {
            try {
                let a = br.b.Intl;
                if (!a) return;
                let b = a.DateTimeFormat().resolvedOptions();
                return {
                    locale: b.locale,
                    timezone: b.timeZone,
                    calendar: b.calendar
                }
            } catch (a) {
                return
            }
        }
        a.i(650220);
        let dy = function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                b = {
                    onerror: !0,
                    onunhandledrejection: !0,
                    ...a
                };
            return {
                name: "GlobalHandlers",
                setupOnce() {
                    Error.stackTraceLimit = 50
                },
                setup(a) {
                    var c, d;
                    b.onerror && (c = a, S(a => {
                        let {
                            stackParser: b,
                            attachStacktrace: d
                        } = dA();
                        if ((0, o.l)() !== c || (0, br.d)()) return;
                        let {
                            msg: e,
                            url: f,
                            line: g,
                            column: h,
                            error: i
                        } = a, j = function(a, b, c, d) {
                            let e = a.exception = a.exception || {},
                                f = e.values = e.values || [],
                                g = f[0] = f[0] || {},
                                h = g.stacktrace = g.stacktrace || {},
                                i = h.frames = h.frames || [];
                            if (0 === i.length) {
                                var j;
                                i.push({
                                    colno: d,
                                    lineno: c,
                                    filename: null != (j = function(a) {
                                        if ((0, bi.Z)(a) && 0 !== a.length) return a.startsWith("data:") ? "<".concat(J(a, !1), ">") : a
                                    }(b)) ? j : (0, E.s)(),
                                    function: L.z,
                                    in_app: !0
                                })
                            }
                            return a
                        }(dh(b, i || e, void 0, d, !1), f, g, h);
                        j.level = "error", (0, bC.f)(j, {
                            originalException: i,
                            mechanism: {
                                handled: !1,
                                type: "auto.browser.global_handlers.onerror"
                            }
                        })
                    }), dz("onerror")), b.onunhandledrejection && (d = a, V(a => {
                        var b;
                        let {
                            stackParser: c,
                            attachStacktrace: e
                        } = dA();
                        if ((0, o.l)() !== d || (0, br.d)()) return;
                        let f = function(a) {
                                if ((0, bi.n)(a)) return a;
                                try {
                                    if ("reason" in a) return a.reason;
                                    if ("detail" in a && "reason" in a.detail) return a.detail.reason
                                } catch (a) {}
                                return a
                            }(a),
                            g = (0, bi.n)(f) ? (b = f, {
                                exception: {
                                    values: [{
                                        type: "UnhandledRejection",
                                        value: "Non-Error promise rejection captured with value: ".concat(String(b))
                                    }]
                                }
                            }) : dh(c, f, void 0, e, !0);
                        g.level = "error", (0, bC.f)(g, {
                            originalException: f,
                            mechanism: {
                                handled: !1,
                                type: "auto.browser.global_handlers.onunhandledrejection"
                            }
                        })
                    }), dz("onunhandledrejection"))
                }
            }
        };

        function dz(a) {
            bq.f && r.h.log("Global Handler attached: ".concat(a))
        }

        function dA() {
            let a = (0, o.l)();
            return (null == a ? void 0 : a.getOptions()) || {
                stackParser: () => [],
                attachStacktrace: !1
            }
        }

        function dB(a) {
            return Array.isArray(a.errors)
        }

        function dC(a, b, c) {
            a.mechanism = {
                handled: !0,
                type: "auto.core.linked_errors",
                ...dB(c) && {
                    is_exception_group: !0
                },
                ...a.mechanism,
                exception_id: b
            }
        }

        function dD(a, b, c, d) {
            a.mechanism = {
                handled: !0,
                ...a.mechanism,
                type: "chained",
                source: b,
                exception_id: c,
                parent_id: d
            }
        }
        let dE = function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                b = a.limit || 5,
                c = a.key || "cause";
            return {
                name: "LinkedErrors",
                preprocessEvent(a, d, e) {
                    ! function(a, b, c, d, e, f) {
                        var g;
                        if (!(null == (g = e.exception) ? void 0 : g.values) || !f || !(0, bi.v)(f.originalException, Error)) return;
                        let h = e.exception.values.length > 0 ? e.exception.values[e.exception.values.length - 1] : void 0;
                        h && (e.exception.values = function a(b, c, d, e, f, g, h, i) {
                            if (g.length >= d + 1) return g;
                            let j = [...g];
                            if ((0, bi.v)(e[f], Error)) {
                                dC(h, i, e);
                                let g = b(c, e[f]),
                                    k = j.length;
                                dD(g, f, k, i), j = a(b, c, d, e[f], f, [g, ...j], g, k)
                            }
                            return dB(e) && e.errors.forEach((g, k) => {
                                if ((0, bi.v)(g, Error)) {
                                    dC(h, i, e);
                                    let l = b(c, g),
                                        m = j.length;
                                    dD(l, "errors[".concat(k, "]"), m, i), j = a(b, c, d, g, f, [l, ...j], l, m)
                                }
                            }), j
                        }(a, b, d, f.originalException, c, e.exception.values, h, 0))
                    }(dc, e.getOptions().stackParser, c, b, a, d)
                }
            }
        };

        function dF(a, b, c, d) {
            let e = {
                filename: a,
                function: "<anonymous>" === b ? L.z : b,
                in_app: !0
            };
            return void 0 !== c && (e.lineno = c), void 0 !== d && (e.colno = d), e
        }
        let dG = /^\s*at (\S+?)(?::(\d+))(?::(\d+))\s*$/i,
            dH = /^\s*at (?:(.+?\)(?: \[.+\])?|.*?) ?\((?:address at )?)?(?:async )?((?:<anonymous>|[-a-z]+:|.*bundle|\/)?.*?)(?::(\d+))?(?::(\d+))?\)?\s*$/i,
            dI = /\((\S*)(?::(\d+))(?::(\d+))\)/,
            dJ = /at (.+?) ?\(data:(.+?),/,
            dK = [30, a => {
                let b = a.match(dJ);
                if (b) return {
                    filename: "<data:".concat(b[2], ">"),
                    function: b[1]
                };
                let c = dG.exec(a);
                if (c) {
                    let [, a, b, d] = c;
                    return dF(a, L.z, +b, +d)
                }
                let d = dH.exec(a);
                if (d) {
                    var e;
                    if ((null == (e = d[2]) ? void 0 : e.indexOf("eval")) === 0) {
                        let a = dI.exec(d[2]);
                        a && (d[2] = a[1], d[3] = a[2], d[4] = a[3])
                    }
                    let [a, b] = dP(d[1] || L.z, d[2]);
                    return dF(b, a, d[3] ? +d[3] : void 0, d[4] ? +d[4] : void 0)
                }
            }],
            dL = /^\s*(.*?)(?:\((.*?)\))?(?:^|@)?((?:[-a-z]+)?:\/.*?|\[native code\]|[^@]*(?:bundle|\d+\.js)|\/[\w\-. /=]+)(?::(\d+))?(?::(\d+))?\s*$/i,
            dM = /(\S+) line (\d+)(?: > eval line \d+)* > eval/i,
            dN = [50, a => {
                let b = dL.exec(a);
                if (b) {
                    if (b[3] && b[3].indexOf(" > eval") > -1) {
                        let a = dM.exec(b[3]);
                        a && (b[1] = b[1] || "eval", b[3] = a[1], b[4] = a[2], b[5] = "")
                    }
                    let a = b[3],
                        c = b[1] || L.z;
                    return [c, a] = dP(c, a), dF(a, c, b[4] ? +b[4] : void 0, b[5] ? +b[5] : void 0)
                }
            }],
            dO = (0, L.O)(dK, dN),
            dP = (a, b) => {
                let c = -1 !== a.indexOf("safari-extension"),
                    d = -1 !== a.indexOf("safari-web-extension");
                return c || d ? [-1 !== a.indexOf("@") ? a.split("@")[0] : L.z, c ? "safari-extension:".concat(b) : "safari-web-extension:".concat(b)] : [a, b]
            },
            dQ = {};

        function dR(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : function(a) {
                    let b = dQ[a];
                    if (b) return b;
                    let c = ac[a];
                    if (ab(c)) return dQ[a] = c.bind(ac);
                    let d = ac.document;
                    if (d && "function" == typeof d.createElement) try {
                        let b = d.createElement("iframe");
                        b.hidden = !0, d.head.appendChild(b);
                        let e = b.contentWindow;
                        (null == e ? void 0 : e[a]) && (c = e[a]), d.head.removeChild(b)
                    } catch (b) {
                        ah && r.h.warn("Could not create sandbox iframe for ".concat(a, " check, bailing to window.").concat(a, ": "), b)
                    }
                    return c ? dQ[a] = c.bind(ac) : c
                }("fetch"),
                c = 0,
                d = 0;
            return function(a, b) {
                let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : cP(a.bufferSize || 64),
                    d = {};
                return {
                    send: function(e) {
                        let f = [];
                        if ((0, cF.E)(e, (b, c) => {
                                let e = (0, cF.h)(c);
                                ! function(a, b) {
                                    let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : (0, cQ.D)();
                                    return (a[b] || a.all || 0) > c
                                }(d, e) ? f.push(b): a.recordDroppedEvent("ratelimit_backoff", e)
                            }), 0 === f.length) return Promise.resolve({});
                        let g = (0, cF.H)(e[0], f),
                            h = b => {
                                if ((0, cF.Q)(g, ["client_report"])) {
                                    p.f && r.h.warn("Dropping client report. Will not send outcomes (reason: ".concat(b, ")."));
                                    return
                                }(0, cF.E)(g, (c, d) => {
                                    a.recordDroppedEvent(b, (0, cF.h)(d))
                                })
                            };
                        return c.add(() => b({
                            body: (0, cF.k)(g)
                        }).then(a => (413 === a.statusCode ? (p.f && r.h.error("Sentry responded with status code 413. Envelope was discarded due to exceeding size limits."), h("send_error")) : (p.f && void 0 !== a.statusCode && (a.statusCode < 200 || a.statusCode >= 300) && r.h.warn("Sentry responded with status code ".concat(a.statusCode, " to sent event.")), d = function(a, b) {
                            let {
                                statusCode: c,
                                headers: d
                            } = b, e = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : (0, cQ.D)(), f = {
                                ...a
                            }, g = null == d ? void 0 : d["x-sentry-rate-limits"], h = null == d ? void 0 : d["retry-after"];
                            if (g)
                                for (let a of g.trim().split(",")) {
                                    let [b, c, , , d] = a.split(":", 5), g = parseInt(b, 10), h = (isNaN(g) ? 60 : g) * 1e3;
                                    if (c)
                                        for (let a of c.split(";")) "metric_bucket" === a ? (!d || d.split(";").includes("custom")) && (f[a] = e + h) : f[a] = e + h;
                                    else f.all = e + h
                                } else h ? f.all = e + function(a) {
                                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : (0, cQ.D)(),
                                        c = parseInt("".concat(a), 10);
                                    if (!isNaN(c)) return 1e3 * c;
                                    let d = Date.parse("".concat(a));
                                    return isNaN(d) ? 6e4 : d - b
                                }(h, e) : 429 === c && (f.all = e + 6e4);
                            return f
                        }(d, a)), a), a => {
                            throw h("network_error"), p.f && r.h.error("Encountered error running transport request:", a), a
                        })).then(a => a, a => {
                            if (a === cO) return p.f && r.h.error("Skipped sending event because buffer is full."), h("queue_overflow"), Promise.resolve({});
                            throw a
                        })
                    },
                    flush: a => c.drain(a)
                }
            }(a, async function(e) {
                let f = e.body.length;
                c += f, d++;
                let g = {
                    body: e.body,
                    method: "POST",
                    referrerPolicy: "strict-origin",
                    headers: a.headers,
                    keepalive: c <= 6e4 && d < 15,
                    ...a.fetchOptions
                };
                try {
                    let c = await b(a.url, g);
                    return {
                        statusCode: c.status,
                        headers: {
                            "x-sentry-rate-limits": c.headers.get("X-Sentry-Rate-Limits"),
                            "retry-after": c.headers.get("Retry-After")
                        }
                    }
                } catch (a) {
                    throw dQ.fetch = void 0, a
                } finally {
                    c -= f, d--
                }
            }, cP(a.bufferSize || 40))
        }

        function dS(a) {
            let b;
            return [cu(), {
                name: "FunctionToString",
                setupOnce() {
                    j = Function.prototype.toString;
                    try {
                        Function.prototype.toString = function() {
                            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                            let d = (0, _.R)(this),
                                e = cx.has((0, o.l)()) && void 0 !== d ? d : this;
                            return j.apply(e, b)
                        }
                    } catch (a) {}
                },
                setup(a) {
                    cx.set(a, !0)
                }
            }, {
                name: "ConversationId",
                setup(a) {
                    a.on("spanStart", a => {
                        let b = (0, o.d)().getScopeData(),
                            c = (0, o.V)().getScopeData(),
                            d = b.conversationId || c.conversationId;
                        if (d) {
                            let {
                                op: b,
                                data: c,
                                description: e
                            } = (0, v.l)(a);
                            if (!(null == b ? void 0 : b.startsWith("gen_ai.")) && !c["ai.operationId"] && !(null == e ? void 0 : e.startsWith("ai."))) return;
                            a.setAttribute(q.E, d)
                        }
                    })
                }
            }, dr(), dp(), dy(), dE(), {
                name: "Dedupe",
                processEvent(a) {
                    if (a.type) return a;
                    try {
                        var c, d, e, f, g, h;
                        let i, j, k, l;
                        if (c = a, (d = b) && (e = c, f = d, i = e.message, j = f.message, (i || j) && (!i || j) && (i || !j) && i === j && cz(e, f) && cy(e, f) && 1 || (g = c, h = d, k = cA(h), l = cA(g), k && l && k.type === l.type && k.value === l.value && cz(g, h) && cy(g, h)))) return p.f && r.h.warn("Event dropped due to being a duplicate of previously captured event."), null
                    } catch (a) {}
                    return b = a
                }
            }, {
                name: "HttpContext",
                preprocessEvent(a) {
                    var b;
                    if (!br.b.navigator && !br.b.location && !br.b.document) return;
                    let c = (0, br.J)(),
                        d = {
                            ...c.headers,
                            ...null == (b = a.request) ? void 0 : b.headers
                        };
                    a.request = {
                        ...c,
                        ...a.request,
                        headers: d
                    }
                },
                processSegmentSpan(a) {
                    if (!br.b.navigator && !br.b.location && !br.b.document) return;
                    let b = (0, br.J)();
                    dw(a, {
                        "url.full": b.url || void 0,
                        "http.request.header.user_agent": b.headers["User-Agent"],
                        "http.request.header.referer": b.headers.Referer
                    })
                }
            }, {
                name: "CultureContext",
                preprocessEvent(a) {
                    let b = dx();
                    if (b) {
                        var c;
                        a.contexts = {
                            ...a.contexts,
                            culture: {
                                ...b,
                                ...null == (c = a.contexts) ? void 0 : c.culture
                            }
                        }
                    }
                },
                processSegmentSpan(a) {
                    let b = dx();
                    b && dw(a, {
                        "culture.locale": b.locale,
                        "culture.timezone": b.timezone,
                        "culture.calendar": b.calendar
                    })
                }
            }, dv()]
        }
        var dT = a.i(643766);
        let dU = /^(\S+:\\|\/?)([\s\S]*?)((?:\.{1,2}|[^/\\]+?|)(\.[^./\\]*|))(?:[/\\]*)$/;

        function dV() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            let d = "",
                e = !1;
            for (let a = b.length - 1; a >= -1 && !e; a--) {
                let c = a >= 0 ? b[a] : "/";
                c && (d = "".concat(c, "/").concat(d), e = "/" === c.charAt(0))
            }
            return d = (function(a, b) {
                let c = 0;
                for (let b = a.length - 1; b >= 0; b--) {
                    let d = a[b];
                    "." === d ? a.splice(b, 1) : ".." === d ? (a.splice(b, 1), c++) : c && (a.splice(b, 1), c--)
                }
                if (b)
                    for (; c--;) a.unshift("..");
                return a
            })(d.split("/").filter(a => !!a), !e).join("/"), (e ? "/" : "") + d || "."
        }

        function dW(a) {
            let b = 0;
            for (; b < a.length && "" === a[b]; b++);
            let c = a.length - 1;
            for (; c >= 0 && "" === a[c]; c--);
            return b > c ? [] : a.slice(b, c - b + 1)
        }
        let dX = function() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    b = a.root,
                    c = a.prefix || "app:///",
                    d = "window" in K.f && !!K.f.window,
                    e = a.iteratee || function(a) {
                        let {
                            isBrowser: b,
                            root: c,
                            prefix: d
                        } = a;
                        return a => {
                            if (!a.filename) return a;
                            let e = /^[a-zA-Z]:\\/.test(a.filename) || a.filename.includes("\\") && !a.filename.includes("/"),
                                f = /^\//.test(a.filename);
                            if (b) {
                                if (c) {
                                    let b = a.filename;
                                    0 === b.indexOf(c) && (a.filename = b.replace(c, d))
                                }
                            } else if (e || f) {
                                let b, f, g = e ? a.filename.replace(/^[a-zA-Z]:/, "").replace(/\\/g, "/") : a.filename,
                                    h = c ? function(a, b) {
                                        a = dV(a).slice(1), b = dV(b).slice(1);
                                        let c = dW(a.split("/")),
                                            d = dW(b.split("/")),
                                            e = Math.min(c.length, d.length),
                                            f = e;
                                        for (let a = 0; a < e; a++)
                                            if (c[a] !== d[a]) {
                                                f = a;
                                                break
                                            } let g = [];
                                        for (let a = f; a < c.length; a++) g.push("..");
                                        return (g = g.concat(d.slice(f))).join("/")
                                    }(c, g) : (b = g.length > 1024 ? "<truncated>".concat(g.slice(-1024)) : g, (f = dU.exec(b)) ? f.slice(1) : [])[2] || "";
                                a.filename = "".concat(d).concat(h)
                            }
                            return a
                        }
                    }({
                        isBrowser: d,
                        root: b,
                        prefix: c
                    });
                return {
                    name: "RewriteFrames",
                    processEvent(a) {
                        let b = a;
                        return a.exception && Array.isArray(a.exception.values) && (b = function(a) {
                            try {
                                return {
                                    ...a,
                                    exception: {
                                        ...a.exception,
                                        values: a.exception.values.map(a => {
                                            var b, c;
                                            return {
                                                ...a,
                                                ...a.stacktrace && {
                                                    stacktrace: {
                                                        ...b = a.stacktrace,
                                                        frames: null == b || null == (c = b.frames) ? void 0 : c.map(a => e(a))
                                                    }
                                                }
                                            }
                                        })
                                    }
                                }
                            } catch (b) {
                                return a
                            }
                        }(b)), b
                    }
                }
            },
            dY = new class {
                get size() {
                    return this._cache.size
                }
                get(a) {
                    let b = this._cache.get(a);
                    if (void 0 !== b) return this._cache.delete(a), this._cache.set(a, b), b
                }
                set(a, b) {
                    if (this._cache.size >= this._maxSize) {
                        let a = this._cache.keys().next().value;
                        this._cache.delete(a)
                    }
                    this._cache.set(a, b)
                }
                remove(a) {
                    let b = this._cache.get(a);
                    return b && this._cache.delete(a), b
                }
                clear() {
                    this._cache.clear()
                }
                keys() {
                    return Array.from(this._cache.keys())
                }
                values() {
                    let a = [];
                    return this._cache.forEach(b => a.push(b)), a
                }
                constructor(a) {
                    this._maxSize = a, this._cache = new Map
                }
            }(100),
            dZ = K.f,
            d$ = !1,
            d_ = K.f,
            d0 = "flag.evaluation.",
            d1 = () => ({
                name: "FeatureFlags",
                processEvent: (a, b, c) => (function(a) {
                    if (a.type) return a;
                    let b = (0, o.d)().getScopeData().contexts.flags,
                        c = b ? b.values : [];
                    return c.length && (void 0 === a.contexts && (a.contexts = {}), a.contexts.flags = {
                        values: [...c]
                    }), a
                })(a),
                addFeatureFlag(a, b) {
                    ! function(a, b) {
                        let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 100,
                            d = (0, o.d)().getScopeData().contexts;
                        d.flags || (d.flags = {
                                values: []
                            }),
                            function(a, b, c, d) {
                                if ("boolean" != typeof c) return;
                                if (a.length > d) {
                                    p.f && r.h.error("[Feature Flags] insertToFlagBuffer called on a buffer larger than maxSize=".concat(d));
                                    return
                                }
                                let e = a.findIndex(a => a.flag === b); - 1 !== e && a.splice(e, 1), a.length === d && a.shift(), a.push({
                                    flag: b,
                                    result: c
                                })
                            }(d.flags.values, a, b, c)
                    }(a, b),
                    function(a, b) {
                        let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 10;
                        if ("boolean" != typeof b) return;
                        let d = (0, v.j)();
                        if (!d) return;
                        let e = (0, v.l)(d).data;
                        "".concat(d0).concat(a) in e ? d.setAttribute("".concat(d0).concat(a), b) : Object.keys(e).filter(a => a.startsWith(d0)).length < c && d.setAttribute("".concat(d0).concat(a), b)
                    }(a, b)
                }
            }),
            d2 = ["roblox.com", "sitetest1.robloxlabs.com", "sitetest2.robloxlabs.com", "sitetest3.robloxlabs.com", "robloxdev.cn"];
        globalThis._sentryRouteManifest = '{"isrRoutes":[],"dynamicRoutes":[],"staticRoutes":[]}', globalThis._sentryNextJsVersion = "16.5.0",
            function(a) {
                let {
                    ignoreErrors: b = [],
                    integrations: c = [],
                    ...d
                } = a;
                ! function(a) {
                    let b, c, d, e, f;
                    d$ && (0, r.D)(() => {
                        console.warn("[@sentry/nextjs] You are calling `Sentry.init()` more than once on the client. This can happen if you have both a `sentry.client.config.ts` and a `instrumentation-client.ts` file with `Sentry.init()` calls. It is recommended to call `Sentry.init()` once in `instrumentation-client.ts`.")
                    }), d$ = !0, !bY && a.debug && (0, r.D)(() => {
                        console.warn("[@sentry/nextjs] You have enabled `debug: true`, but Sentry debug logging was removed from your bundle (likely via `withSentryConfig({ disableLogger: true })` / `webpack.treeshake.removeDebugLogging: true`). Set that option to `false` to see Sentry debug output.")
                    }), ("u" < typeof __SENTRY_TRACING__ || __SENTRY_TRACING__) && function() {
                        br.b.document && function(a) {
                            let b = b4(a) || a,
                                c = dY.get(b);
                            if (void 0 !== c) return c;
                            let d = b3();
                            if (!(null == d ? void 0 : d.isrRoutes) || !Array.isArray(d.isrRoutes) || 0 === d.isrRoutes.length) return dY.set(b, !1), !1;
                            let e = d.isrRoutes.includes(b);
                            return dY.set(b, e), e
                        }(br.b.location.pathname) && (a("sentry-trace"), a("baggage"));

                        function a(a) {
                            try {
                                let b = br.b.document.querySelector('meta[name="'.concat(a, '"]'));
                                b && b.remove()
                            } catch (a) {}
                        }
                    }();
                    let g = {
                        environment: a.environment || af.default.env.SENTRY_ENVIRONMENT || ((b = af.default.env.NEXT_PUBLIC_VERCEL_ENV) ? "vercel-".concat(b) : void 0) || "production",
                        defaultIntegrations: (d = dS(a), ("u" < typeof __SENTRY_TRACING__ || __SENTRY_TRACING__) && d.push(cg()), e = af.default.env._sentryBasePath || d_._sentryBasePath, f = "true" === af.default.env._experimentalThirdPartyOriginStackFrames || "true" === d_._experimentalThirdPartyOriginStackFrames, d.push((a => {
                            let {
                                assetPrefix: b,
                                basePath: c,
                                rewriteFramesAssetPrefixPath: d,
                                experimentalThirdPartyOriginStackFrames: e
                            } = a;
                            return {
                                ...dX({
                                    iteratee: a => {
                                        var f, g, h, i, j, k, l, m;
                                        if (e) {
                                            let d = "u" > typeof window && window.location ? window.location.origin : "";
                                            if ((null == (f = a.filename) ? void 0 : f.startsWith(d)) && !a.filename.endsWith(".js")) return a;
                                            if (b)(null == (g = a.filename) ? void 0 : g.startsWith(b)) && (a.filename = a.filename.replace(b, "app://"));
                                            else if (c) try {
                                                let {
                                                    origin: b
                                                } = new URL(a.filename);
                                                b === d && (a.filename = null == (h = a.filename) ? void 0 : h.replace(b, "app://").replace(c, ""))
                                            } catch (a) {}
                                        } else try {
                                            let {
                                                origin: b
                                            } = new URL(a.filename);
                                            a.filename = null == (i = a.filename) ? void 0 : i.replace(b, "app://").replace(d, "")
                                        } catch (a) {}
                                        return e ? ((null == (j = a.filename) ? void 0 : j.includes("/_next")) && (a.filename = decodeURI(a.filename)), (null == (k = a.filename) ? void 0 : k.match(/\/_next\/static\/chunks\/(main-|main-app-|polyfills-|webpack-|framework-|framework\.)[0-9a-f]+\.js$/)) && (a.in_app = !1)) : ((null == (l = a.filename) ? void 0 : l.startsWith("app:///_next")) && (a.filename = decodeURI(a.filename)), (null == (m = a.filename) ? void 0 : m.match(/^app:\/\/\/_next\/static\/chunks\/(main-|main-app-|polyfills-|webpack-|framework-|framework\.)[0-9a-f]+\.js$/)) && (a.in_app = !1)), a
                                    }
                                }),
                                name: "NextjsClientStackFrameNormalization"
                            }
                        })({
                            assetPrefix: "https://assets.create.roblox.com/45e1ab70355e5af7586c4345e08420c00d499fa3",
                            basePath: e,
                            rewriteFramesAssetPrefixPath: "/45e1ab70355e5af7586c4345e08420c00d499fa3",
                            experimentalThirdPartyOriginStackFrames: f
                        })), d),
                        release: "Hub-45e1ab70355e5af7586c4345e08420c00d499fa3",
                        ...a
                    };
                    ! function(a) {
                        let b = af.default.env._sentryRewritesTunnelPath || dZ._sentryRewritesTunnelPath;
                        if (b && a.dsn) {
                            let c = (0, cE.o)(a.dsn);
                            if (!c) return;
                            let d = c.host.match(/^o(\d+)\.ingest(?:\.([a-z]{2}))?\.sentry\.io$/);
                            if (d) {
                                let e = d[1],
                                    f = d[2],
                                    g = "".concat(b, "?o=").concat(e, "&p=").concat(c.projectId);
                                f && (g += "&r=".concat(f)), a.tunnel = g, bY && r.h.log('Tunneling events to "'.concat(g, '"'))
                            } else bY && r.h.warn("Provided DSN is not a Sentry SaaS DSN. Will not tunnel events.")
                        }
                    }(g), cq(g, "nextjs", ["nextjs", "react"]), g.ignoreSpans = [...g.ignoreSpans || [], /^\/404$/, new RegExp("^".concat(b6, "$"))], cq(c = {
                            ...g
                        }, "react"), (0, bC.g)("react", {
                            version: dT.version
                        }),
                        function() {
                            var a;
                            let b, c = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                                d = !c.skipBrowserExtensionCheck && !! function() {
                                    var a;
                                    if (void 0 === br.b.window) return !1;
                                    let b = br.b;
                                    if (b.nw) return !1;
                                    let c = b.chrome || b.browser;
                                    if (!(null == c || null == (a = c.runtime) ? void 0 : a.id)) return !1;
                                    let d = (0, E.s)();
                                    return !(br.b === br.b.top && /^(?:chrome-extension|moz-extension|ms-browser-extension|safari-web-extension):\/\//.test(d))
                                }() && (bq.f && (0, r.D)(() => {
                                    console.error("[Sentry] You cannot use Sentry.init() in a browser extension, see: https://docs.sentry.io/platforms/javascript/best-practices/browser-extensions/")
                                }), !0),
                                e = null == c.defaultIntegrations ? dS() : c.defaultIntegrations,
                                f = {
                                    ...c,
                                    enabled: !d && c.enabled,
                                    stackParser: (0, L.E)(c.stackParser || dO),
                                    integrations: function(a) {
                                        let b, c, d = a.defaultIntegrations || [],
                                            e = a.integrations;
                                        if (d.forEach(a => {
                                                a.isDefaultInstance = !0
                                            }), Array.isArray(e)) b = [...d, ...e];
                                        else if ("function" == typeof e) {
                                            let a = e(d);
                                            b = Array.isArray(a) ? a : [a]
                                        } else b = d;
                                        return c = {}, b.forEach(a => {
                                            let {
                                                name: b
                                            } = a, d = c[b];
                                            d && !d.isDefaultInstance && a.isDefaultInstance || (c[b] = a)
                                        }), Object.values(c)
                                    }({
                                        integrations: c.integrations,
                                        defaultIntegrations: e
                                    }),
                                    transport: c.transport || dR
                                };
                            !0 === f.debug && (p.f ? r.h.enable() : (0, r.D)(() => {
                                console.warn("[Sentry] Cannot initialize SDK with `debug` option using a non-debug bundle.")
                            })), (0, o.d)().update(f.initialScope), a = b = new dj(f), (0, o.d)().setClient(a), b.init()
                        }(c);
                    let h = (a, b) => {
                        var c, d, e, f;
                        return (f = null == b ? void 0 : b.originalException, (0, bi.b)(f) && "string" == typeof f.digest && f.digest.startsWith("NEXT_REDIRECT;") || (null == (e = a.exception) || null == (d = e.values) || null == (c = d[0]) ? void 0 : c.value) === "NEXT_REDIRECT") ? null : a
                    };
                    h.id = "NextRedirectErrorFilter", (0, bC.A)(h);
                    try {
                        (0, o.J)().setTag("turbopack", !0)
                    } catch (a) {}
                }({
                    sampleRate: .5,
                    sendDefaultPii: !0,
                    ...d,
                    integrations: Array.isArray(c) ? [...c, d1()] : a => [...c(a), d1()],
                    denyUrls: [/extensions\//i, /^chrome(-extensions?)?:\/\//i],
                    ignoreErrors: [...b, "window.Roblox.Hybrid", "route change was aborted", "Refused to evaluate a string as JavaScript because 'unsafe-eval' is not an allowed source of script in the following Content Security Policy directive:", "Blocking route change for unsaved changes", "Failed to execute 'querySelectorAll' on 'Document': 'div:has(> iframe[id='198230182308109283091823098102938908128390'])' is not a valid selector.", "Failed to execute 'send' on 'XMLHttpRequest': Failed to load 'https://searchaggr-dra.dt.dbankcloud.com/search/api/v1/webtranslation_detect'.", "Invariant: attempted to hard navigate to the same URL", "Failed to fetch", "Load failed", "انتهت مهلة الطلب", "cancelado", "cancelled", "مُلغى", "Can't find variable: msDiscoverChatAvailable", /Refused to create a WebAssembly object/, /^\[object \w+\]$/],
                    beforeSend: (a, b) => {
                        var c, d, e, f, g;
                        let [h] = null != (c = null == (e = a.exception) ? void 0 : e.values) ? c : [], {
                            frames: i
                        } = null != (d = null == h ? void 0 : h.stacktrace) ? d : {};
                        if ((null == i ? void 0 : i.every(a => !a.filename || "<anonymous>" === a.filename || "[native code]" === a.filename)) || (null == i ? void 0 : i.every(a => !a.filename || !a.filename.endsWith(".js") || a.filename.startsWith("./node_modules/@sentry/browser")))) return null;
                        let j = b.originalException;
                        if ("u" > typeof HTMLScriptElement && j instanceof Event && "error" === j.type && j.target instanceof HTMLScriptElement && j.target.getAttribute("src")) try {
                            let b = new URL(j.target.src);
                            ("https:" === b.protocol || "http:" === b.protocol) && (a.contexts = {
                                ...a.contexts,
                                script_load_error: {
                                    ...null == (f = a.contexts) ? void 0 : f.script_load_error,
                                    src: "".concat(b.origin).concat(b.pathname)
                                }
                            })
                        } catch (a) {}
                        if (function(a) {
                                if ("object" != typeof a || null === a || !("name" in a) || "ResponseError" !== a.name || !("response" in a)) return !1;
                                let {
                                    response: b
                                } = a;
                                return "object" == typeof b && null !== b && "url" in b && "string" == typeof b.url
                            }(j)) {
                            let b = null == (g = j.response) ? void 0 : g.status;
                            if (401 === b || 403 === b || 404 === b) return null;
                            let c = function(a) {
                                let b;
                                try {
                                    b = new URL(a)
                                } catch (a) {
                                    return null
                                }
                                let {
                                    hostname: c,
                                    pathname: d
                                } = b;
                                if (!d2.some(a => c === a || c.endsWith(".".concat(a)))) return null;
                                if (c.startsWith("apis.")) return d.split("/")[1] || null;
                                let e = d2.find(a => c.endsWith(".".concat(a)));
                                return e && c.slice(0, -(e.length + 1)).split(".")[0] || null
                            }(j.response.url);
                            null !== c && (a.fingerprint = ["{{ default }}", c])
                        }
                        return a
                    }
                })
            }({
                environment: "production",
                enabled: !0,
                release: "Hub-45e1ab70355e5af7586c4345e08420c00d499fa3",
                dsn: "https://2c039001a72b4824851c1b3f71ce1f8f@o293668.ingest.sentry.io/5337301",
                allowUrls: [/https?:\/\/create\.roblox\.com/, /https?:\/\/create\.sitetest1\.robloxlabs\.com/, /https?:\/\/assets\.create\.roblox\.com/, /https?:\/\/assets\.create\.sitetest1\.robloxlabs\.com/],
                ...{
                    integrations: [cg({
                        instrumentNavigation: !0,
                        instrumentPageLoad: !0
                    }), function() {
                        var a;
                        let b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                            c = b.levels || r.u,
                            d = null == (a = b.handled) || a;
                        return {
                            name: "CaptureConsole",
                            setup(a) {
                                "console" in K.f && ci(b => {
                                    var e, f, g;
                                    let h, i, j, {
                                        args: k,
                                        level: l
                                    } = b;
                                    (0, o.l)() === a && c.includes(l) && (e = k, f = l, g = d, h = co(f), i = Error(), j = {
                                        level: co(f),
                                        extra: {
                                            arguments: e
                                        }
                                    }, (0, o.h)(a => {
                                        if (a.addEventProcessor(a => (a.logger = "console", (0, cn.o)(a, {
                                                handled: g,
                                                type: "auto.core.capture_console"
                                            }), a)), "assert" === f) {
                                            if (!e[0]) {
                                                let b = "Assertion failed: ".concat((0, bh.c)(e.slice(1), " ") || "console.assert");
                                                a.setExtra("arguments", e.slice(1)), a.captureMessage(b, h, {
                                                    captureContext: j,
                                                    syntheticException: i
                                                })
                                            }
                                            return
                                        }
                                        let b = e.find(a => a instanceof Error);
                                        if (b) return void(0, bC.y)(b, j);
                                        let c = (0, bh.c)(e, " ");
                                        a.captureMessage(c, h, {
                                            captureContext: j,
                                            syntheticException: i
                                        })
                                    }))
                                })
                            }
                        }
                    }({
                        levels: ["error"]
                    })],
                    tracesSampler: a => {
                        var b;
                        return void 0 !== a.parentSampled ? a.parentSampled : +(null != (b = a.attributes) && !!b.sentryTracingEnabled)
                    }
                }
            }), a.s([], 171908)
    }]
})(), 946753, (a, b, c) => {
    "trimStart" in String.prototype || (String.prototype.trimStart = String.prototype.trimLeft), "trimEnd" in String.prototype || (String.prototype.trimEnd = String.prototype.trimRight), "description" in Symbol.prototype || Object.defineProperty(Symbol.prototype, "description", {
        configurable: !0,
        get: function() {
            var a = /\((.*)\)/.exec(this.toString());
            return a ? a[1] : void 0
        }
    }), Array.prototype.flat || (Array.prototype.flat = function(a, b) {
        return b = this.concat.apply([], this), a > 1 && b.some(Array.isArray) ? b.flat(a - 1) : b
    }, Array.prototype.flatMap = function(a, b) {
        return this.map(a, b).flat()
    }), Promise.prototype.finally || (Promise.prototype.finally = function(a) {
        if ("function" != typeof a) return this.then(a, a);
        var b = this.constructor || Promise;
        return this.then(function(c) {
            return b.resolve(a()).then(function() {
                return c
            })
        }, function(c) {
            return b.resolve(a()).then(function() {
                throw c
            })
        })
    }), Object.fromEntries || (Object.fromEntries = function(a) {
        return Array.from(a).reduce(function(a, b) {
            return a[b[0]] = b[1], a
        }, {})
    }), Array.prototype.at || (Array.prototype.at = function(a) {
        var b = Math.trunc(a) || 0;
        if (b < 0 && (b += this.length), !(b < 0 || b >= this.length)) return this[b]
    }), Object.hasOwn || (Object.hasOwn = function(a, b) {
        if (null == a) throw TypeError("Cannot convert undefined or null to object");
        return Object.prototype.hasOwnProperty.call(Object(a), b)
    }), "canParse" in URL || (URL.canParse = function(a, b) {
        try {
            return new URL(a, b), !0
        } catch (a) {
            return !1
        }
    })
}]);

//# debugId=243a4c7e-5453-17b3-100e-9057bf0389f2
//# sourceMappingURL=3x32t3sf_chjg.js.map