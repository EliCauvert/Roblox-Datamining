;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "fcb8a9d6-dde1-380d-a359-4a49b4190869")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 540949, 591431, 266059, 28232, 562442, t => {
    "use strict";

    function e(t, e, i) {
        if (!e.has(t)) throw TypeError("attempted to " + i + " private field on non-instance");
        return e.get(t)
    }

    function i(t, e) {
        if (e.has(t)) throw TypeError("Cannot initialize the same private elements twice on an object")
    }
    t.s(["_", 0, e], 591431), t.s(["_", 0, function(t, i) {
        var s = e(t, i, "get");
        return s.get ? s.get.call(t) : s.value
    }], 540949), t.s(["_", 0, i], 266059), t.s(["_", 0, function(t, e, s) {
        i(t, e), e.set(t, s)
    }], 28232), t.s(["_", 0, function(t, i, s) {
        var n = e(t, i, "set");
        if (n.set) n.set.call(t, s);
        else {
            if (!n.writable) throw TypeError("attempted to set read only private field");
            n.value = s
        }
        return s
    }], 562442)
}, 594485, 459216, t => {
    "use strict";
    t.s(["_", 0, function(t, e, i) {
        if (!e.has(t)) throw TypeError("attempted to get private field on non-instance");
        return i
    }], 594485);
    var e = t.i(266059);
    t.s(["_", 0, function(t, i) {
        (0, e._)(t, i), i.add(t)
    }], 459216)
}, 461736, t => {
    "use strict";
    var e, i, s, n = t.i(540949),
        r = t.i(28232),
        a = t.i(562442),
        o = t.i(455596),
        l = t.i(463146),
        h = new(e = new WeakMap, i = new WeakMap, s = new WeakMap, class extends o.f {
            onSubscribe() {
                (0, n._)(this, i) || this.setEventListener((0, n._)(this, s))
            }
            onUnsubscribe() {
                var t;
                this.hasListeners() || (null == (t = (0, n._)(this, i)) || t.call(this), (0, a._)(this, i, void 0))
            }
            setEventListener(t) {
                var e;
                (0, a._)(this, s, t), null == (e = (0, n._)(this, i)) || e.call(this), (0, a._)(this, i, t(t => {
                    "boolean" == typeof t ? this.setFocused(t) : this.onFocus()
                }))
            }
            setFocused(t) {
                (0, n._)(this, e) !== t && ((0, a._)(this, e, t), this.onFocus())
            }
            onFocus() {
                let t = this.isFocused();
                this.listeners.forEach(e => {
                    e(t)
                })
            }
            isFocused() {
                var t;
                return "boolean" == typeof(0, n._)(this, e) ? (0, n._)(this, e) : (null == (t = globalThis.document) ? void 0 : t.visibilityState) !== "hidden"
            }
            constructor() {
                super(), (0, r._)(this, e, {
                    writable: !0,
                    value: void 0
                }), (0, r._)(this, i, {
                    writable: !0,
                    value: void 0
                }), (0, r._)(this, s, {
                    writable: !0,
                    value: void 0
                }), (0, a._)(this, s, t => {
                    if (!l.l && window.addEventListener) {
                        let e = () => t();
                        return window.addEventListener("visibilitychange", e, !1), () => {
                            window.removeEventListener("visibilitychange", e)
                        }
                    }
                })
            }
        });
    t.s(["f", 0, h])
}, 176522, t => {
    "use strict";
    let e, i, s, n, r, a;
    var o = t.i(323292).T,
        l = (e = [], i = 0, s = t => {
            t()
        }, n = t => {
            t()
        }, r = o, {
            batch: t => {
                let a;
                i++;
                try {
                    a = t()
                } finally {
                    let t;
                    --i || (t = e, e = [], t.length && r(() => {
                        n(() => {
                            t.forEach(t => {
                                s(t)
                            })
                        })
                    }))
                }
                return a
            },
            batchCalls: t => function() {
                for (var e = arguments.length, i = Array(e), s = 0; s < e; s++) i[s] = arguments[s];
                a(() => {
                    t(...i)
                })
            },
            schedule: a = t => {
                i ? e.push(t) : r(() => {
                    s(t)
                })
            },
            setNotifyFunction: t => {
                s = t
            },
            setBatchNotifyFunction: t => {
                n = t
            },
            setScheduler: t => {
                r = t
            }
        });
    t.s(["f", 0, l])
}, 458330, t => {
    "use strict";
    var e, i, s, n = t.i(540949),
        r = t.i(28232),
        a = t.i(562442),
        o = t.i(455596),
        l = t.i(463146),
        h = new(e = new WeakMap, i = new WeakMap, s = new WeakMap, class extends o.f {
            onSubscribe() {
                (0, n._)(this, i) || this.setEventListener((0, n._)(this, s))
            }
            onUnsubscribe() {
                var t;
                this.hasListeners() || (null == (t = (0, n._)(this, i)) || t.call(this), (0, a._)(this, i, void 0))
            }
            setEventListener(t) {
                var e;
                (0, a._)(this, s, t), null == (e = (0, n._)(this, i)) || e.call(this), (0, a._)(this, i, t(this.setOnline.bind(this)))
            }
            setOnline(t) {
                (0, n._)(this, e) !== t && ((0, a._)(this, e, t), this.listeners.forEach(e => {
                    e(t)
                }))
            }
            isOnline() {
                return (0, n._)(this, e)
            }
            constructor() {
                super(), (0, r._)(this, e, {
                    writable: !0,
                    value: !0
                }), (0, r._)(this, i, {
                    writable: !0,
                    value: void 0
                }), (0, r._)(this, s, {
                    writable: !0,
                    value: void 0
                }), (0, a._)(this, s, t => {
                    if (!l.l && window.addEventListener) {
                        let e = () => t(!0),
                            i = () => t(!1);
                        return window.addEventListener("online", e, !1), window.addEventListener("offline", i, !1), () => {
                            window.removeEventListener("online", e), window.removeEventListener("offline", i)
                        }
                    }
                })
            }
        });
    t.s(["f", 0, h])
}, 823255, t => {
    "use strict";
    var e, i = t.i(540949),
        s = t.i(28232),
        n = t.i(562442),
        r = t.i(323292),
        a = t.i(463146),
        o = (e = new WeakMap, class {
            destroy() {
                this.clearGcTimeout()
            }
            scheduleGc() {
                this.clearGcTimeout(), (0, a.u)(this.gcTime) && (0, n._)(this, e, r.U.setTimeout(() => {
                    this.optionalRemove()
                }, this.gcTime))
            }
            updateGcTime(t) {
                this.gcTime = Math.max(this.gcTime || 0, null != t ? t : a.l ? 1 / 0 : 3e5)
            }
            clearGcTimeout() {
                (0, i._)(this, e) && (r.U.clearTimeout((0, i._)(this, e)), (0, n._)(this, e, void 0))
            }
            constructor() {
                (0, s._)(this, e, {
                    writable: !0,
                    value: void 0
                })
            }
        });
    t.s(["f", 0, o])
}, 397740, 679986, t => {
    "use strict";
    var e = t.i(461736),
        i = t.i(458330),
        s = t.i(463146);

    function n() {
        let t, e, i = new Promise((i, s) => {
            t = i, e = s
        });

        function s(t) {
            Object.assign(i, t), delete i.resolve, delete i.reject
        }
        return i.status = "pending", i.catch(() => {}), i.resolve = e => {
            s({
                status: "fulfilled",
                value: e
            }), t(e)
        }, i.reject = t => {
            s({
                status: "rejected",
                reason: t
            }), e(t)
        }, i
    }

    function r(t) {
        return Math.min(1e3 * 2 ** t, 3e4)
    }

    function a(t) {
        return (null != t ? t : "online") !== "online" || i.f.isOnline()
    }
    t.s(["f", 0, n], 679986);
    var o = class extends Error {
        constructor(t) {
            super("CancelledError"), this.revert = null == t ? void 0 : t.revert, this.silent = null == t ? void 0 : t.silent
        }
    };
    t.s(["x", 0, o, "e", 0, a, "v", 0, function(t) {
        let l, h = !1,
            u = 0,
            c = n(),
            d = () => e.f.isFocused() && ("always" === t.networkMode || i.f.isOnline()) && t.canRun(),
            f = () => a(t.networkMode) && t.canRun(),
            p = t => {
                "pending" === c.status && (null == l || l(), c.resolve(t))
            },
            v = t => {
                "pending" === c.status && (null == l || l(), c.reject(t))
            },
            _ = () => new Promise(e => {
                var i;
                l = t => {
                    ("pending" !== c.status || d()) && e(t)
                }, null == (i = t.onPause) || i.call(t)
            }).then(() => {
                if (l = void 0, "pending" === c.status) {
                    var e;
                    null == (e = t.onContinue) || e.call(t)
                }
            }),
            y = () => {
                let e;
                if ("pending" !== c.status) return;
                let i = 0 === u ? t.initialPromise : void 0;
                try {
                    e = null != i ? i : t.fn()
                } catch (t) {
                    e = Promise.reject(t)
                }
                Promise.resolve(e).then(p).catch(e => {
                    var i, n, a;
                    if ("pending" !== c.status) return;
                    let o = null != (i = t.retry) ? i : 3 * !s.l,
                        l = null != (n = t.retryDelay) ? n : r,
                        f = "function" == typeof l ? l(u, e) : l,
                        p = !0 === o || "number" == typeof o && u < o || "function" == typeof o && o(u, e);
                    h || !p ? v(e) : (u++, null == (a = t.onFail) || a.call(t, u, e), (0, s.s)(f).then(() => d() ? void 0 : _()).then(() => {
                        h ? v(e) : y()
                    }))
                })
            };
        return {
            promise: c,
            status: () => c.status,
            cancel: e => {
                if ("pending" === c.status) {
                    var i;
                    let s = new o(e);
                    v(s), null == (i = t.onCancel) || i.call(t, s)
                }
            },
            continue: () => (null == l || l(), c),
            cancelRetry: () => {
                h = !0
            },
            continueRetry: () => {
                h = !1
            },
            canStart: f,
            start: () => (f() ? y() : _().then(y), c)
        }
    }], 397740)
}, 455596, t => {
    "use strict";
    t.s(["f", 0, class {
        subscribe(t) {
            return this.listeners.add(t), this.onSubscribe(), () => {
                this.listeners.delete(t), this.onUnsubscribe()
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
}, 323292, t => {
    "use strict";
    var e, i, s = t.i(540949),
        n = t.i(28232),
        r = t.i(562442),
        a = {
            setTimeout: (t, e) => setTimeout(t, e),
            clearTimeout: t => clearTimeout(t),
            setInterval: (t, e) => setInterval(t, e),
            clearInterval: t => clearInterval(t)
        },
        o = new(e = new WeakMap, i = new WeakMap, class {
            setTimeoutProvider(t) {
                (0, r._)(this, e, t)
            }
            setTimeout(t, i) {
                return (0, s._)(this, e).setTimeout(t, i)
            }
            clearTimeout(t) {
                (0, s._)(this, e).clearTimeout(t)
            }
            setInterval(t, i) {
                return (0, s._)(this, e).setInterval(t, i)
            }
            clearInterval(t) {
                (0, s._)(this, e).clearInterval(t)
            }
            constructor() {
                (0, n._)(this, e, {
                    writable: !0,
                    value: a
                }), (0, n._)(this, i, {
                    writable: !0,
                    value: !1
                })
            }
        });
    t.s(["T", 0, function(t) {
        setTimeout(t, 0)
    }, "U", 0, o])
}, 463146, t => {
    "use strict";
    var e = t.i(323292),
        i = "Deno" in globalThis;

    function s(t, e) {
        return ((null == e ? void 0 : e.queryKeyHashFn) || n)(t)
    }

    function n(t) {
        return JSON.stringify(t, (t, e) => h(e) ? Object.keys(e).sort().reduce((t, i) => (t[i] = e[i], t), {}) : e)
    }

    function r(t, e) {
        return t === e || typeof t == typeof e && !!t && !!e && "object" == typeof t && "object" == typeof e && Object.keys(e).every(i => r(t[i], e[i]))
    }
    var a = Object.prototype.hasOwnProperty;

    function o(t, e) {
        if (t === e) return t;
        let i = l(t) && l(e);
        if (!i && !(h(t) && h(e))) return e;
        let s = (i ? t : Object.keys(t)).length,
            n = i ? e : Object.keys(e),
            r = n.length,
            u = i ? Array(r) : {},
            c = 0;
        for (let l = 0; l < r; l++) {
            let r = i ? l : n[l],
                h = t[r],
                d = e[r];
            if (h === d) {
                u[r] = h, (i ? l < s : a.call(t, r)) && c++;
                continue
            }
            if (null === h || null === d || "object" != typeof h || "object" != typeof d) {
                u[r] = d;
                continue
            }
            let f = o(h, d);
            u[r] = f, f === h && c++
        }
        return s === r && c === s ? t : u
    }

    function l(t) {
        return Array.isArray(t) && t.length === Object.keys(t).length
    }

    function h(t) {
        if (!u(t)) return !1;
        let e = t.constructor;
        if (void 0 === e) return !0;
        let i = e.prototype;
        return !!u(i) && !!i.hasOwnProperty("isPrototypeOf") && Object.getPrototypeOf(t) === Object.prototype
    }

    function u(t) {
        return "[object Object]" === Object.prototype.toString.call(t)
    }
    var c = Symbol();
    t.s(["E", 0, function(t, e) {
        let i = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 0,
            s = [...t, e];
        return i && s.length > i ? s.slice(1) : s
    }, "R", 0, function(t, e) {
        let i = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 0,
            s = [e, ...t];
        return i && s.length > i ? s.slice(0, -1) : s
    }, "W", 0, function(t, e) {
        return !t.queryFn && (null == e ? void 0 : e.initialPromise) ? () => e.initialPromise : t.queryFn && t.queryFn !== c ? t.queryFn : () => Promise.reject(Error("Missing queryFn: '".concat(t.queryHash, "'")))
    }, "b", 0, function(t, e) {
        return "function" == typeof t ? t(e) : t
    }, "q", 0, n, "J", 0, s, "l", 0, i, "u", 0, function(t) {
        return "number" == typeof t && t >= 0 && 1 / 0 !== t
    }, "y", 0, function(t) {
        return t
    }, "L", 0, function(t, e) {
        let {
            exact: i,
            status: s,
            predicate: a,
            mutationKey: o
        } = t;
        if (o) {
            if (!e.options.mutationKey) return !1;
            if (i) {
                if (n(e.options.mutationKey) !== n(o)) return !1
            } else if (!r(e.options.mutationKey, o)) return !1
        }
        return (!s || e.state.status === s) && (!a || !!a(e))
    }, "N", 0, function(t, e) {
        let {
            type: i = "all",
            exact: n,
            fetchStatus: a,
            predicate: o,
            queryKey: l,
            stale: h
        } = t;
        if (l) {
            if (n) {
                if (e.queryHash !== s(l, e.options)) return !1
            } else if (!r(e.queryKey, l)) return !1
        }
        if ("all" !== i) {
            let t = e.isActive();
            if ("active" === i && !t || "inactive" === i && t) return !1
        }
        return ("boolean" != typeof h || e.isStale() === h) && (!a || a === e.state.fetchStatus) && (!o || !!o(e))
    }, "z", 0, function() {}, "P", 0, r, "M", 0, function(t, e, i) {
        return "function" == typeof i.structuralSharing ? i.structuralSharing(t, e) : !1 !== i.structuralSharing ? o(t, e) : e
    }, "B", 0, o, "O", 0, function(t, e) {
        return "function" == typeof t ? t(e) : t
    }, "H", 0, function(t, e) {
        return "function" == typeof t ? t(e) : t
    }, "U", 0, function(t, e) {
        if (!e || Object.keys(t).length !== Object.keys(e).length) return !1;
        for (let i in t)
            if (t[i] !== e[i]) return !1;
        return !0
    }, "Z", 0, function(t, e) {
        return "function" == typeof t ? t(...e) : !!t
    }, "V", 0, c, "s", 0, function(t) {
        return new Promise(i => {
            e.U.setTimeout(i, t)
        })
    }, "C", 0, function(t, e) {
        return Math.max(t + (e || 0) - Date.now(), 0)
    }])
}, 228096, t => {
    "use strict";
    var e = t.i(643766),
        i = t.i(785517),
        s = e.createContext(void 0);
    t.s(["P", 0, t => {
        let {
            client: n,
            children: r
        } = t;
        return e.useEffect(() => (n.mount(), () => {
            n.unmount()
        }), [n]), (0, i.jsx)(s.Provider, {
            value: n,
            children: r
        })
    }, "d", 0, t => {
        let i = e.useContext(s);
        if (t) return t;
        if (!i) throw Error("No QueryClient set, use QueryClientProvider to set one");
        return i
    }])
}, 910272, 605, 230699, 590490, 657076, 870849, 776191, 154152, t => {
    "use strict";
    let e;
    var i, s, n, r, a, o, l, h, u, c, d, f, p, v, _, y, b, w, m, g, O, R, C, S, k, M, U, T, F, W, E, q, P = t.i(540949),
        j = t.i(28232),
        A = t.i(562442),
        x = t.i(594485),
        D = t.i(459216),
        I = t.i(461736),
        L = t.i(176522),
        Q = t.i(463146),
        H = t.i(397740),
        K = t.i(823255),
        z = (i = new WeakMap, s = new WeakMap, n = new WeakMap, r = new WeakMap, a = new WeakMap, o = new WeakMap, l = new WeakMap, h = new WeakSet, class extends K.f {
            get meta() {
                return this.options.meta
            }
            get promise() {
                var t;
                return null == (t = (0, P._)(this, a)) ? void 0 : t.promise
            }
            setOptions(t) {
                if (this.options = {
                        ...(0, P._)(this, o),
                        ...t
                    }, this.updateGcTime(this.options.gcTime), this.state && void 0 === this.state.data) {
                    let t = B(this.options);
                    void 0 !== t.data && (this.setData(t.data, {
                        updatedAt: t.dataUpdatedAt,
                        manual: !0
                    }), (0, A._)(this, i, t))
                }
            }
            optionalRemove() {
                this.observers.length || "idle" !== this.state.fetchStatus || (0, P._)(this, n).remove(this)
            }
            setData(t, e) {
                let i = (0, Q.M)(this.state.data, t, this.options);
                return (0, x._)(this, h, N).call(this, {
                    data: i,
                    type: "success",
                    dataUpdatedAt: null == e ? void 0 : e.updatedAt,
                    manual: null == e ? void 0 : e.manual
                }), i
            }
            setState(t, e) {
                (0, x._)(this, h, N).call(this, {
                    type: "setState",
                    state: t,
                    setStateOptions: e
                })
            }
            cancel(t) {
                var e, i;
                let s = null == (e = (0, P._)(this, a)) ? void 0 : e.promise;
                return null == (i = (0, P._)(this, a)) || i.cancel(t), s ? s.then(Q.z).catch(Q.z) : Promise.resolve()
            }
            destroy() {
                super.destroy(), this.cancel({
                    silent: !0
                })
            }
            reset() {
                this.destroy(), this.setState((0, P._)(this, i))
            }
            isActive() {
                return this.observers.some(t => !1 !== (0, Q.O)(t.options.enabled, this))
            }
            isDisabled() {
                return this.getObserversCount() > 0 ? !this.isActive() : this.options.queryFn === Q.V || this.state.dataUpdateCount + this.state.errorUpdateCount === 0
            }
            isStatic() {
                return this.getObserversCount() > 0 && this.observers.some(t => "static" === (0, Q.H)(t.options.staleTime, this))
            }
            isStale() {
                return this.getObserversCount() > 0 ? this.observers.some(t => t.getCurrentResult().isStale) : void 0 === this.state.data || this.state.isInvalidated
            }
            isStaleByTime() {
                let t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 0;
                return void 0 === this.state.data || "static" !== t && (!!this.state.isInvalidated || !(0, Q.C)(this.state.dataUpdatedAt, t))
            }
            onFocus() {
                var t;
                let e = this.observers.find(t => t.shouldFetchOnWindowFocus());
                null == e || e.refetch({
                    cancelRefetch: !1
                }), null == (t = (0, P._)(this, a)) || t.continue()
            }
            onOnline() {
                var t;
                let e = this.observers.find(t => t.shouldFetchOnReconnect());
                null == e || e.refetch({
                    cancelRefetch: !1
                }), null == (t = (0, P._)(this, a)) || t.continue()
            }
            addObserver(t) {
                this.observers.includes(t) || (this.observers.push(t), this.clearGcTimeout(), (0, P._)(this, n).notify({
                    type: "observerAdded",
                    query: this,
                    observer: t
                }))
            }
            removeObserver(t) {
                this.observers.includes(t) && (this.observers = this.observers.filter(e => e !== t), this.observers.length || ((0, P._)(this, a) && ((0, P._)(this, l) ? (0, P._)(this, a).cancel({
                    revert: !0
                }) : (0, P._)(this, a).cancelRetry()), this.scheduleGc()), (0, P._)(this, n).notify({
                    type: "observerRemoved",
                    query: this,
                    observer: t
                }))
            }
            getObserversCount() {
                return this.observers.length
            }
            invalidate() {
                this.state.isInvalidated || (0, x._)(this, h, N).call(this, {
                    type: "invalidate"
                })
            }
            async fetch(t, e) {
                var i, o, u, c, d, f, p, v, _, y, b, w;
                let m;
                if ("idle" !== this.state.fetchStatus && (null == (i = (0, P._)(this, a)) ? void 0 : i.status()) !== "rejected") {
                    if (void 0 !== this.state.data && (null == e ? void 0 : e.cancelRefetch)) this.cancel({
                        silent: !0
                    });
                    else if ((0, P._)(this, a)) return (0, P._)(this, a).continueRetry(), (0, P._)(this, a).promise
                }
                if (t && this.setOptions(t), !this.options.queryFn) {
                    let t = this.observers.find(t => t.options.queryFn);
                    t && this.setOptions(t.options)
                }
                let g = new AbortController,
                    O = t => {
                        Object.defineProperty(t, "signal", {
                            enumerable: !0,
                            get: () => ((0, A._)(this, l, !0), g.signal)
                        })
                    },
                    R = () => {
                        let t, i = (0, Q.W)(this.options, e),
                            s = (O(t = {
                                client: (0, P._)(this, r),
                                queryKey: this.queryKey,
                                meta: this.meta
                            }), t);
                        return ((0, A._)(this, l, !1), this.options.persister) ? this.options.persister(i, s, this) : i(s)
                    },
                    C = (O(m = {
                        fetchOptions: e,
                        options: this.options,
                        queryKey: this.queryKey,
                        client: (0, P._)(this, r),
                        state: this.state,
                        fetchFn: R
                    }), m);
                null == (o = this.options.behavior) || o.onFetch(C, this), (0, A._)(this, s, this.state), ("idle" === this.state.fetchStatus || this.state.fetchMeta !== (null == (u = C.fetchOptions) ? void 0 : u.meta)) && (0, x._)(this, h, N).call(this, {
                    type: "fetch",
                    meta: null == (c = C.fetchOptions) ? void 0 : c.meta
                }), (0, A._)(this, a, (0, H.v)({
                    initialPromise: null == e ? void 0 : e.initialPromise,
                    fn: C.fetchFn,
                    onCancel: t => {
                        t instanceof H.x && t.revert && this.setState({
                            ...(0, P._)(this, s),
                            fetchStatus: "idle"
                        }), g.abort()
                    },
                    onFail: (t, e) => {
                        (0, x._)(this, h, N).call(this, {
                            type: "failed",
                            failureCount: t,
                            error: e
                        })
                    },
                    onPause: () => {
                        (0, x._)(this, h, N).call(this, {
                            type: "pause"
                        })
                    },
                    onContinue: () => {
                        (0, x._)(this, h, N).call(this, {
                            type: "continue"
                        })
                    },
                    retry: C.options.retry,
                    retryDelay: C.options.retryDelay,
                    networkMode: C.options.networkMode,
                    canRun: () => !0
                }));
                try {
                    let t = await (0, P._)(this, a).start();
                    if (void 0 === t) throw Error("".concat(this.queryHash, " data is undefined"));
                    return this.setData(t), null == (d = (f = (0, P._)(this, n).config).onSuccess) || d.call(f, t, this), null == (p = (v = (0, P._)(this, n).config).onSettled) || p.call(v, t, this.state.error, this), t
                } catch (t) {
                    if (t instanceof H.x) {
                        if (t.silent) return (0, P._)(this, a).promise;
                        else if (t.revert) {
                            if (void 0 === this.state.data) throw t;
                            return this.state.data
                        }
                    }
                    throw (0, x._)(this, h, N).call(this, {
                        type: "error",
                        error: t
                    }), null == (_ = (y = (0, P._)(this, n).config).onError) || _.call(y, t, this), null == (b = (w = (0, P._)(this, n).config).onSettled) || b.call(w, this.state.data, t, this), t
                } finally {
                    this.scheduleGc()
                }
            }
            constructor(t) {
                var e;
                super(), (0, D._)(this, h), (0, j._)(this, i, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, s, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, n, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, r, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, a, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, o, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, l, {
                    writable: !0,
                    value: void 0
                }), (0, A._)(this, l, !1), (0, A._)(this, o, t.defaultOptions), this.setOptions(t.options), this.observers = [], (0, A._)(this, r, t.client), (0, A._)(this, n, (0, P._)(this, r).getQueryCache()), this.queryKey = t.queryKey, this.queryHash = t.queryHash, (0, A._)(this, i, B(this.options)), this.state = null != (e = t.state) ? e : (0, P._)(this, i), this.scheduleGc()
            }
        });

    function G(t, e) {
        return {
            fetchFailureCount: 0,
            fetchFailureReason: null,
            fetchStatus: (0, H.e)(e.networkMode) ? "fetching" : "paused",
            ...void 0 === t && {
                error: null,
                status: "pending"
            }
        }
    }

    function B(t) {
        let e = "function" == typeof t.initialData ? t.initialData() : t.initialData,
            i = void 0 !== e,
            s = i ? "function" == typeof t.initialDataUpdatedAt ? t.initialDataUpdatedAt() : t.initialDataUpdatedAt : 0;
        return {
            data: e,
            dataUpdateCount: 0,
            dataUpdatedAt: i ? null != s ? s : Date.now() : 0,
            error: null,
            errorUpdateCount: 0,
            errorUpdatedAt: 0,
            fetchFailureCount: 0,
            fetchFailureReason: null,
            fetchMeta: null,
            isInvalidated: !1,
            status: i ? "success" : "pending",
            fetchStatus: "idle"
        }
    }

    function N(t) {
        let e = e => {
            var i, n;
            switch (t.type) {
                case "failed":
                    return {
                        ...e, fetchFailureCount: t.failureCount, fetchFailureReason: t.error
                    };
                case "pause":
                    return {
                        ...e, fetchStatus: "paused"
                    };
                case "continue":
                    return {
                        ...e, fetchStatus: "fetching"
                    };
                case "fetch":
                    return {
                        ...e, ...G(e.data, this.options), fetchMeta: null != (i = t.meta) ? i : null
                    };
                case "success":
                    let r = {
                        ...e,
                        data: t.data,
                        dataUpdateCount: e.dataUpdateCount + 1,
                        dataUpdatedAt: null != (n = t.dataUpdatedAt) ? n : Date.now(),
                        error: null,
                        isInvalidated: !1,
                        status: "success",
                        ...!t.manual && {
                            fetchStatus: "idle",
                            fetchFailureCount: 0,
                            fetchFailureReason: null
                        }
                    };
                    return (0, A._)(this, s, t.manual ? r : void 0), r;
                case "error":
                    let a = t.error;
                    return {
                        ...e, error: a, errorUpdateCount: e.errorUpdateCount + 1, errorUpdatedAt: Date.now(), fetchFailureCount: e.fetchFailureCount + 1, fetchFailureReason: a, fetchStatus: "idle", status: "error"
                    };
                case "invalidate":
                    return {
                        ...e, isInvalidated: !0
                    };
                case "setState":
                    return {
                        ...e, ...t.state
                    }
            }
        };
        this.state = e(this.state), L.f.batch(() => {
            this.observers.forEach(t => {
                t.onQueryUpdate()
            }), (0, P._)(this, n).notify({
                query: this,
                type: "updated",
                action: t
            })
        })
    }
    t.s(["X", 0, z, "W", 0, G], 605);
    var J = t.i(455596),
        V = t.i(679986),
        X = t.i(323292),
        Z = (u = new WeakMap, c = new WeakMap, d = new WeakMap, f = new WeakMap, p = new WeakMap, v = new WeakMap, _ = new WeakMap, y = new WeakMap, b = new WeakMap, w = new WeakMap, m = new WeakMap, g = new WeakMap, O = new WeakMap, R = new WeakMap, C = new WeakMap, S = new WeakSet, k = new WeakSet, M = new WeakSet, U = new WeakSet, T = new WeakSet, F = new WeakSet, W = new WeakSet, E = new WeakSet, q = new WeakSet, class extends J.f {
            bindMethods() {
                this.refetch = this.refetch.bind(this)
            }
            onSubscribe() {
                1 === this.listeners.size && ((0, P._)(this, c).addObserver(this), Y((0, P._)(this, c), this.options) ? (0, x._)(this, S, ti).call(this) : this.updateResult(), (0, x._)(this, T, ta).call(this))
            }
            onUnsubscribe() {
                this.hasListeners() || this.destroy()
            }
            shouldFetchOnReconnect() {
                return $((0, P._)(this, c), this.options, this.options.refetchOnReconnect)
            }
            shouldFetchOnWindowFocus() {
                return $((0, P._)(this, c), this.options, this.options.refetchOnWindowFocus)
            }
            destroy() {
                this.listeners = new Set, (0, x._)(this, F, to).call(this), (0, x._)(this, W, tl).call(this), (0, P._)(this, c).removeObserver(this)
            }
            setOptions(t) {
                let e = this.options,
                    i = (0, P._)(this, c);
                if (this.options = (0, P._)(this, u).defaultQueryOptions(t), void 0 !== this.options.enabled && "boolean" != typeof this.options.enabled && "function" != typeof this.options.enabled && "boolean" != typeof(0, Q.O)(this.options.enabled, (0, P._)(this, c))) throw Error("Expected enabled to be a boolean or a callback that returns a boolean");
                (0, x._)(this, E, th).call(this), (0, P._)(this, c).setOptions(this.options), e._defaulted && !(0, Q.U)(this.options, e) && (0, P._)(this, u).getQueryCache().notify({
                    type: "observerOptionsUpdated",
                    query: (0, P._)(this, c),
                    observer: this
                });
                let s = this.hasListeners();
                s && tt((0, P._)(this, c), i, this.options, e) && (0, x._)(this, S, ti).call(this), this.updateResult(), s && ((0, P._)(this, c) !== i || (0, Q.O)(this.options.enabled, (0, P._)(this, c)) !== (0, Q.O)(e.enabled, (0, P._)(this, c)) || (0, Q.H)(this.options.staleTime, (0, P._)(this, c)) !== (0, Q.H)(e.staleTime, (0, P._)(this, c))) && (0, x._)(this, k, ts).call(this);
                let n = (0, x._)(this, M, tn).call(this);
                s && ((0, P._)(this, c) !== i || (0, Q.O)(this.options.enabled, (0, P._)(this, c)) !== (0, Q.O)(e.enabled, (0, P._)(this, c)) || n !== (0, P._)(this, R)) && (0, x._)(this, U, tr).call(this, n)
            }
            getOptimisticResult(t) {
                var e, i;
                let s = (0, P._)(this, u).getQueryCache().build((0, P._)(this, u), t),
                    n = this.createResult(s, t);
                return e = this, i = n, (0, Q.U)(e.getCurrentResult(), i) || ((0, A._)(this, f, n), (0, A._)(this, v, this.options), (0, A._)(this, p, (0, P._)(this, c).state)), n
            }
            getCurrentResult() {
                return (0, P._)(this, f)
            }
            trackResult(t, e) {
                return new Proxy(t, {
                    get: (t, i) => (this.trackProp(i), null == e || e(i), "promise" !== i || this.options.experimental_prefetchInRender || "pending" !== (0, P._)(this, _).status || (0, P._)(this, _).reject(Error("experimental_prefetchInRender feature flag is not enabled")), Reflect.get(t, i))
                })
            }
            trackProp(t) {
                (0, P._)(this, C).add(t)
            }
            getCurrentQuery() {
                return (0, P._)(this, c)
            }
            refetch() {
                let {
                    ...t
                } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                return this.fetch({
                    ...t
                })
            }
            fetchOptimistic(t) {
                let e = (0, P._)(this, u).defaultQueryOptions(t),
                    i = (0, P._)(this, u).getQueryCache().build((0, P._)(this, u), e);
                return i.fetch().then(() => this.createResult(i, e))
            }
            fetch(t) {
                var e;
                return (0, x._)(this, S, ti).call(this, {
                    ...t,
                    cancelRefetch: null == (e = t.cancelRefetch) || e
                }).then(() => (this.updateResult(), (0, P._)(this, f)))
            }
            createResult(t, e) {
                let i, s = (0, P._)(this, c),
                    n = this.options,
                    r = (0, P._)(this, f),
                    a = (0, P._)(this, p),
                    o = (0, P._)(this, v),
                    l = t !== s ? t.state : (0, P._)(this, d),
                    {
                        state: h
                    } = t,
                    u = {
                        ...h
                    },
                    g = !1;
                if (e._optimisticResults) {
                    let i = this.hasListeners(),
                        r = !i && Y(t, e),
                        a = i && tt(t, s, e, n);
                    (r || a) && (u = {
                        ...u,
                        ...G(h.data, t.options)
                    }), "isRestoring" === e._optimisticResults && (u.fetchStatus = "idle")
                }
                let {
                    error: O,
                    errorUpdatedAt: R,
                    status: C
                } = u;
                i = u.data;
                let S = !1;
                if (void 0 !== e.placeholderData && void 0 === i && "pending" === C) {
                    let t;
                    if ((null == r ? void 0 : r.isPlaceholderData) && e.placeholderData === (null == o ? void 0 : o.placeholderData)) t = r.data, S = !0;
                    else {
                        var k;
                        t = "function" == typeof e.placeholderData ? e.placeholderData(null == (k = (0, P._)(this, m)) ? void 0 : k.state.data, (0, P._)(this, m)) : e.placeholderData
                    }
                    void 0 !== t && (C = "success", i = (0, Q.M)(null == r ? void 0 : r.data, t, e), g = !0)
                }
                if (e.select && void 0 !== i && !S)
                    if (r && i === (null == a ? void 0 : a.data) && e.select === (0, P._)(this, b)) i = (0, P._)(this, w);
                    else try {
                        (0, A._)(this, b, e.select), i = e.select(i), i = (0, Q.M)(null == r ? void 0 : r.data, i, e), (0, A._)(this, w, i), (0, A._)(this, y, null)
                    } catch (t) {
                        (0, A._)(this, y, t)
                    }(0, P._)(this, y) && (O = (0, P._)(this, y), i = (0, P._)(this, w), R = Date.now(), C = "error");
                let M = "fetching" === u.fetchStatus,
                    U = "pending" === C,
                    T = "error" === C,
                    F = U && M,
                    W = void 0 !== i,
                    E = {
                        status: C,
                        fetchStatus: u.fetchStatus,
                        isPending: U,
                        isSuccess: "success" === C,
                        isError: T,
                        isInitialLoading: F,
                        isLoading: F,
                        data: i,
                        dataUpdatedAt: u.dataUpdatedAt,
                        error: O,
                        errorUpdatedAt: R,
                        failureCount: u.fetchFailureCount,
                        failureReason: u.fetchFailureReason,
                        errorUpdateCount: u.errorUpdateCount,
                        isFetched: u.dataUpdateCount > 0 || u.errorUpdateCount > 0,
                        isFetchedAfterMount: u.dataUpdateCount > l.dataUpdateCount || u.errorUpdateCount > l.errorUpdateCount,
                        isFetching: M,
                        isRefetching: M && !U,
                        isLoadingError: T && !W,
                        isPaused: "paused" === u.fetchStatus,
                        isPlaceholderData: g,
                        isRefetchError: T && W,
                        isStale: te(t, e),
                        refetch: this.refetch,
                        promise: (0, P._)(this, _),
                        isEnabled: !1 !== (0, Q.O)(e.enabled, t)
                    };
                if (this.options.experimental_prefetchInRender) {
                    let e = t => {
                            "error" === E.status ? t.reject(E.error) : void 0 !== E.data && t.resolve(E.data)
                        },
                        i = () => {
                            e((0, A._)(this, _, E.promise = (0, V.f)()))
                        },
                        n = (0, P._)(this, _);
                    switch (n.status) {
                        case "pending":
                            t.queryHash === s.queryHash && e(n);
                            break;
                        case "fulfilled":
                            ("error" === E.status || E.data !== n.value) && i();
                            break;
                        case "rejected":
                            ("error" !== E.status || E.error !== n.reason) && i()
                    }
                }
                return E
            }
            updateResult() {
                let t = (0, P._)(this, f),
                    e = this.createResult((0, P._)(this, c), this.options);
                if ((0, A._)(this, p, (0, P._)(this, c).state), (0, A._)(this, v, this.options), void 0 !== (0, P._)(this, p).data && (0, A._)(this, m, (0, P._)(this, c)), (0, Q.U)(e, t)) return;
                (0, A._)(this, f, e);
                let i = () => {
                    if (!t) return !0;
                    let {
                        notifyOnChangeProps: e
                    } = this.options, i = "function" == typeof e ? e() : e;
                    if ("all" === i || !i && !(0, P._)(this, C).size) return !0;
                    let s = new Set(null != i ? i : (0, P._)(this, C));
                    return this.options.throwOnError && s.add("error"), Object.keys((0, P._)(this, f)).some(e => (0, P._)(this, f)[e] !== t[e] && s.has(e))
                };
                (0, x._)(this, q, tu).call(this, {
                    listeners: i()
                })
            }
            onQueryUpdate() {
                this.updateResult(), this.hasListeners() && (0, x._)(this, T, ta).call(this)
            }
            constructor(t, e) {
                super(), (0, D._)(this, S), (0, D._)(this, k), (0, D._)(this, M), (0, D._)(this, U), (0, D._)(this, T), (0, D._)(this, F), (0, D._)(this, W), (0, D._)(this, E), (0, D._)(this, q), (0, j._)(this, u, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, c, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, d, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, f, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, p, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, v, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, _, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, y, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, b, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, w, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, m, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, g, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, O, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, R, {
                    writable: !0,
                    value: void 0
                }), (0, j._)(this, C, {
                    writable: !0,
                    value: new Set
                }), this.options = e, (0, A._)(this, u, t), (0, A._)(this, y, null), (0, A._)(this, _, (0, V.f)()), this.bindMethods(), this.setOptions(e)
            }
        });

    function Y(t, e) {
        return !1 !== (0, Q.O)(e.enabled, t) && void 0 === t.state.data && ("error" !== t.state.status || !1 !== e.retryOnMount) || void 0 !== t.state.data && $(t, e, e.refetchOnMount)
    }

    function $(t, e, i) {
        if (!1 !== (0, Q.O)(e.enabled, t) && "static" !== (0, Q.H)(e.staleTime, t)) {
            let s = "function" == typeof i ? i(t) : i;
            return "always" === s || !1 !== s && te(t, e)
        }
        return !1
    }

    function tt(t, e, i, s) {
        return (t !== e || !1 === (0, Q.O)(s.enabled, t)) && (!i.suspense || "error" !== t.state.status) && te(t, i)
    }

    function te(t, e) {
        return !1 !== (0, Q.O)(e.enabled, t) && t.isStaleByTime((0, Q.H)(e.staleTime, t))
    }

    function ti(t) {
        (0, x._)(this, E, th).call(this);
        let e = (0, P._)(this, c).fetch(this.options, t);
        return (null == t ? void 0 : t.throwOnError) || (e = e.catch(Q.z)), e
    }

    function ts() {
        (0, x._)(this, F, to).call(this);
        let t = (0, Q.H)(this.options.staleTime, (0, P._)(this, c));
        if (Q.l || (0, P._)(this, f).isStale || !(0, Q.u)(t)) return;
        let e = (0, Q.C)((0, P._)(this, f).dataUpdatedAt, t);
        (0, A._)(this, g, X.U.setTimeout(() => {
            (0, P._)(this, f).isStale || this.updateResult()
        }, e + 1))
    }

    function tn() {
        var t;
        return null != (t = "function" == typeof this.options.refetchInterval ? this.options.refetchInterval((0, P._)(this, c)) : this.options.refetchInterval) && t
    }

    function tr(t) {
        (0, x._)(this, W, tl).call(this), (0, A._)(this, R, t), !Q.l && !1 !== (0, Q.O)(this.options.enabled, (0, P._)(this, c)) && (0, Q.u)((0, P._)(this, R)) && 0 !== (0, P._)(this, R) && (0, A._)(this, O, X.U.setInterval(() => {
            (this.options.refetchIntervalInBackground || I.f.isFocused()) && (0, x._)(this, S, ti).call(this)
        }, (0, P._)(this, R)))
    }

    function ta() {
        (0, x._)(this, k, ts).call(this), (0, x._)(this, U, tr).call(this, (0, x._)(this, M, tn).call(this))
    }

    function to() {
        (0, P._)(this, g) && (X.U.clearTimeout((0, P._)(this, g)), (0, A._)(this, g, void 0))
    }

    function tl() {
        (0, P._)(this, O) && (X.U.clearInterval((0, P._)(this, O)), (0, A._)(this, O, void 0))
    }

    function th() {
        let t = (0, P._)(this, u).getQueryCache().build((0, P._)(this, u), this.options);
        if (t === (0, P._)(this, c)) return;
        let e = (0, P._)(this, c);
        (0, A._)(this, c, t), (0, A._)(this, d, t.state), this.hasListeners() && (null == e || e.removeObserver(this), t.addObserver(this))
    }

    function tu(t) {
        L.f.batch(() => {
            t.listeners && this.listeners.forEach(t => {
                t((0, P._)(this, f))
            }), (0, P._)(this, u).getQueryCache().notify({
                query: (0, P._)(this, c),
                type: "observerResultsUpdated"
            })
        })
    }
    t.s(["f", 0, Z], 230699);
    var tc = t.i(643766),
        td = t.i(228096);
    t.i(785517);
    var tf = tc.createContext((e = !1, {
            clearReset: () => {
                e = !1
            },
            reset: () => {
                e = !0
            },
            isReset: () => e
        })),
        tp = () => tc.useContext(tf);
    t.s(["f", 0, tp], 590490);
    var tv = (t, e) => {
            (t.suspense || t.throwOnError || t.experimental_prefetchInRender) && !e.isReset() && (t.retryOnMount = !1)
        },
        t_ = t => {
            tc.useEffect(() => {
                t.clearReset()
            }, [t])
        },
        ty = t => {
            let {
                result: e,
                errorResetBoundary: i,
                throwOnError: s,
                query: n,
                suspense: r
            } = t;
            return e.isError && !i.isReset() && !e.isFetching && n && (r && void 0 === e.data || (0, Q.Z)(s, [e.error, n]))
        };
    t.s(["l", 0, tv, "P", 0, ty, "E", 0, t_], 657076);
    var tb = tc.createContext(!1),
        tw = () => tc.useContext(tb);
    tb.Provider, t.s(["f", 0, tw], 870849);
    var tm = t => {
            if (t.suspense) {
                let e = t => "static" === t ? t : Math.max(null != t ? t : 1e3, 1e3),
                    i = t.staleTime;
                t.staleTime = "function" == typeof i ? function() {
                    for (var t = arguments.length, s = Array(t), n = 0; n < t; n++) s[n] = arguments[n];
                    return e(i(...s))
                } : e(i), "number" == typeof t.gcTime && (t.gcTime = Math.max(t.gcTime, 1e3))
            }
        },
        tg = (t, e) => t.isLoading && t.isFetching && !e,
        tO = (t, e) => (null == t ? void 0 : t.suspense) && e.isPending,
        tR = (t, e, i) => e.fetchOptimistic(t).catch(() => {
            i.clearReset()
        });

    function tC(t, e, i) {
        var s, n, r, a, o;
        let l = tw(),
            h = tp(),
            u = (0, td.d)(i),
            c = u.defaultQueryOptions(t);
        null == (n = u.getDefaultOptions().queries) || null == (s = n._experimental_beforeQuery) || s.call(n, c), c._optimisticResults = l ? "isRestoring" : "optimistic", tm(c), tv(c, h), t_(h);
        let d = !u.getQueryCache().get(c.queryHash),
            [f] = tc.useState(() => new e(u, c)),
            p = f.getOptimisticResult(c),
            v = !l && !1 !== t.subscribed;
        if (tc.useSyncExternalStore(tc.useCallback(t => {
                let e = v ? f.subscribe(L.f.batchCalls(t)) : Q.z;
                return f.updateResult(), e
            }, [f, v]), () => f.getCurrentResult(), () => f.getCurrentResult()), tc.useEffect(() => {
                f.setOptions(c)
            }, [c, f]), tO(c, p)) throw tR(c, f, h);
        if (ty({
                result: p,
                errorResetBoundary: h,
                throwOnError: c.throwOnError,
                query: u.getQueryCache().get(c.queryHash),
                suspense: c.suspense
            })) throw p.error;
        if (null == (a = u.getDefaultOptions().queries) || null == (r = a._experimental_afterQuery) || r.call(a, c, p), c.experimental_prefetchInRender && !Q.l && tg(p, l)) {
            let t = d ? tR(c, f, h) : null == (o = u.getQueryCache().get(c.queryHash)) ? void 0 : o.promise;
            null == t || t.catch(Q.z).finally(() => {
                f.updateResult()
            })
        }
        return c.notifyOnChangeProps ? p : f.trackResult(p)
    }
    t.s(["A", 0, (t, e) => void 0 === e.state.data, "p", 0, tm, "X", 0, tR, "Q", 0, tO, "t", 0, tg], 776191), t.s(["f", 0, tC], 154152), t.s(["f", 0, function(t, e) {
        return tC(t, Z, e)
    }], 910272)
}]);

//# debugId=fcb8a9d6-dde1-380d-a359-4a49b4190869
//# sourceMappingURL=1e3fvih5vyeh3.js.map