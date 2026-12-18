;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "83a3556b-9535-7b29-6314-ce060f558ba2")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 526005, e => {
    "use strict";
    var t, r, a, n, i, o, l = e.i(371847),
        s = e.i(376054),
        u = e.i(136927),
        c = e.i(550475),
        d = e.i(42297),
        h = e.i(474754),
        m = e.i(51449),
        p = e.i(259864),
        g = e.i(578889),
        f = e.i(766271),
        b = (t = new WeakMap, r = new WeakMap, a = new WeakMap, n = new WeakMap, i = new WeakSet, o = new WeakSet, class extends g.Subscribable {
            bindMethods() {
                this.mutate = this.mutate.bind(this), this.reset = this.reset.bind(this)
            }
            setOptions(e) {
                let r = this.options;
                this.options = (0, s._)(this, t).defaultMutationOptions(e), (0, f.shallowEqualObjects)(this.options, r) || (0, s._)(this, t).getMutationCache().notify({
                    type: "observerOptionsUpdated",
                    mutation: (0, s._)(this, a),
                    observer: this
                }), r?.mutationKey && this.options.mutationKey && (0, f.hashKey)(r.mutationKey) !== (0, f.hashKey)(this.options.mutationKey) ? this.reset() : (0, s._)(this, a)?.state.status === "pending" && (0, s._)(this, a).setOptions(this.options)
            }
            onUnsubscribe() {
                this.hasListeners() || (0, s._)(this, a)?.removeObserver(this)
            }
            onMutationUpdate(e) {
                (0, d._)(this, i, y).call(this), (0, d._)(this, o, v).call(this, e)
            }
            getCurrentResult() {
                return (0, s._)(this, r)
            }
            reset() {
                (0, s._)(this, a)?.removeObserver(this), (0, c._)(this, a, void 0), (0, d._)(this, i, y).call(this), (0, d._)(this, o, v).call(this)
            }
            mutate(e, r) {
                return (0, c._)(this, n, r), (0, s._)(this, a)?.removeObserver(this), (0, c._)(this, a, (0, s._)(this, t).getMutationCache().build((0, s._)(this, t), this.options)), (0, s._)(this, a).addObserver(this), (0, s._)(this, a).execute(e)
            }
            constructor(e, l) {
                super(), (0, h._)(this, i), (0, h._)(this, o), (0, u._)(this, t, {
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
                }), (0, c._)(this, t, e), this.setOptions(l), this.bindMethods(), (0, d._)(this, i, y).call(this)
            }
        });

    function y() {
        let e = (0, s._)(this, a)?.state ?? (0, m.getDefaultState)();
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

    function v(e) {
        p.notifyManager.batch(() => {
            if ((0, s._)(this, n) && this.hasListeners()) {
                let a = (0, s._)(this, r).variables,
                    i = (0, s._)(this, r).context,
                    o = {
                        client: (0, s._)(this, t),
                        meta: this.options.meta,
                        mutationKey: this.options.mutationKey
                    };
                if (e?.type === "success") {
                    try {
                        (0, s._)(this, n).onSuccess?.(e.data, a, i, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        (0, s._)(this, n).onSettled?.(e.data, null, a, i, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                } else if (e?.type === "error") {
                    try {
                        (0, s._)(this, n).onError?.(e.error, a, i, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        (0, s._)(this, n).onSettled?.(void 0, e.error, a, i, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                }
            }
            this.listeners.forEach(e => {
                e((0, s._)(this, r))
            })
        })
    }
    var w = e.i(391855);
    e.s(["useMutation", 0, function(e, t) {
        let r = (0, w.useQueryClient)(t),
            [a] = l.useState(() => new b(r, e));
        l.useEffect(() => {
            a.setOptions(e)
        }, [a, e]);
        let n = l.useSyncExternalStore(l.useCallback(e => a.subscribe(p.notifyManager.batchCalls(e)), [a]), () => a.getCurrentResult(), () => a.getCurrentResult()),
            i = l.useCallback((e, t) => {
                a.mutate(e, t).catch(f.noop)
            }, [a]);
        if (n.error && (0, f.shouldThrowError)(a.options.throwOnError, [n.error])) throw n.error;
        return {
            ...n,
            mutate: i,
            mutateAsync: n.mutate
        }
    }], 526005)
}, 547167, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    let a = ["[&::after]:[content:'']", "[&::after]:absolute", "[&::after]:inset-[0]", "[&::after]:[background:linear-gradient(90deg,var(--color-extended-white-0)_0%,var(--color-extended-white-20)_50%,var(--color-extended-white-0)_100%)]", "[&::after]:[animation:foundation-web-skeleton-shimmer_1.5s_linear_infinite]", "motion-reduce:[&::after]:[content:none]"],
        n = (0, r.forwardRef)((e, n) => {
            let {
                className: i,
                style: o,
                variant: l = "Rectangle",
                isAnimated: s = !0,
                width: u,
                height: c,
                ...d
            } = e, h = "Text" === l, m = "Circle" === l, p = {};
            return h ? (p.height = c ?? "1em", p.width = u ?? "100%") : (void 0 !== u && (p.width = u), void 0 !== c && (p.height = c)), r.default.createElement("div", {
                ref: n,
                "aria-hidden": "true",
                "data-variant": l,
                ...d,
                className: (0, t.default)("relative clip block bg-[var(--color-common-shimmer)]", h && "radius-xsmall", m && "radius-circle", !h && !m && "radius-small", s && a, i),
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
    let l = [],
        s = !1,
        u = () => {
            if (s = !1, 0 === l.length) return;
            let e = l;
            l = [];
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
        l.push({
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
                l = (((0, n.parseInt)(r ?? "") ?? 0) * 3600 + ((0, n.parseInt)(a ?? "") ?? 0) * 60 + ((0, n.parseInt)(i ?? "") ?? 0)) * 1e3;
            return {
                batchSize: t ?? 100,
                waitMs: 0 === l ? 1e3 : l
            }
        })();
        l.length >= a ? u() : s || (s = !0, setTimeout(u, c))
    }, "metricThumbnailType", 0, e => `${"AvatarHeadShot"===e?"AvatarHeadshot":e}_2d`, "shouldSampleMeasurement", 0, () => {
        let e = o.document?.getElementsByName("thumbnail-meta-data")[0],
            t = void 0 === e ? 10 : (0, n.parseInt)(e.dataset.thumbnailMetricsSampleSize ?? "");
        return null !== t && Math.floor(100 * Math.random()) <= t
    }])
}, 86680, e => {
    "use strict";
    let t = Error("thumbnail pending");
    e.s(["THUMBNAIL_PENDING", 0, t, "retryPendingThumbnail", 0, (e, r) => r === t && e < 5])
}, 639877, e => {
    "use strict";
    e.s(["resolveIncludeBackground", 0, (e, t) => t ?? e?.toLowerCase() === "avatarheadshot"])
}, 473273, e => {
    "use strict";
    let t;
    e.i(350223);
    var r = e.i(874296),
        a = e.i(245837),
        n = e.i(646424),
        i = e.i(357355),
        o = e.i(734899),
        l = e.i(587541);
    let s = "150x150",
        u = "webp",
        c = e => `${e.type}:${e.targetId}:${e.size??s}:${e.format??u}:${e.version??""}:${e.headShape??""}:${e.includeBackground?"bg":""}:${e.includeProfileFrame?"frame":""}`,
        d = r.object({
            data: r.array(r.object({
                requestId: r.string(),
                state: r.literal(["Completed", "Pending", "Blocked", "Error", "InReview"]),
                imageUrl: r.nullish(r.string())
            }))
        }),
        h = async e => {
            var t, r;
            let i, o = l.Url.parse(a.default.thumbnailsApi).getOrThrow().withPath("/v1/batch"),
                h = e.map(e => ({
                    requestId: c(e),
                    type: e.type,
                    targetId: e.targetId,
                    size: e.size ?? s,
                    format: e.format ?? u,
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
                m = 0;
            return t = (await n.post(o, h, d, {
                credentials: "include",
                headers: {
                    Accept: "application/json"
                },
                retry: (e, t) => {
                    let r = n.defaultBrowserRetryDelay(e, t);
                    return Number.isNaN(r) || (m += 1), r
                }
            })).getOrThrow(), r = m, i = new Map, t.data.forEach(e => {
                let {
                    requestId: t,
                    state: a,
                    imageUrl: n
                } = e;
                "Completed" === a ? i.set(t, null != n ? {
                    state: a,
                    imageUrl: n,
                    transportRetries: r
                } : {
                    state: "Error",
                    transportRetries: r
                }) : i.set(t, null != n ? {
                    state: a,
                    imageUrl: n,
                    transportRetries: r
                } : {
                    state: a,
                    transportRetries: r
                })
            }), i
        }, m = (0, o.batchQuery)({
            delay: 50,
            maxSize: 100
        }, h, (e, t) => e.get(c(t)) ?? {
            state: "Error"
        }), p = new Set(["GameIcon", "GameThumbnail"]), g = async e => {
            let {
                type: r,
                format: a
            } = e, n = p.has(r) ? "webp" : a ?? u;
            return "webp" !== n ? n : await (t ??= new Promise(e => {
                if (void 0 === i.window) return void e(!0);
                let t = new i.window.Image;
                t.onload = () => {
                    e(t.width > 0 && t.height > 0)
                }, t.onerror = () => {
                    e(!1)
                }, t.src = "data:image/webp;base64,UklGRkoAAABXRUJQVlA4WAoAAAAQAAAAAAAAAAAAQUxQSAwAAAARBxAR/Q9ERP8DAABWUDggGAAAABQBAJ0BKgEAAQAAAP4AAA3AAP7mtQAAAA=="
            })) ? "webp" : "png"
        }, f = async e => m({
            ...e,
            format: await g(e)
        });
    e.s(["resolveThumbnail", 0, f])
}, 116163, 186895, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        a = e.i(708923),
        n = e.i(547167),
        i = e.i(86680),
        o = e.i(639877),
        l = e.i(591385),
        s = e.i(473273);

    function u(e) {
        let {
            prefetch: t = !1
        } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, {
            targetId: r,
            type: a,
            size: n,
            format: u,
            version: c,
            headShape: d,
            includeProfileFrame: h
        } = e, m = (0, o.resolveIncludeBackground)(a, e.includeBackground);
        return {
            queryKey: ["thumbnail-2d", a, r, n, u, c, d, m, h],
            staleTime: 1 / 0,
            retry: i.retryPendingThumbnail,
            queryFn: async () => {
                let e = await (0, s.resolveThumbnail)({
                    type: a,
                    targetId: r,
                    size: n,
                    format: u,
                    version: c,
                    headShape: d,
                    includeBackground: m,
                    includeProfileFrame: h
                });
                if ("Pending" === e.state) throw i.THUMBNAIL_PENDING;
                return t ? {
                    ...e,
                    prefetched: !0
                } : ((0, l.shouldSampleMeasurement)() && (0, l.logMeasurement)("ThumbnailStatusCountWebapp", {
                    Status: e.state,
                    ThumbnailType: (0, l.metricThumbnailType)(a)
                }), e)
            }
        }
    }
    e.s(["getThumbnail2dQueryOptions", 0, u, "prefetchThumbnail2d", 0, function(e, t) {
        return e.prefetchQuery(u(t, {
            prefetch: !0
        }))
    }], 186895), e.s(["Thumbnail2d", 0, e => {
        let {
            targetId: s,
            type: c,
            size: d,
            format: h,
            version: m,
            headShape: p,
            includeBackground: g,
            includeProfileFrame: f,
            altName: b = "",
            imgClassName: y = "",
            containerClassName: v = "",
            onLoad: w
        } = e, A = (0, r.useRef)(Date.now()), S = (0, r.useRef)(!1), I = (0, r.useRef)(!1), P = (0, o.resolveIncludeBackground)(c, g), T = (0, r.useRef)(!1), k = (0, r.useRef)(0), R = (0, r.useRef)(void 0), {
            data: L,
            isError: E,
            error: x,
            isPending: C,
            isLoading: $,
            failureCount: _
        } = (0, a.useQuery)(u({
            type: c,
            targetId: s,
            size: d,
            format: h,
            version: m,
            headShape: p,
            includeBackground: P,
            includeProfileFrame: f
        })), D = void 0 !== L;
        (0, r.useEffect)(() => {
            A.current = Date.now(), S.current = !1, I.current = !1, T.current = !1, k.current = 0, R.current = void 0
        }, [c, s, d, h, m, p, P, f]), (0, r.useEffect)(() => {
            D || (T.current = !0);
            let e = R.current;
            void 0 !== e && _ > e && (k.current += _ - e), R.current = _
        }, [D, _, c, s, d, h, m, p, P, f]), (0, r.useEffect)(() => {
            !S.current && E && x === i.THUMBNAIL_PENDING && (S.current = !0, (0, l.shouldSampleMeasurement)() && (0, l.logMeasurement)("ThumbnailTimeoutWebapp", {
                ThumbnailType: (0, l.metricThumbnailType)(c)
            }))
        }, [E, x, c]);
        let j = L?.imageUrl ?? null,
            U = L?.state === "Blocked" ? "icon-blocked" : L?.state === "InReview" ? "icon-in-review" : L?.state === "Error" ? "icon-broken" : E ? x === i.THUMBNAIL_PENDING ? "icon-pending" : "icon-broken" : "",
            M = C ?? $,
            O = ["thumbnail-2d-container float-left overflow-hidden", v, U, M && "thumbnail-2d-loading"].filter(Boolean).join(" ");
        return (0, t.jsxs)("span", {
            className: O,
            children: [M && (0, t.jsx)(n.Skeleton, {
                className: "thumbnail-2d-skeleton",
                variant: "Rectangle",
                width: "100%",
                height: "100%"
            }), null != j && "" !== j && (0, t.jsx)("img", {
                className: ["size-full", y].filter(Boolean).join(" "),
                src: j,
                alt: b,
                onLoad: () => {
                    if (!I.current && L?.state === "Completed" && (I.current = !0, !(!0 === L.prefetched && !T.current))) {
                        let e = (0, l.metricThumbnailType)(c),
                            t = T.current ? k.current + (L.transportRetries ?? 0) : 0;
                        (0, l.logMeasurement)("ThumbnailLoadDurationWebapp", {
                            Status: "Success",
                            ThumbnailType: e,
                            Value: String(Date.now() - A.current)
                        }), (0, l.logMeasurement)(0 === t ? "ThumbnailNoRetrySuccessWebapp" : "ThumbnailRetryWebapp", 0 === t ? {
                            ThumbnailType: e
                        } : {
                            ThumbnailType: e,
                            Value: String(t)
                        })
                    }
                    w?.()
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
            } = a.groups, l = n.split(";");
            o = r ? "" : o;
            let s = !1;
            "base64" === l[l.length - 1] && (l.pop(), s = !0);
            let u = l.shift()?.toLowerCase() ?? "",
                c = [...l.map(e => {
                    let [t, r = ""] = e.split("=").map(e => e.trim());
                    return "charset" === t && "us-ascii" === (r = r.toLowerCase()) ? "" : `${t}${r?`=${r}`:""}`
                }).filter(Boolean)];
            return s && c.push("base64"), (c.length > 0 || u && "text/plain" !== u) && c.unshift(u), `data:${c.join(";")},${s?i.trim():i}${o?`#${o}`:""}`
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
        l = e.i(371078);
    let s = function() {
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
            let r = s(t);
            return (0, l.getAbsoluteUrl)("" === r ? e : `${e}?${r}`)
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
    e.s(["composeQueryString", 0, s, "getQueryParam", 0, e => n.UrlSearchParams.parse(window.location.search).get(e) ?? void 0, "getUrlWithLocale", 0, (e, t) => t ? u(e, {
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
}, 309733, 798467, e => {
    "use strict";
    var t, r = e.i(357355),
        a = ((t = {}).Edge = "edge", t.IE = "ie", t.Chrome = "chrome", t.Opera = "opera", t.Safari = "safari", t.Firefox = "firefox", t.Unknown = "", t);
    let n = function() {
        let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : r.navigator?.userAgent;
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
    e.s(["Browser", () => a, "currentBrowser", 0, n], 798467);
    var i = e.i(358239);
    let o = ["none", "blur", "blurFocus", "blurFocusBlur"];
    e.s(["isFocusSignalSupported", 0, () => {
        try {
            let {
                isDesktop: e,
                isInApp: t,
                operatingSystem: r
            } = (0, i.getDeviceClient)(), o = n();
            return e && !t && ("windows" === r || "osx" === r) && (o === a.Chrome || o === a.Edge || o === a.Firefox)
        } catch {
            return !1
        }
    }, "watchLaunchFocus", 0, () => {
        if ((() => {
                try {
                    return r.document?.visibilityState === "hidden" || r.document?.hasFocus() === !1
                } catch {
                    return !1
                }
            })()) {
            let e = {
                focusSignal: "unfocusedAtStart"
            };
            return {
                stop: () => e
            }
        }
        let e = Date.now(),
            t = [],
            a = () => {
                (0 === t.length || 2 === t.length) && t.push(Date.now() - e)
            },
            n = () => {
                1 === t.length && t.push(Date.now() - e)
            },
            i = () => {
                r.document?.visibilityState === "hidden" ? a() : n()
            },
            l = null;
        try {
            r.window?.addEventListener("blur", a), r.window?.addEventListener("focus", n), r.document?.addEventListener("visibilitychange", i)
        } catch {}
        return {
            stop: () => {
                if (null == l) {
                    try {
                        r.window?.removeEventListener("blur", a), r.window?.removeEventListener("focus", n), r.document?.removeEventListener("visibilitychange", i)
                    } catch {}
                    let [e, s, u] = t;
                    l = {
                        focusSignal: o[t.length] ?? "blurFocusBlur",
                        ...null == e ? {} : {
                            firstBlurMs: e
                        },
                        ...null == s ? {} : {
                            focusBackMs: s
                        },
                        ...null == u ? {} : {
                            secondBlurMs: u
                        }
                    }
                }
                return l
            }
        }
    }], 309733)
}, 401994, 669742, e => {
    "use strict";
    var t = e.i(245837),
        r = e.i(545819),
        a = e.i(682259),
        n = e.i(645020);
    let i = ["installed", "not-installed", "unknown"],
        o = {
            writeEnabled: !0,
            minTrustedUpdatedAt: 0,
            notInstalledTtlSeconds: 1209600
        },
        l = "RBXAppInstallState",
        s = () => ({
            state: "unknown"
        }),
        u = () => Math.floor(Date.now() / 1e3),
        c = () => {
            try {
                let e, t = r.get(l)?.value,
                    c = null == t ? null : (e => {
                        let t = e.split(".");
                        if (3 !== t.length) return null;
                        let [r = "", o, l = ""] = t, s = (e => {
                            if (!/^\d+$/.test(e)) return null;
                            let t = (0, n.parseInt)(e);
                            return null != t && Number.isSafeInteger(t) ? t : null
                        })(l);
                        return "v2" === r && (0, a.arrayIncludes)(i, o) && null != s ? {
                            state: o,
                            updatedAt: s
                        } : null
                    })(t);
                if (null == c || (e = u(), !(c.updatedAt >= o.minTrustedUpdatedAt) || !(c.updatedAt <= e + 86400))) return s();
                return {
                    ...c
                }
            } catch {
                return s()
            }
        },
        d = new Set,
        h = (e, a, n) => {
            if (!o.writeEnabled) return;
            let i = c(),
                s = {
                    state: e,
                    updatedAt: u()
                },
                h = ((e, a) => {
                    let n = (e => {
                        let {
                            state: t,
                            updatedAt: r
                        } = e;
                        return `v2.${t}.${r}`
                    })(e);
                    try {
                        let i;
                        return r.set(l, n, {
                            domain: `.${t.default.domain}`,
                            path: "/",
                            sameSite: "lax",
                            maxAge: (i = e.state, "installed" === i ? 3456e4 : a.notInstalledTtlSeconds)
                        }), r.get(l)?.value === n
                    } catch {
                        return !1
                    }
                })(s, o);
            var m = {
                from: i.state,
                to: s.state,
                cause: a,
                ...n?.joinAttemptId == null ? {} : {
                    joinAttemptId: n.joinAttemptId
                },
                ...n?.generation == null ? {} : {
                    generation: n.generation
                },
                persisted: h
            };
            for (let e of d) try {
                e(m)
            } catch {}
        };
    e.s(["getInstallPrediction", 0, c, "onInstallPredictionWritten", 0, e => (d.add(e), () => {
        d.delete(e)
    }), "recordHandlerPresent", 0, e => {
        h("unknown", "handler-present", e)
    }, "recordOutcome", 0, (e, t) => {
        h("confirmed" === e ? "installed" : "not-installed", e, t)
    }], 401994);
    let m = {
            onOutcome: () => void 0,
            onClick: () => void 0,
            onAppRunningCheck: () => void 0,
            onFallbackDialogAction: () => void 0
        },
        p = m,
        g = e => t => {
            try {
                e(p, t)
            } catch {}
        },
        f = {
            onOutcome: g((e, t) => {
                e.onOutcome(t)
            }),
            onClick: g((e, t) => {
                e.onClick(t)
            }),
            onAppRunningCheck: g((e, t) => {
                e.onAppRunningCheck(t)
            }),
            onFallbackDialogAction: g((e, t) => {
                e.onFallbackDialogAction(t)
            })
        };
    e.s(["installStatusTelemetry", 0, f, "setInstallStatusTelemetry", 0, e => {
        p = e ?? m
    }], 669742)
}, 517200, e => {
    "use strict";
    let t;
    var r = e.i(763170),
        a = e.i(357355),
        n = e.i(548835),
        i = e.i(309733),
        o = e.i(401994),
        l = e.i(669742);
    let s = 0,
        u = null,
        c = e => null != e && !e.finished.aborted,
        d = e => null == e.noLabelReason || e.hasDialog && "loading" === e.dialogStatus && (null == e.watch || null != e.watch.listener),
        h = (e, t) => {
            if (e.dialogStatus !== t) {
                e.dialogStatus = t;
                try {
                    e.watch?.listener?.(t)
                } catch {}
            }
        },
        m = (e, t) => {
            e.noLabelReason ??= t, d(e) || e.stop(e.noLabelReason)
        },
        p = e => {
            let t;
            "object" == typeof(t = e.data) && null != t && "type" in t && ("launch" === t.type || "webPlay" === t.type) && c(u) && m(u, "webPlay" === e.data.type ? "webPlay" : "otherTab")
        },
        g = e => {
            try {
                (() => {
                    if (void 0 === t) try {
                        let e = a.window?.BroadcastChannel;
                        t = null == e ? null : new e("rbx-install-status"), t?.addEventListener("message", p)
                    } catch {
                        t = null
                    }
                    return t
                })()?.postMessage(e)
            } catch {}
        },
        f = (n.clientStatusAttempts - 1) * n.clientStatusRetryDelayMs,
        b = (e, t) => c(e) && e.hasDialog && (null == e.watch || e.watch.watcher === t && null == e.watch.listener && "loading" === e.dialogStatus);
    e.s(["canWatchLaunchDialogStatus", 0, e => b(u, e), "markWebPlayOpened", 0, () => {
        c(u) && m(u, "webPlay"), g({
            type: "webPlay"
        })
    }, "observeLaunchOutcome", 0, e => {
        let {
            generation: t,
            joinAttemptId: c,
            signal: p,
            launched: g = Promise.resolve(),
            hasDialog: b = !1,
            predictionAtClick: y
        } = e, v = Date.now(), w = (0, i.isFocusSignalSupported)();
        return new Promise(e => {
            let A = new AbortController,
                S = {
                    generation: t,
                    ...null == c ? {} : {
                        joinAttemptId: c
                    },
                    hasDialog: b,
                    dialogStatus: "loading",
                    finished: A.signal,
                    stop: () => void 0
                },
                I = () => A.signal.aborted,
                P = null,
                T = () => w ? P?.stop() ?? {
                    focusSignal: "notWatched"
                } : {
                    focusSignal: "unsupported"
                },
                k = () => {
                    S.stop("closed")
                },
                R = () => {
                    S.stop("aborted")
                },
                L = (r, n) => {
                    if (I()) return;
                    A.abort();
                    let i = T();
                    a.window?.removeEventListener("pagehide", k), p?.removeEventListener("abort", R), "loading" === S.dialogStatus && h(S, "notStarted");
                    let s = {
                        generation: t,
                        ...null == c ? {} : {
                            joinAttemptId: c
                        }
                    };
                    "no-label" !== r.outcome ? (0, o.recordOutcome)(r.outcome, s) : "handlerPresent" === r.noLabelReason && (0, o.recordHandlerPresent)(s), l.installStatusTelemetry.onOutcome({
                        ...r,
                        ...n,
                        ...i,
                        ...null == y ? {} : {
                            predictionAtClick: y
                        },
                        generation: t,
                        ...null == c ? {} : {
                            joinAttemptId: c
                        }
                    }), e(r.outcome)
                };
            S.stop = e => {
                L({
                    outcome: "no-label",
                    noLabelReason: e
                })
            };
            let E = e => null == S.noLabelReason ? {
                    outcome: e
                } : {
                    outcome: "no-label",
                    noLabelReason: S.noLabelReason
                },
                x = e => (0, r.abortableTimeout)(e, A.signal).promise,
                C = async () => {
                    let e = await Promise.race([g.then(() => !0, () => !1), x(f).then(() => !1)]);
                    if (I()) return;
                    if (!e) return void L({
                        outcome: "no-label",
                        noLabelReason: "error"
                    });
                    w && (P = (0, i.watchLaunchFocus)());
                    for (let e = 0; e < n.clientStatusAttempts; e += 1) {
                        if (e > 0 && await x(n.clientStatusRetryDelayMs), I()) return;
                        if (!d(S)) break;
                        let t = await (0, n.getClientStatus)({
                            signal: A.signal
                        });
                        if (I()) return;
                        if (t.isErr()) {
                            m(S, "error");
                            continue
                        }
                        let r = t.value;
                        if ("Unknown" !== r) {
                            h(S, "started"), L(E("confirmed"), {
                                firstStatus: r,
                                msToStatus: Date.now() - v
                            });
                            return
                        }
                    }
                    let t = E("miss");
                    L("miss" === t.outcome && null != T().firstBlurMs ? {
                        outcome: "no-label",
                        noLabelReason: "handlerPresent"
                    } : t)
                };
            t !== s ? L({
                outcome: "no-label",
                noLabelReason: "superseded"
            }) : p?.aborted === !0 ? L({
                outcome: "no-label",
                noLabelReason: "aborted"
            }) : (u = S, a.window?.addEventListener("pagehide", k), p?.addEventListener("abort", R), C())
        })
    }, "reportFallbackDialogAction", 0, e => {
        let t = u?.watch == null ? null : u;
        l.installStatusTelemetry.onFallbackDialogAction({
            action: e,
            ...null == t ? {} : {
                generation: t.generation
            },
            ...t?.joinAttemptId == null ? {} : {
                joinAttemptId: t.joinAttemptId
            }
        })
    }, "reportLaunchClick", 0, e => {
        let {
            launchType: t,
            generation: r,
            joinAttemptId: a,
            surface: n
        } = e, i = (0, o.getInstallPrediction)();
        return l.installStatusTelemetry.onClick({
            prediction: i,
            routed: "native",
            surface: n ?? "unknown",
            launchType: t,
            generation: r,
            ...null == a ? {} : {
                joinAttemptId: a
            }
        }), i.state
    }, "startLaunchGeneration", 0, e => (s += 1, c(u) && u.stop("deepLink" === e ? "deepLink" : "superseded"), g({
        type: "launch"
    }), s), "watchLaunchDialogStatus", 0, (e, t) => {
        let r = u;
        if (!b(r, t)) return null;
        let a = {
            watcher: t,
            listener: e
        };
        r.watch = a;
        try {
            e(r.dialogStatus)
        } catch {}
        return () => {
            r.watch === a && (a.listener = null)
        }
    }])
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
    var t = e.i(932598),
        r = e.i(798467),
        a = e.i(517200),
        n = e.i(548835),
        i = e.i(245837);
    let o = e => "play" !== e,
        l = ["sitetest1.robloxlabs.com", "sitetest2.robloxlabs.com", "sitetest3.robloxlabs.com"],
        s = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : i.default.domain;
            return l.includes(t) ? `${e}-${t.split(".")[0]}` : e
        },
        u = (e, t, r, a) => `${e}?${Object.entries({request:t,browserTrackerId:r,...Object.fromEntries(Object.entries(a).filter(e=>{let[,t]=e;return void 0!==t}))}).map(e=>{let[t,r]=e;return`
    $ {
        encodeURIComponent(t)
    } = $ {
        encodeURIComponent(r ?? "")
    }
    `}).join("&").replace(/%20/g,"+")}`, c = (e, t, r) => {
        let a = ["1", `launchmode:${e.launchMode}`];
        return t && a.push(`gameinfo:${encodeURIComponent(t)}`), a.push(`launchtime:${String(e.launchTime)}`), r && (null != r.userId && a.push("distributorType:Global", `userId:${String(r.userId)}`), a.push(`browser:${r.browser}`)), Object.entries(e.otherParams).forEach(e => {
            let [t, r] = e;
            a.push(t === r ? t : `${t}:${encodeURIComponent(String(r))}`)
        }), `${e.protocolName}:${a.join("+")}`
    };
    e.s(["buildPlaceLauncherUrl", 0, u, "buildProtocolUrl", 0, c, "getProtocolNameForEnvironment", 0, s, "isStudioLaunchMode", 0, o], 200643);
    let d = e => ({
            ..."string" == typeof e.joinAttemptId ? {
                joinAttemptId: e.joinAttemptId
            } : {},
            ..."string" == typeof e.joinAttemptOrigin ? {
                surface: e.joinAttemptOrigin
            } : {}
        }),
        h = e => {
            document.querySelector("iframe#gamelaunch")?.remove();
            let t = document.createElement("iframe");
            t.id = "gamelaunch", t.className = "hidden", t.src = e, document.body.appendChild(t), window.dispatchEvent(new Event("ProtocolLaunchStartSelenium"))
        };
    e.s(["createGameLauncher", 0, e => {
        let t, i = e.installState ?? (t = !1, {
                get: () => t,
                set: e => {
                    t = e
                }
            }),
            l = e.openProtocolUrl ?? h,
            m = e => ({
                launchMethod: "Protocol",
                params: e
            }),
            p = async (t, a) => {
                let i, o = (0, n.resetClientStatus)();
                e.isAuthenticated() && !a ? [i] = await Promise.all([(0, n.getAuthTicket)(), o]) : await o, l(c(t, i, a ? {
                    userId: e.isAuthenticated() ? e.getUserId() : null,
                    browser: (0, r.currentBrowser)()
                } : void 0))
            }, g = async (t, r) => {
                let {
                    hasDialog: n,
                    joinAttempt: l
                } = r, s = o(t.launchMode), u = (0, a.startLaunchGeneration)(s ? "studio" : "startGame"), c = p(t, s);
                if (!s && e.isAuthenticated()) {
                    let e = (0, a.reportLaunchClick)({
                            launchType: "startGame",
                            generation: u,
                            ...l
                        }),
                        {
                            browsertrackerid: r
                        } = t.otherParams;
                    "string" == typeof r && "" !== r && (0, a.observeLaunchOutcome)({
                        generation: u,
                        launched: c,
                        hasDialog: n,
                        predictionAtClick: e,
                        ...null == l.joinAttemptId ? {} : {
                            joinAttemptId: l.joinAttemptId
                        }
                    })
                }
                try {
                    await c, e.onLaunchSucceeded(), e.onEvent("startClientSucceeded", m(t)), i.get() && (e.onEvent("successfulInstall", m(t)), i.set(!1))
                } catch (t) {
                    e.onLaunchFailed(t)
                }
            }, f = function(t) {
                let r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "play",
                    a = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    n = e.getConfig(),
                    i = o(r),
                    l = {
                        ...t,
                        protocolName: s(i ? "roblox-studio" : "roblox-player"),
                        launchMode: r,
                        launchTime: Date.now()
                    },
                    {
                        otherParams: u
                    } = l;
                u.browsertrackerid = e.getBrowserTrackerId(), u.robloxLocale = n.robloxLocale, u.gameLocale = n.gameLocale, i || !n.isDuarAutoOptInEnabled || u.LaunchExp || (u.LaunchExp = n.isDuarOptOutDisabled ? "InApp" : "PreferInApp"), e.onEvent("startClientAttempted", m(l));
                let c = g(l, {
                    hasDialog: !0,
                    joinAttempt: a
                });
                return e.onLaunchStarted(l, () => g(l, {
                    hasDialog: !1,
                    joinAttempt: a
                })), c
            }, b = (t, r) => {
                let n = () => {
                    let r = (0, a.startLaunchGeneration)("deepLink");
                    e.isAuthenticated() && (0, a.reportLaunchClick)({
                        launchType: "deepLink",
                        generation: r
                    }), l(t)
                };
                e.onLaunchStarted(r, () => (n(), Promise.resolve())), n()
            }, y = (t, r) => u(e.getConfig().placeLauncherUrl, t, e.getBrowserTrackerId(), r), v = t => null == e.onGuestLaunch || e.isAuthenticated() ? t() : (e.onGuestLaunch(), Promise.resolve()), w = (t, r, a) => e.launchInApp?.({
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
            joinMultiplayerGame: (e, t, r) => v(() => w({
                requestType: "RequestGame",
                placeId: String(e.placeId),
                isPlayTogetherGame: !0 === e.isPlayTogetherGame
            }, e, () => f({
                otherParams: {
                    placelauncherurl: y("RequestGame", e)
                },
                placeId: e.placeId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                launchData: e.launchData,
                eventId: e.eventId,
                getPlayOnWeb: t,
                offersDownload: r
            }, "play", d(e)))),
            followPlayerIntoGame: e => v(() => w({
                requestType: "RequestFollowUser",
                userId: String(e.userId)
            }, e, () => f({
                otherParams: {
                    placelauncherurl: y("RequestFollowUser", e)
                }
            }, "play", d(e)))),
            joinGameInstance: (e, t, r) => v(() => w({
                requestType: "RequestGameJob",
                placeId: String(e.placeId),
                instanceId: e.gameId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame
            }, e, () => f({
                otherParams: {
                    placelauncherurl: y("RequestGameJob", e)
                },
                placeId: e.placeId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                getPlayOnWeb: t,
                offersDownload: r
            }, "play", d(e)))),
            joinPrivateGame: (e, t, r) => w({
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
                    placelauncherurl: y("RequestPrivateGame", e)
                },
                placeId: e.placeId,
                getPlayOnWeb: t,
                offersDownload: r
            }, "play", d(e))),
            playTogetherGame: e => v(() => w({
                requestType: "RequestGame",
                placeId: String(e.placeId),
                conversationId: String(e.conversationId)
            }, e, () => f({
                otherParams: {
                    placelauncherurl: y("RequestPlayTogetherGame", e)
                },
                placeId: e.placeId,
                conversationId: e.conversationId
            }, "play", d(e)))),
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
                b(e, {})
            },
            startGameWithDeepLinkUrl: (e, t) => {
                b(e, {
                    protocolName: s("roblox-player"),
                    launchMode: "play",
                    otherParams: {},
                    placeId: t
                })
            },
            beginInstall: t => {
                e.onEvent("beginInstall", m(t)), i.set(!0)
            },
            manualDownload: () => {
                e.onEvent("manualDownload", m({}))
            }
        }
    }, "withJoinAttemptId", 0, (e, r, a) => ({
        ...e,
        joinAttemptId: r ?? (0, t.generateRandomUuid)(),
        ...a ? {
            joinAttemptOrigin: a
        } : {}
    })], 460987)
}]);

//# debugId=83a3556b-9535-7b29-6314-ce060f558ba2
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/031alsid.xp6..js.map