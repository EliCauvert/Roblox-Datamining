;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "a71135e7-a084-a367-6d1c-2ee3da2efdea")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 124218, (a, b, c) => {
        var d = a.r(643766);

        function e(a) {
            var b = "https://react.dev/errors/" + a;
            if (1 < arguments.length) {
                b += "?args[]=" + encodeURIComponent(arguments[1]);
                for (var c = 2; c < arguments.length; c++) b += "&args[]=" + encodeURIComponent(arguments[c])
            }
            return "Minified React error #" + a + "; visit " + b + " for the full message or use the non-minified dev environment for full errors and additional helpful warnings."
        }

        function f() {}
        var g = {
                d: {
                    f: f,
                    r: function() {
                        throw Error(e(522))
                    },
                    D: f,
                    C: f,
                    L: f,
                    m: f,
                    X: f,
                    S: f,
                    M: f
                },
                p: 0,
                findDOMNode: null
            },
            h = Symbol.for("react.portal"),
            i = d.__CLIENT_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE;

        function j(a, b) {
            return "font" === a ? "" : "string" == typeof b ? "use-credentials" === b ? b : "" : void 0
        }
        c.__DOM_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE = g, c.createPortal = function(a, b) {
            var c = 2 < arguments.length && void 0 !== arguments[2] ? arguments[2] : null;
            if (!b || 1 !== b.nodeType && 9 !== b.nodeType && 11 !== b.nodeType) throw Error(e(299));
            return function(a, b, c) {
                var d = 3 < arguments.length && void 0 !== arguments[3] ? arguments[3] : null;
                return {
                    $$typeof: h,
                    key: null == d ? null : "" + d,
                    children: a,
                    containerInfo: b,
                    implementation: c
                }
            }(a, b, null, c)
        }, c.flushSync = function(a) {
            var b = i.T,
                c = g.p;
            try {
                if (i.T = null, g.p = 2, a) return a()
            } finally {
                i.T = b, g.p = c, g.d.f()
            }
        }, c.preconnect = function(a, b) {
            "string" == typeof a && (b = b ? "string" == typeof(b = b.crossOrigin) ? "use-credentials" === b ? b : "" : void 0 : null, g.d.C(a, b))
        }, c.prefetchDNS = function(a) {
            "string" == typeof a && g.d.D(a)
        }, c.preinit = function(a, b) {
            if ("string" == typeof a && b && "string" == typeof b.as) {
                var c = b.as,
                    d = j(c, b.crossOrigin),
                    e = "string" == typeof b.integrity ? b.integrity : void 0,
                    f = "string" == typeof b.fetchPriority ? b.fetchPriority : void 0;
                "style" === c ? g.d.S(a, "string" == typeof b.precedence ? b.precedence : void 0, {
                    crossOrigin: d,
                    integrity: e,
                    fetchPriority: f
                }) : "script" === c && g.d.X(a, {
                    crossOrigin: d,
                    integrity: e,
                    fetchPriority: f,
                    nonce: "string" == typeof b.nonce ? b.nonce : void 0
                })
            }
        }, c.preinitModule = function(a, b) {
            if ("string" == typeof a)
                if ("object" == typeof b && null !== b) {
                    if (null == b.as || "script" === b.as) {
                        var c = j(b.as, b.crossOrigin);
                        g.d.M(a, {
                            crossOrigin: c,
                            integrity: "string" == typeof b.integrity ? b.integrity : void 0,
                            nonce: "string" == typeof b.nonce ? b.nonce : void 0
                        })
                    }
                } else null == b && g.d.M(a)
        }, c.preload = function(a, b) {
            if ("string" == typeof a && "object" == typeof b && null !== b && "string" == typeof b.as) {
                var c = b.as,
                    d = j(c, b.crossOrigin);
                g.d.L(a, c, {
                    crossOrigin: d,
                    integrity: "string" == typeof b.integrity ? b.integrity : void 0,
                    nonce: "string" == typeof b.nonce ? b.nonce : void 0,
                    type: "string" == typeof b.type ? b.type : void 0,
                    fetchPriority: "string" == typeof b.fetchPriority ? b.fetchPriority : void 0,
                    referrerPolicy: "string" == typeof b.referrerPolicy ? b.referrerPolicy : void 0,
                    imageSrcSet: "string" == typeof b.imageSrcSet ? b.imageSrcSet : void 0,
                    imageSizes: "string" == typeof b.imageSizes ? b.imageSizes : void 0,
                    media: "string" == typeof b.media ? b.media : void 0
                })
            }
        }, c.preloadModule = function(a, b) {
            if ("string" == typeof a)
                if (b) {
                    var c = j(b.as, b.crossOrigin);
                    g.d.m(a, {
                        as: "string" == typeof b.as && "script" !== b.as ? b.as : void 0,
                        crossOrigin: c,
                        integrity: "string" == typeof b.integrity ? b.integrity : void 0
                    })
                } else g.d.m(a)
        }, c.requestFormReset = function(a) {
            g.d.r(a)
        }, c.unstable_batchedUpdates = function(a, b) {
            return a(b)
        }, c.useFormState = function(a, b, c) {
            return i.H.useFormState(a, b, c)
        }, c.useFormStatus = function() {
            return i.H.useHostTransitionStatus()
        }, c.version = "19.2.6"
    }, 860663, (a, b, c) => {
        ! function a() {
            if ("u" > typeof __REACT_DEVTOOLS_GLOBAL_HOOK__ && "function" == typeof __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE) try {
                __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE(a)
            } catch (a) {
                console.error(a)
            }
        }(), b.exports = a.r(124218)
    }, 402793, 757400, 158304, 854530, 422176, a => {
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
    }, 910272, 605, 230699, 590490, 657076, 870849, 776191, 154152, a => {
        let b;
        var c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y, z, A, B, C, D, E, F, G, H, I = a.i(402793),
            J = a.i(854530),
            K = a.i(422176),
            L = a.i(284412),
            M = a.i(261554),
            N = a.i(461736),
            O = a.i(176522),
            P = a.i(463146),
            Q = a.i(397740),
            R = a.i(823255),
            S = (c = new WeakMap, d = new WeakMap, e = new WeakMap, f = new WeakMap, g = new WeakMap, h = new WeakMap, i = new WeakMap, j = new WeakSet, class extends R.f {
                get meta() {
                    return this.options.meta
                }
                get promise() {
                    var a;
                    return null == (a = (0, I._)(this, g)) ? void 0 : a.promise
                }
                setOptions(a) {
                    if (this.options = {
                            ...(0, I._)(this, h),
                            ...a
                        }, this.updateGcTime(this.options.gcTime), this.state && void 0 === this.state.data) {
                        let a = U(this.options);
                        void 0 !== a.data && (this.setData(a.data, {
                            updatedAt: a.dataUpdatedAt,
                            manual: !0
                        }), (0, K._)(this, c, a))
                    }
                }
                optionalRemove() {
                    this.observers.length || "idle" !== this.state.fetchStatus || (0, I._)(this, e).remove(this)
                }
                setData(a, b) {
                    let c = (0, P.M)(this.state.data, a, this.options);
                    return (0, L._)(this, j, V).call(this, {
                        data: c,
                        type: "success",
                        dataUpdatedAt: null == b ? void 0 : b.updatedAt,
                        manual: null == b ? void 0 : b.manual
                    }), c
                }
                setState(a, b) {
                    (0, L._)(this, j, V).call(this, {
                        type: "setState",
                        state: a,
                        setStateOptions: b
                    })
                }
                cancel(a) {
                    var b, c;
                    let d = null == (b = (0, I._)(this, g)) ? void 0 : b.promise;
                    return null == (c = (0, I._)(this, g)) || c.cancel(a), d ? d.then(P.z).catch(P.z) : Promise.resolve()
                }
                destroy() {
                    super.destroy(), this.cancel({
                        silent: !0
                    })
                }
                reset() {
                    this.destroy(), this.setState((0, I._)(this, c))
                }
                isActive() {
                    return this.observers.some(a => !1 !== (0, P.O)(a.options.enabled, this))
                }
                isDisabled() {
                    return this.getObserversCount() > 0 ? !this.isActive() : this.options.queryFn === P.V || this.state.dataUpdateCount + this.state.errorUpdateCount === 0
                }
                isStatic() {
                    return this.getObserversCount() > 0 && this.observers.some(a => "static" === (0, P.H)(a.options.staleTime, this))
                }
                isStale() {
                    return this.getObserversCount() > 0 ? this.observers.some(a => a.getCurrentResult().isStale) : void 0 === this.state.data || this.state.isInvalidated
                }
                isStaleByTime() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 0;
                    return void 0 === this.state.data || "static" !== a && (!!this.state.isInvalidated || !(0, P.C)(this.state.dataUpdatedAt, a))
                }
                onFocus() {
                    var a;
                    let b = this.observers.find(a => a.shouldFetchOnWindowFocus());
                    null == b || b.refetch({
                        cancelRefetch: !1
                    }), null == (a = (0, I._)(this, g)) || a.continue()
                }
                onOnline() {
                    var a;
                    let b = this.observers.find(a => a.shouldFetchOnReconnect());
                    null == b || b.refetch({
                        cancelRefetch: !1
                    }), null == (a = (0, I._)(this, g)) || a.continue()
                }
                addObserver(a) {
                    this.observers.includes(a) || (this.observers.push(a), this.clearGcTimeout(), (0, I._)(this, e).notify({
                        type: "observerAdded",
                        query: this,
                        observer: a
                    }))
                }
                removeObserver(a) {
                    this.observers.includes(a) && (this.observers = this.observers.filter(b => b !== a), this.observers.length || ((0, I._)(this, g) && ((0, I._)(this, i) ? (0, I._)(this, g).cancel({
                        revert: !0
                    }) : (0, I._)(this, g).cancelRetry()), this.scheduleGc()), (0, I._)(this, e).notify({
                        type: "observerRemoved",
                        query: this,
                        observer: a
                    }))
                }
                getObserversCount() {
                    return this.observers.length
                }
                invalidate() {
                    this.state.isInvalidated || (0, L._)(this, j, V).call(this, {
                        type: "invalidate"
                    })
                }
                async fetch(a, b) {
                    var c, h, k, l, m, n, o, p, q, r, s, t;
                    let u;
                    if ("idle" !== this.state.fetchStatus && (null == (c = (0, I._)(this, g)) ? void 0 : c.status()) !== "rejected") {
                        if (void 0 !== this.state.data && (null == b ? void 0 : b.cancelRefetch)) this.cancel({
                            silent: !0
                        });
                        else if ((0, I._)(this, g)) return (0, I._)(this, g).continueRetry(), (0, I._)(this, g).promise
                    }
                    if (a && this.setOptions(a), !this.options.queryFn) {
                        let a = this.observers.find(a => a.options.queryFn);
                        a && this.setOptions(a.options)
                    }
                    let v = new AbortController,
                        w = a => {
                            Object.defineProperty(a, "signal", {
                                enumerable: !0,
                                get: () => ((0, K._)(this, i, !0), v.signal)
                            })
                        },
                        x = () => {
                            let a, c = (0, P.W)(this.options, b),
                                d = (w(a = {
                                    client: (0, I._)(this, f),
                                    queryKey: this.queryKey,
                                    meta: this.meta
                                }), a);
                            return ((0, K._)(this, i, !1), this.options.persister) ? this.options.persister(c, d, this) : c(d)
                        },
                        y = (w(u = {
                            fetchOptions: b,
                            options: this.options,
                            queryKey: this.queryKey,
                            client: (0, I._)(this, f),
                            state: this.state,
                            fetchFn: x
                        }), u);
                    null == (h = this.options.behavior) || h.onFetch(y, this), (0, K._)(this, d, this.state), ("idle" === this.state.fetchStatus || this.state.fetchMeta !== (null == (k = y.fetchOptions) ? void 0 : k.meta)) && (0, L._)(this, j, V).call(this, {
                        type: "fetch",
                        meta: null == (l = y.fetchOptions) ? void 0 : l.meta
                    }), (0, K._)(this, g, (0, Q.v)({
                        initialPromise: null == b ? void 0 : b.initialPromise,
                        fn: y.fetchFn,
                        onCancel: a => {
                            a instanceof Q.x && a.revert && this.setState({
                                ...(0, I._)(this, d),
                                fetchStatus: "idle"
                            }), v.abort()
                        },
                        onFail: (a, b) => {
                            (0, L._)(this, j, V).call(this, {
                                type: "failed",
                                failureCount: a,
                                error: b
                            })
                        },
                        onPause: () => {
                            (0, L._)(this, j, V).call(this, {
                                type: "pause"
                            })
                        },
                        onContinue: () => {
                            (0, L._)(this, j, V).call(this, {
                                type: "continue"
                            })
                        },
                        retry: y.options.retry,
                        retryDelay: y.options.retryDelay,
                        networkMode: y.options.networkMode,
                        canRun: () => !0
                    }));
                    try {
                        let a = await (0, I._)(this, g).start();
                        if (void 0 === a) throw Error("".concat(this.queryHash, " data is undefined"));
                        return this.setData(a), null == (m = (n = (0, I._)(this, e).config).onSuccess) || m.call(n, a, this), null == (o = (p = (0, I._)(this, e).config).onSettled) || o.call(p, a, this.state.error, this), a
                    } catch (a) {
                        if (a instanceof Q.x) {
                            if (a.silent) return (0, I._)(this, g).promise;
                            else if (a.revert) {
                                if (void 0 === this.state.data) throw a;
                                return this.state.data
                            }
                        }
                        throw (0, L._)(this, j, V).call(this, {
                            type: "error",
                            error: a
                        }), null == (q = (r = (0, I._)(this, e).config).onError) || q.call(r, a, this), null == (s = (t = (0, I._)(this, e).config).onSettled) || s.call(t, this.state.data, a, this), a
                    } finally {
                        this.scheduleGc()
                    }
                }
                constructor(a) {
                    var b;
                    super(), (0, M._)(this, j), (0, J._)(this, c, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, d, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, e, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, f, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, g, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, h, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, i, {
                        writable: !0,
                        value: void 0
                    }), (0, K._)(this, i, !1), (0, K._)(this, h, a.defaultOptions), this.setOptions(a.options), this.observers = [], (0, K._)(this, f, a.client), (0, K._)(this, e, (0, I._)(this, f).getQueryCache()), this.queryKey = a.queryKey, this.queryHash = a.queryHash, (0, K._)(this, c, U(this.options)), this.state = null != (b = a.state) ? b : (0, I._)(this, c), this.scheduleGc()
                }
            });

        function T(a, b) {
            return {
                fetchFailureCount: 0,
                fetchFailureReason: null,
                fetchStatus: (0, Q.e)(b.networkMode) ? "fetching" : "paused",
                ...void 0 === a && {
                    error: null,
                    status: "pending"
                }
            }
        }

        function U(a) {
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

        function V(a) {
            let b = b => {
                var c, e;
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
                            ...b, ...T(b.data, this.options), fetchMeta: null != (c = a.meta) ? c : null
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
                        return (0, K._)(this, d, a.manual ? f : void 0), f;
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
            this.state = b(this.state), O.f.batch(() => {
                this.observers.forEach(a => {
                    a.onQueryUpdate()
                }), (0, I._)(this, e).notify({
                    query: this,
                    type: "updated",
                    action: a
                })
            })
        }
        a.s(["W", 0, T, "X", 0, S], 605);
        var W = a.i(455596),
            X = a.i(679986),
            Y = a.i(323292),
            Z = (k = new WeakMap, l = new WeakMap, m = new WeakMap, n = new WeakMap, o = new WeakMap, p = new WeakMap, q = new WeakMap, r = new WeakMap, s = new WeakMap, t = new WeakMap, u = new WeakMap, v = new WeakMap, w = new WeakMap, x = new WeakMap, y = new WeakMap, z = new WeakSet, A = new WeakSet, B = new WeakSet, C = new WeakSet, D = new WeakSet, E = new WeakSet, F = new WeakSet, G = new WeakSet, H = new WeakSet, class extends W.f {
                bindMethods() {
                    this.refetch = this.refetch.bind(this)
                }
                onSubscribe() {
                    1 === this.listeners.size && ((0, I._)(this, l).addObserver(this), $((0, I._)(this, l), this.options) ? (0, L._)(this, z, ac).call(this) : this.updateResult(), (0, L._)(this, D, ag).call(this))
                }
                onUnsubscribe() {
                    this.hasListeners() || this.destroy()
                }
                shouldFetchOnReconnect() {
                    return _((0, I._)(this, l), this.options, this.options.refetchOnReconnect)
                }
                shouldFetchOnWindowFocus() {
                    return _((0, I._)(this, l), this.options, this.options.refetchOnWindowFocus)
                }
                destroy() {
                    this.listeners = new Set, (0, L._)(this, E, ah).call(this), (0, L._)(this, F, ai).call(this), (0, I._)(this, l).removeObserver(this)
                }
                setOptions(a) {
                    let b = this.options,
                        c = (0, I._)(this, l);
                    if (this.options = (0, I._)(this, k).defaultQueryOptions(a), void 0 !== this.options.enabled && "boolean" != typeof this.options.enabled && "function" != typeof this.options.enabled && "boolean" != typeof(0, P.O)(this.options.enabled, (0, I._)(this, l))) throw Error("Expected enabled to be a boolean or a callback that returns a boolean");
                    (0, L._)(this, G, aj).call(this), (0, I._)(this, l).setOptions(this.options), b._defaulted && !(0, P.U)(this.options, b) && (0, I._)(this, k).getQueryCache().notify({
                        type: "observerOptionsUpdated",
                        query: (0, I._)(this, l),
                        observer: this
                    });
                    let d = this.hasListeners();
                    d && aa((0, I._)(this, l), c, this.options, b) && (0, L._)(this, z, ac).call(this), this.updateResult(), d && ((0, I._)(this, l) !== c || (0, P.O)(this.options.enabled, (0, I._)(this, l)) !== (0, P.O)(b.enabled, (0, I._)(this, l)) || (0, P.H)(this.options.staleTime, (0, I._)(this, l)) !== (0, P.H)(b.staleTime, (0, I._)(this, l))) && (0, L._)(this, A, ad).call(this);
                    let e = (0, L._)(this, B, ae).call(this);
                    d && ((0, I._)(this, l) !== c || (0, P.O)(this.options.enabled, (0, I._)(this, l)) !== (0, P.O)(b.enabled, (0, I._)(this, l)) || e !== (0, I._)(this, x)) && (0, L._)(this, C, af).call(this, e)
                }
                getOptimisticResult(a) {
                    var b, c;
                    let d = (0, I._)(this, k).getQueryCache().build((0, I._)(this, k), a),
                        e = this.createResult(d, a);
                    return b = this, c = e, (0, P.U)(b.getCurrentResult(), c) || ((0, K._)(this, n, e), (0, K._)(this, p, this.options), (0, K._)(this, o, (0, I._)(this, l).state)), e
                }
                getCurrentResult() {
                    return (0, I._)(this, n)
                }
                trackResult(a, b) {
                    return new Proxy(a, {
                        get: (a, c) => (this.trackProp(c), null == b || b(c), "promise" !== c || this.options.experimental_prefetchInRender || "pending" !== (0, I._)(this, q).status || (0, I._)(this, q).reject(Error("experimental_prefetchInRender feature flag is not enabled")), Reflect.get(a, c))
                    })
                }
                trackProp(a) {
                    (0, I._)(this, y).add(a)
                }
                getCurrentQuery() {
                    return (0, I._)(this, l)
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
                    let b = (0, I._)(this, k).defaultQueryOptions(a),
                        c = (0, I._)(this, k).getQueryCache().build((0, I._)(this, k), b);
                    return c.fetch().then(() => this.createResult(c, b))
                }
                fetch(a) {
                    var b;
                    return (0, L._)(this, z, ac).call(this, {
                        ...a,
                        cancelRefetch: null == (b = a.cancelRefetch) || b
                    }).then(() => (this.updateResult(), (0, I._)(this, n)))
                }
                createResult(a, b) {
                    let c, d = (0, I._)(this, l),
                        e = this.options,
                        f = (0, I._)(this, n),
                        g = (0, I._)(this, o),
                        h = (0, I._)(this, p),
                        i = a !== d ? a.state : (0, I._)(this, m),
                        {
                            state: j
                        } = a,
                        k = {
                            ...j
                        },
                        v = !1;
                    if (b._optimisticResults) {
                        let c = this.hasListeners(),
                            f = !c && $(a, b),
                            g = c && aa(a, d, b, e);
                        (f || g) && (k = {
                            ...k,
                            ...T(j.data, a.options)
                        }), "isRestoring" === b._optimisticResults && (k.fetchStatus = "idle")
                    }
                    let {
                        error: w,
                        errorUpdatedAt: x,
                        status: y
                    } = k;
                    c = k.data;
                    let z = !1;
                    if (void 0 !== b.placeholderData && void 0 === c && "pending" === y) {
                        let a;
                        if ((null == f ? void 0 : f.isPlaceholderData) && b.placeholderData === (null == h ? void 0 : h.placeholderData)) a = f.data, z = !0;
                        else {
                            var A;
                            a = "function" == typeof b.placeholderData ? b.placeholderData(null == (A = (0, I._)(this, u)) ? void 0 : A.state.data, (0, I._)(this, u)) : b.placeholderData
                        }
                        void 0 !== a && (y = "success", c = (0, P.M)(null == f ? void 0 : f.data, a, b), v = !0)
                    }
                    if (b.select && void 0 !== c && !z)
                        if (f && c === (null == g ? void 0 : g.data) && b.select === (0, I._)(this, s)) c = (0, I._)(this, t);
                        else try {
                            (0, K._)(this, s, b.select), c = b.select(c), c = (0, P.M)(null == f ? void 0 : f.data, c, b), (0, K._)(this, t, c), (0, K._)(this, r, null)
                        } catch (a) {
                            (0, K._)(this, r, a)
                        }(0, I._)(this, r) && (w = (0, I._)(this, r), c = (0, I._)(this, t), x = Date.now(), y = "error");
                    let B = "fetching" === k.fetchStatus,
                        C = "pending" === y,
                        D = "error" === y,
                        E = C && B,
                        F = void 0 !== c,
                        G = {
                            status: y,
                            fetchStatus: k.fetchStatus,
                            isPending: C,
                            isSuccess: "success" === y,
                            isError: D,
                            isInitialLoading: E,
                            isLoading: E,
                            data: c,
                            dataUpdatedAt: k.dataUpdatedAt,
                            error: w,
                            errorUpdatedAt: x,
                            failureCount: k.fetchFailureCount,
                            failureReason: k.fetchFailureReason,
                            errorUpdateCount: k.errorUpdateCount,
                            isFetched: k.dataUpdateCount > 0 || k.errorUpdateCount > 0,
                            isFetchedAfterMount: k.dataUpdateCount > i.dataUpdateCount || k.errorUpdateCount > i.errorUpdateCount,
                            isFetching: B,
                            isRefetching: B && !C,
                            isLoadingError: D && !F,
                            isPaused: "paused" === k.fetchStatus,
                            isPlaceholderData: v,
                            isRefetchError: D && F,
                            isStale: ab(a, b),
                            refetch: this.refetch,
                            promise: (0, I._)(this, q),
                            isEnabled: !1 !== (0, P.O)(b.enabled, a)
                        };
                    if (this.options.experimental_prefetchInRender) {
                        let b = a => {
                                "error" === G.status ? a.reject(G.error) : void 0 !== G.data && a.resolve(G.data)
                            },
                            c = () => {
                                b((0, K._)(this, q, G.promise = (0, X.f)()))
                            },
                            e = (0, I._)(this, q);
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
                    let a = (0, I._)(this, n),
                        b = this.createResult((0, I._)(this, l), this.options);
                    if ((0, K._)(this, o, (0, I._)(this, l).state), (0, K._)(this, p, this.options), void 0 !== (0, I._)(this, o).data && (0, K._)(this, u, (0, I._)(this, l)), (0, P.U)(b, a)) return;
                    (0, K._)(this, n, b);
                    let c = () => {
                        if (!a) return !0;
                        let {
                            notifyOnChangeProps: b
                        } = this.options, c = "function" == typeof b ? b() : b;
                        if ("all" === c || !c && !(0, I._)(this, y).size) return !0;
                        let d = new Set(null != c ? c : (0, I._)(this, y));
                        return this.options.throwOnError && d.add("error"), Object.keys((0, I._)(this, n)).some(b => (0, I._)(this, n)[b] !== a[b] && d.has(b))
                    };
                    (0, L._)(this, H, ak).call(this, {
                        listeners: c()
                    })
                }
                onQueryUpdate() {
                    this.updateResult(), this.hasListeners() && (0, L._)(this, D, ag).call(this)
                }
                constructor(a, b) {
                    super(), (0, M._)(this, z), (0, M._)(this, A), (0, M._)(this, B), (0, M._)(this, C), (0, M._)(this, D), (0, M._)(this, E), (0, M._)(this, F), (0, M._)(this, G), (0, M._)(this, H), (0, J._)(this, k, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, l, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, m, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, n, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, o, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, p, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, q, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, r, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, s, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, t, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, u, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, v, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, w, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, x, {
                        writable: !0,
                        value: void 0
                    }), (0, J._)(this, y, {
                        writable: !0,
                        value: new Set
                    }), this.options = b, (0, K._)(this, k, a), (0, K._)(this, r, null), (0, K._)(this, q, (0, X.f)()), this.bindMethods(), this.setOptions(b)
                }
            });

        function $(a, b) {
            return !1 !== (0, P.O)(b.enabled, a) && void 0 === a.state.data && ("error" !== a.state.status || !1 !== b.retryOnMount) || void 0 !== a.state.data && _(a, b, b.refetchOnMount)
        }

        function _(a, b, c) {
            if (!1 !== (0, P.O)(b.enabled, a) && "static" !== (0, P.H)(b.staleTime, a)) {
                let d = "function" == typeof c ? c(a) : c;
                return "always" === d || !1 !== d && ab(a, b)
            }
            return !1
        }

        function aa(a, b, c, d) {
            return (a !== b || !1 === (0, P.O)(d.enabled, a)) && (!c.suspense || "error" !== a.state.status) && ab(a, c)
        }

        function ab(a, b) {
            return !1 !== (0, P.O)(b.enabled, a) && a.isStaleByTime((0, P.H)(b.staleTime, a))
        }

        function ac(a) {
            (0, L._)(this, G, aj).call(this);
            let b = (0, I._)(this, l).fetch(this.options, a);
            return (null == a ? void 0 : a.throwOnError) || (b = b.catch(P.z)), b
        }

        function ad() {
            (0, L._)(this, E, ah).call(this);
            let a = (0, P.H)(this.options.staleTime, (0, I._)(this, l));
            if (P.l || (0, I._)(this, n).isStale || !(0, P.u)(a)) return;
            let b = (0, P.C)((0, I._)(this, n).dataUpdatedAt, a);
            (0, K._)(this, v, Y.U.setTimeout(() => {
                (0, I._)(this, n).isStale || this.updateResult()
            }, b + 1))
        }

        function ae() {
            var a;
            return null != (a = "function" == typeof this.options.refetchInterval ? this.options.refetchInterval((0, I._)(this, l)) : this.options.refetchInterval) && a
        }

        function af(a) {
            (0, L._)(this, F, ai).call(this), (0, K._)(this, x, a), !P.l && !1 !== (0, P.O)(this.options.enabled, (0, I._)(this, l)) && (0, P.u)((0, I._)(this, x)) && 0 !== (0, I._)(this, x) && (0, K._)(this, w, Y.U.setInterval(() => {
                (this.options.refetchIntervalInBackground || N.f.isFocused()) && (0, L._)(this, z, ac).call(this)
            }, (0, I._)(this, x)))
        }

        function ag() {
            (0, L._)(this, A, ad).call(this), (0, L._)(this, C, af).call(this, (0, L._)(this, B, ae).call(this))
        }

        function ah() {
            (0, I._)(this, v) && (Y.U.clearTimeout((0, I._)(this, v)), (0, K._)(this, v, void 0))
        }

        function ai() {
            (0, I._)(this, w) && (Y.U.clearInterval((0, I._)(this, w)), (0, K._)(this, w, void 0))
        }

        function aj() {
            let a = (0, I._)(this, k).getQueryCache().build((0, I._)(this, k), this.options);
            if (a === (0, I._)(this, l)) return;
            let b = (0, I._)(this, l);
            (0, K._)(this, l, a), (0, K._)(this, m, a.state), this.hasListeners() && (null == b || b.removeObserver(this), a.addObserver(this))
        }

        function ak(a) {
            O.f.batch(() => {
                a.listeners && this.listeners.forEach(a => {
                    a((0, I._)(this, n))
                }), (0, I._)(this, k).getQueryCache().notify({
                    query: (0, I._)(this, l),
                    type: "observerResultsUpdated"
                })
            })
        }
        a.s(["f", 0, Z], 230699);
        var al = a.i(643766),
            am = a.i(228096);
        a.i(785517);
        var an = al.createContext((b = !1, {
                clearReset: () => {
                    b = !1
                },
                reset: () => {
                    b = !0
                },
                isReset: () => b
            })),
            ao = () => al.useContext(an);
        a.s(["f", 0, ao], 590490);
        var ap = (a, b) => {
                (a.suspense || a.throwOnError || a.experimental_prefetchInRender) && !b.isReset() && (a.retryOnMount = !1)
            },
            aq = a => {
                al.useEffect(() => {
                    a.clearReset()
                }, [a])
            },
            ar = a => {
                let {
                    result: b,
                    errorResetBoundary: c,
                    throwOnError: d,
                    query: e,
                    suspense: f
                } = a;
                return b.isError && !c.isReset() && !b.isFetching && e && (f && void 0 === b.data || (0, P.Z)(d, [b.error, e]))
            };
        a.s(["E", 0, aq, "P", 0, ar, "l", 0, ap], 657076);
        var as = al.createContext(!1),
            at = () => al.useContext(as);
        as.Provider, a.s(["f", 0, at], 870849);
        var au = a => {
                if (a.suspense) {
                    let b = a => "static" === a ? a : Math.max(null != a ? a : 1e3, 1e3),
                        c = a.staleTime;
                    a.staleTime = "function" == typeof c ? function() {
                        for (var a = arguments.length, d = Array(a), e = 0; e < a; e++) d[e] = arguments[e];
                        return b(c(...d))
                    } : b(c), "number" == typeof a.gcTime && (a.gcTime = Math.max(a.gcTime, 1e3))
                }
            },
            av = (a, b) => a.isLoading && a.isFetching && !b,
            aw = (a, b) => (null == a ? void 0 : a.suspense) && b.isPending,
            ax = (a, b, c) => b.fetchOptimistic(a).catch(() => {
                c.clearReset()
            });

        function ay(a, b, c) {
            var d, e, f, g, h;
            let i = at(),
                j = ao(),
                k = (0, am.d)(c),
                l = k.defaultQueryOptions(a);
            null == (e = k.getDefaultOptions().queries) || null == (d = e._experimental_beforeQuery) || d.call(e, l), l._optimisticResults = i ? "isRestoring" : "optimistic", au(l), ap(l, j), aq(j);
            let m = !k.getQueryCache().get(l.queryHash),
                [n] = al.useState(() => new b(k, l)),
                o = n.getOptimisticResult(l),
                p = !i && !1 !== a.subscribed;
            if (al.useSyncExternalStore(al.useCallback(a => {
                    let b = p ? n.subscribe(O.f.batchCalls(a)) : P.z;
                    return n.updateResult(), b
                }, [n, p]), () => n.getCurrentResult(), () => n.getCurrentResult()), al.useEffect(() => {
                    n.setOptions(l)
                }, [l, n]), aw(l, o)) throw ax(l, n, j);
            if (ar({
                    result: o,
                    errorResetBoundary: j,
                    throwOnError: l.throwOnError,
                    query: k.getQueryCache().get(l.queryHash),
                    suspense: l.suspense
                })) throw o.error;
            if (null == (g = k.getDefaultOptions().queries) || null == (f = g._experimental_afterQuery) || f.call(g, l, o), l.experimental_prefetchInRender && !P.l && av(o, i)) {
                let a = m ? ax(l, n, j) : null == (h = k.getQueryCache().get(l.queryHash)) ? void 0 : h.promise;
                null == a || a.catch(P.z).finally(() => {
                    n.updateResult()
                })
            }
            return l.notifyOnChangeProps ? o : n.trackResult(o)
        }
        a.s(["A", 0, (a, b) => void 0 === b.state.data, "Q", 0, aw, "X", 0, ax, "p", 0, au, "t", 0, av], 776191), a.s(["f", 0, ay], 154152), a.s(["f", 0, function(a, b) {
            return ay(a, Z, b)
        }], 910272)
    }]);
})()

//# debugId=a71135e7-a084-a367-6d1c-2ee3da2efdea
//# sourceMappingURL=2z4953z-a1fhb.js.map