;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "d1ef1028-6bc8-e60f-4775-815633e2a5f0")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 384778, e => {
    "use strict";
    var t = e.i(766271);

    function i(e, t) {
        let {
            pages: i,
            pageParams: a
        } = t, s = i.length - 1;
        return i.length > 0 ? e.getNextPageParam(i[s], i, a[s], a) : void 0
    }

    function a(e, t) {
        let {
            pages: i,
            pageParams: a
        } = t;
        return i.length > 0 ? e.getPreviousPageParam?.(i[0], i, a[0], a) : void 0
    }
    e.s(["hasNextPage", 0, function(e, t) {
        return !!t && null != i(e, t)
    }, "hasPreviousPage", 0, function(e, t) {
        return !!t && !!e.getPreviousPageParam && null != a(e, t)
    }, "infiniteQueryBehavior", 0, function(e) {
        return {
            onFetch: (s, r) => {
                let n = s.options,
                    o = s.fetchOptions?.meta?.fetchMore?.direction,
                    l = s.state.data?.pages || [],
                    u = s.state.data?.pageParams || [],
                    h = {
                        pages: [],
                        pageParams: []
                    },
                    c = 0,
                    d = async () => {
                        let r = !1,
                            d = (0, t.ensureQueryFn)(s.options, s.fetchOptions),
                            p = async (e, i, a) => {
                                let n;
                                if (r) return Promise.reject();
                                if (null == i && e.pages.length) return Promise.resolve(e);
                                let o = (n = {
                                        client: s.client,
                                        queryKey: s.queryKey,
                                        pageParam: i,
                                        direction: a ? "backward" : "forward",
                                        meta: s.options.meta
                                    }, (0, t.addConsumeAwareSignal)(n, () => s.signal, () => r = !0), n),
                                    l = await d(o),
                                    {
                                        maxPages: u
                                    } = s.options,
                                    h = a ? t.addToStart : t.addToEnd;
                                return {
                                    pages: h(e.pages, l, u),
                                    pageParams: h(e.pageParams, i, u)
                                }
                            };
                        if (o && l.length) {
                            let e = "backward" === o,
                                t = {
                                    pages: l,
                                    pageParams: u
                                },
                                s = (e ? a : i)(n, t);
                            h = await p(t, s, e)
                        } else {
                            let t = e ?? l.length;
                            do {
                                let e = 0 === c ? u[0] ?? n.initialPageParam : i(n, h);
                                if (c > 0 && null == e) break;
                                h = await p(h, e), c++
                            } while (c < t)
                        }
                        return h
                    };
                s.options.persister ? s.fetchFn = () => s.options.persister?.(d, {
                    client: s.client,
                    queryKey: s.queryKey,
                    meta: s.options.meta,
                    signal: s.signal
                }, r) : s.fetchFn = d
            }
        }
    }])
}, 51449, e => {
    "use strict";
    var t, i, a, s, r, n = e.i(376054),
        o = e.i(136927),
        l = e.i(550475),
        u = e.i(42297),
        h = e.i(474754),
        c = e.i(259864),
        d = e.i(539392),
        p = e.i(313805),
        f = (t = new WeakMap, i = new WeakMap, a = new WeakMap, s = new WeakMap, r = new WeakSet, class extends d.Removable {
            setOptions(e) {
                this.options = e, this.updateGcTime(this.options.gcTime)
            }
            get meta() {
                return this.options.meta
            }
            addObserver(e) {
                (0, n._)(this, i).includes(e) || ((0, n._)(this, i).push(e), this.clearGcTimeout(), (0, n._)(this, a).notify({
                    type: "observerAdded",
                    mutation: this,
                    observer: e
                }))
            }
            removeObserver(e) {
                (0, l._)(this, i, (0, n._)(this, i).filter(t => t !== e)), this.scheduleGc(), (0, n._)(this, a).notify({
                    type: "observerRemoved",
                    mutation: this,
                    observer: e
                })
            }
            optionalRemove() {
                (0, n._)(this, i).length || ("pending" === this.state.status ? this.scheduleGc() : (0, n._)(this, a).remove(this))
            }
            continue () {
                return (0, n._)(this, s)?.continue() ?? this.execute(this.state.variables)
            }
            async execute(e) {
                let i = () => {
                        (0, u._)(this, r, g).call(this, {
                            type: "continue"
                        })
                    },
                    o = {
                        client: (0, n._)(this, t),
                        meta: this.options.meta,
                        mutationKey: this.options.mutationKey
                    };
                (0, l._)(this, s, (0, p.createRetryer)({
                    fn: () => this.options.mutationFn ? this.options.mutationFn(e, o) : Promise.reject(Error("No mutationFn found")),
                    onFail: (e, t) => {
                        (0, u._)(this, r, g).call(this, {
                            type: "failed",
                            failureCount: e,
                            error: t
                        })
                    },
                    onPause: () => {
                        (0, u._)(this, r, g).call(this, {
                            type: "pause"
                        })
                    },
                    onContinue: i,
                    retry: this.options.retry ?? 0,
                    retryDelay: this.options.retryDelay,
                    networkMode: this.options.networkMode,
                    canRun: () => (0, n._)(this, a).canRun(this)
                }));
                let h = "pending" === this.state.status,
                    c = !(0, n._)(this, s).canStart();
                try {
                    if (h) i();
                    else {
                        (0, u._)(this, r, g).call(this, {
                            type: "pending",
                            variables: e,
                            isPaused: c
                        }), (0, n._)(this, a).config.onMutate && await (0, n._)(this, a).config.onMutate(e, this, o);
                        let t = await this.options.onMutate?.(e, o);
                        t !== this.state.context && (0, u._)(this, r, g).call(this, {
                            type: "pending",
                            context: t,
                            variables: e,
                            isPaused: c
                        })
                    }
                    let t = await (0, n._)(this, s).start();
                    return await (0, n._)(this, a).config.onSuccess?.(t, e, this.state.context, this, o), await this.options.onSuccess?.(t, e, this.state.context, o), await (0, n._)(this, a).config.onSettled?.(t, null, this.state.variables, this.state.context, this, o), await this.options.onSettled?.(t, null, e, this.state.context, o), (0, u._)(this, r, g).call(this, {
                        type: "success",
                        data: t
                    }), t
                } catch (t) {
                    try {
                        await (0, n._)(this, a).config.onError?.(t, e, this.state.context, this, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        await this.options.onError?.(t, e, this.state.context, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        await (0, n._)(this, a).config.onSettled?.(void 0, t, this.state.variables, this.state.context, this, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    try {
                        await this.options.onSettled?.(void 0, t, e, this.state.context, o)
                    } catch (e) {
                        Promise.reject(e)
                    }
                    throw (0, u._)(this, r, g).call(this, {
                        type: "error",
                        error: t
                    }), t
                } finally {
                    (0, n._)(this, a).runNext(this)
                }
            }
            constructor(e) {
                super(), (0, h._)(this, r), (0, o._)(this, t, {
                    writable: !0,
                    value: void 0
                }), (0, o._)(this, i, {
                    writable: !0,
                    value: void 0
                }), (0, o._)(this, a, {
                    writable: !0,
                    value: void 0
                }), (0, o._)(this, s, {
                    writable: !0,
                    value: void 0
                }), (0, l._)(this, t, e.client), this.mutationId = e.mutationId, (0, l._)(this, a, e.mutationCache), (0, l._)(this, i, []), this.state = e.state || m(), this.setOptions(e.options), this.scheduleGc()
            }
        });

    function m() {
        return {
            context: void 0,
            data: void 0,
            error: null,
            failureCount: 0,
            failureReason: null,
            isPaused: !1,
            status: "idle",
            variables: void 0,
            submittedAt: 0
        }
    }

    function g(e) {
        this.state = (t => {
            switch (e.type) {
                case "failed":
                    return {
                        ...t, failureCount: e.failureCount, failureReason: e.error
                    };
                case "pause":
                    return {
                        ...t, isPaused: !0
                    };
                case "continue":
                    return {
                        ...t, isPaused: !1
                    };
                case "pending":
                    return {
                        ...t, context: e.context, data: void 0, failureCount: 0, failureReason: null, error: null, isPaused: e.isPaused, status: "pending", variables: e.variables, submittedAt: Date.now()
                    };
                case "success":
                    return {
                        ...t, data: e.data, failureCount: 0, failureReason: null, error: null, status: "success", isPaused: !1
                    };
                case "error":
                    return {
                        ...t, data: void 0, error: e.error, failureCount: t.failureCount + 1, failureReason: e.error, isPaused: !1, status: "error"
                    }
            }
        })(this.state), c.notifyManager.batch(() => {
            (0, n._)(this, i).forEach(t => {
                t.onMutationUpdate(e)
            }), (0, n._)(this, a).notify({
                mutation: this,
                type: "updated",
                action: e
            })
        })
    }
    e.s(["Mutation", 0, f, "getDefaultState", 0, m])
}, 932598, e => {
    "use strict";
    let t = "function" == typeof crypto.randomUUID;
    e.s(["generateRandomUuid", 0, () => {
        let e, i;
        return t ? crypto.randomUUID() : (e = new Uint8Array(16), crypto.getRandomValues(e), i = Array.from(e, (e, t) => (6 === t ? 15 & e | 64 : 8 === t ? 63 & e | 128 : e).toString(16).padStart(2, "0")), `${i.slice(0,4).join("")}-${i.slice(4,6).join("")}-${i.slice(6,8).join("")}-${i.slice(8,10).join("")}-${i.slice(10,16).join("")}`)
    }])
}, 910030, e => {
    "use strict";
    var t, i, a, s, r, n, o, l, u, h, c, d, p = e.i(376054),
        f = e.i(136927),
        m = e.i(550475),
        g = e.i(303069);

    function _(e, t) {
        var i = (0, g._)(e, t, "update");
        if (i.set) {
            if (!i.get) throw TypeError("attempted to read set only private field");
            return "__destrWrapper" in i || (i.__destrWrapper = {
                set value(v) {
                    i.set.call(e, v)
                },
                get value() {
                    return i.get.call(e)
                }
            }), i.__destrWrapper
        }
        if (!i.writable) throw TypeError("attempted to set read only private field");
        return i
    }
    var y = e.i(766271),
        E = e.i(877912),
        b = e.i(259864),
        w = e.i(578889),
        A = (t = new WeakMap, class extends w.Subscribable {
            build(e, t, i) {
                let a = t.queryKey,
                    s = t.queryHash ?? (0, y.hashQueryKeyByOptions)(a, t),
                    r = this.get(s);
                return r || (r = new E.Query({
                    client: e,
                    queryKey: a,
                    queryHash: s,
                    options: e.defaultQueryOptions(t),
                    state: i,
                    defaultOptions: e.getQueryDefaults(a)
                }), this.add(r)), r
            }
            add(e) {
                (0, p._)(this, t).has(e.queryHash) || ((0, p._)(this, t).set(e.queryHash, e), this.notify({
                    type: "added",
                    query: e
                }))
            }
            remove(e) {
                let i = (0, p._)(this, t).get(e.queryHash);
                i && (e.destroy(), i === e && (0, p._)(this, t).delete(e.queryHash), this.notify({
                    type: "removed",
                    query: e
                }))
            }
            clear() {
                b.notifyManager.batch(() => {
                    this.getAll().forEach(e => {
                        this.remove(e)
                    })
                })
            }
            get(e) {
                return (0, p._)(this, t).get(e)
            }
            getAll() {
                return [...(0, p._)(this, t).values()]
            }
            find(e) {
                let t = {
                    exact: !0,
                    ...e
                };
                return this.getAll().find(e => (0, y.matchQuery)(t, e))
            }
            findAll() {
                let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    t = this.getAll();
                return Object.keys(e).length > 0 ? t.filter(t => (0, y.matchQuery)(e, t)) : t
            }
            notify(e) {
                b.notifyManager.batch(() => {
                    this.listeners.forEach(t => {
                        t(e)
                    })
                })
            }
            onFocus() {
                b.notifyManager.batch(() => {
                    this.getAll().forEach(e => {
                        e.onFocus()
                    })
                })
            }
            onOnline() {
                b.notifyManager.batch(() => {
                    this.getAll().forEach(e => {
                        e.onOnline()
                    })
                })
            }
            constructor(e = {}) {
                super(), (0, f._)(this, t, {
                    writable: !0,
                    value: void 0
                }), this.config = e, (0, m._)(this, t, new Map)
            }
        }),
        P = e.i(51449),
        M = w,
        O = (i = new WeakMap, a = new WeakMap, s = new WeakMap, class extends M.Subscribable {
            build(e, t, i) {
                let a = new P.Mutation({
                    client: e,
                    mutationCache: this,
                    mutationId: ++_(this, s).value,
                    options: e.defaultMutationOptions(t),
                    state: i
                });
                return this.add(a), a
            }
            add(e) {
                (0, p._)(this, i).add(e);
                let t = S(e);
                if ("string" == typeof t) {
                    let i = (0, p._)(this, a).get(t);
                    i ? i.push(e) : (0, p._)(this, a).set(t, [e])
                }
                this.notify({
                    type: "added",
                    mutation: e
                })
            }
            remove(e) {
                if ((0, p._)(this, i).delete(e)) {
                    let t = S(e);
                    if ("string" == typeof t) {
                        let i = (0, p._)(this, a).get(t);
                        if (i)
                            if (i.length > 1) {
                                let t = i.indexOf(e); - 1 !== t && i.splice(t, 1)
                            } else i[0] === e && (0, p._)(this, a).delete(t)
                    }
                }
                this.notify({
                    type: "removed",
                    mutation: e
                })
            }
            canRun(e) {
                let t = S(e);
                if ("string" != typeof t) return !0;
                {
                    let i = (0, p._)(this, a).get(t),
                        s = i?.find(e => "pending" === e.state.status);
                    return !s || s === e
                }
            }
            runNext(e) {
                let t = S(e);
                if ("string" != typeof t) return Promise.resolve();
                {
                    let i = (0, p._)(this, a).get(t)?.find(t => t !== e && t.state.isPaused);
                    return i?.continue() ?? Promise.resolve()
                }
            }
            clear() {
                b.notifyManager.batch(() => {
                    (0, p._)(this, i).forEach(e => {
                        this.notify({
                            type: "removed",
                            mutation: e
                        })
                    }), (0, p._)(this, i).clear(), (0, p._)(this, a).clear()
                })
            }
            getAll() {
                return Array.from((0, p._)(this, i))
            }
            find(e) {
                let t = {
                    exact: !0,
                    ...e
                };
                return this.getAll().find(e => (0, y.matchMutation)(t, e))
            }
            findAll() {
                let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                return this.getAll().filter(t => (0, y.matchMutation)(e, t))
            }
            notify(e) {
                b.notifyManager.batch(() => {
                    this.listeners.forEach(t => {
                        t(e)
                    })
                })
            }
            resumePausedMutations() {
                let e = this.getAll().filter(e => e.state.isPaused);
                return b.notifyManager.batch(() => Promise.all(e.map(e => e.continue().catch(y.noop))))
            }
            constructor(e = {}) {
                super(), (0, f._)(this, i, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, a, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, s, {
                    writable: !0,
                    value: void 0
                }), this.config = e, (0, m._)(this, i, new Set), (0, m._)(this, a, new Map), (0, m._)(this, s, 0)
            }
        });

    function S(e) {
        return e.options.scope?.id
    }
    var I = e.i(82679),
        G = e.i(60045),
        U = e.i(384778),
        R = (r = new WeakMap, n = new WeakMap, o = new WeakMap, l = new WeakMap, u = new WeakMap, h = new WeakMap, c = new WeakMap, d = new WeakMap, class {
            mount() {
                _(this, h).value++, 1 === (0, p._)(this, h) && ((0, m._)(this, c, I.focusManager.subscribe(async e => {
                    e && (await this.resumePausedMutations(), (0, p._)(this, r).onFocus())
                })), (0, m._)(this, d, G.onlineManager.subscribe(async e => {
                    e && (await this.resumePausedMutations(), (0, p._)(this, r).onOnline())
                })))
            }
            unmount() {
                var e, t;
                _(this, h).value--, 0 === (0, p._)(this, h) && (null == (e = (0, p._)(this, c)) || e.call(this), (0, m._)(this, c, void 0), null == (t = (0, p._)(this, d)) || t.call(this), (0, m._)(this, d, void 0))
            }
            isFetching(e) {
                return (0, p._)(this, r).findAll({
                    ...e,
                    fetchStatus: "fetching"
                }).length
            }
            isMutating(e) {
                return (0, p._)(this, n).findAll({
                    ...e,
                    status: "pending"
                }).length
            }
            getQueryData(e) {
                let t = this.defaultQueryOptions({
                    queryKey: e
                });
                return (0, p._)(this, r).get(t.queryHash)?.state.data
            }
            ensureQueryData(e) {
                let t = this.defaultQueryOptions(e),
                    i = (0, p._)(this, r).build(this, t),
                    a = i.state.data;
                return void 0 === a ? this.fetchQuery(e) : (e.revalidateIfStale && i.isStaleByTime((0, y.resolveStaleTime)(t.staleTime, i)) && this.prefetchQuery(t), Promise.resolve(a))
            }
            getQueriesData(e) {
                return (0, p._)(this, r).findAll(e).map(e => {
                    let {
                        queryKey: t,
                        state: i
                    } = e;
                    return [t, i.data]
                })
            }
            setQueryData(e, t, i) {
                let a = this.defaultQueryOptions({
                        queryKey: e
                    }),
                    s = (0, p._)(this, r).get(a.queryHash),
                    n = s?.state.data,
                    o = (0, y.functionalUpdate)(t, n);
                if (void 0 !== o) return (0, p._)(this, r).build(this, a).setData(o, {
                    ...i,
                    manual: !0
                })
            }
            setQueriesData(e, t, i) {
                return b.notifyManager.batch(() => (0, p._)(this, r).findAll(e).map(e => {
                    let {
                        queryKey: a
                    } = e;
                    return [a, this.setQueryData(a, t, i)]
                }))
            }
            getQueryState(e) {
                let t = this.defaultQueryOptions({
                    queryKey: e
                });
                return (0, p._)(this, r).get(t.queryHash)?.state
            }
            removeQueries(e) {
                let t = (0, p._)(this, r);
                b.notifyManager.batch(() => {
                    t.findAll(e).forEach(e => {
                        t.remove(e)
                    })
                })
            }
            resetQueries(e, t) {
                let i = (0, p._)(this, r);
                return b.notifyManager.batch(() => (i.findAll(e).forEach(e => {
                    e.reset()
                }), this.refetchQueries({
                    type: "active",
                    ...e
                }, t)))
            }
            cancelQueries(e) {
                let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    i = {
                        revert: !0,
                        ...t
                    };
                return Promise.all(b.notifyManager.batch(() => (0, p._)(this, r).findAll(e).map(e => e.cancel(i)))).then(y.noop).catch(y.noop)
            }
            invalidateQueries(e) {
                let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return b.notifyManager.batch(() => ((0, p._)(this, r).findAll(e).forEach(e => {
                    e.invalidate()
                }), e?.refetchType === "none") ? Promise.resolve() : this.refetchQueries({
                    ...e,
                    type: e?.refetchType ?? e?.type ?? "active"
                }, t))
            }
            refetchQueries(e) {
                let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    i = {
                        ...t,
                        cancelRefetch: t.cancelRefetch ?? !0
                    };
                return Promise.all(b.notifyManager.batch(() => (0, p._)(this, r).findAll(e).filter(e => !e.isDisabled() && !e.isStatic()).map(e => {
                    let t = e.fetch(void 0, i);
                    return i.throwOnError || (t = t.catch(y.noop)), "paused" === e.state.fetchStatus ? Promise.resolve() : t
                }))).then(y.noop)
            }
            fetchQuery(e) {
                let t = this.defaultQueryOptions(e);
                void 0 === t.retry && (t.retry = !1);
                let i = (0, p._)(this, r).build(this, t);
                return i.isStaleByTime((0, y.resolveStaleTime)(t.staleTime, i)) ? i.fetch(t) : Promise.resolve(i.state.data)
            }
            prefetchQuery(e) {
                return this.fetchQuery(e).then(y.noop).catch(y.noop)
            }
            fetchInfiniteQuery(e) {
                return e.behavior = (0, U.infiniteQueryBehavior)(e.pages), this.fetchQuery(e)
            }
            prefetchInfiniteQuery(e) {
                return this.fetchInfiniteQuery(e).then(y.noop).catch(y.noop)
            }
            ensureInfiniteQueryData(e) {
                return e.behavior = (0, U.infiniteQueryBehavior)(e.pages), this.ensureQueryData(e)
            }
            resumePausedMutations() {
                return G.onlineManager.isOnline() ? (0, p._)(this, n).resumePausedMutations() : Promise.resolve()
            }
            getQueryCache() {
                return (0, p._)(this, r)
            }
            getMutationCache() {
                return (0, p._)(this, n)
            }
            getDefaultOptions() {
                return (0, p._)(this, o)
            }
            setDefaultOptions(e) {
                (0, m._)(this, o, e)
            }
            setQueryDefaults(e, t) {
                (0, p._)(this, l).set((0, y.hashKey)(e), {
                    queryKey: e,
                    defaultOptions: t
                })
            }
            getQueryDefaults(e) {
                let t = [...(0, p._)(this, l).values()],
                    i = {};
                return t.forEach(t => {
                    (0, y.partialMatchKey)(e, t.queryKey) && Object.assign(i, t.defaultOptions)
                }), i
            }
            setMutationDefaults(e, t) {
                (0, p._)(this, u).set((0, y.hashKey)(e), {
                    mutationKey: e,
                    defaultOptions: t
                })
            }
            getMutationDefaults(e) {
                let t = [...(0, p._)(this, u).values()],
                    i = {};
                return t.forEach(t => {
                    (0, y.partialMatchKey)(e, t.mutationKey) && Object.assign(i, t.defaultOptions)
                }), i
            }
            defaultQueryOptions(e) {
                if (e._defaulted) return e;
                let t = {
                    ...(0, p._)(this, o).queries,
                    ...this.getQueryDefaults(e.queryKey),
                    ...e,
                    _defaulted: !0
                };
                return t.queryHash || (t.queryHash = (0, y.hashQueryKeyByOptions)(t.queryKey, t)), void 0 === t.refetchOnReconnect && (t.refetchOnReconnect = "always" !== t.networkMode), void 0 === t.throwOnError && (t.throwOnError = !!t.suspense), !t.networkMode && t.persister && (t.networkMode = "offlineFirst"), t.queryFn === y.skipToken && (t.enabled = !1), t
            }
            defaultMutationOptions(e) {
                return e?._defaulted ? e : {
                    ...(0, p._)(this, o).mutations,
                    ...e?.mutationKey && this.getMutationDefaults(e.mutationKey),
                    ...e,
                    _defaulted: !0
                }
            }
            clear() {
                (0, p._)(this, r).clear(), (0, p._)(this, n).clear()
            }
            constructor(e = {}) {
                (0, f._)(this, r, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, n, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, o, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, l, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, u, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, h, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, c, {
                    writable: !0,
                    value: void 0
                }), (0, f._)(this, d, {
                    writable: !0,
                    value: void 0
                }), (0, m._)(this, r, e.queryCache || new A), (0, m._)(this, n, e.mutationCache || new O), (0, m._)(this, o, e.defaultOptions || {}), (0, m._)(this, l, new Map), (0, m._)(this, u, new Map), (0, m._)(this, h, 0)
            }
        });
    e.s(["QueryClient", 0, R], 910030)
}, 691681, e => {
    "use strict";
    var t = e.i(827700),
        i = e.i(805502),
        a = e.i(7284),
        s = e.i(371847);
    let r = {
            Small: "padding-xsmall",
            Medium: "padding-small",
            Large: "padding-small"
        },
        n = {
            Utility: "bg-action-link",
            OverMedia: "bg-over-media-100"
        };
    e.s(["CloseAffordance", 0, e => {
        let {
            variant: o,
            size: l,
            isCircular: u,
            className: h,
            ...c
        } = e;
        return s.default.createElement("button", {
            type: "button",
            className: (0, a.default)("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", t.interactable, n[o], r[l], u && "radius-circle", h),
            ...c
        }, s.default.createElement(t.StateLayer, null), s.default.createElement(i.Icon, {
            name: "icon-regular-x",
            size: l
        }))
    }])
}, 734988, 13522, e => {
    "use strict";
    var t = e.i(371847),
        i = e.i(809804);
    e.s(["createContext", 0, function(e, a) {
        let s = t.createContext(a),
            r = e => {
                let {
                    children: a,
                    ...r
                } = e, n = t.useMemo(() => r, Object.values(r));
                return (0, i.jsx)(s.Provider, {
                    value: n,
                    children: a
                })
            };
        return r.displayName = e + "Provider", [r, function(i) {
            let r = t.useContext(s);
            if (r) return r;
            if (void 0 !== a) return a;
            throw Error(`\`${i}\` must be used within \`${e}\``)
        }]
    }, "createContextScope", 0, function(e) {
        let a = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
            s = [],
            r = () => {
                let i = s.map(e => t.createContext(e));
                return function(a) {
                    let s = a?.[e] || i;
                    return t.useMemo(() => ({
                        [`__scope${e}`]: {
                            ...a,
                            [e]: s
                        }
                    }), [a, s])
                }
            };
        return r.scopeName = e, [function(a, r) {
            let n = t.createContext(r),
                o = s.length;
            s = [...s, r];
            let l = a => {
                let {
                    scope: s,
                    children: r,
                    ...l
                } = a, u = s?.[e]?.[o] || n, h = t.useMemo(() => l, Object.values(l));
                return (0, i.jsx)(u.Provider, {
                    value: h,
                    children: r
                })
            };
            return l.displayName = a + "Provider", [l, function(i, s) {
                let l = s?.[e]?.[o] || n,
                    u = t.useContext(l);
                if (u) return u;
                if (void 0 !== r) return r;
                throw Error(`\`${i}\` must be used within \`${a}\``)
            }]
        }, function() {
            for (var e = arguments.length, i = Array(e), a = 0; a < e; a++) i[a] = arguments[a];
            let s = i[0];
            if (1 === i.length) return s;
            let r = () => {
                let e = i.map(e => ({
                    useScope: e(),
                    scopeName: e.scopeName
                }));
                return function(i) {
                    let a = e.reduce((e, t) => {
                        let {
                            useScope: a,
                            scopeName: s
                        } = t, r = a(i)[`__scope${s}`];
                        return {
                            ...e,
                            ...r
                        }
                    }, {});
                    return t.useMemo(() => ({
                        [`__scope${s.scopeName}`]: a
                    }), [a])
                }
            };
            return r.scopeName = s.scopeName, r
        }(r, ...a)]
    }], 734988);
    var a = globalThis?.document ? t.useLayoutEffect : () => {};
    e.s(["useLayoutEffect", 0, a], 13522)
}, 481010, e => {
    "use strict";
    var t = e.i(371847),
        i = e.i(13522),
        a = t[" useId ".trim().toString()] || (() => void 0),
        s = 0;
    e.s(["useId", 0, function(e) {
        let [r, n] = t.useState(a());
        return (0, i.useLayoutEffect)(() => {
            e || n(e => e ?? String(s++))
        }, [e]), e || (r ? `radix-${r}` : "")
    }])
}, 823499, e => {
    "use strict";
    var t = e.i(371847);
    e.s(["useCallbackRef", 0, function(e) {
        let i = t.useRef(e);
        return t.useEffect(() => {
            i.current = e
        }), t.useMemo(() => function() {
            for (var e = arguments.length, t = Array(e), a = 0; a < e; a++) t[a] = arguments[a];
            return i.current?.(...t)
        }, [])
    }])
}, 145420, e => {
    "use strict";
    var t = e.i(245837),
        i = e.i(646424),
        a = e.i(587541);
    let s = () => a.Url.parse(t.default.metricsApi).getOrThrow().withPath("/v1/games/report-event"),
        r = () => a.Url.parse(`https://assetgame.${t.default.domain}`).getOrThrow().withPath("/game/report-stats"),
        n = (e, t, a) => {
            try {
                i.postUntyped(e().withSearchParams({
                    name: t,
                    ...a
                }), "", {
                    credentials: "include",
                    keepalive: !0,
                    signal: "u" > typeof AbortSignal && "function" == typeof AbortSignal.timeout ? AbortSignal.timeout(3e4) : void 0
                })
            } catch {}
        },
        o = new Map,
        l = (e, t) => {
            let i = Date.now();
            t.forEach(t => {
                let a = o.get(t);
                void 0 !== a && (o.delete(t), n(r, `${t}_${e}`, {
                    value: String(i - a)
                }))
            })
        };
    e.s(["endCancel", 0, function() {
        for (var e = arguments.length, t = Array(e), i = 0; i < e; i++) t[i] = arguments[i];
        l("Cancel", t)
    }, "endFailure", 0, function() {
        for (var e = arguments.length, t = Array(e), i = 0; i < e; i++) t[i] = arguments[i];
        l("Failure", t)
    }, "endSuccess", 0, function() {
        for (var e = arguments.length, t = Array(e), i = 0; i < e; i++) t[i] = arguments[i];
        l("Success", t)
    }, "fireEvent", 0, function() {
        for (var e = arguments.length, t = Array(e), i = 0; i < e; i++) t[i] = arguments[i];
        t.forEach(e => {
            n(s, e)
        })
    }, "start", 0, function() {
        for (var e = arguments.length, t = Array(e), i = 0; i < e; i++) t[i] = arguments[i];
        let a = Date.now();
        t.forEach(e => o.set(e, a))
    }])
}, 778579, 57099, e => {
    "use strict";
    var t = e.i(357355),
        i = e.i(145420),
        a = e.i(880983),
        s = e.i(889375);
    let r = {
            pathname: "",
            context: "unknown"
        },
        n = (e, i, n, o, l, u) => {
            let h;
            if (null == t.window) return;
            let {
                pathname: c
            } = t.window.location;
            r.pathname !== c && (r = {
                pathname: c,
                context: "unknown"
            }), null != i && "" !== i && "unknown" !== i && (r.context = i), (0, s.sendEvent)(e, r.context, {
                lType: "protocol",
                pid: n ?? void 0,
                refuid: o ?? void 0,
                pg: (h = (0, a.stripLocalePrefix)(c).toLowerCase()).endsWith("profile") ? "profile" : h.startsWith("/develop") ? "develop" : h.startsWith("/discover") ? "games" : "gameDetail",
                joinAttemptId: l ?? void 0,
                ...null == u ? {} : {
                    actionType: u
                }
            })
        },
        o = {
            startClientAttempted: "clientStartAttempt",
            startClientSucceeded: "clientStartSuccessWeb",
            beginInstall: "installBegin",
            successfulInstall: "installSuccess",
            manualDownload: "manualDownload"
        },
        l = {
            startClientAttempted: ["GameLaunchAttempt_<os>", "GameLaunchAttempt_<os>_<launchmethod>"],
            startClientSucceeded: ["GameLaunchSuccessWeb_<os>", "GameLaunchSuccessWeb_<os>_<launchmethod>"]
        };
    e.s(["logGameLaunchEvent", 0, (e, t, a) => {
        let {
            launchMethod: s,
            params: r
        } = a, u = "Windows" === e ? "Win32" : e;
        (0, i.fireEvent)(...(l[t] ?? []).map(e => e.replace("<os>", u).replace("<launchmethod>", s))), n(o[t], null, "placeId" in r ? r.placeId : void 0)
    }, "sendGamePlayEvent", 0, n], 57099);
    let u = (e, t, i, a) => {
        let r = Object.fromEntries(Object.entries(i).filter(e => {
            let [t] = e;
            return "ctx" !== t
        }));
        (0, s.sendEvent)(e, t, r)
    };
    e.s(["eventTypes", 0, {
        formInteraction: "formInteraction",
        modalAction: "modalAction",
        pageLoad: "pageLoad",
        buttonClick: "buttonClick"
    }, "sendEvent", 0, (e, t) => {
        let {
            name: i,
            type: a,
            context: s,
            requiredParams: r
        } = e, n = {
            btn: i,
            ...t
        };
        Array.isArray(r) && r.forEach(e => {
            Object.hasOwn(n, e) || console.error(`A required event parameter '${e}' is not provided`)
        }), u(a, s, n)
    }, "sendEventWithTarget", 0, u, "sendGamePlayEvent", 0, (e, t, i, a, s) => {
        n("gamePlayIntent", e, t, i, a, s)
    }, "targetTypes", 0, {
        DEFAULT: 0,
        WWW: 1,
        STUDIO: 2,
        DIAGNOSTIC: 3
    }], 778579)
}, 309937, e => {
    "use strict";
    var t = e.i(357355),
        i = e.i(792519),
        a = e.i(347330),
        s = e.i(813608);
    e.s(["authenticatedUser", 0, () => {
        let e = (0, a.getCurrentUser)();
        return null == e ? null : {
            isAuthenticated: !0,
            id: (0, i.userIdToNumber)(e.id),
            name: e.userName ?? null,
            displayName: e.displayName ?? null,
            created: t.document?.documentElement.dataset[s.userDataAttrs.created] ?? null,
            isUnder13: e.isUnder13,
            isPremiumUser: e.isPremiumUser,
            hasVerifiedBadge: e.isVerified
        }
    }, "isAuthenticated", 0, () => null != (0, a.getCurrentUser)(), "isBlackbirdUser", 0, () => (0, a.getCurrentUser)()?.membership === "blackbird", "isUnder13", 0, () => (0, a.getCurrentUser)()?.isUnder13 ?? !1, "userId", 0, () => {
        let e = (0, a.getCurrentUser)();
        return null == e ? null : (0, i.userIdToNumber)(e.id)
    }])
}, 371078, e => {
    "use strict";
    var t = e.i(519003);
    e.s(["getAbsoluteUrl", 0, e => {
        let i;
        if (0 === e.length || /^([a-z]+:\/\/|\/\/)/.test(e)) return e;
        let a = e;
        if (!e.startsWith("/")) {
            let t = window.location.pathname;
            a = t.slice(0, t.lastIndexOf("/") + 1) + e
        }
        let s = (i = (0, t.getPageBaseUrls)().rootDomain, {
            "/game/report-stats": `https://assetgame.${i}/game/report-stats`,
            "/game/report-event": `https://metrics.${i}/v1/games/report-event`,
            "/catalog/html": `https://search.${i}/catalog/html`,
            "/catalog/json": `https://search.${i}/catalog/json`,
            "/catalog/contents": `https://search.${i}/catalog/contents`,
            "/catalog/items": `https://search.${i}/catalog/items`,
            "/asset-hash-thumbnail/image": `https://assetgame.${i}/asset-hash-thumbnail/image`,
            "/asset-hash-thumbnail/json": `https://assetgame.${i}/asset-hash-thumbnail/json`,
            "/asset-thumbnail-3d/json": `https://assetgame.${i}/asset-thumbnail-3d/json`,
            "/asset-thumbnail/image": `https://assetgame.${i}/asset-thumbnail/image`,
            "/asset-thumbnail/json": `https://assetgame.${i}/asset-thumbnail/json`,
            "/asset-thumbnail/url": `https://assetgame.${i}/asset-thumbnail/url`,
            "/asset/request-thumbnail-fix": `https://assetgame.${i}/asset/request-thumbnail-fix`
        })[a.toLowerCase()];
        return void 0 === s && (s = `${window.location.protocol}//${window.location.hostname}${a}`), s
    }])
}, 423517, 257771, e => {
    "use strict";
    let t = "experimentation",
        i = "layer",
        a = "experiment",
        s = "isAudienceSpecified",
        r = "isAudienceMember",
        n = "userAgent",
        o = "platformType",
        l = "ptid",
        u = "segment",
        h = "experiment_variant",
        c = "hashUnit",
        d = "hashValue",
        p = "allocKey",
        f = "allocValue",
        m = "holdout";
    e.s(["DEFAULT_ROBLOX_PROJECT", 0, 1, "EXPERIMENTATION_TARGET_NAME", 0, t, "EXPOSED_EVENT_NAME", 0, "expExposed", "EXPOSURE_LOGGING_ASSIGNED_EXPERIMENT_VARIABLES_VARIANT_KEY", 0, h, "EXPOSURE_LOGGING_ASSIGNED_SEGMENT_KEY", 0, u, "EXPOSURE_LOGGING_EXPERIMENT_NAME_KEY", 0, a, "EXPOSURE_LOGGING_HOLDOUT_GROUP_EXPERIMENT_NAME_KEY", 0, m, "EXPOSURE_LOGGING_IS_AUDIENCE_MEMBER_KEY", 0, r, "EXPOSURE_LOGGING_IS_AUDIENCE_SPECIFIED_KEY", 0, s, "EXPOSURE_LOGGING_LAYER_NAME_KEY", 0, i, "EXPOSURE_LOGGING_PLATFORM_TYPE_ID_KEY", 0, l, "EXPOSURE_LOGGING_PLATFORM_TYPE_KEY", 0, o, "EXPOSURE_LOGGING_PRIMARY_UNIT_ALLOC_VALUE_KEY", 0, f, "EXPOSURE_LOGGING_PRIMARY_UNIT_ALLOC_VARIABLE_KEY", 0, p, "EXPOSURE_LOGGING_PRIMARY_UNIT_VALUE_KEY", 0, d, "EXPOSURE_LOGGING_PRIMARY_UNIT_VARIABLE_KEY", 0, c, "EXPOSURE_LOGGING_USER_AGENT_KEY", 0, n], 423517), e.s(["buildLayerExposureEvent", 0, (e, g, _, y) => {
        let E = e.layers[g],
            b = {
                uid: _.toString(),
                btid: y,
                project: e.projectId?.toString(),
                version: e.version?.toString(),
                ts: Date.now().toString(),
                lt: new Date().toISOString(),
                target: t
            },
            w = {
                [i]: g,
                [a]: E.experimentName,
                [s]: E.isAudienceSpecified?.toString(),
                [r]: E.isAudienceMember?.toString(),
                [n]: e.userAgent,
                [o]: e.platformType,
                [l]: e.platformTypeId?.toString(),
                [u]: E.segment?.toString(),
                [h]: E.experimentVariant,
                [c]: E.primaryUnit,
                [d]: E.primaryUnitValue?.toString(),
                [p]: E.primaryUnit,
                [f]: E.primaryUnitValue?.toString(),
                [m]: E.holdoutGroupExperimentName
            },
            A = {
                ...b,
                ...w
            };
        return Object.keys(A).forEach(e => {
            A[e] = A[e] ?? ""
        }), A
    }], 257771)
}, 175067, e => {
    "use strict";
    let t = null;
    e.s(["getGameLauncher", 0, () => t, "setGameLauncher", 0, e => {
        t = e
    }])
}, 266712, 567950, e => {
    "use strict";
    let t = (e, t, i) => new Promise(a => {
        let s = new CustomEvent(e, {
            cancelable: !0,
            detail: t(a)
        });
        window.dispatchEvent(s) && a(i)
    });
    e.s(["requestFromContainer", 0, t], 567950), e.s(["startAccessManagementUpsell", 0, e => {
        let {
            featureName: i,
            redirectLink: a,
            ampFeatureCheckData: s = [],
            isAsyncCall: r = !0,
            usePrologue: n = !1,
            ampRecourseData: o = null,
            featureSpecificData: l,
            namespace: u,
            wizardIntent: h
        } = e;
        return t("StartAccessManagementUpsell", e => ({
            featureName: i,
            redirectLink: a ?? null,
            ampFeatureCheckData: s,
            isAsyncCall: r,
            usePrologue: n,
            ampRecourseData: o,
            featureSpecificData: l ?? null,
            namespace: u ?? null,
            wizardIntent: h ?? null,
            closeCallback: t => {
                e("Granted" === t)
            }
        }), !1)
    }], 266712)
}]);

//# debugId=d1ef1028-6bc8-e60f-4775-815633e2a5f0
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0evupj9meb-o7.js.map