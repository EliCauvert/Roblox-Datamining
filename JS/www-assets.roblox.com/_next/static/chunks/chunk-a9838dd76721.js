;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "11cf00e0-1d57-6640-6338-97c4aff5f221")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 175067, e => {
    "use strict";
    let t = null;
    e.s(["getGameLauncher", 0, () => t, "setGameLauncher", 0, e => {
        t = e
    }])
}, 266712, 567950, e => {
    "use strict";
    let t = (e, t, r) => new Promise(a => {
        let i = new CustomEvent(e, {
            cancelable: !0,
            detail: t(a)
        });
        window.dispatchEvent(i) && a(r)
    });
    e.s(["requestFromContainer", 0, t], 567950), e.s(["startAccessManagementUpsell", 0, e => {
        let {
            featureName: r,
            redirectLink: a,
            ampFeatureCheckData: i = [],
            isAsyncCall: s = !0,
            usePrologue: n = !1,
            ampRecourseData: l = null,
            featureSpecificData: o,
            namespace: u,
            wizardIntent: h
        } = e;
        return t("StartAccessManagementUpsell", e => ({
            featureName: r,
            redirectLink: a ?? null,
            ampFeatureCheckData: i,
            isAsyncCall: s,
            usePrologue: n,
            ampRecourseData: l,
            featureSpecificData: o ?? null,
            namespace: u ?? null,
            wizardIntent: h ?? null,
            closeCallback: t => {
                e("Granted" === t)
            }
        }), !1)
    }], 266712)
}, 888104, e => {
    "use strict";
    var t, r, a, i, s, n, l, o, u, h, c, d, m, p, f, g = e.i(371847);
    e.i(912035);
    var b = e.i(376054),
        y = e.i(136927),
        v = e.i(550475),
        w = e.i(42297),
        _ = e.i(474754),
        S = e.i(259864),
        P = e.i(414822),
        A = e.i(578889),
        I = e.i(766271);

    function E(e, t) {
        let r = new Set(t);
        return e.filter(e => !r.has(e))
    }
    var T = (t = new WeakMap, r = new WeakMap, a = new WeakMap, i = new WeakMap, s = new WeakMap, n = new WeakMap, l = new WeakMap, o = new WeakMap, u = new WeakMap, h = new WeakMap, c = new WeakSet, d = new WeakSet, m = new WeakSet, p = new WeakSet, f = new WeakSet, class extends A.Subscribable {
        onSubscribe() {
            1 === this.listeners.size && (0, b._)(this, s).forEach(e => {
                e.subscribe(t => {
                    (0, w._)(this, p, C).call(this, e, t)
                })
            })
        }
        onUnsubscribe() {
            this.listeners.size || this.destroy()
        }
        destroy() {
            this.listeners = new Set, (0, b._)(this, s).forEach(e => {
                e.destroy()
            })
        }
        setQueries(e, t) {
            (0, v._)(this, a, e), (0, v._)(this, i, t), S.notifyManager.batch(() => {
                let e = (0, b._)(this, s),
                    t = (0, w._)(this, m, x).call(this, (0, b._)(this, a));
                t.forEach(e => e.observer.setOptions(e.defaultedQueryOptions));
                let i = t.map(e => e.observer),
                    n = i.map(e => e.getCurrentResult()),
                    l = e.length !== i.length,
                    o = i.some((t, r) => t !== e[r]),
                    u = l || o,
                    c = !!u || n.some((e, t) => {
                        let a = (0, b._)(this, r)[t];
                        return !a || !(0, I.shallowEqualObjects)(e, a)
                    });
                (u || c) && (u && ((0, v._)(this, h, t), (0, v._)(this, s, i)), (0, v._)(this, r, n), this.hasListeners() && (u && (E(e, i).forEach(e => {
                    e.destroy()
                }), E(i, e).forEach(e => {
                    e.subscribe(t => {
                        (0, w._)(this, p, C).call(this, e, t)
                    })
                })), (0, w._)(this, f, M).call(this)))
            })
        }
        getCurrentResult() {
            return (0, b._)(this, r)
        }
        getQueries() {
            return (0, b._)(this, s).map(e => e.getCurrentQuery())
        }
        getObservers() {
            return (0, b._)(this, s)
        }
        getOptimisticResult(e, t) {
            let r = (0, w._)(this, m, x).call(this, e),
                a = r.map(e => e.observer.getOptimisticResult(e.defaultedQueryOptions)),
                i = r.map(e => e.defaultedQueryOptions.queryHash);
            return [a, e => (0, w._)(this, d, R).call(this, e ?? a, t, i), () => (0, w._)(this, c, k).call(this, a, r)]
        }
        constructor(e, g, b) {
            super(), (0, _._)(this, c), (0, _._)(this, d), (0, _._)(this, m), (0, _._)(this, p), (0, _._)(this, f), (0, y._)(this, t, {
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
            }), (0, y._)(this, s, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, n, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, l, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, o, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, u, {
                writable: !0,
                value: void 0
            }), (0, y._)(this, h, {
                writable: !0,
                value: []
            }), (0, v._)(this, t, e), (0, v._)(this, i, b), (0, v._)(this, a, []), (0, v._)(this, s, []), (0, v._)(this, r, []), this.setQueries(g)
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

    function R(e, t, a) {
        if (t) {
            let i = (0, b._)(this, u),
                s = void 0 !== a && void 0 !== i && (i.length !== a.length || a.some((e, t) => e !== i[t]));
            return (!(0, b._)(this, n) || (0, b._)(this, r) !== (0, b._)(this, o) || s || t !== (0, b._)(this, l)) && ((0, v._)(this, l, t), (0, v._)(this, o, (0, b._)(this, r)), void 0 !== a && (0, v._)(this, u, a), (0, v._)(this, n, (0, I.replaceEqualDeep)((0, b._)(this, n), t(e)))), (0, b._)(this, n)
        }
        return e
    }

    function x(e) {
        let r = new Map;
        (0, b._)(this, s).forEach(e => {
            let t = e.options.queryHash;
            if (!t) return;
            let a = r.get(t);
            a ? a.push(e) : r.set(t, [e])
        });
        let a = [];
        return e.forEach(e => {
            let i = (0, b._)(this, t).defaultQueryOptions(e),
                s = r.get(i.queryHash)?.shift() ?? new P.QueryObserver((0, b._)(this, t), i);
            a.push({
                defaultedQueryOptions: i,
                observer: s
            })
        }), a
    }

    function C(e, t) {
        let a = (0, b._)(this, s).indexOf(e);
        if (-1 !== a) {
            var i;
            let e;
            (0, v._)(this, r, (i = (0, b._)(this, r), (e = i.slice(0))[a] = t, e)), (0, w._)(this, f, M).call(this)
        }
    }

    function M() {
        if (this.hasListeners()) {
            let e = (0, b._)(this, n),
                t = (0, w._)(this, c, k).call(this, (0, b._)(this, r), (0, b._)(this, h));
            e !== (0, w._)(this, d, R).call(this, t, (0, b._)(this, i)?.combine) && S.notifyManager.batch(() => {
                this.listeners.forEach(e => {
                    e((0, b._)(this, r))
                })
            })
        }
    }
    var O = e.i(391855),
        $ = e.i(373201),
        U = e.i(653350),
        Q = e.i(997962),
        W = e.i(322910);
    e.s(["useQueries", 0, function(e, t) {
        let {
            queries: r,
            ...a
        } = e, i = (0, O.useQueryClient)(t), s = (0, $.useIsRestoring)(), n = (0, U.useQueryErrorResetBoundary)(), l = g.useMemo(() => r.map(e => {
            let t = i.defaultQueryOptions(e);
            return t._optimisticResults = s ? "isRestoring" : "optimistic", t
        }), [r, i, s]);
        l.forEach(e => {
            (0, W.ensureSuspenseTimers)(e);
            let t = i.getQueryCache().get(e.queryHash);
            (0, Q.ensurePreventErrorBoundaryRetry)(e, n, t)
        }), (0, Q.useClearResetErrorBoundary)(n);
        let [o] = g.useState(() => new T(i, l, a)), [u, h, c] = o.getOptimisticResult(l, a.combine), d = !s && !1 !== a.subscribed;
        g.useSyncExternalStore(g.useCallback(e => d ? o.subscribe(S.notifyManager.batchCalls(e)) : I.noop, [o, d]), () => o.getCurrentResult(), () => o.getCurrentResult()), g.useEffect(() => {
            o.setQueries(l, a)
        }, [l, a, o]);
        let m = u.some((e, t) => (0, W.shouldSuspend)(l[t], e)) ? u.flatMap((e, t) => {
            let r = l[t];
            if (r && (0, W.shouldSuspend)(r, e)) {
                let e = new P.QueryObserver(i, r);
                return (0, W.fetchOptimistic)(r, e, n)
            }
            return []
        }) : [];
        if (m.length > 0) throw Promise.all(m);
        let p = u.find((e, t) => {
            let r = l[t];
            return r && (0, Q.getHasError)({
                result: e,
                errorResetBoundary: n,
                throwOnError: r.throwOnError,
                query: i.getQueryCache().get(r.queryHash),
                suspense: r.suspense
            })
        });
        if (null == p ? void 0 : p.error) throw p.error;
        return h(c())
    }], 888104)
}, 526005, e => {
    "use strict";
    var t, r, a, i, s, n, l = e.i(371847),
        o = e.i(376054),
        u = e.i(136927),
        h = e.i(550475),
        c = e.i(42297),
        d = e.i(474754),
        m = e.i(51449),
        p = e.i(259864),
        f = e.i(578889),
        g = e.i(766271),
        b = (t = new WeakMap, r = new WeakMap, a = new WeakMap, i = new WeakMap, s = new WeakSet, n = new WeakSet, class extends f.Subscribable {
            bindMethods() {
                this.mutate = this.mutate.bind(this), this.reset = this.reset.bind(this)
            }
            setOptions(e) {
                let r = this.options;
                this.options = (0, o._)(this, t).defaultMutationOptions(e), (0, g.shallowEqualObjects)(this.options, r) || (0, o._)(this, t).getMutationCache().notify({
                    type: "observerOptionsUpdated",
                    mutation: (0, o._)(this, a),
                    observer: this
                }), r?.mutationKey && this.options.mutationKey && (0, g.hashKey)(r.mutationKey) !== (0, g.hashKey)(this.options.mutationKey) ? this.reset() : (0, o._)(this, a)?.state.status === "pending" && (0, o._)(this, a).setOptions(this.options)
            }
            onUnsubscribe() {
                this.hasListeners() || (0, o._)(this, a)?.removeObserver(this)
            }
            onMutationUpdate(e) {
                (0, c._)(this, s, y).call(this), (0, c._)(this, n, v).call(this, e)
            }
            getCurrentResult() {
                return (0, o._)(this, r)
            }
            reset() {
                (0, o._)(this, a)?.removeObserver(this), (0, h._)(this, a, void 0), (0, c._)(this, s, y).call(this), (0, c._)(this, n, v).call(this)
            }
            mutate(e, r) {
                return (0, h._)(this, i, r), (0, o._)(this, a)?.removeObserver(this), (0, h._)(this, a, (0, o._)(this, t).getMutationCache().build((0, o._)(this, t), this.options)), (0, o._)(this, a).addObserver(this), (0, o._)(this, a).execute(e)
            }
            constructor(e, l) {
                super(), (0, d._)(this, s), (0, d._)(this, n), (0, u._)(this, t, {
                    writable: !0,
                    value: void 0
                }), (0, u._)(this, r, {
                    writable: !0,
                    value: void 0
                }), (0, u._)(this, a, {
                    writable: !0,
                    value: void 0
                }), (0, u._)(this, i, {
                    writable: !0,
                    value: void 0
                }), (0, h._)(this, t, e), this.setOptions(l), this.bindMethods(), (0, c._)(this, s, y).call(this)
            }
        });

    function y() {
        let e = (0, o._)(this, a)?.state ?? (0, m.getDefaultState)();
        (0, h._)(this, r, {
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
            if ((0, o._)(this, i) && this.hasListeners()) {
                let a = (0, o._)(this, r).variables,
                    s = (0, o._)(this, r).context,
                    n = {
                        client: (0, o._)(this, t),
                        meta: this.options.meta,
                        mutationKey: this.options.mutationKey
                    };
                if (e?.type === "success") {
                    try {
                        (0, o._)(this, i).onSuccess?.(e.data, a, s, n)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        (0, o._)(this, i).onSettled?.(e.data, null, a, s, n)
                    } catch (e) {
                        Promise.reject(e)
                    }
                } else if (e?.type === "error") {
                    try {
                        (0, o._)(this, i).onError?.(e.error, a, s, n)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        (0, o._)(this, i).onSettled?.(void 0, e.error, a, s, n)
                    } catch (e) {
                        Promise.reject(e)
                    }
                }
            }
            this.listeners.forEach(e => {
                e((0, o._)(this, r))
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
        let i = l.useSyncExternalStore(l.useCallback(e => a.subscribe(p.notifyManager.batchCalls(e)), [a]), () => a.getCurrentResult(), () => a.getCurrentResult()),
            s = l.useCallback((e, t) => {
                a.mutate(e, t).catch(g.noop)
            }, [a]);
        if (i.error && (0, g.shouldThrowError)(a.options.throwOnError, [i.error])) throw i.error;
        return {
            ...i,
            mutate: s,
            mutateAsync: i.mutate
        }
    }], 526005)
}, 381111, e => {
    "use strict";
    var t = e.i(245837),
        r = e.i(646424),
        a = e.i(587541),
        i = e.i(645020),
        s = e.i(723941),
        n = e.i(357355);
    let l = [],
        o = !1,
        u = () => {
            if (o = !1, 0 === l.length) return;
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
        let r = (0, s.serialize)(t);
        l.push({
            metricName: e,
            jsonData: r.isOk() ? r.value : "{}"
        });
        let {
            batchSize: a,
            waitMs: h
        } = (() => {
            if (void 0 === n.document) return {
                batchSize: 100,
                waitMs: 1e3
            };
            let e = n.document.getElementsByName("performance")[0],
                t = (0, i.parseInt)(e?.getAttribute("data-ui-performance-metrics-batch-size") ?? ""),
                [r, a, s] = (e?.getAttribute("data-ui-performance-metrics-batch-wait-time") ?? "").split(":"),
                l = (((0, i.parseInt)(r ?? "") ?? 0) * 3600 + ((0, i.parseInt)(a ?? "") ?? 0) * 60 + ((0, i.parseInt)(s ?? "") ?? 0)) * 1e3;
            return {
                batchSize: t ?? 100,
                waitMs: 0 === l ? 1e3 : l
            }
        })();
        l.length >= a ? u() : o || (o = !0, setTimeout(u, h))
    }, "metricThumbnailType", 0, e => `${"AvatarHeadShot"===e?"AvatarHeadshot":e}_2d`, "shouldSampleMeasurement", 0, () => {
        let e = n.document?.getElementsByName("thumbnail-meta-data")[0],
            t = void 0 === e ? 10 : (0, i.parseInt)(e.dataset.thumbnailMetricsSampleSize ?? "");
        return null !== t && Math.floor(100 * Math.random()) <= t
    }])
}, 773871, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    let a = ["[&::after]:[content:'']", "[&::after]:absolute", "[&::after]:inset-[0]", "[&::after]:[background:linear-gradient(90deg,var(--color-extended-white-0)_0%,var(--color-extended-white-20)_50%,var(--color-extended-white-0)_100%)]", "[&::after]:[animation:foundation-web-skeleton-shimmer_1.5s_linear_infinite]", "motion-reduce:[&::after]:[content:none]"],
        i = (0, r.forwardRef)((e, i) => {
            let {
                className: s,
                style: n,
                variant: l = "Rectangle",
                isAnimated: o = !0,
                width: u,
                height: h,
                ...c
            } = e, d = "Text" === l, m = "Circle" === l, p = {};
            return d ? (p.height = h ?? "1em", p.width = u ?? "100%") : (void 0 !== u && (p.width = u), void 0 !== h && (p.height = h)), r.default.createElement("div", {
                ref: i,
                "aria-hidden": "true",
                "data-variant": l,
                ...c,
                className: (0, t.default)("relative clip block bg-[var(--color-common-shimmer)]", d && "radius-xsmall", m && "radius-circle", !d && !m && "radius-small", o && a, s),
                style: {
                    ...p,
                    ...n
                }
            })
        });
    i.displayName = "Skeleton", e.s(["Skeleton", 0, i])
}, 599965, 846379, 99213, e => {
    "use strict";
    let t;
    var r = e.i(809804),
        a = e.i(371847),
        i = e.i(708923),
        s = e.i(773871);
    let n = Error("thumbnail pending"),
        l = (e, t) => t === n && e < 5;
    e.s(["THUMBNAIL_PENDING", 0, n, "retryPendingThumbnail", 0, l], 846379), e.i(350223);
    var o = e.i(874296),
        u = e.i(245837),
        h = e.i(646424),
        c = e.i(357355),
        d = e.i(734899),
        m = e.i(587541);
    let p = "150x150",
        f = "webp",
        g = e => `${e.type}:${e.targetId}:${e.size??p}:${e.format??f}:${e.version??""}:${e.headShape??""}:${e.includeBackground?"bg":""}:${e.includeProfileFrame?"frame":""}`,
        b = o.object({
            data: o.array(o.object({
                requestId: o.string(),
                state: o.literal(["Completed", "Pending", "Blocked", "Error", "InReview"]),
                imageUrl: o.nullish(o.string())
            }))
        }),
        y = async e => {
            var t, r;
            let a, i = m.Url.parse(u.default.thumbnailsApi).getOrThrow().withPath("/v1/batch"),
                s = e.map(e => ({
                    requestId: g(e),
                    type: e.type,
                    targetId: e.targetId,
                    size: e.size ?? p,
                    format: e.format ?? f,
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
                n = 0;
            return t = (await h.post(i, s, b, {
                credentials: "include",
                headers: {
                    Accept: "application/json"
                },
                retry: (e, t) => {
                    let r = h.defaultBrowserRetryDelay(e, t);
                    return Number.isNaN(r) || (n += 1), r
                }
            })).getOrThrow(), r = n, a = new Map, t.data.forEach(e => {
                let {
                    requestId: t,
                    state: i,
                    imageUrl: s
                } = e;
                "Completed" === i ? a.set(t, null != s ? {
                    state: i,
                    imageUrl: s,
                    transportRetries: r
                } : {
                    state: "Error",
                    transportRetries: r
                }) : a.set(t, null != s ? {
                    state: i,
                    imageUrl: s,
                    transportRetries: r
                } : {
                    state: i,
                    transportRetries: r
                })
            }), a
        }, v = (0, d.batchQuery)({
            delay: 50,
            maxSize: 100
        }, y, (e, t) => e.get(g(t)) ?? {
            state: "Error"
        }), w = new Set(["GameIcon", "GameThumbnail"]), _ = async e => {
            let {
                type: r,
                format: a
            } = e, i = w.has(r) ? "webp" : a ?? f;
            return "webp" !== i ? i : await (t ??= new Promise(e => {
                if (void 0 === c.window) return void e(!0);
                let t = new c.window.Image;
                t.onload = () => {
                    e(t.width > 0 && t.height > 0)
                }, t.onerror = () => {
                    e(!1)
                }, t.src = "data:image/webp;base64,UklGRkoAAABXRUJQVlA4WAoAAAAQAAAAAAAAAAAAQUxQSAwAAAARBxAR/Q9ERP8DAABWUDggGAAAABQBAJ0BKgEAAQAAAP4AAA3AAP7mtQAAAA=="
            })) ? "webp" : "png"
        }, S = async e => v({
            ...e,
            format: await _(e)
        });
    e.s(["resolveThumbnail", 0, S], 99213);
    var P = e.i(381111);
    e.s(["Thumbnail2d", 0, e => {
        let {
            targetId: t,
            type: o,
            size: u,
            format: h,
            version: c,
            headShape: d,
            includeBackground: m,
            includeProfileFrame: p,
            altName: f = "",
            imgClassName: g = "",
            containerClassName: b = "",
            onLoad: y
        } = e, v = (0, a.useRef)(Date.now()), w = (0, a.useRef)(0), _ = (0, a.useRef)(!1), A = (0, a.useRef)(!1), I = m ?? o?.toLowerCase() === "avatarheadshot", {
            data: E,
            isError: T,
            error: k,
            isPending: R,
            isLoading: x
        } = (0, i.useQuery)({
            queryKey: ["thumbnail-2d", o, t, u, h, c, d, I, p],
            staleTime: 1 / 0,
            retry: l,
            queryFn: async () => {
                let e = await S({
                    type: o,
                    targetId: t,
                    size: u,
                    format: h,
                    version: c,
                    headShape: d,
                    includeBackground: I,
                    includeProfileFrame: p
                });
                if (w.current += e.transportRetries ?? 0, "Pending" === e.state) throw w.current += 1, n;
                return (0, P.shouldSampleMeasurement)() && (0, P.logMeasurement)("ThumbnailStatusCountWebapp", {
                    Status: e.state,
                    ThumbnailType: (0, P.metricThumbnailType)(o)
                }), e
            }
        });
        (0, a.useEffect)(() => {
            v.current = Date.now(), w.current = 0, _.current = !1, A.current = !1
        }, [o, t, u, h, c, d, I, p]), (0, a.useEffect)(() => {
            !_.current && T && k === n && (_.current = !0, (0, P.shouldSampleMeasurement)() && (0, P.logMeasurement)("ThumbnailTimeoutWebapp", {
                ThumbnailType: (0, P.metricThumbnailType)(o)
            }))
        }, [T, k, o]);
        let C = E?.imageUrl ?? null,
            M = E?.state === "Blocked" ? "icon-blocked" : E?.state === "InReview" ? "icon-in-review" : E?.state === "Error" ? "icon-broken" : T ? k === n ? "icon-pending" : "icon-broken" : "",
            O = R ?? x,
            $ = ["thumbnail-2d-container float-left overflow-hidden", b, M, O && "thumbnail-2d-loading"].filter(Boolean).join(" ");
        return (0, r.jsxs)("span", {
            className: $,
            children: [O && (0, r.jsx)(s.Skeleton, {
                className: "thumbnail-2d-skeleton",
                variant: "Rectangle",
                width: "100%",
                height: "100%"
            }), null != C && "" !== C && (0, r.jsx)("img", {
                className: ["size-full", g].filter(Boolean).join(" "),
                src: C,
                alt: f,
                onLoad: () => {
                    if (!A.current && E?.state === "Completed") {
                        A.current = !0;
                        let e = (0, P.metricThumbnailType)(o),
                            t = w.current;
                        (0, P.logMeasurement)("ThumbnailLoadDurationWebapp", {
                            Status: "Success",
                            ThumbnailType: e,
                            Value: String(Date.now() - v.current)
                        }), (0, P.logMeasurement)(0 === t ? "ThumbnailNoRetrySuccessWebapp" : "ThumbnailRetryWebapp", 0 === t ? {
                            ThumbnailType: e
                        } : {
                            ThumbnailType: e,
                            Value: String(t)
                        })
                    }
                    y?.()
                }
            })]
        })
    }], 599965)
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
                type: i,
                data: s,
                hash: n
            } = a.groups, l = i.split(";");
            n = r ? "" : n;
            let o = !1;
            "base64" === l[l.length - 1] && (l.pop(), o = !0);
            let u = l.shift()?.toLowerCase() ?? "",
                h = [...l.map(e => {
                    let [t, r = ""] = e.split("=").map(e => e.trim());
                    return "charset" === t && "us-ascii" === (r = r.toLowerCase()) ? "" : `${t}${r?`=${r}`:""}`
                }).filter(Boolean)];
            return o && h.push("base64"), (h.length > 0 || u && "text/plain" !== u) && h.unshift(u), `data:${h.join(";")},${o?s.trim():s}${n?`#${n}`:""}`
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
        let i = e.startsWith("//");
        !i && /^\.*\//.test(e) || (e = e.replace(/^(?!(?:\w+:)?\/\/)|^\/\//, a.defaultProtocol));
        let s = new URL(e);
        if (a.forceHttp && a.forceHttps) throw Error("The `forceHttp` and `forceHttps` options cannot be used together");
        if (a.forceHttp && "https:" === s.protocol && (s.protocol = "http:"), a.forceHttps && "http:" === s.protocol && (s.protocol = "https:"), a.stripAuthentication && (s.username = "", s.password = ""), a.stripHash ? s.hash = "" : a.stripTextFragment && (s.hash = s.hash.replace(/#?:~:text.*?$/i, "")), s.pathname) {
            let e = /\b[a-z][a-z\d+\-.]{1,50}:\/\//g,
                t = 0,
                r = "";
            for (;;) {
                let a = e.exec(s.pathname);
                if (!a) break;
                let i = a[0],
                    n = a.index;
                r += s.pathname.slice(t, n).replace(/\/{2,}/g, "/"), r += i, t = n + i.length
            }
            r += s.pathname.slice(t, s.pathname.length).replace(/\/{2,}/g, "/"), s.pathname = r
        }
        if (s.pathname) try {
            s.pathname = decodeURI(s.pathname).replace(/\\/g, "%5C")
        } catch {}
        if (!0 === a.removeDirectoryIndex && (a.removeDirectoryIndex = [/^index\.[a-z]+$/]), Array.isArray(a.removeDirectoryIndex) && a.removeDirectoryIndex.length > 0) {
            let e = s.pathname.split("/");
            t(e[e.length - 1], a.removeDirectoryIndex) && (s.pathname = (e = e.slice(0, -1)).slice(1).join("/") + "/")
        }
        if (a.removePath && (s.pathname = "/"), a.transformPath && "function" == typeof a.transformPath) {
            let e = s.pathname.split("/").filter(Boolean),
                t = a.transformPath(e);
            s.pathname = t?.length > 0 ? `/${t.join("/")}` : "/"
        }
        if (s.hostname && (s.hostname = s.hostname.replace(/\.$/, ""), a.stripWWW && /^www\.(?!www\.)[a-z\-\d]{1,63}\.[a-z.\-\d]{2,63}$/.test(s.hostname) && (s.hostname = s.hostname.replace(/^www\./, ""))), Array.isArray(a.removeQueryParameters))
            for (let e of [...s.searchParams.keys()]) t(e, a.removeQueryParameters) && s.searchParams.delete(e);
        if (Array.isArray(a.keepQueryParameters) || !0 !== a.removeQueryParameters || (s.search = ""), Array.isArray(a.keepQueryParameters) && a.keepQueryParameters.length > 0)
            for (let e of [...s.searchParams.keys()]) t(e, a.keepQueryParameters) || s.searchParams.delete(e);
        if (a.sortQueryParameters) {
            let e = s.search;
            s.searchParams.sort();
            try {
                s.search = decodeURIComponent(s.search)
            } catch {}
            for (let t of e.slice(1).split("&").filter(e => e && !e.includes("="))) {
                let e = decodeURIComponent(t);
                s.search = s.search.replace(`?${e}=`, `?${e}`).replace(`&${e}=`, `&${e}`)
            }
        }
        a.removeTrailingSlash && (s.pathname = s.pathname.replace(/\/$/, "")), a.removeExplicitPort && s.port && (s.port = "");
        let n = e;
        return e = s.toString(), a.removeSingleSlash || "/" !== s.pathname || n.endsWith("/") || "" !== s.hash || (e = e.replace(/\/$/, "")), (a.removeTrailingSlash || "/" === s.pathname) && "" === s.hash && a.removeSingleSlash && (e = e.replace(/\/$/, "")), i && !a.normalizeProtocol && (e = e.replace(/^http:\/\//, "//")), a.stripProtocol && (e = e.replace(/^(?:https?:)?\/\//, "")), e
    }
    e.s(["default", 0, a], 59408);
    var i = e.i(851460),
        s = e.i(577896),
        n = e.i(245837),
        l = e.i(371078);
    let o = function() {
            let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
            return i.UrlSearchParams.new(Object.entries(e).filter(e => {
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
            let r = o(t);
            return (0, l.getAbsoluteUrl)("" === r ? e : `${e}?${r}`)
        },
        h = e => {
            try {
                let {
                    protocol: t
                } = new URL(e);
                return "http:" === t || "https:" === t
            } catch {
                return !1
            }
        };
    e.s(["composeQueryString", 0, o, "getQueryParam", 0, e => i.UrlSearchParams.parse(window.location.search).get(e) ?? void 0, "getUrlWithLocale", 0, (e, t) => t ? u(e, {
        locale: t
    }) : e, "getUrlWithQueries", 0, u, "isValidHttpUrl", 0, h, "isValidStripeCheckoutUrl", 0, e => h(e) && (e.includes("checkout.stripe.com") || e.includes(n.default.stripeCheckoutDomain)), "urlSafetyValidation", 0, e => {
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
        if (!h(t)) return;
        let r = new URL(t),
            {
                hostname: i
            } = r;
        return [n.default.domain, s.defaultRootDomain].some(e => i === e || i.endsWith(`.${e}`)) ? r : void 0
    }], 82927)
}, 940311, e => {
    "use strict";
    var t = e.i(545819),
        r = e.i(883355);
    let a = "mrrouter-env",
        i = () => {
            let {
                hostname: e
            } = window.location;
            return /^\d\d?\d?\.\d\d?\d?\.\d\d?\d?\.\d\d?\d?$/.test(e) ? e : e.substring(e.indexOf(".") + 1)
        },
        s = () => ({
            envName: t.get(a)?.value ?? ""
        });
    e.s(["SSR_COOKIE_NAME", 0, a, "getMrRouterConfig", 0, s, "getMrRouterEnvName", 0, () => s().envName, "setMrRouterEnvName", 0, e => {
        let s = e ?? "";
        r.removeItem("Roblox.MrRouterConfig"), "" === s ? t.delete(a, {
            domain: i()
        }) : t.set(a, s, {
            domain: i(),
            maxAge: 86400
        })
    }])
}, 460987, 200643, e => {
    "use strict";
    var t, r = e.i(932598),
        a = e.i(357355);
    (t = {}).Edge = "edge", t.IE = "ie", t.Chrome = "chrome", t.Opera = "opera", t.Safari = "safari", t.Firefox = "firefox", t.Unknown = "";
    let i = function() {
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
    var s = e.i(548835),
        n = e.i(245837);
    let l = e => "play" !== e,
        o = ["sitetest1.robloxlabs.com", "sitetest2.robloxlabs.com", "sitetest3.robloxlabs.com"],
        u = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : n.default.domain;
            return o.includes(t) ? `${e}-${t.split(".")[0]}` : e
        },
        h = (e, t, r, a) => `${e}?${Object.entries({request:t,browserTrackerId:r,...Object.fromEntries(Object.entries(a).filter(e=>{let[,t]=e;return void 0!==t}))}).map(e=>{let[t,r]=e;return`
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
    e.s(["buildPlaceLauncherUrl", 0, h, "buildProtocolUrl", 0, c, "getProtocolNameForEnvironment", 0, u, "isStudioLaunchMode", 0, l], 200643);
    let d = e => {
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
            a = e.openProtocolUrl ?? d,
            n = e => ({
                launchMethod: "Protocol",
                params: e
            }),
            o = async t => {
                try {
                    let o, u = l(t.launchMode),
                        h = (0, s.resetClientStatus)();
                    e.isAuthenticated() && !u ? [o] = await Promise.all([(0, s.getAuthTicket)(), h]) : await h;
                    let d = u ? {
                        userId: e.isAuthenticated() ? e.getUserId() : null,
                        browser: i()
                    } : void 0;
                    a(c(t, o, d)), e.onLaunchSucceeded(), e.onEvent("startClientSucceeded", n(t)), r.get() && (e.onEvent("successfulInstall", n(t)), r.set(!1))
                } catch (t) {
                    e.onLaunchFailed(t)
                }
            }, m = function(t) {
                let r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "play",
                    a = e.getConfig(),
                    i = l(r),
                    s = {
                        ...t,
                        protocolName: u(i ? "roblox-studio" : "roblox-player"),
                        launchMode: r,
                        launchTime: Date.now()
                    },
                    {
                        otherParams: h
                    } = s;
                h.browsertrackerid = e.getBrowserTrackerId(), h.robloxLocale = a.robloxLocale, h.gameLocale = a.gameLocale, i ? h.channel = a.studioChannel : a.isOmitPlayerChannelForWinAndMacEnabled && e.isWindowsOrMac() || (h.channel = a.playerChannel), i || !a.isDuarAutoOptInEnabled || h.LaunchExp || (h.LaunchExp = a.isDuarOptOutDisabled ? "InApp" : "PreferInApp"), e.onEvent("startClientAttempted", n(s));
                let c = o(s);
                return e.onLaunchStarted(s, () => o(s)), c
            }, p = (t, r) => {
                let i = () => {
                    a(t)
                };
                e.onLaunchStarted(r, () => (i(), Promise.resolve())), i()
            }, f = (t, r) => h(e.getConfig().placeLauncherUrl, t, e.getBrowserTrackerId(), r), g = t => null == e.onGuestLaunch || e.isAuthenticated() ? t() : (e.onGuestLaunch(), Promise.resolve()), b = (t, r, a) => e.launchInApp?.({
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
            joinMultiplayerGame: (e, t) => g(() => b({
                requestType: "RequestGame",
                placeId: String(e.placeId),
                isPlayTogetherGame: !0 === e.isPlayTogetherGame
            }, e, () => m({
                otherParams: {
                    placelauncherurl: f("RequestGame", e)
                },
                placeId: e.placeId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                launchData: e.launchData,
                eventId: e.eventId,
                getPlayOnWeb: t
            }))),
            followPlayerIntoGame: e => g(() => b({
                requestType: "RequestFollowUser",
                userId: String(e.userId)
            }, e, () => m({
                otherParams: {
                    placelauncherurl: f("RequestFollowUser", e)
                }
            }))),
            joinGameInstance: (e, t) => g(() => b({
                requestType: "RequestGameJob",
                placeId: String(e.placeId),
                instanceId: e.gameId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame
            }, e, () => m({
                otherParams: {
                    placelauncherurl: f("RequestGameJob", e)
                },
                placeId: e.placeId,
                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                getPlayOnWeb: t
            }))),
            joinPrivateGame: (e, t) => b({
                requestType: "RequestPrivateGame",
                placeId: String(e.placeId),
                ...null == e.accessCode ? {} : {
                    accessCode: e.accessCode
                },
                ...null == e.linkCode ? {} : {
                    linkCode: e.linkCode
                }
            }, e, () => m({
                otherParams: {
                    placelauncherurl: f("RequestPrivateGame", e)
                },
                placeId: e.placeId,
                getPlayOnWeb: t
            })),
            playTogetherGame: e => g(() => b({
                requestType: "RequestGame",
                placeId: String(e.placeId),
                conversationId: String(e.conversationId)
            }, e, () => m({
                otherParams: {
                    placelauncherurl: f("RequestPlayTogetherGame", e)
                },
                placeId: e.placeId,
                conversationId: e.conversationId
            }))),
            openStudio: () => m({
                otherParams: {
                    avatar: "avatar"
                }
            }, "edit"),
            editGameInStudio: e => {
                let {
                    placeId: t,
                    universeId: r,
                    startTeamTest: a = !1,
                    instanceId: i,
                    annotationId: s
                } = e;
                return m({
                    otherParams: {
                        task: a ? "StartTeamTest" : "EditPlace",
                        placeId: t,
                        universeId: r,
                        ...!a && i ? {
                            targetInstanceId: i
                        } : {},
                        ...!a && s ? {
                            annotationId: s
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
                return m({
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
                return m({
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
                e.onEvent("beginInstall", n(t)), r.set(!0)
            },
            manualDownload: () => {
                e.onEvent("manualDownload", n({}))
            }
        }
    }, "withJoinAttemptId", 0, (e, t, a) => ({
        ...e,
        joinAttemptId: t ?? (0, r.generateRandomUuid)(),
        ...a ? {
            joinAttemptOrigin: a
        } : {}
    })], 460987)
}, 817396, e => {
    "use strict";
    e.s(["getHelpDeskUrl", 0, (e, t, r) => {
        let a = r ?? "https://en.help.roblox.com/hc/";
        return null != e && e && /^[a-zA-Z0-9-_]+$/.test(e) ? a += (e => {
            let t = {
                "zh-cn": "zh-cn",
                zh_cn: "zh-cn",
                "zh-cjv": "zh-cn",
                zh_cjv: "zh-cn",
                "zh-hans": "zh-cn",
                zh_hans: "zh-cn",
                "zh-tw": "zh-tw",
                zh_tw: "zh-tw",
                "zh-hant": "zh-tw",
                zh_hant: "zh-tw",
                "en-us": "en-us",
                en_us: "en-us",
                en: "en-us",
                "en-gb": "en-gb",
                en_gb: "en-gb",
                "fr-ca": "fr-ca",
                fr_ca: "fr-ca",
                nb: "no",
                "nb-no": "no",
                nb_no: "no"
            };
            if (t[e]) return t[e];
            let r = e.split(/[^a-zA-Z0-9]/).filter(Boolean);
            return r[0] ? r[0] : "en"
        })(e) : a += "en-us", t && /^[a-zA-Z0-9]+$/.test(t) && (a += `/articles/${t}`), a
    }])
}, 100266, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(888104),
        a = e.i(734899);
    e.i(350223);
    var i = e.i(874296),
        s = e.i(245837),
        n = e.i(646424),
        l = e.i(587541);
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
        h = i.object({
            profileDetails: i.nullish(i.array(u))
        }),
        c = async (e, t) => {
            let r = l.Url.parse(s.default.apiGatewayUrl).getOrThrow().withPath("/user-profile-api/v1/user/profiles/get-profiles");
            return (await n.post(r, {
                userIds: [...e],
                fields: [...t]
            }, h, {
                credentials: "include",
                headers: {
                    Accept: "application/json"
                },
                retry: n.defaultBrowserRetryDelay
            })).getOrThrow().profileDetails ?? []
        }, d = async (e, t) => {
            let r = [...new Set(e)],
                a = [];
            for (let e = 0; e < r.length; e += 200) a.push(r.slice(e, e + 200));
            let i = await Promise.all(a.map(e => c(e, t))),
                s = {};
            for (let e of i.flat()) s[e.userId] = e;
            return s
        }, m = e => [...new Set(e)].sort(), p = {
            all: () => ["userProfiles"],
            fields: e => [...p.all(), m(e).join(",")],
            user: (e, t) => [...p.fields(e), t]
        }, f = new Map;
    e.s(["useUserProfiles", 0, function(e, i) {
        let {
            enabled: s = !0,
            staleTime: n = 3e5
        } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, l = (0, t.useMemo)(() => [...new Set(e)], [e]), o = (0, r.useQueries)({
            queries: l.map(e => ({
                queryKey: p.user(i, e),
                queryFn: () => {
                    let t, r, s;
                    return r = (t = m(i)).join(","), null == (s = f.get(r)) && (s = (0, a.batchQuery)({
                        delay: 10,
                        maxSize: 200
                    }, e => d(e, t), (e, t) => e[t] ?? {
                        userId: t
                    }), f.set(r, s)), s(e)
                },
                enabled: s,
                staleTime: n
            }))
        }), u = o.map(e => e.data), h = (0, t.useRef)(null);
        if (h.current?.profiles.length !== u.length || h.current.profiles.some((e, t) => e !== u[t])) {
            let e = {};
            u.forEach(t => {
                null != t && (e[t.userId] = t)
            }), h.current = {
                profiles: u,
                data: e
            }
        }
        let c = s && o.some(e => void 0 === e.data && "error" !== e.status);
        return {
            data: h.current.data,
            isLoading: c
        }
    }, "userProfilesQueryKeys", 0, p], 100266)
}]);

//# debugId=11cf00e0-1d57-6640-6338-97c4aff5f221
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0pnt_i7e0rxkc.js.map