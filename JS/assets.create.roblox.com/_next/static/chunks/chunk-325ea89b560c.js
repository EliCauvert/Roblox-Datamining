;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "decd3822-243a-8a7d-04fe-26e9092db6de")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 402793, 757400, 158304, 854530, 422176, a => {
        function b(a, b, c) {
            if (!b.has(a)) throw TypeError("attempted to " + c + " private field on non-instance");
            return b.get(a)
        }

        function c(a, b) {
            if (b.has(a)) throw TypeError("Cannot initialize the same private elements twice on an object")
        }
        a.s(["_", 0, b], 757400), a.s(["_", 0, function(a, c) {
            var d = b(a, c, "get");
            return d.get ? d.get.call(a) : d.value
        }], 402793), a.s(["_", 0, c], 158304), a.s(["_", 0, function(a, b, d) {
            c(a, b), b.set(a, d)
        }], 854530), a.s(["_", 0, function(a, c, d) {
            var e = b(a, c, "set");
            if (e.set) e.set.call(a, d);
            else {
                if (!e.writable) throw TypeError("attempted to set read only private field");
                e.value = d
            }
            return d
        }], 422176)
    }, 284412, 261554, a => {
        a.s(["_", 0, function(a, b, c) {
            if (!b.has(a)) throw TypeError("attempted to get private field on non-instance");
            return c
        }], 284412);
        var b = a.i(158304);
        a.s(["_", 0, function(a, c) {
            (0, b._)(a, c), c.add(a)
        }], 261554)
    }, 461736, a => {
        var b, c, d, e = a.i(402793),
            f = a.i(854530),
            g = a.i(422176),
            h = a.i(455596),
            i = a.i(463146),
            j = new(b = new WeakMap, c = new WeakMap, d = new WeakMap, class extends h.f {
                onSubscribe() {
                    (0, e._)(this, c) || this.setEventListener((0, e._)(this, d))
                }
                onUnsubscribe() {
                    var a;
                    this.hasListeners() || (null == (a = (0, e._)(this, c)) || a.call(this), (0, g._)(this, c, void 0))
                }
                setEventListener(a) {
                    var b;
                    (0, g._)(this, d, a), null == (b = (0, e._)(this, c)) || b.call(this), (0, g._)(this, c, a(a => {
                        "boolean" == typeof a ? this.setFocused(a) : this.onFocus()
                    }))
                }
                setFocused(a) {
                    (0, e._)(this, b) !== a && ((0, g._)(this, b, a), this.onFocus())
                }
                onFocus() {
                    let a = this.isFocused();
                    this.listeners.forEach(b => {
                        b(a)
                    })
                }
                isFocused() {
                    var a;
                    return "boolean" == typeof(0, e._)(this, b) ? (0, e._)(this, b) : (null == (a = globalThis.document) ? void 0 : a.visibilityState) !== "hidden"
                }
                constructor() {
                    super(), (0, f._)(this, b, {
                        writable: !0,
                        value: void 0
                    }), (0, f._)(this, c, {
                        writable: !0,
                        value: void 0
                    }), (0, f._)(this, d, {
                        writable: !0,
                        value: void 0
                    }), (0, g._)(this, d, a => {
                        if (!i.l && window.addEventListener) {
                            let b = () => a();
                            return window.addEventListener("visibilitychange", b, !1), () => {
                                window.removeEventListener("visibilitychange", b)
                            }
                        }
                    })
                }
            });
        a.s(["f", 0, j])
    }, 176522, a => {
        let b, c, d, e, f, g;
        var h = a.i(323292).T,
            i = (b = [], c = 0, d = a => {
                a()
            }, e = a => {
                a()
            }, f = h, {
                batch: a => {
                    let g;
                    c++;
                    try {
                        g = a()
                    } finally {
                        let a;
                        --c || (a = b, b = [], a.length && f(() => {
                            e(() => {
                                a.forEach(a => {
                                    d(a)
                                })
                            })
                        }))
                    }
                    return g
                },
                batchCalls: a => function() {
                    for (var b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                    g(() => {
                        a(...c)
                    })
                },
                schedule: g = a => {
                    c ? b.push(a) : f(() => {
                        d(a)
                    })
                },
                setNotifyFunction: a => {
                    d = a
                },
                setBatchNotifyFunction: a => {
                    e = a
                },
                setScheduler: a => {
                    f = a
                }
            });
        a.s(["f", 0, i])
    }, 458330, a => {
        var b, c, d, e = a.i(402793),
            f = a.i(854530),
            g = a.i(422176),
            h = a.i(455596),
            i = a.i(463146),
            j = new(b = new WeakMap, c = new WeakMap, d = new WeakMap, class extends h.f {
                onSubscribe() {
                    (0, e._)(this, c) || this.setEventListener((0, e._)(this, d))
                }
                onUnsubscribe() {
                    var a;
                    this.hasListeners() || (null == (a = (0, e._)(this, c)) || a.call(this), (0, g._)(this, c, void 0))
                }
                setEventListener(a) {
                    var b;
                    (0, g._)(this, d, a), null == (b = (0, e._)(this, c)) || b.call(this), (0, g._)(this, c, a(this.setOnline.bind(this)))
                }
                setOnline(a) {
                    (0, e._)(this, b) !== a && ((0, g._)(this, b, a), this.listeners.forEach(b => {
                        b(a)
                    }))
                }
                isOnline() {
                    return (0, e._)(this, b)
                }
                constructor() {
                    super(), (0, f._)(this, b, {
                        writable: !0,
                        value: !0
                    }), (0, f._)(this, c, {
                        writable: !0,
                        value: void 0
                    }), (0, f._)(this, d, {
                        writable: !0,
                        value: void 0
                    }), (0, g._)(this, d, a => {
                        if (!i.l && window.addEventListener) {
                            let b = () => a(!0),
                                c = () => a(!1);
                            return window.addEventListener("online", b, !1), window.addEventListener("offline", c, !1), () => {
                                window.removeEventListener("online", b), window.removeEventListener("offline", c)
                            }
                        }
                    })
                }
            });
        a.s(["f", 0, j])
    }, 230699, 605, a => {
        var b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y, z, A, B, C, D, E, F, G, H = a.i(402793),
            I = a.i(854530),
            J = a.i(422176),
            K = a.i(284412),
            L = a.i(261554),
            M = a.i(461736),
            N = a.i(176522),
            O = a.i(463146),
            P = a.i(397740),
            Q = a.i(823255),
            R = (b = new WeakMap, c = new WeakMap, d = new WeakMap, e = new WeakMap, f = new WeakMap, g = new WeakMap, h = new WeakMap, i = new WeakSet, class extends Q.f {
                get meta() {
                    return this.options.meta
                }
                get promise() {
                    var a;
                    return null == (a = (0, H._)(this, f)) ? void 0 : a.promise
                }
                setOptions(a) {
                    if (this.options = {
                            ...(0, H._)(this, g),
                            ...a
                        }, this.updateGcTime(this.options.gcTime), this.state && void 0 === this.state.data) {
                        let a = T(this.options);
                        void 0 !== a.data && (this.setData(a.data, {
                            updatedAt: a.dataUpdatedAt,
                            manual: !0
                        }), (0, J._)(this, b, a))
                    }
                }
                optionalRemove() {
                    this.observers.length || "idle" !== this.state.fetchStatus || (0, H._)(this, d).remove(this)
                }
                setData(a, b) {
                    let c = (0, O.M)(this.state.data, a, this.options);
                    return (0, K._)(this, i, U).call(this, {
                        data: c,
                        type: "success",
                        dataUpdatedAt: null == b ? void 0 : b.updatedAt,
                        manual: null == b ? void 0 : b.manual
                    }), c
                }
                setState(a, b) {
                    (0, K._)(this, i, U).call(this, {
                        type: "setState",
                        state: a,
                        setStateOptions: b
                    })
                }
                cancel(a) {
                    var b, c;
                    let d = null == (b = (0, H._)(this, f)) ? void 0 : b.promise;
                    return null == (c = (0, H._)(this, f)) || c.cancel(a), d ? d.then(O.z).catch(O.z) : Promise.resolve()
                }
                destroy() {
                    super.destroy(), this.cancel({
                        silent: !0
                    })
                }
                reset() {
                    this.destroy(), this.setState((0, H._)(this, b))
                }
                isActive() {
                    return this.observers.some(a => !1 !== (0, O.O)(a.options.enabled, this))
                }
                isDisabled() {
                    return this.getObserversCount() > 0 ? !this.isActive() : this.options.queryFn === O.V || this.state.dataUpdateCount + this.state.errorUpdateCount === 0
                }
                isStatic() {
                    return this.getObserversCount() > 0 && this.observers.some(a => "static" === (0, O.H)(a.options.staleTime, this))
                }
                isStale() {
                    return this.getObserversCount() > 0 ? this.observers.some(a => a.getCurrentResult().isStale) : void 0 === this.state.data || this.state.isInvalidated
                }
                isStaleByTime() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 0;
                    return void 0 === this.state.data || "static" !== a && (!!this.state.isInvalidated || !(0, O.C)(this.state.dataUpdatedAt, a))
                }
                onFocus() {
                    var a;
                    let b = this.observers.find(a => a.shouldFetchOnWindowFocus());
                    null == b || b.refetch({
                        cancelRefetch: !1
                    }), null == (a = (0, H._)(this, f)) || a.continue()
                }
                onOnline() {
                    var a;
                    let b = this.observers.find(a => a.shouldFetchOnReconnect());
                    null == b || b.refetch({
                        cancelRefetch: !1
                    }), null == (a = (0, H._)(this, f)) || a.continue()
                }
                addObserver(a) {
                    this.observers.includes(a) || (this.observers.push(a), this.clearGcTimeout(), (0, H._)(this, d).notify({
                        type: "observerAdded",
                        query: this,
                        observer: a
                    }))
                }
                removeObserver(a) {
                    this.observers.includes(a) && (this.observers = this.observers.filter(b => b !== a), this.observers.length || ((0, H._)(this, f) && ((0, H._)(this, h) ? (0, H._)(this, f).cancel({
                        revert: !0
                    }) : (0, H._)(this, f).cancelRetry()), this.scheduleGc()), (0, H._)(this, d).notify({
                        type: "observerRemoved",
                        query: this,
                        observer: a
                    }))
                }
                getObserversCount() {
                    return this.observers.length
                }
                invalidate() {
                    this.state.isInvalidated || (0, K._)(this, i, U).call(this, {
                        type: "invalidate"
                    })
                }
                async fetch(a, b) {
                    var g, j, k, l, m, n, o, p, q, r, s, t;
                    let u;
                    if ("idle" !== this.state.fetchStatus && (null == (g = (0, H._)(this, f)) ? void 0 : g.status()) !== "rejected") {
                        if (void 0 !== this.state.data && (null == b ? void 0 : b.cancelRefetch)) this.cancel({
                            silent: !0
                        });
                        else if ((0, H._)(this, f)) return (0, H._)(this, f).continueRetry(), (0, H._)(this, f).promise
                    }
                    if (a && this.setOptions(a), !this.options.queryFn) {
                        let a = this.observers.find(a => a.options.queryFn);
                        a && this.setOptions(a.options)
                    }
                    let v = new AbortController,
                        w = a => {
                            Object.defineProperty(a, "signal", {
                                enumerable: !0,
                                get: () => ((0, J._)(this, h, !0), v.signal)
                            })
                        },
                        x = () => {
                            let a, c = (0, O.W)(this.options, b),
                                d = (w(a = {
                                    client: (0, H._)(this, e),
                                    queryKey: this.queryKey,
                                    meta: this.meta
                                }), a);
                            return ((0, J._)(this, h, !1), this.options.persister) ? this.options.persister(c, d, this) : c(d)
                        },
                        y = (w(u = {
                            fetchOptions: b,
                            options: this.options,
                            queryKey: this.queryKey,
                            client: (0, H._)(this, e),
                            state: this.state,
                            fetchFn: x
                        }), u);
                    null == (j = this.options.behavior) || j.onFetch(y, this), (0, J._)(this, c, this.state), ("idle" === this.state.fetchStatus || this.state.fetchMeta !== (null == (k = y.fetchOptions) ? void 0 : k.meta)) && (0, K._)(this, i, U).call(this, {
                        type: "fetch",
                        meta: null == (l = y.fetchOptions) ? void 0 : l.meta
                    }), (0, J._)(this, f, (0, P.v)({
                        initialPromise: null == b ? void 0 : b.initialPromise,
                        fn: y.fetchFn,
                        onCancel: a => {
                            a instanceof P.x && a.revert && this.setState({
                                ...(0, H._)(this, c),
                                fetchStatus: "idle"
                            }), v.abort()
                        },
                        onFail: (a, b) => {
                            (0, K._)(this, i, U).call(this, {
                                type: "failed",
                                failureCount: a,
                                error: b
                            })
                        },
                        onPause: () => {
                            (0, K._)(this, i, U).call(this, {
                                type: "pause"
                            })
                        },
                        onContinue: () => {
                            (0, K._)(this, i, U).call(this, {
                                type: "continue"
                            })
                        },
                        retry: y.options.retry,
                        retryDelay: y.options.retryDelay,
                        networkMode: y.options.networkMode,
                        canRun: () => !0
                    }));
                    try {
                        let a = await (0, H._)(this, f).start();
                        if (void 0 === a) throw Error("".concat(this.queryHash, " data is undefined"));
                        return this.setData(a), null == (m = (n = (0, H._)(this, d).config).onSuccess) || m.call(n, a, this), null == (o = (p = (0, H._)(this, d).config).onSettled) || o.call(p, a, this.state.error, this), a
                    } catch (a) {
                        if (a instanceof P.x) {
                            if (a.silent) return (0, H._)(this, f).promise;
                            else if (a.revert) {
                                if (void 0 === this.state.data) throw a;
                                return this.state.data
                            }
                        }
                        throw (0, K._)(this, i, U).call(this, {
                            type: "error",
                            error: a
                        }), null == (q = (r = (0, H._)(this, d).config).onError) || q.call(r, a, this), null == (s = (t = (0, H._)(this, d).config).onSettled) || s.call(t, this.state.data, a, this), a
                    } finally {
                        this.scheduleGc()
                    }
                }
                constructor(a) {
                    var j;
                    super(), (0, L._)(this, i), (0, I._)(this, b, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, c, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, d, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, e, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, f, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, g, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, h, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, h, !1), (0, J._)(this, g, a.defaultOptions), this.setOptions(a.options), this.observers = [], (0, J._)(this, e, a.client), (0, J._)(this, d, (0, H._)(this, e).getQueryCache()), this.queryKey = a.queryKey, this.queryHash = a.queryHash, (0, J._)(this, b, T(this.options)), this.state = null != (j = a.state) ? j : (0, H._)(this, b), this.scheduleGc()
                }
            });

        function S(a, b) {
            return {
                fetchFailureCount: 0,
                fetchFailureReason: null,
                fetchStatus: (0, P.e)(b.networkMode) ? "fetching" : "paused",
                ...void 0 === a && {
                    error: null,
                    status: "pending"
                }
            }
        }

        function T(a) {
            let b = "function" == typeof a.initialData ? a.initialData() : a.initialData,
                c = void 0 !== b,
                d = c ? "function" == typeof a.initialDataUpdatedAt ? a.initialDataUpdatedAt() : a.initialDataUpdatedAt : 0;
            return {
                data: b,
                dataUpdateCount: 0,
                dataUpdatedAt: c ? null != d ? d : Date.now() : 0,
                error: null,
                errorUpdateCount: 0,
                errorUpdatedAt: 0,
                fetchFailureCount: 0,
                fetchFailureReason: null,
                fetchMeta: null,
                isInvalidated: !1,
                status: c ? "success" : "pending",
                fetchStatus: "idle"
            }
        }

        function U(a) {
            let b = b => {
                var d, e;
                switch (a.type) {
                    case "failed":
                        return {
                            ...b, fetchFailureCount: a.failureCount, fetchFailureReason: a.error
                        };
                    case "pause":
                        return {
                            ...b, fetchStatus: "paused"
                        };
                    case "continue":
                        return {
                            ...b, fetchStatus: "fetching"
                        };
                    case "fetch":
                        return {
                            ...b, ...S(b.data, this.options), fetchMeta: null != (d = a.meta) ? d : null
                        };
                    case "success":
                        let f = {
                            ...b,
                            data: a.data,
                            dataUpdateCount: b.dataUpdateCount + 1,
                            dataUpdatedAt: null != (e = a.dataUpdatedAt) ? e : Date.now(),
                            error: null,
                            isInvalidated: !1,
                            status: "success",
                            ...!a.manual && {
                                fetchStatus: "idle",
                                fetchFailureCount: 0,
                                fetchFailureReason: null
                            }
                        };
                        return (0, J._)(this, c, a.manual ? f : void 0), f;
                    case "error":
                        let g = a.error;
                        return {
                            ...b, error: g, errorUpdateCount: b.errorUpdateCount + 1, errorUpdatedAt: Date.now(), fetchFailureCount: b.fetchFailureCount + 1, fetchFailureReason: g, fetchStatus: "idle", status: "error"
                        };
                    case "invalidate":
                        return {
                            ...b, isInvalidated: !0
                        };
                    case "setState":
                        return {
                            ...b, ...a.state
                        }
                }
            };
            this.state = b(this.state), N.f.batch(() => {
                this.observers.forEach(a => {
                    a.onQueryUpdate()
                }), (0, H._)(this, d).notify({
                    query: this,
                    type: "updated",
                    action: a
                })
            })
        }
        a.s(["W", 0, S, "X", 0, R], 605);
        var V = a.i(455596),
            W = a.i(679986),
            X = a.i(323292),
            Y = (j = new WeakMap, k = new WeakMap, l = new WeakMap, m = new WeakMap, n = new WeakMap, o = new WeakMap, p = new WeakMap, q = new WeakMap, r = new WeakMap, s = new WeakMap, t = new WeakMap, u = new WeakMap, v = new WeakMap, w = new WeakMap, x = new WeakMap, y = new WeakSet, z = new WeakSet, A = new WeakSet, B = new WeakSet, C = new WeakSet, D = new WeakSet, E = new WeakSet, F = new WeakSet, G = new WeakSet, class extends V.f {
                bindMethods() {
                    this.refetch = this.refetch.bind(this)
                }
                onSubscribe() {
                    1 === this.listeners.size && ((0, H._)(this, k).addObserver(this), Z((0, H._)(this, k), this.options) ? (0, K._)(this, y, ab).call(this) : this.updateResult(), (0, K._)(this, C, af).call(this))
                }
                onUnsubscribe() {
                    this.hasListeners() || this.destroy()
                }
                shouldFetchOnReconnect() {
                    return $((0, H._)(this, k), this.options, this.options.refetchOnReconnect)
                }
                shouldFetchOnWindowFocus() {
                    return $((0, H._)(this, k), this.options, this.options.refetchOnWindowFocus)
                }
                destroy() {
                    this.listeners = new Set, (0, K._)(this, D, ag).call(this), (0, K._)(this, E, ah).call(this), (0, H._)(this, k).removeObserver(this)
                }
                setOptions(a) {
                    let b = this.options,
                        c = (0, H._)(this, k);
                    if (this.options = (0, H._)(this, j).defaultQueryOptions(a), void 0 !== this.options.enabled && "boolean" != typeof this.options.enabled && "function" != typeof this.options.enabled && "boolean" != typeof(0, O.O)(this.options.enabled, (0, H._)(this, k))) throw Error("Expected enabled to be a boolean or a callback that returns a boolean");
                    (0, K._)(this, F, ai).call(this), (0, H._)(this, k).setOptions(this.options), b._defaulted && !(0, O.U)(this.options, b) && (0, H._)(this, j).getQueryCache().notify({
                        type: "observerOptionsUpdated",
                        query: (0, H._)(this, k),
                        observer: this
                    });
                    let d = this.hasListeners();
                    d && _((0, H._)(this, k), c, this.options, b) && (0, K._)(this, y, ab).call(this), this.updateResult(), d && ((0, H._)(this, k) !== c || (0, O.O)(this.options.enabled, (0, H._)(this, k)) !== (0, O.O)(b.enabled, (0, H._)(this, k)) || (0, O.H)(this.options.staleTime, (0, H._)(this, k)) !== (0, O.H)(b.staleTime, (0, H._)(this, k))) && (0, K._)(this, z, ac).call(this);
                    let e = (0, K._)(this, A, ad).call(this);
                    d && ((0, H._)(this, k) !== c || (0, O.O)(this.options.enabled, (0, H._)(this, k)) !== (0, O.O)(b.enabled, (0, H._)(this, k)) || e !== (0, H._)(this, w)) && (0, K._)(this, B, ae).call(this, e)
                }
                getOptimisticResult(a) {
                    var b, c;
                    let d = (0, H._)(this, j).getQueryCache().build((0, H._)(this, j), a),
                        e = this.createResult(d, a);
                    return b = this, c = e, (0, O.U)(b.getCurrentResult(), c) || ((0, J._)(this, m, e), (0, J._)(this, o, this.options), (0, J._)(this, n, (0, H._)(this, k).state)), e
                }
                getCurrentResult() {
                    return (0, H._)(this, m)
                }
                trackResult(a, b) {
                    return new Proxy(a, {
                        get: (a, c) => (this.trackProp(c), null == b || b(c), "promise" !== c || this.options.experimental_prefetchInRender || "pending" !== (0, H._)(this, p).status || (0, H._)(this, p).reject(Error("experimental_prefetchInRender feature flag is not enabled")), Reflect.get(a, c))
                    })
                }
                trackProp(a) {
                    (0, H._)(this, x).add(a)
                }
                getCurrentQuery() {
                    return (0, H._)(this, k)
                }
                refetch() {
                    let {
                        ...a
                    } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return this.fetch({
                        ...a
                    })
                }
                fetchOptimistic(a) {
                    let b = (0, H._)(this, j).defaultQueryOptions(a),
                        c = (0, H._)(this, j).getQueryCache().build((0, H._)(this, j), b);
                    return c.fetch().then(() => this.createResult(c, b))
                }
                fetch(a) {
                    var b;
                    return (0, K._)(this, y, ab).call(this, {
                        ...a,
                        cancelRefetch: null == (b = a.cancelRefetch) || b
                    }).then(() => (this.updateResult(), (0, H._)(this, m)))
                }
                createResult(a, b) {
                    let c, d = (0, H._)(this, k),
                        e = this.options,
                        f = (0, H._)(this, m),
                        g = (0, H._)(this, n),
                        h = (0, H._)(this, o),
                        i = a !== d ? a.state : (0, H._)(this, l),
                        {
                            state: j
                        } = a,
                        u = {
                            ...j
                        },
                        v = !1;
                    if (b._optimisticResults) {
                        let c = this.hasListeners(),
                            f = !c && Z(a, b),
                            g = c && _(a, d, b, e);
                        (f || g) && (u = {
                            ...u,
                            ...S(j.data, a.options)
                        }), "isRestoring" === b._optimisticResults && (u.fetchStatus = "idle")
                    }
                    let {
                        error: w,
                        errorUpdatedAt: x,
                        status: y
                    } = u;
                    c = u.data;
                    let z = !1;
                    if (void 0 !== b.placeholderData && void 0 === c && "pending" === y) {
                        let a;
                        if ((null == f ? void 0 : f.isPlaceholderData) && b.placeholderData === (null == h ? void 0 : h.placeholderData)) a = f.data, z = !0;
                        else {
                            var A;
                            a = "function" == typeof b.placeholderData ? b.placeholderData(null == (A = (0, H._)(this, t)) ? void 0 : A.state.data, (0, H._)(this, t)) : b.placeholderData
                        }
                        void 0 !== a && (y = "success", c = (0, O.M)(null == f ? void 0 : f.data, a, b), v = !0)
                    }
                    if (b.select && void 0 !== c && !z)
                        if (f && c === (null == g ? void 0 : g.data) && b.select === (0, H._)(this, r)) c = (0, H._)(this, s);
                        else try {
                            (0, J._)(this, r, b.select), c = b.select(c), c = (0, O.M)(null == f ? void 0 : f.data, c, b), (0, J._)(this, s, c), (0, J._)(this, q, null)
                        } catch (a) {
                            (0, J._)(this, q, a)
                        }(0, H._)(this, q) && (w = (0, H._)(this, q), c = (0, H._)(this, s), x = Date.now(), y = "error");
                    let B = "fetching" === u.fetchStatus,
                        C = "pending" === y,
                        D = "error" === y,
                        E = C && B,
                        F = void 0 !== c,
                        G = {
                            status: y,
                            fetchStatus: u.fetchStatus,
                            isPending: C,
                            isSuccess: "success" === y,
                            isError: D,
                            isInitialLoading: E,
                            isLoading: E,
                            data: c,
                            dataUpdatedAt: u.dataUpdatedAt,
                            error: w,
                            errorUpdatedAt: x,
                            failureCount: u.fetchFailureCount,
                            failureReason: u.fetchFailureReason,
                            errorUpdateCount: u.errorUpdateCount,
                            isFetched: u.dataUpdateCount > 0 || u.errorUpdateCount > 0,
                            isFetchedAfterMount: u.dataUpdateCount > i.dataUpdateCount || u.errorUpdateCount > i.errorUpdateCount,
                            isFetching: B,
                            isRefetching: B && !C,
                            isLoadingError: D && !F,
                            isPaused: "paused" === u.fetchStatus,
                            isPlaceholderData: v,
                            isRefetchError: D && F,
                            isStale: aa(a, b),
                            refetch: this.refetch,
                            promise: (0, H._)(this, p),
                            isEnabled: !1 !== (0, O.O)(b.enabled, a)
                        };
                    if (this.options.experimental_prefetchInRender) {
                        let b = a => {
                                "error" === G.status ? a.reject(G.error) : void 0 !== G.data && a.resolve(G.data)
                            },
                            c = () => {
                                b((0, J._)(this, p, G.promise = (0, W.f)()))
                            },
                            e = (0, H._)(this, p);
                        switch (e.status) {
                            case "pending":
                                a.queryHash === d.queryHash && b(e);
                                break;
                            case "fulfilled":
                                ("error" === G.status || G.data !== e.value) && c();
                                break;
                            case "rejected":
                                ("error" !== G.status || G.error !== e.reason) && c()
                        }
                    }
                    return G
                }
                updateResult() {
                    let a = (0, H._)(this, m),
                        b = this.createResult((0, H._)(this, k), this.options);
                    if ((0, J._)(this, n, (0, H._)(this, k).state), (0, J._)(this, o, this.options), void 0 !== (0, H._)(this, n).data && (0, J._)(this, t, (0, H._)(this, k)), (0, O.U)(b, a)) return;
                    (0, J._)(this, m, b);
                    let c = () => {
                        if (!a) return !0;
                        let {
                            notifyOnChangeProps: b
                        } = this.options, c = "function" == typeof b ? b() : b;
                        if ("all" === c || !c && !(0, H._)(this, x).size) return !0;
                        let d = new Set(null != c ? c : (0, H._)(this, x));
                        return this.options.throwOnError && d.add("error"), Object.keys((0, H._)(this, m)).some(b => (0, H._)(this, m)[b] !== a[b] && d.has(b))
                    };
                    (0, K._)(this, G, aj).call(this, {
                        listeners: c()
                    })
                }
                onQueryUpdate() {
                    this.updateResult(), this.hasListeners() && (0, K._)(this, C, af).call(this)
                }
                constructor(a, b) {
                    super(), (0, L._)(this, y), (0, L._)(this, z), (0, L._)(this, A), (0, L._)(this, B), (0, L._)(this, C), (0, L._)(this, D), (0, L._)(this, E), (0, L._)(this, F), (0, L._)(this, G), (0, I._)(this, j, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, k, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, l, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, m, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, n, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, o, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, p, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, q, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, r, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, s, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, t, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, u, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, v, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, w, {
                        writable: !0,
                        value: void 0
                    }), (0, I._)(this, x, {
                        writable: !0,
                        value: new Set
                    }), this.options = b, (0, J._)(this, j, a), (0, J._)(this, q, null), (0, J._)(this, p, (0, W.f)()), this.bindMethods(), this.setOptions(b)
                }
            });

        function Z(a, b) {
            return !1 !== (0, O.O)(b.enabled, a) && void 0 === a.state.data && ("error" !== a.state.status || !1 !== b.retryOnMount) || void 0 !== a.state.data && $(a, b, b.refetchOnMount)
        }

        function $(a, b, c) {
            if (!1 !== (0, O.O)(b.enabled, a) && "static" !== (0, O.H)(b.staleTime, a)) {
                let d = "function" == typeof c ? c(a) : c;
                return "always" === d || !1 !== d && aa(a, b)
            }
            return !1
        }

        function _(a, b, c, d) {
            return (a !== b || !1 === (0, O.O)(d.enabled, a)) && (!c.suspense || "error" !== a.state.status) && aa(a, c)
        }

        function aa(a, b) {
            return !1 !== (0, O.O)(b.enabled, a) && a.isStaleByTime((0, O.H)(b.staleTime, a))
        }

        function ab(a) {
            (0, K._)(this, F, ai).call(this);
            let b = (0, H._)(this, k).fetch(this.options, a);
            return (null == a ? void 0 : a.throwOnError) || (b = b.catch(O.z)), b
        }

        function ac() {
            (0, K._)(this, D, ag).call(this);
            let a = (0, O.H)(this.options.staleTime, (0, H._)(this, k));
            if (O.l || (0, H._)(this, m).isStale || !(0, O.u)(a)) return;
            let b = (0, O.C)((0, H._)(this, m).dataUpdatedAt, a);
            (0, J._)(this, u, X.U.setTimeout(() => {
                (0, H._)(this, m).isStale || this.updateResult()
            }, b + 1))
        }

        function ad() {
            var a;
            return null != (a = "function" == typeof this.options.refetchInterval ? this.options.refetchInterval((0, H._)(this, k)) : this.options.refetchInterval) && a
        }

        function ae(a) {
            (0, K._)(this, E, ah).call(this), (0, J._)(this, w, a), !O.l && !1 !== (0, O.O)(this.options.enabled, (0, H._)(this, k)) && (0, O.u)((0, H._)(this, w)) && 0 !== (0, H._)(this, w) && (0, J._)(this, v, X.U.setInterval(() => {
                (this.options.refetchIntervalInBackground || M.f.isFocused()) && (0, K._)(this, y, ab).call(this)
            }, (0, H._)(this, w)))
        }

        function af() {
            (0, K._)(this, z, ac).call(this), (0, K._)(this, B, ae).call(this, (0, K._)(this, A, ad).call(this))
        }

        function ag() {
            (0, H._)(this, u) && (X.U.clearTimeout((0, H._)(this, u)), (0, J._)(this, u, void 0))
        }

        function ah() {
            (0, H._)(this, v) && (X.U.clearInterval((0, H._)(this, v)), (0, J._)(this, v, void 0))
        }

        function ai() {
            let a = (0, H._)(this, j).getQueryCache().build((0, H._)(this, j), this.options);
            if (a === (0, H._)(this, k)) return;
            let b = (0, H._)(this, k);
            (0, J._)(this, k, a), (0, J._)(this, l, a.state), this.hasListeners() && (null == b || b.removeObserver(this), a.addObserver(this))
        }

        function aj(a) {
            N.f.batch(() => {
                a.listeners && this.listeners.forEach(a => {
                    a((0, H._)(this, m))
                }), (0, H._)(this, j).getQueryCache().notify({
                    query: (0, H._)(this, k),
                    type: "observerResultsUpdated"
                })
            })
        }
        a.s(["f", 0, Y], 230699)
    }, 823255, a => {
        var b, c = a.i(402793),
            d = a.i(854530),
            e = a.i(422176),
            f = a.i(323292),
            g = a.i(463146),
            h = (b = new WeakMap, class {
                destroy() {
                    this.clearGcTimeout()
                }
                scheduleGc() {
                    this.clearGcTimeout(), (0, g.u)(this.gcTime) && (0, e._)(this, b, f.U.setTimeout(() => {
                        this.optionalRemove()
                    }, this.gcTime))
                }
                updateGcTime(a) {
                    this.gcTime = Math.max(this.gcTime || 0, null != a ? a : g.l ? 1 / 0 : 3e5)
                }
                clearGcTimeout() {
                    (0, c._)(this, b) && (f.U.clearTimeout((0, c._)(this, b)), (0, e._)(this, b, void 0))
                }
                constructor() {
                    (0, d._)(this, b, {
                        writable: !0,
                        value: void 0
                    })
                }
            });
        a.s(["f", 0, h])
    }, 397740, 679986, a => {
        var b = a.i(461736),
            c = a.i(458330),
            d = a.i(463146);

        function e() {
            let a, b, c = new Promise((c, d) => {
                a = c, b = d
            });

            function d(a) {
                Object.assign(c, a), delete c.resolve, delete c.reject
            }
            return c.status = "pending", c.catch(() => {}), c.resolve = b => {
                d({
                    status: "fulfilled",
                    value: b
                }), a(b)
            }, c.reject = a => {
                d({
                    status: "rejected",
                    reason: a
                }), b(a)
            }, c
        }

        function f(a) {
            return Math.min(1e3 * 2 ** a, 3e4)
        }

        function g(a) {
            return (null != a ? a : "online") !== "online" || c.f.isOnline()
        }
        a.s(["f", 0, e], 679986);
        var h = class extends Error {
            constructor(a) {
                super("CancelledError"), this.revert = null == a ? void 0 : a.revert, this.silent = null == a ? void 0 : a.silent
            }
        };
        a.s(["e", 0, g, "v", 0, function(a) {
            let i, j = !1,
                k = 0,
                l = e(),
                m = () => b.f.isFocused() && ("always" === a.networkMode || c.f.isOnline()) && a.canRun(),
                n = () => g(a.networkMode) && a.canRun(),
                o = a => {
                    "pending" === l.status && (null == i || i(), l.resolve(a))
                },
                p = a => {
                    "pending" === l.status && (null == i || i(), l.reject(a))
                },
                q = () => new Promise(b => {
                    var c;
                    i = a => {
                        ("pending" !== l.status || m()) && b(a)
                    }, null == (c = a.onPause) || c.call(a)
                }).then(() => {
                    if (i = void 0, "pending" === l.status) {
                        var b;
                        null == (b = a.onContinue) || b.call(a)
                    }
                }),
                r = () => {
                    let b;
                    if ("pending" !== l.status) return;
                    let c = 0 === k ? a.initialPromise : void 0;
                    try {
                        b = null != c ? c : a.fn()
                    } catch (a) {
                        b = Promise.reject(a)
                    }
                    Promise.resolve(b).then(o).catch(b => {
                        var c, e, g;
                        if ("pending" !== l.status) return;
                        let h = null != (c = a.retry) ? c : 3 * !d.l,
                            i = null != (e = a.retryDelay) ? e : f,
                            n = "function" == typeof i ? i(k, b) : i,
                            o = !0 === h || "number" == typeof h && k < h || "function" == typeof h && h(k, b);
                        j || !o ? p(b) : (k++, null == (g = a.onFail) || g.call(a, k, b), (0, d.s)(n).then(() => m() ? void 0 : q()).then(() => {
                            j ? p(b) : r()
                        }))
                    })
                };
            return {
                promise: l,
                status: () => l.status,
                cancel: b => {
                    if ("pending" === l.status) {
                        var c;
                        let d = new h(b);
                        p(d), null == (c = a.onCancel) || c.call(a, d)
                    }
                },
                continue: () => (null == i || i(), l),
                cancelRetry: () => {
                    j = !0
                },
                continueRetry: () => {
                    j = !1
                },
                canStart: n,
                start: () => (n() ? r() : q().then(r), l)
            }
        }, "x", 0, h], 397740)
    }, 455596, a => {
        a.s(["f", 0, class {
            subscribe(a) {
                return this.listeners.add(a), this.onSubscribe(), () => {
                    this.listeners.delete(a), this.onUnsubscribe()
                }
            }
            hasListeners() {
                return this.listeners.size > 0
            }
            onSubscribe() {}
            onUnsubscribe() {}
            constructor() {
                this.listeners = new Set, this.subscribe = this.subscribe.bind(this)
            }
        }])
    }, 323292, a => {
        var b, c, d = a.i(402793),
            e = a.i(854530),
            f = a.i(422176),
            g = {
                setTimeout: (a, b) => setTimeout(a, b),
                clearTimeout: a => clearTimeout(a),
                setInterval: (a, b) => setInterval(a, b),
                clearInterval: a => clearInterval(a)
            },
            h = new(b = new WeakMap, c = new WeakMap, class {
                setTimeoutProvider(a) {
                    (0, f._)(this, b, a)
                }
                setTimeout(a, c) {
                    return (0, d._)(this, b).setTimeout(a, c)
                }
                clearTimeout(a) {
                    (0, d._)(this, b).clearTimeout(a)
                }
                setInterval(a, c) {
                    return (0, d._)(this, b).setInterval(a, c)
                }
                clearInterval(a) {
                    (0, d._)(this, b).clearInterval(a)
                }
                constructor() {
                    (0, e._)(this, b, {
                        writable: !0,
                        value: g
                    }), (0, e._)(this, c, {
                        writable: !0,
                        value: !1
                    })
                }
            });
        a.s(["T", 0, function(a) {
            setTimeout(a, 0)
        }, "U", 0, h])
    }, 463146, a => {
        var b = a.i(323292),
            c = "Deno" in globalThis;

        function d(a, b) {
            return ((null == b ? void 0 : b.queryKeyHashFn) || e)(a)
        }

        function e(a) {
            return JSON.stringify(a, (a, b) => j(b) ? Object.keys(b).sort().reduce((a, c) => (a[c] = b[c], a), {}) : b)
        }

        function f(a, b) {
            return a === b || typeof a == typeof b && !!a && !!b && "object" == typeof a && "object" == typeof b && Object.keys(b).every(c => f(a[c], b[c]))
        }
        var g = Object.prototype.hasOwnProperty;

        function h(a, b) {
            if (a === b) return a;
            let c = i(a) && i(b);
            if (!c && !(j(a) && j(b))) return b;
            let d = (c ? a : Object.keys(a)).length,
                e = c ? b : Object.keys(b),
                f = e.length,
                k = c ? Array(f) : {},
                l = 0;
            for (let i = 0; i < f; i++) {
                let f = c ? i : e[i],
                    j = a[f],
                    m = b[f];
                if (j === m) {
                    k[f] = j, (c ? i < d : g.call(a, f)) && l++;
                    continue
                }
                if (null === j || null === m || "object" != typeof j || "object" != typeof m) {
                    k[f] = m;
                    continue
                }
                let n = h(j, m);
                k[f] = n, n === j && l++
            }
            return d === f && l === d ? a : k
        }

        function i(a) {
            return Array.isArray(a) && a.length === Object.keys(a).length
        }

        function j(a) {
            if (!k(a)) return !1;
            let b = a.constructor;
            if (void 0 === b) return !0;
            let c = b.prototype;
            return !!k(c) && !!c.hasOwnProperty("isPrototypeOf") && Object.getPrototypeOf(a) === Object.prototype
        }

        function k(a) {
            return "[object Object]" === Object.prototype.toString.call(a)
        }
        var l = Symbol();
        a.s(["B", 0, h, "C", 0, function(a, b) {
            return Math.max(a + (b || 0) - Date.now(), 0)
        }, "E", 0, function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 0,
                d = [...a, b];
            return c && d.length > c ? d.slice(1) : d
        }, "H", 0, function(a, b) {
            return "function" == typeof a ? a(b) : a
        }, "J", 0, d, "L", 0, function(a, b) {
            let {
                exact: c,
                status: d,
                predicate: g,
                mutationKey: h
            } = a;
            if (h) {
                if (!b.options.mutationKey) return !1;
                if (c) {
                    if (e(b.options.mutationKey) !== e(h)) return !1
                } else if (!f(b.options.mutationKey, h)) return !1
            }
            return (!d || b.state.status === d) && (!g || !!g(b))
        }, "M", 0, function(a, b, c) {
            return "function" == typeof c.structuralSharing ? c.structuralSharing(a, b) : !1 !== c.structuralSharing ? h(a, b) : b
        }, "N", 0, function(a, b) {
            let {
                type: c = "all",
                exact: e,
                fetchStatus: g,
                predicate: h,
                queryKey: i,
                stale: j
            } = a;
            if (i) {
                if (e) {
                    if (b.queryHash !== d(i, b.options)) return !1
                } else if (!f(b.queryKey, i)) return !1
            }
            if ("all" !== c) {
                let a = b.isActive();
                if ("active" === c && !a || "inactive" === c && a) return !1
            }
            return ("boolean" != typeof j || b.isStale() === j) && (!g || g === b.state.fetchStatus) && (!h || !!h(b))
        }, "O", 0, function(a, b) {
            return "function" == typeof a ? a(b) : a
        }, "P", 0, f, "R", 0, function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 0,
                d = [b, ...a];
            return c && d.length > c ? d.slice(0, -1) : d
        }, "U", 0, function(a, b) {
            if (!b || Object.keys(a).length !== Object.keys(b).length) return !1;
            for (let c in a)
                if (a[c] !== b[c]) return !1;
            return !0
        }, "V", 0, l, "W", 0, function(a, b) {
            return !a.queryFn && (null == b ? void 0 : b.initialPromise) ? () => b.initialPromise : a.queryFn && a.queryFn !== l ? a.queryFn : () => Promise.reject(Error("Missing queryFn: '".concat(a.queryHash, "'")))
        }, "Z", 0, function(a, b) {
            return "function" == typeof a ? a(...b) : !!a
        }, "b", 0, function(a, b) {
            return "function" == typeof a ? a(b) : a
        }, "l", 0, c, "q", 0, e, "s", 0, function(a) {
            return new Promise(c => {
                b.U.setTimeout(c, a)
            })
        }, "u", 0, function(a) {
            return "number" == typeof a && a >= 0 && 1 / 0 !== a
        }, "y", 0, function(a) {
            return a
        }, "z", 0, function() {}])
    }, 870849, a => {
        var b = a.i(643766),
            c = b.createContext(!1);
        c.Provider, a.s(["f", 0, () => b.useContext(c)])
    }, 228096, a => {
        var b = a.i(643766),
            c = a.i(785517),
            d = b.createContext(void 0);
        a.s(["P", 0, a => {
            let {
                client: e,
                children: f
            } = a;
            return b.useEffect(() => (e.mount(), () => {
                e.unmount()
            }), [e]), (0, c.jsx)(d.Provider, {
                value: e,
                children: f
            })
        }, "d", 0, a => {
            let c = b.useContext(d);
            if (a) return a;
            if (!c) throw Error("No QueryClient set, use QueryClientProvider to set one");
            return c
        }])
    }, 590490, 657076, a => {
        let b;
        var c = a.i(643766);
        a.i(785517);
        var d = c.createContext((b = !1, {
            clearReset: () => {
                b = !1
            },
            reset: () => {
                b = !0
            },
            isReset: () => b
        }));
        a.s(["f", 0, () => c.useContext(d)], 590490);
        var e = a.i(463146);
        a.s(["E", 0, a => {
            c.useEffect(() => {
                a.clearReset()
            }, [a])
        }, "P", 0, a => {
            let {
                result: b,
                errorResetBoundary: c,
                throwOnError: d,
                query: f,
                suspense: g
            } = a;
            return b.isError && !c.isReset() && !b.isFetching && f && (g && void 0 === b.data || (0, e.Z)(d, [b.error, f]))
        }, "l", 0, (a, b) => {
            (a.suspense || a.throwOnError || a.experimental_prefetchInRender) && !b.isReset() && (a.retryOnMount = !1)
        }], 657076)
    }, 910272, 776191, 154152, a => {
        var b = a.i(230699),
            c = a.i(643766),
            d = a.i(463146),
            e = a.i(176522),
            f = a.i(228096),
            g = a.i(590490),
            h = a.i(657076),
            i = a.i(870849),
            j = a => {
                if (a.suspense) {
                    let b = a => "static" === a ? a : Math.max(null != a ? a : 1e3, 1e3),
                        c = a.staleTime;
                    a.staleTime = "function" == typeof c ? function() {
                        for (var a = arguments.length, d = Array(a), e = 0; e < a; e++) d[e] = arguments[e];
                        return b(c(...d))
                    } : b(c), "number" == typeof a.gcTime && (a.gcTime = Math.max(a.gcTime, 1e3))
                }
            },
            k = (a, b) => a.isLoading && a.isFetching && !b,
            l = (a, b) => (null == a ? void 0 : a.suspense) && b.isPending,
            m = (a, b, c) => b.fetchOptimistic(a).catch(() => {
                c.clearReset()
            });

        function n(a, b, n) {
            var o, p, q, r, s;
            let t = (0, i.f)(),
                u = (0, g.f)(),
                v = (0, f.d)(n),
                w = v.defaultQueryOptions(a);
            null == (p = v.getDefaultOptions().queries) || null == (o = p._experimental_beforeQuery) || o.call(p, w), w._optimisticResults = t ? "isRestoring" : "optimistic", j(w), (0, h.l)(w, u), (0, h.E)(u);
            let x = !v.getQueryCache().get(w.queryHash),
                [y] = c.useState(() => new b(v, w)),
                z = y.getOptimisticResult(w),
                A = !t && !1 !== a.subscribed;
            if (c.useSyncExternalStore(c.useCallback(a => {
                    let b = A ? y.subscribe(e.f.batchCalls(a)) : d.z;
                    return y.updateResult(), b
                }, [y, A]), () => y.getCurrentResult(), () => y.getCurrentResult()), c.useEffect(() => {
                    y.setOptions(w)
                }, [w, y]), l(w, z)) throw m(w, y, u);
            if ((0, h.P)({
                    result: z,
                    errorResetBoundary: u,
                    throwOnError: w.throwOnError,
                    query: v.getQueryCache().get(w.queryHash),
                    suspense: w.suspense
                })) throw z.error;
            if (null == (r = v.getDefaultOptions().queries) || null == (q = r._experimental_afterQuery) || q.call(r, w, z), w.experimental_prefetchInRender && !d.l && k(z, t)) {
                let a = x ? m(w, y, u) : null == (s = v.getQueryCache().get(w.queryHash)) ? void 0 : s.promise;
                null == a || a.catch(d.z).finally(() => {
                    y.updateResult()
                })
            }
            return w.notifyOnChangeProps ? z : y.trackResult(z)
        }
        a.s(["A", 0, (a, b) => void 0 === b.state.data, "Q", 0, l, "X", 0, m, "p", 0, j, "t", 0, k], 776191), a.s(["f", 0, n], 154152), a.s(["f", 0, function(a, c) {
            return n(a, b.f, c)
        }], 910272)
    }]);
})()

//# debugId=decd3822-243a-8a7d-04fe-26e9092db6de
//# sourceMappingURL=4568xq4hkl48z.js.map