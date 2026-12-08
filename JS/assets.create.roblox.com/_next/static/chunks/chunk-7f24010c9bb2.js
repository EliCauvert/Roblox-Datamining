;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "1ed5837e-87ea-ef2d-71fb-21c7bc79954b")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, (() => {
    "use strict";
    return [694612, (a, b, c) => {
        var d, e;
        b.exports = (null == (d = a.g.process) ? void 0 : d.env) && "object" == typeof(null == (e = a.g.process) ? void 0 : e.env) ? a.g.process : a.r(289972)
    }, 333793, (a, b, c) => {
        var d = Symbol.for("react.transitional.element");

        function e(a, b, c) {
            var e = null;
            if (void 0 !== c && (e = "" + c), void 0 !== b.key && (e = "" + b.key), "key" in b)
                for (var f in c = {}, b) "key" !== f && (c[f] = b[f]);
            else c = b;
            return {
                $$typeof: d,
                type: a,
                key: e,
                ref: void 0 !== (b = c.ref) ? b : null,
                props: c
            }
        }
        c.Fragment = Symbol.for("react.fragment"), c.jsx = e, c.jsxs = e
    }, 373133, (a, b, c) => {
        var d = a.i(694612),
            e = Symbol.for("react.transitional.element"),
            f = Symbol.for("react.portal"),
            g = Symbol.for("react.fragment"),
            h = Symbol.for("react.strict_mode"),
            i = Symbol.for("react.profiler"),
            j = Symbol.for("react.consumer"),
            k = Symbol.for("react.context"),
            l = Symbol.for("react.forward_ref"),
            m = Symbol.for("react.suspense"),
            n = Symbol.for("react.memo"),
            o = Symbol.for("react.lazy"),
            p = Symbol.for("react.activity"),
            q = Symbol.iterator,
            r = {
                isMounted: function() {
                    return !1
                },
                enqueueForceUpdate: function() {},
                enqueueReplaceState: function() {},
                enqueueSetState: function() {}
            },
            s = Object.assign,
            t = {};

        function u(a, b, c) {
            this.props = a, this.context = b, this.refs = t, this.updater = c || r
        }

        function v() {}

        function w(a, b, c) {
            this.props = a, this.context = b, this.refs = t, this.updater = c || r
        }
        u.prototype.isReactComponent = {}, u.prototype.setState = function(a, b) {
            if ("object" != typeof a && "function" != typeof a && null != a) throw Error("takes an object of state variables to update or a function which returns an object of state variables.");
            this.updater.enqueueSetState(this, a, b, "setState")
        }, u.prototype.forceUpdate = function(a) {
            this.updater.enqueueForceUpdate(this, a, "forceUpdate")
        }, v.prototype = u.prototype;
        var x = w.prototype = new v;
        x.constructor = w, s(x, u.prototype), x.isPureReactComponent = !0;
        var y = Array.isArray;

        function z() {}
        var A = {
                H: null,
                A: null,
                T: null,
                S: null
            },
            B = Object.prototype.hasOwnProperty;

        function C(a, b, c) {
            var d = c.ref;
            return {
                $$typeof: e,
                type: a,
                key: b,
                ref: void 0 !== d ? d : null,
                props: c
            }
        }

        function D(a) {
            return "object" == typeof a && null !== a && a.$$typeof === e
        }
        var E = /\/+/g;

        function F(a, b) {
            var c, d;
            return "object" == typeof a && null !== a && null != a.key ? (c = "" + a.key, d = {
                "=": "=0",
                ":": "=2"
            }, "$" + c.replace(/[=:]/g, function(a) {
                return d[a]
            })) : b.toString(36)
        }

        function G(a, b, c) {
            if (null == a) return a;
            var d = [],
                g = 0;
            return ! function a(b, c, d, g, h) {
                var i, j, k, l = typeof b;
                ("undefined" === l || "boolean" === l) && (b = null);
                var m = !1;
                if (null === b) m = !0;
                else switch (l) {
                    case "bigint":
                    case "string":
                    case "number":
                        m = !0;
                        break;
                    case "object":
                        switch (b.$$typeof) {
                            case e:
                            case f:
                                m = !0;
                                break;
                            case o:
                                return a((m = b._init)(b._payload), c, d, g, h)
                        }
                }
                if (m) return h = h(b), m = "" === g ? "." + F(b, 0) : g, y(h) ? (d = "", null != m && (d = m.replace(E, "$&/") + "/"), a(h, c, d, "", function(a) {
                    return a
                })) : null != h && (D(h) && (i = h, j = d + (null == h.key || b && b.key === h.key ? "" : ("" + h.key).replace(E, "$&/") + "/") + m, h = C(i.type, j, i.props)), c.push(h)), 1;
                m = 0;
                var n = "" === g ? "." : g + ":";
                if (y(b))
                    for (var p = 0; p < b.length; p++) l = n + F(g = b[p], p), m += a(g, c, d, l, h);
                else if ("function" == typeof(p = null === (k = b) || "object" != typeof k ? null : "function" == typeof(k = q && k[q] || k["@@iterator"]) ? k : null))
                    for (b = p.call(b), p = 0; !(g = b.next()).done;) l = n + F(g = g.value, p++), m += a(g, c, d, l, h);
                else if ("object" === l) {
                    if ("function" == typeof b.then) return a(function(a) {
                        switch (a.status) {
                            case "fulfilled":
                                return a.value;
                            case "rejected":
                                throw a.reason;
                            default:
                                switch ("string" == typeof a.status ? a.then(z, z) : (a.status = "pending", a.then(function(b) {
                                        "pending" === a.status && (a.status = "fulfilled", a.value = b)
                                    }, function(b) {
                                        "pending" === a.status && (a.status = "rejected", a.reason = b)
                                    })), a.status) {
                                    case "fulfilled":
                                        return a.value;
                                    case "rejected":
                                        throw a.reason
                                }
                        }
                        throw a
                    }(b), c, d, g, h);
                    throw Error("Objects are not valid as a React child (found: " + ("[object Object]" === (c = String(b)) ? "object with keys {" + Object.keys(b).join(", ") + "}" : c) + "). If you meant to render a collection of children, use an array instead.")
                }
                return m
            }(a, d, "", "", function(a) {
                return b.call(c, a, g++)
            }), d
        }

        function H(a) {
            if (-1 === a._status) {
                var b = a._result;
                (b = b()).then(function(b) {
                    (0 === a._status || -1 === a._status) && (a._status = 1, a._result = b)
                }, function(b) {
                    (0 === a._status || -1 === a._status) && (a._status = 2, a._result = b)
                }), -1 === a._status && (a._status = 0, a._result = b)
            }
            if (1 === a._status) return a._result.default;
            throw a._result
        }
        var I = "function" == typeof reportError ? reportError : function(a) {
            if ("object" == typeof window && "function" == typeof window.ErrorEvent) {
                var b = new window.ErrorEvent("error", {
                    bubbles: !0,
                    cancelable: !0,
                    message: "object" == typeof a && null !== a && "string" == typeof a.message ? String(a.message) : String(a),
                    error: a
                });
                if (!window.dispatchEvent(b)) return
            } else if ("object" == typeof d.default && "function" == typeof d.default.emit) return void d.default.emit("uncaughtException", a);
            console.error(a)
        };
        c.Activity = p, c.Children = {
            map: G,
            forEach: function(a, b, c) {
                G(a, function() {
                    b.apply(this, arguments)
                }, c)
            },
            count: function(a) {
                var b = 0;
                return G(a, function() {
                    b++
                }), b
            },
            toArray: function(a) {
                return G(a, function(a) {
                    return a
                }) || []
            },
            only: function(a) {
                if (!D(a)) throw Error("React.Children.only expected to receive a single React element child.");
                return a
            }
        }, c.Component = u, c.Fragment = g, c.Profiler = i, c.PureComponent = w, c.StrictMode = h, c.Suspense = m, c.__CLIENT_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE = A, c.__COMPILER_RUNTIME = {
            __proto__: null,
            c: function(a) {
                return A.H.useMemoCache(a)
            }
        }, c.cache = function(a) {
            return function() {
                return a.apply(null, arguments)
            }
        }, c.cacheSignal = function() {
            return null
        }, c.cloneElement = function(a, b, c) {
            if (null == a) throw Error("The argument must be a React element, but you passed " + a + ".");
            var d = s({}, a.props),
                e = a.key;
            if (null != b)
                for (f in void 0 !== b.key && (e = "" + b.key), b) B.call(b, f) && "key" !== f && "__self" !== f && "__source" !== f && ("ref" !== f || void 0 !== b.ref) && (d[f] = b[f]);
            var f = arguments.length - 2;
            if (1 === f) d.children = c;
            else if (1 < f) {
                for (var g = Array(f), h = 0; h < f; h++) g[h] = arguments[h + 2];
                d.children = g
            }
            return C(a.type, e, d)
        }, c.createContext = function(a) {
            return (a = {
                $$typeof: k,
                _currentValue: a,
                _currentValue2: a,
                _threadCount: 0,
                Provider: null,
                Consumer: null
            }).Provider = a, a.Consumer = {
                $$typeof: j,
                _context: a
            }, a
        }, c.createElement = function(a, b, c) {
            var d, e = {},
                f = null;
            if (null != b)
                for (d in void 0 !== b.key && (f = "" + b.key), b) B.call(b, d) && "key" !== d && "__self" !== d && "__source" !== d && (e[d] = b[d]);
            var g = arguments.length - 2;
            if (1 === g) e.children = c;
            else if (1 < g) {
                for (var h = Array(g), i = 0; i < g; i++) h[i] = arguments[i + 2];
                e.children = h
            }
            if (a && a.defaultProps)
                for (d in g = a.defaultProps) void 0 === e[d] && (e[d] = g[d]);
            return C(a, f, e)
        }, c.createRef = function() {
            return {
                current: null
            }
        }, c.forwardRef = function(a) {
            return {
                $$typeof: l,
                render: a
            }
        }, c.isValidElement = D, c.lazy = function(a) {
            return {
                $$typeof: o,
                _payload: {
                    _status: -1,
                    _result: a
                },
                _init: H
            }
        }, c.memo = function(a, b) {
            return {
                $$typeof: n,
                type: a,
                compare: void 0 === b ? null : b
            }
        }, c.startTransition = function(a) {
            var b = A.T,
                c = {};
            A.T = c;
            try {
                var d = a(),
                    e = A.S;
                null !== e && e(c, d), "object" == typeof d && null !== d && "function" == typeof d.then && d.then(z, I)
            } catch (a) {
                I(a)
            } finally {
                null !== b && null !== c.types && (b.types = c.types), A.T = b
            }
        }, c.unstable_useCacheRefresh = function() {
            return A.H.useCacheRefresh()
        }, c.use = function(a) {
            return A.H.use(a)
        }, c.useActionState = function(a, b, c) {
            return A.H.useActionState(a, b, c)
        }, c.useCallback = function(a, b) {
            return A.H.useCallback(a, b)
        }, c.useContext = function(a) {
            return A.H.useContext(a)
        }, c.useDebugValue = function() {}, c.useDeferredValue = function(a, b) {
            return A.H.useDeferredValue(a, b)
        }, c.useEffect = function(a, b) {
            return A.H.useEffect(a, b)
        }, c.useEffectEvent = function(a) {
            return A.H.useEffectEvent(a)
        }, c.useId = function() {
            return A.H.useId()
        }, c.useImperativeHandle = function(a, b, c) {
            return A.H.useImperativeHandle(a, b, c)
        }, c.useInsertionEffect = function(a, b) {
            return A.H.useInsertionEffect(a, b)
        }, c.useLayoutEffect = function(a, b) {
            return A.H.useLayoutEffect(a, b)
        }, c.useMemo = function(a, b) {
            return A.H.useMemo(a, b)
        }, c.useOptimistic = function(a, b) {
            return A.H.useOptimistic(a, b)
        }, c.useReducer = function(a, b, c) {
            return A.H.useReducer(a, b, c)
        }, c.useRef = function(a) {
            return A.H.useRef(a)
        }, c.useState = function(a) {
            return A.H.useState(a)
        }, c.useSyncExternalStore = function(a, b, c) {
            return A.H.useSyncExternalStore(a, b, c)
        }, c.useTransition = function() {
            return A.H.useTransition()
        }, c.version = "19.2.6"
    }, 643766, (a, b, c) => {
        b.exports = a.r(373133)
    }, 785517, (a, b, c) => {
        b.exports = a.r(333793)
    }, 415858, 311857, a => {
        var b, c = a.i(694612),
            d = function(a, b) {
                return (d = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function e(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            d(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }
        var f = function() {
            return (f = Object.assign || function(a) {
                for (var b, c = 1, d = arguments.length; c < d; c++)
                    for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
                return a
            }).apply(this, arguments)
        };

        function g(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function h(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }

        function i(a, b, c) {
            if (c || 2 == arguments.length)
                for (var d, e = 0, f = b.length; e < f; e++) !d && e in b || (d || (d = Array.prototype.slice.call(b, 0, e)), d[e] = b[e]);
            return a.concat(d || Array.prototype.slice.call(b))
        }
        "function" == typeof SuppressedError && SuppressedError;
        var j = "Roblox.MrRouterConfig",
            k = {
                envName: ""
            },
            l = !1,
            m = function() {
                try {
                    if ("u" < typeof window) return f({}, k);
                    var a = localStorage.getItem(j);
                    if (null == a) return f({}, k);
                    var b = JSON.parse(a);
                    if ("object" != typeof b || null === b) return f({}, k);
                    var c = f(f({}, k), "envName" in b && "string" == typeof b.envName && {
                        envName: b.envName
                    });
                    return c.envName && !l && (l = !0, console.warn('[MrRouter] Routing to non-production environment: "'.concat(c.envName, '"'))), c
                } catch (a) {
                    return f({}, k)
                }
            },
            n = function() {
                return m().envName
            },
            o = new Set,
            p = "",
            q = !1,
            r = function() {
                if (!q && 0 !== o.size) {
                    q = !0;
                    var a = 0;
                    try {
                        for (; o.size > 0 && p !== n();) {
                            if (100 === a) {
                                queueMicrotask(function() {
                                    throw Error("[MrRouter] Environment change listeners did not settle after ".concat(100, " notification rounds"))
                                });
                                break
                            }
                            a += 1, p = n(), o.forEach(function(a) {
                                try {
                                    a()
                                } catch (a) {
                                    queueMicrotask(function() {
                                        throw a
                                    })
                                }
                            })
                        }
                    } finally {
                        q = !1
                    }
                }
            },
            s = function(a) {
                try {
                    a.storageArea !== window.localStorage || a.key !== j && null !== a.key || r()
                } catch (a) {}
            },
            t = function(a) {
                var b = m();
                b.envName = null != a ? a : k.envName, localStorage.setItem(j, JSON.stringify(b)), r()
            },
            u = "mrrouter-env",
            v = "tracestate",
            w = "traceparent",
            x = function(a) {
                var b = a.indexOf("=");
                return (-1 === b ? a : a.slice(0, b)).trim()
            },
            y = function(a, b) {
                var c = "".concat(u, "=").concat(encodeURIComponent(b)),
                    d = null == a ? void 0 : a.trim(),
                    e = d ? d.split(",") : [],
                    f = e.findIndex(function(a) {
                        return x(a) === u
                    });
                if (-1 === f) return i(i([], e.map(function(a) {
                    return a.trim()
                }), !0), [c], !1).join(",");
                var g = e.filter(function(a) {
                    return x(a) !== u
                }).map(function(a) {
                    return a.trim()
                });
                return g.splice(f, 0, c), g.join(",")
            },
            z = function(a) {
                var b = new Uint8Array(a);
                return crypto.getRandomValues(b), Array.from(b, function(a) {
                    return a.toString(16).padStart(2, "0")
                }).join("")
            },
            A = "u" > typeof crypto && "function" == typeof crypto.randomUUID,
            B = function() {
                return A ? crypto.randomUUID().replaceAll("-", "").slice(0, 32) : z(16)
            },
            C = function() {
                return A ? crypto.randomUUID().replaceAll("-", "").slice(0, 16) : z(8)
            },
            D = function(a) {
                var b = m().envName;
                if (b.length > 0 && (a[v] = y(a[v], b), !a[w])) {
                    var c = B(),
                        d = C();
                    a[w] = "00-".concat(c, "-").concat(d, "-01")
                }
            },
            E = function(a) {
                var b, c = m().envName;
                if (!c) return a;
                var d = null != (b = a.headers.get(v)) ? b : void 0;
                if (a.headers.set(v, y(d, c)), !a.headers.has(w)) {
                    var e = B(),
                        f = C();
                    a.headers.set(w, "00-".concat(e, "-").concat(f, "-01"))
                }
                return a
            };
        a.s(["_", 0, g, "a", 0, h, "b", () => f, "c", 0, e, "d", 0, n, "f", 0, function(a) {
            if ("u" < typeof window) return function() {};
            var b = window;
            0 === o.size && (p = n(), b.addEventListener("storage", s));
            var c = function() {
                return a()
            };
            return o.add(c),
                function() {
                    o.delete(c) && 0 === o.size && b.removeEventListener("storage", s)
                }
        }, "g", 0, m, "h", 0, E, "r", 0, function() {
            "u" > typeof window && Object.assign(window, {
                MrRouter: {
                    getEnvName: n,
                    setEnvName: t
                }
            })
        }, "s", 0, D], 311857);
        var F, G = function(a) {
                return a.replace(/#.*$/, "").replace(/\?.*$/, "").replace(/\/\d+/, "/number")
            },
            H = function(a, b) {
                return !1 === b.ok && !1 === [401, 403, 404].includes(b.status) && a(Error("Network error"), {
                    tags: {
                        apiUrl: G(b.url),
                        apiStatus: null == b ? void 0 : b.status,
                        cors: !1
                    }
                }), b
            },
            I = function(a, b) {
                a(Error("Network error"), {
                    tags: {
                        apiUrl: G(b),
                        cors: !0
                    }
                })
            },
            J = function() {
                function a(a) {
                    this.captureException = a
                }
                return a.prototype.post = function(a) {
                    return g(this, void 0, void 0, function() {
                        return h(this, function(b) {
                            return [2, H(this.captureException, a.response)]
                        })
                    })
                }, a.prototype.onError = function(a) {
                    return g(this, void 0, void 0, function() {
                        return h(this, function(b) {
                            return I(this.captureException, a.url), [2]
                        })
                    })
                }, a
            }(),
            K = function(a) {
                if (document) {
                    var b, c, d = document.getElementById("hba-frame");
                    return null === d && ((b = document.createElement("iframe")).id = "hba-frame", b.style.cssText = "position: fixed; top: 0; left: 0; width: 0%; height: 0%; z-index: -1", b.src = "https://www.".concat(a, "/hba/iframe"), c = b, d = (null == document ? void 0 : document.body) ? document.body.appendChild(c) : null), d
                }
                return null
            },
            L = function() {
                var a = window.location.hostname.split(".").slice(0, -2).join(".");
                return a.includes("create") ? "creator_hub" : a.includes("advertise") ? "ads_manager" : "creator_hub"
            },
            M = function(a, b) {
                try {
                    fetch("https://apis.".concat(a, "/account-security-service/v1/metrics/record"), {
                        method: "POST",
                        body: JSON.stringify({
                            name: "load_time_hba_frame",
                            value: b,
                            labelValues: {
                                origin_site: L()
                            }
                        })
                    })
                } catch (a) {}
            },
            N = function(a, b) {
                try {
                    fetch("https://apis.".concat(a, "/account-security-service/v1/metrics/record"), {
                        method: "POST",
                        body: JSON.stringify({
                            name: "response_time_hba_frame",
                            value: b,
                            labelValues: {
                                origin_site: L()
                            }
                        })
                    })
                } catch (a) {}
            },
            O = function(a, b, c) {
                return void 0 === c && (c = 1500), new Promise(function(d, e) {
                    var f, g, h = performance.now(),
                        i = window.setTimeout(function() {
                            M(a, performance.now() - h),
                                function(a) {
                                    try {
                                        fetch("https://apis.".concat(a, "/account-security-service/v1/metrics/record"), {
                                            method: "POST",
                                            body: JSON.stringify({
                                                name: "event_hba_frame",
                                                value: 1,
                                                labelValues: {
                                                    event_type: "FrameLoadTimedOut",
                                                    origin_site: L()
                                                }
                                            })
                                        })
                                    } catch (a) {}
                                }(a), e(Error("Promise timed out after ".concat(c, " ms")))
                        }, c),
                        j = f = function(b) {
                            var c = b.data;
                            b.origin === "https://www.".concat(a) && "dataFromHbaFrame" === c.msg && "loaded" === c.data.type && (window.removeEventListener("message", f, !1), window.clearTimeout(i), M(a, performance.now() - h), d())
                        };
                    window.addEventListener("message", j, !1), null == (g = b.contentWindow) || g.postMessage({
                        msg: "checkLoadedRequest"
                    }, "https://www.".concat(a))
                })
            },
            P = function(a, b, c, d, e, g, h) {
                var i;
                if (void 0 === h && (h = 100), window) {
                    var j, k = performance.now(),
                        l = window.setTimeout(function() {
                            N(c, performance.now() - k),
                                function(a) {
                                    try {
                                        fetch("https://apis.".concat(a, "/account-security-service/v1/metrics/record"), {
                                            method: "POST",
                                            body: JSON.stringify({
                                                name: "event_hba_frame",
                                                value: 1,
                                                labelValues: {
                                                    event_type: "FrameResponseTimedOut",
                                                    origin_site: L()
                                                }
                                            })
                                        })
                                    } catch (a) {}
                                }(c), a({
                                    url: e.url,
                                    init: e.init
                                })
                        }, h),
                        m = j = function(b) {
                            var d = b.data,
                                h = e.url,
                                i = e.init;
                            if (b.origin === "https://www.".concat(c) && "dataFromHbaFrame" === d.msg && "batHeader" === d.data.type && (!d.data.identifier || d.data.identifier === g))
                                if (!d.data.isError && d.data.batHeader) {
                                    window.clearTimeout(l), window.removeEventListener("message", j, !1), N(c, performance.now() - k);
                                    var m = d.data.batHeader;
                                    a({
                                        url: h,
                                        init: f(f({}, i), {
                                            headers: f(f({}, i.headers), {
                                                "x-bound-auth-token": m["x-bound-auth-token"]
                                            })
                                        })
                                    })
                                } else window.clearTimeout(l), window.removeEventListener("message", j, !1), N(c, performance.now() - k), a({
                                    url: h,
                                    init: i
                                })
                        };
                    window.addEventListener("message", m, !1), null == (i = d.contentWindow) || i.postMessage({
                        msg: "signSubdomainRequest",
                        identifier: g,
                        serializedSubdomainRequestData: JSON.stringify({
                            url: e.url,
                            requestInit: e.init
                        })
                    }, "https://www.".concat(c))
                }
            },
            Q = function() {
                return crypto.randomUUID()
            },
            R = function() {
                function a(a, b, c) {
                    void 0 === b && (b = 1500), void 0 === c && (c = 100), this.robloxSiteDomain = a, this.hbaFrameAlreadyLoaded = !1, this.hbaFrameLoadFailed = !1, this.hbaFrame = null, this.loadTimeOut = b, this.dataTimeOut = c
                }
                return a.prototype.getOrCreateHbaFrame = function() {
                    return K(this.robloxSiteDomain)
                }, a.prototype.pre = function(a) {
                    var b = this;
                    return new Promise(function(c, d) {
                        var e = a.url,
                            f = a.init;
                        if (b.hbaFrame = b.getOrCreateHbaFrame(), null !== b.hbaFrame) {
                            var g = Q();
                            b.hbaFrameAlreadyLoaded ? P(c, 0, b.robloxSiteDomain, b.hbaFrame, a, g, b.dataTimeOut) : b.hbaFrameLoadFailed ? c({
                                url: e,
                                init: f
                            }) : O(b.robloxSiteDomain, b.hbaFrame, b.loadTimeOut).then(function() {
                                b.hbaFrame ? (b.hbaFrameAlreadyLoaded = !0, P(c, 0, b.robloxSiteDomain, b.hbaFrame, a, g, b.dataTimeOut)) : c({
                                    url: e,
                                    init: f
                                })
                            }).catch(function() {
                                b.hbaFrameLoadFailed = !0, c({
                                    url: e,
                                    init: f
                                })
                            })
                        } else c({
                            url: e,
                            init: f
                        })
                    })
                }, a
            }();
        (b = F || (F = {})).UNKNOWN = "unknown", b.INVALIDATED = "invalidated", b.ABANDONED = "abandoned", b.LOADFAILED = "loadfailed";
        var S = function(a) {
                function b(b) {
                    var c = a.call(this, "challenge error for challenge kind ".concat(b.kind)) || this;
                    return c.parameters = b, c
                }
                return e(b, a), b.prototype.match = function(a) {
                    return this.parameters.kind === a.parameters.kind && JSON.stringify(this.parameters.data) === JSON.stringify(a.parameters.data)
                }, b.prototype.matchAbandoned = function(a) {
                    return this.match(a) && a.parameters.kind === F.ABANDONED
                }, b
            }(Error),
            T = "rblx-challenge-id",
            U = "rblx-challenge-type",
            V = "rblx-challenge-metadata",
            W = function(a, b) {
                return 403 === a.status && a.headers.has(T) && a.headers.has(U) && a.headers.has(V) && "iframe" === b
            },
            X = function(a) {
                var b, c, d, e, g, h, i, j, k, l = a.url,
                    m = a.request,
                    n = a.response,
                    o = a.robloxSiteDomain,
                    p = (g = new URLSearchParams([
                        ["challenge-type", "generic"],
                        ["dark-mode", "true"],
                        ["barista-mode", "true"],
                        ["generic-challenge-type", null != (b = n.headers.get(U)) ? b : ""],
                        ["generic-challenge-id", null != (c = n.headers.get(T)) ? c : ""],
                        ["challenge-metadata-json", null != (d = n.headers.get(V)) ? d : ""],
                        ["origin", null != (e = window.location.hostname.split(".").slice(0, -2).join(".")) ? e : ""]
                    ]), h = new URL("https://www.".concat(o, "/challenge/cdn/hybrid?").concat(g.toString())), (i = document.createElement("iframe")).id = "challenge-frame", i.allowFullscreen = !0, i.setAttribute("allowtransparency", "true"), i.setAttribute("allow", "publickey-credentials-get;publickey-credentials-create"), i.style.cssText = "position: fixed; top: 0; left: 0; width: 100%; height: 100%; visibility: hidden; color-scheme: normal; border: none; z-index: 2147483647;", i.src = h.toString(), i.onload = function() {
                        i.style.visibility = "visible"
                    }, j = i, document && document.body ? document.body.appendChild(j) : null);
                return new Promise(function(a, b) {
                    window && p && (k = function(c) {
                        var d, e, g, h, i, j, k, o, p, q, r;
                        if (c.data && c.data.genericChallengeResponse) switch (c.data.genericChallengeResponse.type) {
                            case "challengeAbandoned":
                                b(new S({
                                    kind: F.ABANDONED,
                                    data: {
                                        challengeType: null != (d = n.headers.get(U)) ? d : ""
                                    }
                                }));
                                break;
                            case "challengeDisplayed":
                                break;
                            case "challengeCompleted":
                                (k = c.data.genericChallengeResponse.data).challengeType && k.metadata ? a((o = k.metadata, fetch(l, f(f({}, m), {
                                    headers: f(f({}, m.headers), ((p = {})[T] = null != (q = n.headers.get(T)) ? q : "", p[V] = btoa(JSON.stringify(o)), p[U] = null != (r = n.headers.get(U)) ? r : "", p))
                                })))) : b(new S({
                                    kind: F.UNKNOWN,
                                    data: {
                                        challengeType: null != (e = n.headers.get(U)) ? e : ""
                                    }
                                }));
                                break;
                            case "challengeInvalidated":
                                b((k = c.data.genericChallengeResponse.data) && k.challengeType && k.metadata ? new S({
                                    kind: F.INVALIDATED,
                                    data: k
                                }) : new S({
                                    kind: F.INVALIDATED,
                                    data: {
                                        challengeType: null != (g = n.headers.get(U)) ? g : ""
                                    }
                                }));
                                break;
                            case "challengeParsed":
                                !1 === (k = c.data.genericChallengeResponse.data).parsed && b(new S({
                                    kind: F.UNKNOWN,
                                    data: {
                                        challengeType: null != (h = n.headers.get(U)) ? h : ""
                                    }
                                }));
                                break;
                            case "challengeInitialized":
                                !1 === (k = c.data.genericChallengeResponse.data).initialized && b(new S({
                                    kind: F.UNKNOWN,
                                    data: {
                                        challengeType: null != (i = n.headers.get(U)) ? i : ""
                                    }
                                }));
                                break;
                            case "challengePageLoaded":
                                !1 === (k = c.data.genericChallengeResponse.data).pageLoaded && b(new S({
                                    kind: F.LOADFAILED,
                                    data: {
                                        challengeType: null != (j = n.headers.get(U)) ? j : ""
                                    }
                                }))
                        }
                    }, window.addEventListener("message", k, !1))
                }).finally(function() {
                    null == p || p.remove(), k && window.removeEventListener("message", k, !1)
                })
            },
            Y = function() {
                function a(a, b) {
                    void 0 === b && (b = "iframe"), this.robloxSiteDomain = a, this.genericChallengeMiddlewareType = b
                }
                return a.prototype.post = function(a) {
                    var b = a.url,
                        c = a.init,
                        d = a.response;
                    return W(d, this.genericChallengeMiddlewareType) ? X({
                        url: b,
                        request: c,
                        response: d,
                        robloxSiteDomain: this.robloxSiteDomain
                    }) : Promise.resolve(d)
                }, a
            }(),
            Z = "x-csrf-token",
            $ = ["POST", "PATCH", "DELETE", "PUT"],
            _ = function(a) {
                return 403 === a.status && null !== a.headers.get(Z)
            },
            aa = function() {
                var a, b = "";
                try {
                    "u" > typeof window && (b = null != (a = localStorage.getItem(Z)) ? a : "")
                } catch (a) {
                    console.warn("Error reading localStorage key “".concat(Z, "”:"), a)
                }
                return b
            },
            ab = aa(),
            ac = function(a) {
                try {
                    ab = a, "u" > typeof window && localStorage.setItem(Z, a)
                } catch (a) {
                    console.warn("Error setting localStorage key “".concat(Z, "”:"), a)
                }
            },
            ad = function(a) {
                var b = a.elapsedTime,
                    c = a.url,
                    d = a.status,
                    e = a.schemaPath,
                    g = a.baseUrl;
                return {
                    eventName: "apiVitals",
                    parameters: f({
                        elapsedTime: String(b),
                        apiUrl: c,
                        statusCode: String(d)
                    }, void 0 === e ? {} : {
                        schemaPath: g ? "".concat(g.replace(/\/+$/, ""), "/").concat(e.replace(/^\/+/, "")) : e
                    })
                }
            },
            ae = function() {
                function a(a, b) {
                    this.unifiedLogger = a, this.baseUrl = b
                }
                return a.prototype.post = function(a) {
                    return _(a.response) || this.unifiedLogger.logApiVitalsEvent(ad({
                        elapsedTime: a.elapsedTime,
                        url: a.url,
                        status: a.response.status,
                        schemaPath: a.schemaPath,
                        baseUrl: this.baseUrl
                    })), Promise.resolve(a.response)
                }, a
            }(),
            af = function() {
                function a() {
                    this.currentToken = aa()
                }
                return a.prototype.pre = function(a) {
                    var b = a.url,
                        c = a.init,
                        d = this.currentToken;
                    return c.headers && "object" == typeof c.headers && Z in c.headers && (d = c.headers[Z]) && (this.currentToken = d, ac(d)), c.method && $.includes(c.method) ? Promise.resolve({
                        url: b,
                        init: this.prepareRequestInit(c)
                    }) : Promise.resolve({
                        url: b,
                        init: c
                    })
                }, a.prototype.post = function(a) {
                    var b = a.fetch,
                        c = a.url,
                        d = a.init,
                        e = a.response;
                    if (_(e)) {
                        var f = e.headers.get(Z);
                        return this.currentToken = f, ac(f), b(c, this.prepareRequestInit(d))
                    }
                    return Promise.resolve(e)
                }, a.prototype.prepareRequestInit = function(a) {
                    var b;
                    return f(f({}, a), {
                        headers: f(f({}, a.headers), ((b = {})[Z] = this.currentToken, b))
                    })
                }, a
            }(),
            ag = [],
            ah = function(a) {
                ag = ag.filter(function(b) {
                    return b !== a
                })
            },
            ai = function(a) {
                var b = a.url;
                503 === a.status && ag.forEach(function(a) {
                    return a(b)
                })
            },
            aj = function() {
                function a() {}
                return a.prototype.subscribe = function(a) {
                    return ag.push(a),
                        function() {
                            return ah(a)
                        }
                }, a.prototype.unsubscribe = function(a) {
                    return ah(a)
                }, a.prototype.post = function(a) {
                    var b = a.response;
                    return ai(b), Promise.resolve(b)
                }, a
            }(),
            ak = function() {
                function a() {}
                return a.prototype.pre = function(a) {
                    var b = a.url,
                        c = a.init;
                    if (!m().envName) return Promise.resolve({
                        url: b,
                        init: c
                    });
                    var d = f({}, c.headers);
                    return D(d), Promise.resolve({
                        url: b,
                        init: f(f({}, c), {
                            headers: d
                        })
                    })
                }, a
            }(),
            al = function() {
                var a = {};
                return {
                    onRequest: function(b) {
                        var c, d = b.request;
                        return a[b.id] = d.clone(), (c = d.headers.get(Z)) && ac(c), $.includes(d.method) && d.headers.set(Z, ab), d
                    },
                    onResponse: function(b) {
                        var c = b.response,
                            d = b.id;
                        if (_(c)) {
                            var e = c.headers.get(Z);
                            ac(e);
                            var f = a[d];
                            return delete a[d], f.headers.set(Z, e), fetch(f)
                        }
                        return delete a[d], c
                    }
                }
            },
            am = {
                onResponse: function(a) {
                    ai(a.response)
                }
            },
            an = new af,
            ao = new aj,
            ap = {
                generator: [function(a) {
                    return a.captureException ? new J(a.captureException) : void 0
                }, function(a) {
                    return a.robloxSiteDomain && a.enableBoundAuthToken ? new R(a.robloxSiteDomain, a.boundAuthTokenLoadTimeout, a.boundAuthTokenDataTimeout) : void 0
                }, function(a) {
                    return a.robloxSiteDomain ? new Y(a.robloxSiteDomain, a.genericChallengeMiddlewareType) : void 0
                }, function(a) {
                    return a.unifiedLogger ? new ae(a.unifiedLogger, a.basePath) : void 0
                }, function() {
                    return an
                }, function() {
                    return ao
                }, function(a) {
                    return a.enableMrRouter ? new ak : void 0
                }],
                ts: [function(a) {
                    var b;
                    return a.captureException ? (b = a.captureException, {
                        onResponse: function(a) {
                            return H(b, a.response)
                        },
                        onError: function(a) {
                            I(b, a.request.url)
                        }
                    }) : void 0
                }, function(a) {
                    var b, c, d, e, f, i, j, k, l;
                    return a.robloxSiteDomain && a.enableBoundAuthToken ? (c = (b = {
                        robloxSiteDomain: a.robloxSiteDomain,
                        loadTimeOut: a.boundAuthTokenLoadTimeout,
                        dataTimeOut: a.boundAuthTokenDataTimeout
                    }).robloxSiteDomain, e = void 0 === (d = b.loadTimeOut) ? 1500 : d, i = void 0 === (f = b.dataTimeOut) ? 100 : f, j = !1, k = !1, l = null, {
                        onRequest: function(a) {
                            return g(void 0, [a], void 0, function(a) {
                                var b, d, f = a.request,
                                    g = a.options.fetch;
                                return h(this, function(a) {
                                    switch (a.label) {
                                        case 0:
                                            return b = {
                                                url: f.url,
                                                init: f,
                                                fetch: g
                                            }, [4, new Promise(function(a, d) {
                                                var f = b.url,
                                                    g = b.init;
                                                if (null !== (l = K(c))) {
                                                    var h = Q();
                                                    j ? P(a, 0, c, l, b, h, i) : k ? a({
                                                        url: f,
                                                        init: g
                                                    }) : O(c, l, e).then(function() {
                                                        l ? (j = !0, P(a, 0, c, l, b, h, i)) : a({
                                                            url: f,
                                                            init: g
                                                        })
                                                    }).catch(function() {
                                                        k = !0, a({
                                                            url: f,
                                                            init: g
                                                        })
                                                    })
                                                } else a({
                                                    url: f,
                                                    init: g
                                                })
                                            })];
                                        case 1:
                                            return [2, new Response((d = a.sent()).url, d.init)]
                                    }
                                })
                            })
                        }
                    }) : void 0
                }, function(a) {
                    var b, c, d, e, f;
                    return a.robloxSiteDomain ? (c = (b = {
                        robloxSiteDomain: a.robloxSiteDomain,
                        genericChallengeMiddlewareType: a.genericChallengeMiddlewareType
                    }).robloxSiteDomain, e = void 0 === (d = b.genericChallengeMiddlewareType) ? "iframe" : d, f = {}, {
                        onRequest: function(a) {
                            var b = a.id,
                                c = a.request;
                            f[b] = c.clone()
                        },
                        onResponse: function(a) {
                            var b = a.response,
                                d = a.id;
                            if (W(b, e)) {
                                var g = f[d];
                                return X({
                                    url: g.url,
                                    request: g,
                                    response: b,
                                    robloxSiteDomain: c
                                })
                            }
                            return delete f[d], b
                        },
                        onError: function(a) {
                            var b = a.id;
                            delete f[b]
                        }
                    }) : void 0
                }, function(a) {
                    var b, c, d;
                    return a.unifiedLogger ? (b = a.unifiedLogger, c = a.baseUrl, d = {}, {
                        onRequest: function(a) {
                            d[a.id] = performance.now()
                        },
                        onResponse: function(a) {
                            var e = a.id,
                                f = a.response,
                                g = a.schemaPath,
                                h = d[e];
                            if (delete d[e], !_(f)) {
                                var i = performance.now() - h;
                                b.logApiVitalsEvent(ad({
                                    elapsedTime: i,
                                    url: f.url,
                                    status: f.status,
                                    schemaPath: g,
                                    baseUrl: c
                                }))
                            }
                        }
                    }) : void 0
                }, function() {
                    return al()
                }, function() {
                    return am
                }, function(a) {
                    return a.enableMrRouter ? {
                        onRequest: function(a) {
                            return E(a.request)
                        }
                    } : void 0
                }]
            };

        function aq(a, b) {
            return ap[b].map(function(b) {
                return b(a)
            }).filter(function(a) {
                return a
            })
        }
        var ar = function() {
                function a(a) {
                    void 0 === a && (a = {}), this.configuration = a
                }
                return Object.defineProperty(a.prototype, "config", {
                    set: function(a) {
                        this.configuration = a
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "basePath", {
                    get: function() {
                        return this.configuration.basePath
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "fetchApi", {
                    get: function() {
                        return this.configuration.fetchApi || window.fetch.bind(window)
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "middleware", {
                    get: function() {
                        return this.configuration.middleware || []
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "queryParamsStringify", {
                    get: function() {
                        return this.configuration.queryParamsStringify || function a(b, c) {
                            return void 0 === c && (c = ""), Object.keys(b).map(function(d) {
                                return function b(c, d, e) {
                                    void 0 === e && (e = "");
                                    var f = e + (e.length ? "[".concat(c, "]") : c);
                                    if (d instanceof Array) {
                                        var g = d.map(function(a) {
                                            return encodeURIComponent(String(a))
                                        }).join("&".concat(encodeURIComponent(f), "="));
                                        return "".concat(encodeURIComponent(f), "=").concat(g)
                                    }
                                    return d instanceof Set ? b(c, Array.from(d), e) : d instanceof Date ? "".concat(encodeURIComponent(f), "=").concat(encodeURIComponent(d.toISOString())) : d instanceof Object ? a(d, f) : "".concat(encodeURIComponent(f), "=").concat(encodeURIComponent(String(d)))
                                }(d, b[d], c)
                            }).filter(function(a) {
                                return a.length > 0
                            }).join("&")
                        }
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "username", {
                    get: function() {
                        return this.configuration.username
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "password", {
                    get: function() {
                        return this.configuration.password
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "apiKey", {
                    get: function() {
                        var a = this.configuration.apiKey;
                        if (a) return "function" == typeof a ? a : function() {
                            return a
                        }
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "accessToken", {
                    get: function() {
                        var a = this,
                            b = this.configuration.accessToken;
                        if (b) return "function" == typeof b ? b : function() {
                            return g(a, void 0, void 0, function() {
                                return h(this, function(a) {
                                    return [2, b]
                                })
                            })
                        }
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "headers", {
                    get: function() {
                        return this.configuration.headers
                    },
                    enumerable: !1,
                    configurable: !0
                }), Object.defineProperty(a.prototype, "credentials", {
                    get: function() {
                        return this.configuration.credentials
                    },
                    enumerable: !1,
                    configurable: !0
                }), a
            }(),
            as = new ar,
            at = function() {
                function a(a) {
                    void 0 === a && (a = as);
                    var b = this;
                    this.configuration = a, this.fetchApi = function(a, c, d) {
                        return g(b, void 0, void 0, function() {
                            var b, e, g, i, j, k, l, m, n, o, p, q, r, s = this;
                            return h(this, function(h) {
                                switch (h.label) {
                                    case 0:
                                        b = function(a, b) {
                                            return s.fetchApi(a, b, d)
                                        }, e = {
                                            url: a,
                                            init: c
                                        }, g = 0, i = this.middleware, h.label = 1;
                                    case 1:
                                        return g < i.length ? (r = i[g]).pre ? [4, r.pre(f({
                                            fetch: b
                                        }, e))] : [3, 3] : [3, 4];
                                    case 2:
                                        e = h.sent() || e, h.label = 3;
                                    case 3:
                                        return g++, [3, 1];
                                    case 4:
                                        j = void 0, k = performance.now(), h.label = 5;
                                    case 5:
                                        return h.trys.push([5, 7, , 12]), [4, (this.configuration.fetchApi || fetch)(e.url, e.init)];
                                    case 6:
                                        return j = h.sent(), l = performance.now(), [3, 12];
                                    case 7:
                                        m = h.sent(), l = performance.now(), n = 0, o = this.middleware, h.label = 8;
                                    case 8:
                                        return n < o.length ? (r = o[n]).onError ? [4, r.onError({
                                            fetch: b,
                                            url: e.url,
                                            init: e.init,
                                            error: m,
                                            response: j ? j.clone() : void 0
                                        })] : [3, 10] : [3, 11];
                                    case 9:
                                        j = h.sent() || j, h.label = 10;
                                    case 10:
                                        return n++, [3, 8];
                                    case 11:
                                        if (void 0 === j) throw m instanceof Error ? new av(m, "The request failed and the interceptors did not return an alternative response") : m;
                                        return [3, 12];
                                    case 12:
                                        p = 0, q = this.middleware, h.label = 13;
                                    case 13:
                                        return p < q.length ? (r = q[p]).post ? [4, r.post({
                                            fetch: b,
                                            url: e.url,
                                            init: e.init,
                                            response: j.clone(),
                                            elapsedTime: l - k,
                                            schemaPath: d
                                        })] : [3, 15] : [3, 16];
                                    case 14:
                                        j = h.sent() || j, h.label = 15;
                                    case 15:
                                        return p++, [3, 13];
                                    case 16:
                                        return [2, j]
                                }
                            })
                        })
                    }, this.middleware = a.middleware
                }
                return a.prototype.withMiddleware = function() {
                    for (var a, b = [], c = 0; c < arguments.length; c++) b[c] = arguments[c];
                    var d = this.clone();
                    return d.middleware = (a = d.middleware).concat.apply(a, b), d
                }, a.prototype.withPreMiddleware = function() {
                    for (var a = [], b = 0; b < arguments.length; b++) a[b] = arguments[b];
                    var c = a.map(function(a) {
                        return {
                            pre: a
                        }
                    });
                    return this.withMiddleware.apply(this, c)
                }, a.prototype.withPostMiddleware = function() {
                    for (var a = [], b = 0; b < arguments.length; b++) a[b] = arguments[b];
                    var c = a.map(function(a) {
                        return {
                            post: a
                        }
                    });
                    return this.withMiddleware.apply(this, c)
                }, a.prototype.isJsonMime = function(b) {
                    return !!b && a.jsonRegex.test(b)
                }, a.prototype.request = function(a, b) {
                    return g(this, void 0, void 0, function() {
                        var c, d, e, f;
                        return h(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return [4, this.createFetchParams(a, b)];
                                case 1:
                                    return d = (c = g.sent()).url, e = c.init, [4, this.fetchApi(d, e, a.schemaPath)];
                                case 2:
                                    if ((f = g.sent()) && f.status >= 200 && f.status < 300) return [2, f];
                                    throw new au(f, "Response from ".concat(f.url, " returned an error code ").concat(f.status))
                            }
                        })
                    })
                }, a.prototype.createFetchParams = function(a, b) {
                    return g(this, void 0, void 0, function() {
                        var c, d, e, i, j, k, l, m = this;
                        return h(this, function(n) {
                            var o, p;
                            switch (n.label) {
                                case 0:
                                    return c = this.configuration.basePath + a.path, void 0 !== a.query && 0 !== Object.keys(a.query).length && (c += "?" + this.configuration.queryParamsStringify(a.query)), Object.keys(d = Object.assign({}, this.configuration.headers, a.headers)).forEach(function(a) {
                                        return void 0 === d[a] ? delete d[a] : {}
                                    }), e = "function" == typeof b ? b : function() {
                                        return g(m, void 0, void 0, function() {
                                            return h(this, function(a) {
                                                return [2, b]
                                            })
                                        })
                                    }, i = {
                                        method: a.method,
                                        headers: d,
                                        body: a.body,
                                        credentials: this.configuration.credentials
                                    }, k = [f({}, i)], [4, e({
                                        init: i,
                                        context: a
                                    })];
                                case 1:
                                    return j = f.apply(void 0, k.concat([n.sent()])), l = f(f({}, j), {
                                        body: (o = j.body, "u" > typeof FormData && o instanceof FormData || j.body instanceof URLSearchParams || (p = j.body, "u" > typeof Blob && p instanceof Blob) ? j.body : JSON.stringify(j.body))
                                    }), [2, {
                                        url: c,
                                        init: l
                                    }]
                            }
                        })
                    })
                }, a.prototype.clone = function() {
                    var a = new(0, this.constructor)(this.configuration);
                    return a.middleware = this.middleware.slice(), a
                }, a.jsonRegex = RegExp("^(:?application/json|[^;/ 	]+/[^;/ 	]+[+]json)[ 	]*(:?;.*)?$", "i"), a
            }(),
            au = function(a) {
                function b(b, c) {
                    var d = a.call(this, c) || this;
                    return d.response = b, d.name = "ResponseError", d
                }
                return e(b, a), b
            }(Error),
            av = function(a) {
                function b(b, c) {
                    var d = a.call(this, c) || this;
                    return d.cause = b, d.name = "FetchError", d
                }
                return e(b, a), b
            }(Error),
            aw = function(a) {
                function b(b, c) {
                    var d = a.call(this, c) || this;
                    return d.field = b, d.name = "RequiredError", d
                }
                return e(b, a), b
            }(Error),
            ax = function() {
                function a(a, b) {
                    void 0 === b && (b = function(a) {
                        return a
                    }), this.raw = a, this.transformer = b
                }
                return a.prototype.value = function() {
                    return g(this, void 0, void 0, function() {
                        var a;
                        return h(this, function(b) {
                            switch (b.label) {
                                case 0:
                                    return a = this.transformer, [4, this.raw.json()];
                                case 1:
                                    return [2, a.apply(this, [b.sent()])]
                            }
                        })
                    })
                }, a
            }(),
            ay = function() {
                function a(a) {
                    this.raw = a
                }
                return a.prototype.value = function() {
                    return g(this, void 0, void 0, function() {
                        return h(this, function(a) {
                            return [2, void 0]
                        })
                    })
                }, a
            }(),
            az = function() {
                function a(a) {
                    this.raw = a
                }
                return a.prototype.value = function() {
                    return g(this, void 0, void 0, function() {
                        return h(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    return [4, this.raw.blob()];
                                case 1:
                                    return [2, a.sent()]
                            }
                        })
                    })
                }, a
            }(),
            aA = function() {
                function a(a) {
                    this.raw = a
                }
                return a.prototype.value = function() {
                    return g(this, void 0, void 0, function() {
                        return h(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    return [4, this.raw.text()];
                                case 1:
                                    return [2, a.sent()]
                            }
                        })
                    })
                }, a
            }(),
            aB = function(a) {
                function b(b) {
                    void 0 === b && (b = {});
                    var c = f({}, b),
                        d = c.middleware || [];
                    return d.unshift.apply(d, aq(b, "generator")), c.middleware = d, a.call(this, c) || this
                }
                return e(b, a), b
            }(ar);
        let aC = /\{[^{}]+\}/g;

        function aD(a, b, c) {
            if (null == b) return "";
            if ("object" == typeof b) throw Error("Deeply-nested arrays/objects aren’t supported. Provide your own `querySerializer()` to handle these.");
            return "".concat(a, "=").concat(!0 === (null == c ? void 0 : c.allowReserved) ? b : encodeURIComponent(b))
        }

        function aE(a, b, c) {
            if (!b || "object" != typeof b) return "";
            let d = [],
                e = {
                    simple: ",",
                    label: ".",
                    matrix: ";"
                } [c.style] || "&";
            if ("deepObject" !== c.style && !1 === c.explode) {
                for (let a in b) d.push(a, !0 === c.allowReserved ? b[a] : encodeURIComponent(b[a]));
                let e = d.join(",");
                switch (c.style) {
                    case "form":
                        return "".concat(a, "=").concat(e);
                    case "label":
                        return ".".concat(e);
                    case "matrix":
                        return ";".concat(a, "=").concat(e);
                    default:
                        return e
                }
            }
            for (let e in b) {
                let f = "deepObject" === c.style ? "".concat(a, "[").concat(e, "]") : e;
                d.push(aD(f, b[e], c))
            }
            let f = d.join(e);
            return "label" === c.style || "matrix" === c.style ? "".concat(e).concat(f) : f
        }

        function aF(a, b, c) {
            if (!Array.isArray(b)) return "";
            if (!1 === c.explode) {
                let d = {
                        form: ",",
                        spaceDelimited: "%20",
                        pipeDelimited: "|"
                    } [c.style] || ",",
                    e = (!0 === c.allowReserved ? b : b.map(a => encodeURIComponent(a))).join(d);
                switch (c.style) {
                    case "simple":
                        return e;
                    case "label":
                        return ".".concat(e);
                    case "matrix":
                        return ";".concat(a, "=").concat(e);
                    default:
                        return "".concat(a, "=").concat(e)
                }
            }
            let d = {
                    simple: ",",
                    label: ".",
                    matrix: ";"
                } [c.style] || "&",
                e = [];
            for (let d of b) "simple" === c.style || "label" === c.style ? e.push(!0 === c.allowReserved ? d : encodeURIComponent(d)) : e.push(aD(a, d, c));
            return "label" === c.style || "matrix" === c.style ? "".concat(d).concat(e.join(d)) : e.join(d)
        }

        function aG(a) {
            return function(b) {
                let c = [];
                if (b && "object" == typeof b)
                    for (let d in b) {
                        let e = b[d];
                        if (null != e)
                            if (Array.isArray(e)) {
                                if (0 === e.length) continue;
                                c.push(aF(d, e, {
                                    style: "form",
                                    explode: !0,
                                    ...null == a ? void 0 : a.array,
                                    allowReserved: (null == a ? void 0 : a.allowReserved) || !1
                                }))
                            } else "object" != typeof e ? c.push(aD(d, e, a)) : c.push(aE(d, e, {
                                style: "deepObject",
                                explode: !0,
                                ...null == a ? void 0 : a.object,
                                allowReserved: (null == a ? void 0 : a.allowReserved) || !1
                            }))
                    }
                return c.join("&")
            }
        }

        function aH(a, b) {
            if (a instanceof FormData) return a;
            if (b) {
                var c, d;
                if ("application/x-www-form-urlencoded" === (b.get instanceof Function ? null != (c = b.get("Content-Type")) ? c : b.get("content-type") : null != (d = b["Content-Type"]) ? d : b["content-type"])) return new URLSearchParams(a).toString()
            }
            return JSON.stringify(a)
        }

        function aI() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            let d = new Headers;
            for (let a of b)
                if (a && "object" == typeof a)
                    for (let [b, c] of a instanceof Headers ? a.entries() : Object.entries(a))
                        if (null === c) d.delete(b);
                        else if (Array.isArray(c))
                for (let a of c) d.append(b, a);
            else void 0 !== c && d.set(b, c);
            return d
        }

        function aJ(a) {
            return a.endsWith("/") ? a.substring(0, a.length - 1) : a
        }
        a.s(["$", 0, au, "A", 0, function(a, b) {
            return Object.keys(a).reduce(function(c, d) {
                var e;
                return f(f({}, c), ((e = {})[d] = b(a[d]), e))
            }, {})
        }, "G", 0, {
            csv: ",",
            ssv: " ",
            tsv: "	",
            pipes: "|"
        }, "H", 0, ax, "I", 0, function(a) {
            for (var b = 0; b < a.length; b++)
                if ("multipart/form-data" === a[b].contentType) return !0;
            return !1
        }, "U", 0, aA, "V", 0, ay, "_", 0, at, "a", 0, function(a) {
            var b = function(a) {
                    var b, d, e;
                    let {
                        baseUrl: f = "",
                        Request: g = globalThis.Request,
                        fetch: h = globalThis.fetch,
                        querySerializer: i,
                        bodySerializer: j,
                        headers: k,
                        requestInitExt: l,
                        ...m
                    } = {
                        ...a
                    };
                    l = "object" == typeof c.default && Number.parseInt(null == (e = c.default) || null == (d = e.versions) || null == (b = d.node) ? void 0 : b.substring(0, 2)) >= 18 && c.default.versions.undici ? l : void 0, f = aJ(f);
                    let n = [];
                    async function o(a, b) {
                        var c, d, e, o;
                        let p, q, {
                                baseUrl: r,
                                fetch: s = h,
                                Request: t = g,
                                headers: u,
                                params: v = {},
                                parseAs: w = "json",
                                querySerializer: x,
                                bodySerializer: y = null != j ? j : aH,
                                body: z,
                                middleware: A = [],
                                ...B
                            } = b || {},
                            C = f;
                        r && (C = null != (c = aJ(r)) ? c : f);
                        let D = "function" == typeof i ? i : aG(i);
                        x && (D = "function" == typeof x ? x : aG({
                            ..."object" == typeof i ? i : {},
                            ...x
                        }));
                        let E = void 0 === z ? void 0 : y(z, aI(k, u, v.header)),
                            F = aI(void 0 === E || E instanceof FormData ? {} : {
                                "Content-Type": "application/json"
                            }, k, u, v.header),
                            G = [...n, ...A],
                            H = {
                                redirect: "follow",
                                ...m,
                                ...B,
                                body: E,
                                headers: F
                            },
                            I, J, K, L = new t((d = {
                                baseUrl: C,
                                params: v,
                                querySerializer: D
                            }, p = "".concat(d.baseUrl).concat(a), (null == (o = d.params) ? void 0 : o.path) && (p = function(a, b) {
                                var c;
                                let d = a;
                                for (let e of null != (c = a.match(aC)) ? c : []) {
                                    let a = e.substring(1, e.length - 1),
                                        c = !1,
                                        f = "simple";
                                    if (a.endsWith("*") && (c = !0, a = a.substring(0, a.length - 1)), a.startsWith(".") ? (f = "label", a = a.substring(1)) : a.startsWith(";") && (f = "matrix", a = a.substring(1)), !b || void 0 === b[a] || null === b[a]) continue;
                                    let g = b[a];
                                    d = Array.isArray(g) ? d.replace(e, aF(a, g, {
                                        style: f,
                                        explode: c
                                    })) : "object" != typeof g ? "matrix" !== f ? d.replace(e, "label" === f ? ".".concat(encodeURIComponent(g)) : encodeURIComponent(g)) : d.replace(e, ";".concat(aD(a, g))) : d.replace(e, aE(a, g, {
                                        style: f,
                                        explode: c
                                    }))
                                }
                                return d
                            }(p, d.params.path)), (q = d.querySerializer(null != (e = d.params.query) ? e : {})).startsWith("?") && (q = q.substring(1)), q && (p += "?".concat(q)), p), H);
                        for (let a in B) a in L || (L[a] = B[a]);
                        if (G.length) {
                            for (let b of (I = Math.random().toString(36).slice(2, 11), J = Object.freeze({
                                    baseUrl: C,
                                    fetch: s,
                                    parseAs: w,
                                    querySerializer: D,
                                    bodySerializer: y
                                }), G))
                                if (b && "object" == typeof b && "function" == typeof b.onRequest) {
                                    let c = await b.onRequest({
                                        request: L,
                                        schemaPath: a,
                                        params: v,
                                        options: J,
                                        id: I
                                    });
                                    if (c) {
                                        if (!(c instanceof t)) {
                                            if (c instanceof Response) {
                                                K = c;
                                                break
                                            }
                                            throw Error("onRequest: must return new Request() or Response() when modifying the request")
                                        }
                                        L = c
                                    }
                                }
                        }
                        if (!K) {
                            try {
                                K = await s(L, l)
                            } catch (c) {
                                let b = c;
                                if (G.length)
                                    for (let c = G.length - 1; c >= 0; c--) {
                                        let d = G[c];
                                        if (d && "object" == typeof d && "function" == typeof d.onError) {
                                            let c = await d.onError({
                                                request: L,
                                                error: b,
                                                schemaPath: a,
                                                params: v,
                                                options: J,
                                                id: I
                                            });
                                            if (c) {
                                                if (c instanceof Response) {
                                                    b = void 0, K = c;
                                                    break
                                                }
                                                if (c instanceof Error) {
                                                    b = c;
                                                    continue
                                                }
                                                throw Error("onError: must return new Response() or instance of Error")
                                            }
                                        }
                                    }
                                if (b) throw b
                            }
                            if (G.length)
                                for (let b = G.length - 1; b >= 0; b--) {
                                    let c = G[b];
                                    if (c && "object" == typeof c && "function" == typeof c.onResponse) {
                                        let b = await c.onResponse({
                                            request: L,
                                            response: K,
                                            schemaPath: a,
                                            params: v,
                                            options: J,
                                            id: I
                                        });
                                        if (b) {
                                            if (!(b instanceof Response)) throw Error("onResponse: must return new Response() when modifying the response");
                                            K = b
                                        }
                                    }
                                }
                        }
                        if (204 === K.status || "HEAD" === L.method || "0" === K.headers.get("Content-Length")) return K.ok ? {
                            data: void 0,
                            response: K
                        } : {
                            error: void 0,
                            response: K
                        };
                        if (K.ok) return "stream" === w ? {
                            data: K.body,
                            response: K
                        } : {
                            data: await K[w](),
                            response: K
                        };
                        let M = await K.text();
                        try {
                            M = JSON.parse(M)
                        } catch (a) {}
                        return {
                            error: M,
                            response: K
                        }
                    }
                    return {
                        request: (a, b, c) => o(b, {
                            ...c,
                            method: a.toUpperCase()
                        }),
                        GET: (a, b) => o(a, {
                            ...b,
                            method: "GET"
                        }),
                        PUT: (a, b) => o(a, {
                            ...b,
                            method: "PUT"
                        }),
                        POST: (a, b) => o(a, {
                            ...b,
                            method: "POST"
                        }),
                        DELETE: (a, b) => o(a, {
                            ...b,
                            method: "DELETE"
                        }),
                        OPTIONS: (a, b) => o(a, {
                            ...b,
                            method: "OPTIONS"
                        }),
                        HEAD: (a, b) => o(a, {
                            ...b,
                            method: "HEAD"
                        }),
                        PATCH: (a, b) => o(a, {
                            ...b,
                            method: "PATCH"
                        }),
                        TRACE: (a, b) => o(a, {
                            ...b,
                            method: "TRACE"
                        }),
                        use() {
                            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                            for (let a of b)
                                if (a) {
                                    if ("object" != typeof a || !("onRequest" in a || "onResponse" in a || "onError" in a)) throw Error("Middleware must be an object with one of `onRequest()`, `onResponse() or `onError()`");
                                    n.push(a)
                                }
                        },
                        eject() {
                            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                            for (let a of b) {
                                let b = n.indexOf(a); - 1 !== b && n.splice(b, 1)
                            }
                        }
                    }
                }(a),
                d = aq(a, "ts");
            return b.use.apply(b, d), b
        }, "c", 0, ao, "t", 0, av, "u", 0, function(a, b) {
            return null != a[b]
        }, "w", 0, aw, "x", 0, aB, "y", 0, az], 415858)
    }, 776203, a => {
        a.s(["_", 0, function(a, b, c) {
            return b in a ? Object.defineProperty(a, b, {
                value: c,
                enumerable: !0,
                configurable: !0,
                writable: !0
            }) : a[b] = c, a
        }])
    }]
})(), 289972, (a, b, c) => {
    var d = {
            156: function(a) {
                var b, c, d, e = a.exports = {};

                function f() {
                    throw Error("setTimeout has not been defined")
                }

                function g() {
                    throw Error("clearTimeout has not been defined")
                }
                try {
                    b = "function" == typeof setTimeout ? setTimeout : f
                } catch (a) {
                    b = f
                }
                try {
                    c = "function" == typeof clearTimeout ? clearTimeout : g
                } catch (a) {
                    c = g
                }

                function h(a) {
                    if (b === setTimeout) return setTimeout(a, 0);
                    if ((b === f || !b) && setTimeout) return b = setTimeout, setTimeout(a, 0);
                    try {
                        return b(a, 0)
                    } catch (c) {
                        try {
                            return b.call(null, a, 0)
                        } catch (c) {
                            return b.call(this, a, 0)
                        }
                    }
                }
                var i = [],
                    j = !1,
                    k = -1;

                function l() {
                    j && d && (j = !1, d.length ? i = d.concat(i) : k = -1, i.length && m())
                }

                function m() {
                    if (!j) {
                        var a = h(l);
                        j = !0;
                        for (var b = i.length; b;) {
                            for (d = i, i = []; ++k < b;) d && d[k].run();
                            k = -1, b = i.length
                        }
                        d = null, j = !1,
                            function(a) {
                                if (c === clearTimeout) return clearTimeout(a);
                                if ((c === g || !c) && clearTimeout) return c = clearTimeout, clearTimeout(a);
                                try {
                                    c(a)
                                } catch (b) {
                                    try {
                                        return c.call(null, a)
                                    } catch (b) {
                                        return c.call(this, a)
                                    }
                                }
                            }(a)
                    }
                }

                function n(a, b) {
                    this.fun = a, this.array = b
                }

                function o() {}
                e.nextTick = function(a) {
                    var b = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var c = 1; c < arguments.length; c++) b[c - 1] = arguments[c];
                    i.push(new n(a, b)), 1 !== i.length || j || h(m)
                }, n.prototype.run = function() {
                    this.fun.apply(null, this.array)
                }, e.title = "browser", e.browser = !0, e.env = {}, e.argv = [], e.version = "", e.versions = {}, e.on = o, e.addListener = o, e.once = o, e.off = o, e.removeListener = o, e.removeAllListeners = o, e.emit = o, e.prependListener = o, e.prependOnceListener = o, e.listeners = function(a) {
                    return []
                }, e.binding = function(a) {
                    throw Error("process.binding is not supported")
                }, e.cwd = function() {
                    return "/"
                }, e.chdir = function(a) {
                    throw Error("process.chdir is not supported")
                }, e.umask = function() {
                    return 0
                }
            }
        },
        e = {};

    function f(a) {
        var b = e[a];
        if (void 0 !== b) return b.exports;
        var c = e[a] = {
                exports: {}
            },
            g = !0;
        try {
            d[a](c, c.exports, f), g = !1
        } finally {
            g && delete e[a]
        }
        return c.exports
    }
    f.ab = "/ROOT/links/@/next/16.5.0/c11b991cdf7ad5c0359b3850472a71304b6d3599848f9be241697f47a878b4b5/node_modules/next/dist/compiled/process/", b.exports = f(156)
}]);

//# debugId=1ed5837e-87ea-ef2d-71fb-21c7bc79954b
//# sourceMappingURL=3lb60-qsqo2mq.js.map