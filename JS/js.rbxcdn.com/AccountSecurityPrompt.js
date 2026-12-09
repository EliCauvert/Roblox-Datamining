! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "bfab2ccb121b7561d535366fcaeb890051a1317e"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "a231724a-b7a7-4f7e-954b-05eef7baa165", e._sentryDebugIdIdentifier = "sentry-dbid-a231724a-b7a7-4f7e-954b-05eef7baa165")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e = {
            773: function(e, t) {
                Object.defineProperty(t, "__esModule", {
                    value: !0
                });
                var n, r, i, o = {
                        exports: {}
                    },
                    a = o.exports = {};

                function s() {
                    throw Error("setTimeout has not been defined")
                }

                function l() {
                    throw Error("clearTimeout has not been defined")
                }
                try {
                    n = "function" == typeof setTimeout ? setTimeout : s
                } catch (e) {
                    n = s
                }
                try {
                    r = "function" == typeof clearTimeout ? clearTimeout : l
                } catch (e) {
                    r = l
                }

                function u(e) {
                    if (n === setTimeout) return setTimeout(e, 0);
                    if ((n === s || !n) && setTimeout) return n = setTimeout, setTimeout(e, 0);
                    try {
                        return n(e, 0)
                    } catch (t) {
                        try {
                            return n.call(null, e, 0)
                        } catch (t) {
                            return n.call(this, e, 0)
                        }
                    }
                }
                var c = [],
                    d = !1,
                    f = -1;

                function h() {
                    d && i && (d = !1, i.length ? c = i.concat(c) : f = -1, c.length && p())
                }

                function p() {
                    if (!d) {
                        var e = u(h);
                        d = !0;
                        for (var t = c.length; t;) {
                            for (i = c, c = []; ++f < t;) i && i[f].run();
                            f = -1, t = c.length
                        }
                        i = null, d = !1,
                            function(e) {
                                if (r === clearTimeout) return clearTimeout(e);
                                if ((r === l || !r) && clearTimeout) return r = clearTimeout, clearTimeout(e);
                                try {
                                    r(e)
                                } catch (t) {
                                    try {
                                        return r.call(null, e)
                                    } catch (t) {
                                        return r.call(this, e)
                                    }
                                }
                            }(e)
                    }
                }

                function m(e, t) {
                    this.fun = e, this.array = t
                }

                function v() {}

                function g() {}
                a.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    c.push(new m(e, t)), 1 !== c.length || d || u(p)
                }, m.prototype.run = function() {
                    this.fun.apply(null, this.array)
                }, a.title = "browser", a.browser = !0, a.env = {}, a.argv = [], a.version = "", a.versions = {}, a.on = v, a.addListener = v, a.once = v, a.off = v, a.removeListener = v, a.removeAllListeners = v, a.emit = v, a.prependListener = v, a.prependOnceListener = v, a.listeners = function(e) {
                    return []
                }, a.binding = function(e) {
                    throw Error("process.binding is not supported")
                }, a.cwd = function() {
                    return "/"
                }, a.chdir = function(e) {
                    throw Error("process.chdir is not supported")
                }, a.umask = function() {
                    return 0
                };
                var y = o.exports.browser,
                    b = o.exports.binding,
                    E = {},
                    S = "browser",
                    w = "browser",
                    A = "browser",
                    T = [],
                    x = {
                        nextTick: o.exports.nextTick,
                        title: o.exports.title,
                        browser: y,
                        env: o.exports.env,
                        argv: o.exports.argv,
                        version: o.exports.version,
                        versions: o.exports.versions,
                        on: o.exports.on,
                        addListener: o.exports.addListener,
                        once: o.exports.once,
                        off: o.exports.off,
                        removeListener: o.exports.removeListener,
                        removeAllListeners: o.exports.removeAllListeners,
                        emit: o.exports.emit,
                        emitWarning: g,
                        prependListener: o.exports.prependListener,
                        prependOnceListener: o.exports.prependOnceListener,
                        listeners: o.exports.listeners,
                        binding: b,
                        cwd: o.exports.cwd,
                        chdir: o.exports.chdir,
                        umask: o.exports.umask,
                        exit: g,
                        pid: 1,
                        features: E,
                        kill: g,
                        dlopen: g,
                        uptime: g,
                        memoryUsage: g,
                        uvCounters: g,
                        platform: S,
                        arch: w,
                        execPath: A,
                        execArgv: T
                    };
                t.addListener = o.exports.addListener, t.arch = w, t.argv = o.exports.argv, t.binding = b, t.browser = y, t.chdir = o.exports.chdir, t.cwd = o.exports.cwd, t.default = x, t.dlopen = g, t.emit = o.exports.emit, t.emitWarning = g, t.env = o.exports.env, t.execArgv = T, t.execPath = A, t.exit = g, t.features = E, t.kill = g, t.listeners = o.exports.listeners, t.memoryUsage = g, t.nextTick = o.exports.nextTick, t.off = o.exports.off, t.on = o.exports.on, t.once = o.exports.once, t.pid = 1, t.platform = S, t.prependListener = o.exports.prependListener, t.prependOnceListener = o.exports.prependOnceListener, t.removeAllListeners = o.exports.removeAllListeners, t.removeListener = o.exports.removeListener, t.title = o.exports.title, t.umask = o.exports.umask, t.uptime = g, t.uvCounters = g, t.version = o.exports.version, t.versions = o.exports.versions, e.exports = x
            }
        },
        t = {};

    function n(r) {
        var i = t[r];
        if (void 0 !== i) return i.exports;
        var o = t[r] = {
            exports: {}
        };
        return e[r](o, o.exports, n), o.exports
    }
    n.m = e, n.n = function(e) {
            var t = e && e.__esModule ? function() {
                return e.default
            } : function() {
                return e
            };
            return n.d(t, {
                a: t
            }), t
        }, n.d = function(e, t) {
            for (var r in t) n.o(t, r) && !n.o(e, r) && Object.defineProperty(e, r, {
                enumerable: !0,
                get: t[r]
            })
        }, n.o = function(e, t) {
            return Object.prototype.hasOwnProperty.call(e, t)
        }, n.r = function(e) {
            "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(e, Symbol.toStringTag, {
                value: "Module"
            }), Object.defineProperty(e, "__esModule", {
                value: !0
            })
        }, n.nc = void 0, n.rv = function() {
            return "1.7.12"
        }, n.ruid = "bundler=rspack@1.7.12",
        function() {
            var e, t, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S, w, A, T, x, _, P, C, O, N, R, L, D, M = {};
            n.r(M), n.d(M, {
                changeForCurrentUser: function() {
                    return lI
                },
                resetSendPrompted: function() {
                    return lB
                },
                validate: function() {
                    return lU
                }
            });
            var I = {};
            n.r(I), n.d(I, {
                getAllForCurrentUser: function() {
                    return lH
                },
                updateForCurrentUser: function() {
                    return lk
                }
            });
            var B = window.ReactJSX,
                U = window.React,
                H = n.n(U),
                k = window.ReactDOM,
                j = n.n(k),
                F = globalThis.window,
                V = globalThis.document,
                W = void 0 === F ? void 0 : F,
                G = void 0 === V ? void 0 : V,
                Y = window.Roblox["core-scripts"].meta.device,
                z = window.Roblox["core-scripts"].util.ready,
                X = n.n(z);

            function K(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function Z(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        K(e, t, n[t])
                    })
                }
                return e
            }

            function q(e) {
                if (Array.isArray(e)) return e
            }

            function J() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function $(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function Q(e, t) {
                if (e) {
                    if ("string" == typeof e) return $(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return $(e, t)
                }
            }

            function ee(e, t) {
                return q(e) || function(e, t) {
                    var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var o = [],
                            a = !0,
                            s = !1;
                        try {
                            for (i = i.call(e); !(a = (n = i.next()).done) && (o.push(n.value), !t || o.length !== t); a = !0);
                        } catch (e) {
                            s = !0, r = e
                        } finally {
                            try {
                                a || null == i.return || i.return()
                            } finally {
                                if (s) throw r
                            }
                        }
                        return o
                    }
                }(e, t) || Q(e, t) || J()
            }

            function et(e, t) {
                return t = null != t ? t : {}, Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : (function(e) {
                    var t = Object.keys(e);
                    if (Object.getOwnPropertySymbols) {
                        var n = Object.getOwnPropertySymbols(e);
                        t.push.apply(t, n)
                    }
                    return t
                })(Object(t)).forEach(function(n) {
                    Object.defineProperty(e, n, Object.getOwnPropertyDescriptor(t, n))
                }), e
            }

            function en(e) {
                return (en = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function er() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (er = function() {
                    return !!e
                })()
            }

            function ei(e) {
                return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
            }

            function eo(e, t, n) {
                t = en(t);
                var r = er() ? Reflect.construct(t, n || [], en(e).constructor) : t.apply(e, n);
                if (r && ("object" === ei(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function ea(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }

            function es(e, t) {
                if (!ea(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function el(e, t) {
                return (el = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function eu(e, t, n) {
                return (eu = er() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && el(i, n.prototype), i
                }).apply(null, arguments)
            }

            function ec(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && el(e, t)
            }

            function ed(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function ef(e) {
                return function(e) {
                    if (Array.isArray(e)) return $(e)
                }(e) || ed(e) || Q(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function eh(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (eh = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return eu(e, arguments, en(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), el(n, e)
                })(e)
            }

            function ep(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function em(e, t, n) {
                return t && ep(e.prototype, t), n && ep(e, n), e
            }

            function ev(e, t) {
                var n = t && t.cache ? t.cache : eS,
                    r = t && t.serializer ? t.serializer : eb;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? eg : ey;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function eg(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.call(this, r), t.set(i, o)), o
            }

            function ey(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.apply(this, r), t.set(i, o)), o
            }
            var eb = function() {
                    return JSON.stringify(arguments)
                },
                eE = function() {
                    function e() {
                        es(this, e), this.cache = Object.create(null)
                    }
                    return em(e, [{
                        key: "get",
                        value: function(e) {
                            return this.cache[e]
                        }
                    }, {
                        key: "set",
                        value: function(e, t) {
                            this.cache[e] = t
                        }
                    }]), e
                }(),
                eS = {
                    create: function() {
                        return new eE
                    }
                },
                ew = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, ey.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, eg.bind(this, e, n, r)
                    }
                },
                eA = function(e) {
                    function t(e, n) {
                        es(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = eo(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return ec(t, e), t
                }(eh(Error)),
                eT = ((t = eT || {}).MISSING_MESSAGE = "MISSING_MESSAGE", t.MISSING_FORMAT = "MISSING_FORMAT", t.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", t.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", t.INVALID_MESSAGE = "INVALID_MESSAGE", t.INVALID_KEY = "INVALID_KEY", t.FORMATTING_ERROR = "FORMATTING_ERROR", t);

            function ex(e, t) {
                return ev(e, {
                    cache: {
                        create: function() {
                            return {
                                get: function(e) {
                                    return t[e]
                                },
                                set: function(e, n) {
                                    t[e] = n
                                }
                            }
                        }
                    },
                    strategy: ew.variadic
                })
            }

            function e_(e, t) {
                return ex(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return eu(e, ef(n))
                }, t)
            }

            function eP(e, t) {
                if (null == e) return {};
                var n, r, i, o = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (i = 0, n = Reflect.ownKeys(Object(e)); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (o[r] = e[r]);
                    return o
                }
                if (o = function(e, t) {
                        if (null == e) return {};
                        var n, r, i = {},
                            o = Object.getOwnPropertyNames(e);
                        for (r = 0; r < o.length; r++) n = o[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (i[n] = e[n]);
                        return i
                    }(e, t), Object.getOwnPropertySymbols)
                    for (i = 0, n = Object.getOwnPropertySymbols(e); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (o[r] = e[r]);
                return o
            }

            function eC() {
                return (eC = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }

            function eO(e) {
                return q(e) || ed(e) || Q(e) || J()
            }
            var eN = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                eR = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                eL = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                eD = /^(@+)?(\+|#+)?[rs]?$/g,
                eM = /(\*)(0+)|(#+)(0+)|(0+)/g,
                eI = /^(0+)$/;

            function eB(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(eD, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function eU(e) {
                switch (e) {
                    case "sign-auto":
                        return {
                            signDisplay: "auto"
                        };
                    case "sign-accounting":
                    case "()":
                        return {
                            currencySign: "accounting"
                        };
                    case "sign-always":
                    case "+!":
                        return {
                            signDisplay: "always"
                        };
                    case "sign-accounting-always":
                    case "()!":
                        return {
                            signDisplay: "always", currencySign: "accounting"
                        };
                    case "sign-except-zero":
                    case "+?":
                        return {
                            signDisplay: "exceptZero"
                        };
                    case "sign-accounting-except-zero":
                    case "()?":
                        return {
                            signDisplay: "exceptZero", currencySign: "accounting"
                        };
                    case "sign-never":
                    case "+_":
                        return {
                            signDisplay: "never"
                        }
                }
            }

            function eH(e) {
                var t = eU(e);
                return t || {}
            }
            var ek = ((r = {})[r.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", r[r.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", r[r.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", r[r.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", r[r.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", r[r.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", r[r.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", r[r.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", r[r.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", r[r.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", r[r.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", r[r.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", r[r.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", r[r.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", r[r.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", r[r.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", r[r.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", r[r.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", r[r.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", r[r.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", r[r.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", r[r.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", r[r.INVALID_TAG = 23] = "INVALID_TAG", r[r.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", r[r.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", r[r.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", r);

            function ej(e) {
                return !!(e && (void 0 === e ? "undefined" : ei(e)) === "object" && 0 === e.type)
            }

            function eF(e) {
                return !!(e && (void 0 === e ? "undefined" : ei(e)) === "object" && 1 === e.type)
            }
            var eV = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                eW = {
                    "001": ["H", "h"],
                    419: ["h", "H", "hB", "hb"],
                    AC: ["H", "h", "hb", "hB"],
                    AD: ["H", "hB"],
                    AE: ["h", "hB", "hb", "H"],
                    AF: ["H", "hb", "hB", "h"],
                    AG: ["h", "hb", "H", "hB"],
                    AI: ["H", "h", "hb", "hB"],
                    AL: ["h", "H", "hB"],
                    AM: ["H", "hB"],
                    AO: ["H", "hB"],
                    AR: ["h", "H", "hB", "hb"],
                    AS: ["h", "H"],
                    AT: ["H", "hB"],
                    AU: ["h", "hb", "H", "hB"],
                    AW: ["H", "hB"],
                    AX: ["H"],
                    AZ: ["H", "hB", "h"],
                    BA: ["H", "hB", "h"],
                    BB: ["h", "hb", "H", "hB"],
                    BD: ["h", "hB", "H"],
                    BE: ["H", "hB"],
                    BF: ["H", "hB"],
                    BG: ["H", "hB", "h"],
                    BH: ["h", "hB", "hb", "H"],
                    BI: ["H", "h"],
                    BJ: ["H", "hB"],
                    BL: ["H", "hB"],
                    BM: ["h", "hb", "H", "hB"],
                    BN: ["hb", "hB", "h", "H"],
                    BO: ["h", "H", "hB", "hb"],
                    BQ: ["H"],
                    BR: ["H", "hB"],
                    BS: ["h", "hb", "H", "hB"],
                    BT: ["h", "H"],
                    BW: ["H", "h", "hb", "hB"],
                    BY: ["H", "h"],
                    BZ: ["H", "h", "hb", "hB"],
                    CA: ["h", "hb", "H", "hB"],
                    CC: ["H", "h", "hb", "hB"],
                    CD: ["hB", "H"],
                    CF: ["H", "h", "hB"],
                    CG: ["H", "hB"],
                    CH: ["H", "hB", "h"],
                    CI: ["H", "hB"],
                    CK: ["H", "h", "hb", "hB"],
                    CL: ["h", "H", "hB", "hb"],
                    CM: ["H", "h", "hB"],
                    CN: ["H", "hB", "hb", "h"],
                    CO: ["h", "H", "hB", "hb"],
                    CP: ["H"],
                    CR: ["h", "H", "hB", "hb"],
                    CU: ["h", "H", "hB", "hb"],
                    CV: ["H", "hB"],
                    CW: ["H", "hB"],
                    CX: ["H", "h", "hb", "hB"],
                    CY: ["h", "H", "hb", "hB"],
                    CZ: ["H"],
                    DE: ["H", "hB"],
                    DG: ["H", "h", "hb", "hB"],
                    DJ: ["h", "H"],
                    DK: ["H"],
                    DM: ["h", "hb", "H", "hB"],
                    DO: ["h", "H", "hB", "hb"],
                    DZ: ["h", "hB", "hb", "H"],
                    EA: ["H", "h", "hB", "hb"],
                    EC: ["h", "H", "hB", "hb"],
                    EE: ["H", "hB"],
                    EG: ["h", "hB", "hb", "H"],
                    EH: ["h", "hB", "hb", "H"],
                    ER: ["h", "H"],
                    ES: ["H", "hB", "h", "hb"],
                    ET: ["hB", "hb", "h", "H"],
                    FI: ["H"],
                    FJ: ["h", "hb", "H", "hB"],
                    FK: ["H", "h", "hb", "hB"],
                    FM: ["h", "hb", "H", "hB"],
                    FO: ["H", "h"],
                    FR: ["H", "hB"],
                    GA: ["H", "hB"],
                    GB: ["H", "h", "hb", "hB"],
                    GD: ["h", "hb", "H", "hB"],
                    GE: ["H", "hB", "h"],
                    GF: ["H", "hB"],
                    GG: ["H", "h", "hb", "hB"],
                    GH: ["h", "H"],
                    GI: ["H", "h", "hb", "hB"],
                    GL: ["H", "h"],
                    GM: ["h", "hb", "H", "hB"],
                    GN: ["H", "hB"],
                    GP: ["H", "hB"],
                    GQ: ["H", "hB", "h", "hb"],
                    GR: ["h", "H", "hb", "hB"],
                    GS: ["H", "h", "hb", "hB"],
                    GT: ["h", "H", "hB", "hb"],
                    GU: ["h", "hb", "H", "hB"],
                    GW: ["H", "hB"],
                    GY: ["h", "hb", "H", "hB"],
                    HK: ["h", "hB", "hb", "H"],
                    HN: ["h", "H", "hB", "hb"],
                    HR: ["H", "hB"],
                    HU: ["H", "h"],
                    IC: ["H", "h", "hB", "hb"],
                    ID: ["H"],
                    IE: ["H", "h", "hb", "hB"],
                    IL: ["H", "hB"],
                    IM: ["H", "h", "hb", "hB"],
                    IN: ["h", "H"],
                    IO: ["H", "h", "hb", "hB"],
                    IQ: ["h", "hB", "hb", "H"],
                    IR: ["hB", "H"],
                    IS: ["H"],
                    IT: ["H", "hB"],
                    JE: ["H", "h", "hb", "hB"],
                    JM: ["h", "hb", "H", "hB"],
                    JO: ["h", "hB", "hb", "H"],
                    JP: ["H", "K", "h"],
                    KE: ["hB", "hb", "H", "h"],
                    KG: ["H", "h", "hB", "hb"],
                    KH: ["hB", "h", "H", "hb"],
                    KI: ["h", "hb", "H", "hB"],
                    KM: ["H", "h", "hB", "hb"],
                    KN: ["h", "hb", "H", "hB"],
                    KP: ["h", "H", "hB", "hb"],
                    KR: ["h", "H", "hB", "hb"],
                    KW: ["h", "hB", "hb", "H"],
                    KY: ["h", "hb", "H", "hB"],
                    KZ: ["H", "hB"],
                    LA: ["H", "hb", "hB", "h"],
                    LB: ["h", "hB", "hb", "H"],
                    LC: ["h", "hb", "H", "hB"],
                    LI: ["H", "hB", "h"],
                    LK: ["H", "h", "hB", "hb"],
                    LR: ["h", "hb", "H", "hB"],
                    LS: ["h", "H"],
                    LT: ["H", "h", "hb", "hB"],
                    LU: ["H", "h", "hB"],
                    LV: ["H", "hB", "hb", "h"],
                    LY: ["h", "hB", "hb", "H"],
                    MA: ["H", "h", "hB", "hb"],
                    MC: ["H", "hB"],
                    MD: ["H", "hB"],
                    ME: ["H", "hB", "h"],
                    MF: ["H", "hB"],
                    MG: ["H", "h"],
                    MH: ["h", "hb", "H", "hB"],
                    MK: ["H", "h", "hb", "hB"],
                    ML: ["H"],
                    MM: ["hB", "hb", "H", "h"],
                    MN: ["H", "h", "hb", "hB"],
                    MO: ["h", "hB", "hb", "H"],
                    MP: ["h", "hb", "H", "hB"],
                    MQ: ["H", "hB"],
                    MR: ["h", "hB", "hb", "H"],
                    MS: ["H", "h", "hb", "hB"],
                    MT: ["H", "h"],
                    MU: ["H", "h"],
                    MV: ["H", "h"],
                    MW: ["h", "hb", "H", "hB"],
                    MX: ["h", "H", "hB", "hb"],
                    MY: ["hb", "hB", "h", "H"],
                    MZ: ["H", "hB"],
                    NA: ["h", "H", "hB", "hb"],
                    NC: ["H", "hB"],
                    NE: ["H"],
                    NF: ["H", "h", "hb", "hB"],
                    NG: ["H", "h", "hb", "hB"],
                    NI: ["h", "H", "hB", "hb"],
                    NL: ["H", "hB"],
                    NO: ["H", "h"],
                    NP: ["H", "h", "hB"],
                    NR: ["H", "h", "hb", "hB"],
                    NU: ["H", "h", "hb", "hB"],
                    NZ: ["h", "hb", "H", "hB"],
                    OM: ["h", "hB", "hb", "H"],
                    PA: ["h", "H", "hB", "hb"],
                    PE: ["h", "H", "hB", "hb"],
                    PF: ["H", "h", "hB"],
                    PG: ["h", "H"],
                    PH: ["h", "hB", "hb", "H"],
                    PK: ["h", "hB", "H"],
                    PL: ["H", "h"],
                    PM: ["H", "hB"],
                    PN: ["H", "h", "hb", "hB"],
                    PR: ["h", "H", "hB", "hb"],
                    PS: ["h", "hB", "hb", "H"],
                    PT: ["H", "hB"],
                    PW: ["h", "H"],
                    PY: ["h", "H", "hB", "hb"],
                    QA: ["h", "hB", "hb", "H"],
                    RE: ["H", "hB"],
                    RO: ["H", "hB"],
                    RS: ["H", "hB", "h"],
                    RU: ["H"],
                    RW: ["H", "h"],
                    SA: ["h", "hB", "hb", "H"],
                    SB: ["h", "hb", "H", "hB"],
                    SC: ["H", "h", "hB"],
                    SD: ["h", "hB", "hb", "H"],
                    SE: ["H"],
                    SG: ["h", "hb", "H", "hB"],
                    SH: ["H", "h", "hb", "hB"],
                    SI: ["H", "hB"],
                    SJ: ["H"],
                    SK: ["H"],
                    SL: ["h", "hb", "H", "hB"],
                    SM: ["H", "h", "hB"],
                    SN: ["H", "h", "hB"],
                    SO: ["h", "H"],
                    SR: ["H", "hB"],
                    SS: ["h", "hb", "H", "hB"],
                    ST: ["H", "hB"],
                    SV: ["h", "H", "hB", "hb"],
                    SX: ["H", "h", "hb", "hB"],
                    SY: ["h", "hB", "hb", "H"],
                    SZ: ["h", "hb", "H", "hB"],
                    TA: ["H", "h", "hb", "hB"],
                    TC: ["h", "hb", "H", "hB"],
                    TD: ["h", "H", "hB"],
                    TF: ["H", "h", "hB"],
                    TG: ["H", "hB"],
                    TH: ["H", "h"],
                    TJ: ["H", "h"],
                    TL: ["H", "hB", "hb", "h"],
                    TM: ["H", "h"],
                    TN: ["h", "hB", "hb", "H"],
                    TO: ["h", "H"],
                    TR: ["H", "hB"],
                    TT: ["h", "hb", "H", "hB"],
                    TW: ["hB", "hb", "h", "H"],
                    TZ: ["hB", "hb", "H", "h"],
                    UA: ["H", "hB", "h"],
                    UG: ["hB", "hb", "H", "h"],
                    UM: ["h", "hb", "H", "hB"],
                    US: ["h", "hb", "H", "hB"],
                    UY: ["h", "H", "hB", "hb"],
                    UZ: ["H", "hB", "h"],
                    VA: ["H", "h", "hB"],
                    VC: ["h", "hb", "H", "hB"],
                    VE: ["h", "H", "hB", "hb"],
                    VG: ["h", "hb", "H", "hB"],
                    VI: ["h", "hb", "H", "hB"],
                    VN: ["H", "h"],
                    VU: ["h", "H"],
                    WF: ["H", "hB"],
                    WS: ["h", "H"],
                    XK: ["H", "hB", "h"],
                    YE: ["h", "hB", "hb", "H"],
                    YT: ["H", "hB"],
                    ZA: ["H", "h", "hb", "hB"],
                    ZM: ["h", "hb", "H", "hB"],
                    ZW: ["H", "h"],
                    "af-ZA": ["H", "h", "hB", "hb"],
                    "ar-001": ["h", "hB", "hb", "H"],
                    "ca-ES": ["H", "h", "hB"],
                    "en-001": ["h", "hb", "H", "hB"],
                    "en-HK": ["h", "hb", "H", "hB"],
                    "en-IL": ["H", "h", "hb", "hB"],
                    "en-MY": ["h", "hb", "H", "hB"],
                    "es-BR": ["H", "h", "hB", "hb"],
                    "es-ES": ["H", "h", "hB", "hb"],
                    "es-GQ": ["H", "h", "hB", "hb"],
                    "fr-CA": ["H", "h", "hB"],
                    "gl-ES": ["H", "h", "hB"],
                    "gu-IN": ["hB", "hb", "h", "H"],
                    "hi-IN": ["hB", "h", "H"],
                    "it-CH": ["H", "h", "hB"],
                    "it-IT": ["H", "h", "hB"],
                    "kn-IN": ["hB", "h", "H"],
                    "ku-SY": ["H", "hB"],
                    "ml-IN": ["hB", "h", "H"],
                    "mr-IN": ["hB", "hb", "h", "H"],
                    "pa-IN": ["hB", "hb", "h", "H"],
                    "ta-IN": ["hB", "h", "hb", "H"],
                    "te-IN": ["hB", "h", "H"],
                    "zu-ZA": ["H", "hB", "hb", "h"]
                },
                eG = new RegExp("^".concat(eV.source, "*")),
                eY = new RegExp("".concat(eV.source, "*$"));

            function ez(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var eX = !!Object.fromEntries,
                eK = !!String.prototype.trimStart,
                eZ = !!String.prototype.trimEnd,
                eq = eX ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                            var s = ee(o.value, 2),
                                l = s[0],
                                u = s[1];
                            t[l] = u
                        }
                    } catch (e) {
                        r = !0, i = e
                    } finally {
                        try {
                            n || null == a.return || a.return()
                        } finally {
                            if (r) throw i
                        }
                    }
                    return t
                },
                eJ = eK ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(eG, "")
                },
                e$ = eZ ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(eY, "")
                },
                eQ = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                e0 = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        es(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return em(e, [{
                        key: "parse",
                        value: function() {
                            if (0 !== this.offset()) throw Error("parser can only be used once");
                            if (this.message.length > 0) {
                                var e = this.message.charCodeAt(0);
                                if (35 !== e && 39 !== e && 60 !== e && 123 !== e && 125 !== e) {
                                    var t = function(e) {
                                        if (0 === e.length) return null;
                                        for (var t = 1, n = 1, r = 0; r < e.length;) {
                                            var i = e.charCodeAt(r);
                                            switch (i) {
                                                case 35:
                                                case 39:
                                                case 60:
                                                case 123:
                                                case 125:
                                                    return null
                                            }
                                            if (10 === i) t++, n = 1, r++;
                                            else if (n++, i >= 55296 && i <= 56319 && r + 1 < e.length) {
                                                var o = e.charCodeAt(r + 1);
                                                r += o >= 56320 && o <= 57343 ? 2 : 1
                                            } else r++
                                        }
                                        return {
                                            offset: e.length,
                                            line: t,
                                            column: n
                                        }
                                    }(this.message);
                                    if (t) {
                                        var n = this.clonePosition();
                                        return this.position = t, {
                                            val: [{
                                                type: 0,
                                                value: this.message,
                                                location: ez(n, this.clonePosition())
                                            }],
                                            err: null
                                        }
                                    }
                                }
                            }
                            return this.parseMessage(0, "", !1)
                        }
                    }, {
                        key: "parseMessage",
                        value: function(e, t, n) {
                            for (var r = []; !this.isEOF();) {
                                var i = this.char();
                                if (123 === i) {
                                    var o = this.parseArgument(e, n);
                                    if (o.err) return o;
                                    r.push(o.val)
                                } else if (125 === i && e > 0) break;
                                else if (35 === i && ("plural" === t || "selectordinal" === t)) {
                                    var a = this.clonePosition();
                                    this.bump(), r.push({
                                        type: 7,
                                        location: ez(a, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && e1(this.peek() || 0)) {
                                        var s = this.parseTag(e, t);
                                        if (s.err) return s;
                                        r.push(s.val)
                                    } else {
                                        var l = this.parseLiteral(e, t);
                                        if (l.err) return l;
                                        r.push(l.val)
                                    }
                                else if (!n) return this.error(26, ez(this.clonePosition(), this.clonePosition()));
                                else break
                            }
                            return {
                                val: r,
                                err: null
                            }
                        }
                    }, {
                        key: "parseTag",
                        value: function(e, t) {
                            var n = this.clonePosition();
                            this.bump();
                            var r = this.parseTagName();
                            if (this.bumpSpace(), this.bumpIf("/>")) return {
                                val: {
                                    type: 0,
                                    value: "<".concat(r, "/>"),
                                    location: ez(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, ez(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var o = i.val,
                                a = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, ez(n, this.clonePosition()));
                            if (this.isEOF() || !e1(this.char())) return this.error(23, ez(a, this.clonePosition()));
                            var s = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, ez(s, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: o,
                                    location: ez(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, ez(a, this.clonePosition()))
                        }
                    }, {
                        key: "parseTagName",
                        value: function() {
                            var e, t = this.offset();
                            for (this.bump(); !this.isEOF() && (45 === (e = this.char()) || 46 === e || e >= 48 && e <= 57 || 95 === e || e >= 97 && e <= 122 || e >= 65 && e <= 90 || 183 == e || e >= 192 && e <= 214 || e >= 216 && e <= 246 || e >= 248 && e <= 893 || e >= 895 && e <= 8191 || e >= 8204 && e <= 8205 || e >= 8255 && e <= 8256 || e >= 8304 && e <= 8591 || e >= 11264 && e <= 12271 || e >= 12289 && e <= 55295 || e >= 63744 && e <= 64975 || e >= 65008 && e <= 65533 || e >= 65536 && e <= 983039);) this.bump();
                            return this.message.slice(t, this.offset())
                        }
                    }, {
                        key: "parseLiteral",
                        value: function(e, t) {
                            for (var n = this.clonePosition(), r = "";;) {
                                var i = this.tryParseQuote(t);
                                if (i) {
                                    r += i;
                                    continue
                                }
                                var o = this.tryParseUnquoted(e, t);
                                if (o) {
                                    r += o;
                                    continue
                                }
                                var a = this.tryParseLeftAngleBracket();
                                if (a) {
                                    r += a;
                                    continue
                                }
                                break
                            }
                            return {
                                val: {
                                    type: 0,
                                    value: r,
                                    location: ez(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (e1(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
                        }
                    }, {
                        key: "tryParseQuote",
                        value: function(e) {
                            if (this.isEOF() || 39 !== this.char()) return null;
                            switch (this.peek()) {
                                case 39:
                                    return this.bump(), this.bump(), "'";
                                case 123:
                                case 60:
                                case 62:
                                case 125:
                                    break;
                                case 35:
                                    if ("plural" === e || "selectordinal" === e) break;
                                    return null;
                                default:
                                    return null
                            }
                            this.bump();
                            var t, n = [this.char()];
                            for (this.bump(); !this.isEOF();) {
                                var r = this.char();
                                if (39 === r)
                                    if (39 === this.peek()) n.push(39), this.bump();
                                    else {
                                        this.bump();
                                        break
                                    }
                                else n.push(r);
                                this.bump()
                            }
                            return (t = String).fromCodePoint.apply(t, ef(n))
                        }
                    }, {
                        key: "tryParseUnquoted",
                        value: function(e, t) {
                            if (this.isEOF()) return null;
                            var n = this.char();
                            return 60 === n || 123 === n || 35 === n && ("plural" === t || "selectordinal" === t) || 125 === n && e > 0 ? null : (this.bump(), String.fromCodePoint(n))
                        }
                    }, {
                        key: "parseArgument",
                        value: function(e, t) {
                            var n = this.clonePosition();
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, ez(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, ez(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, ez(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, ez(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: ez(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, ez(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, ez(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, eQ.lastIndex = r, null != (t = eQ.exec(e)[1]) ? t : ""),
                                o = r + i.length;
                            return this.bumpTo(o), {
                                value: i,
                                location: ez(n, this.clonePosition())
                            }
                        }
                    }, {
                        key: "parseArgumentOptions",
                        value: function(e, t, n, r) {
                            var i = this.clonePosition(),
                                o = this.parseIdentifierIfPossible().value,
                                a = this.clonePosition();
                            switch (o) {
                                case "":
                                    return this.error(4, ez(i, a));
                                case "number":
                                case "date":
                                case "time":
                                    this.bumpSpace();
                                    var s, l = null;
                                    if (this.bumpIf(",")) {
                                        this.bumpSpace();
                                        var u = this.clonePosition(),
                                            c = this.parseSimpleArgStyleIfPossible();
                                        if (c.err) return c;
                                        var d = e$(c.val);
                                        if (0 === d.length) return this.error(6, ez(this.clonePosition(), this.clonePosition()));
                                        l = {
                                            style: d,
                                            styleLocation: ez(u, this.clonePosition())
                                        }
                                    }
                                    var f = this.tryParseArgumentClose(r);
                                    if (f.err) return f;
                                    var h = ez(r, this.clonePosition());
                                    if (l && l.style.startsWith("::")) {
                                        var p = eJ(l.style.slice(2));
                                        if ("number" === o) {
                                            var m = this.parseNumberSkeletonFromString(p, l.styleLocation);
                                            if (m.err) return m;
                                            return {
                                                val: {
                                                    type: 2,
                                                    value: n,
                                                    location: h,
                                                    style: m.val
                                                },
                                                err: null
                                            }
                                        }
                                        if (0 === p.length) return this.error(10, h);
                                        var v, g = p;
                                        return this.locale && (g = function(e, t) {
                                            for (var n = "", r = 0; r < e.length; r++) {
                                                var i = e.charAt(r);
                                                if ("j" === i) {
                                                    for (var o = 0; r + 1 < e.length && e.charAt(r + 1) === i;) o++, r++;
                                                    var a = 1 + (1 & o),
                                                        s = o < 2 ? 1 : 3 + (o >> 1),
                                                        l = function(e) {
                                                            var t, n = e.hourCycle;
                                                            if (void 0 === n && e.hourCycles && e.hourCycles.length && (n = e.hourCycles[0]), n) switch (n) {
                                                                case "h24":
                                                                    return "k";
                                                                case "h23":
                                                                    return "H";
                                                                case "h12":
                                                                    return "h";
                                                                case "h11":
                                                                    return "K";
                                                                default:
                                                                    throw Error("Invalid hourCycle")
                                                            }
                                                            var r = e.language;
                                                            return "root" !== r && (t = e.maximize().region), (eW[t || ""] || eW[r || ""] || eW["".concat(r, "-001")] || eW["001"])[0]
                                                        }(t);
                                                    for (("H" == l || "k" == l) && (s = 0); s-- > 0;) n += "a";
                                                    for (; a-- > 0;) n = l + n
                                                } else "J" === i ? n += "H" : n += i
                                            }
                                            return n
                                        }(p, this.locale)), {
                                            val: {
                                                type: "date" === o ? 3 : 4,
                                                value: n,
                                                location: h,
                                                style: {
                                                    type: 1,
                                                    pattern: g,
                                                    location: l.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (v = {}, g.replace(eN, function(e) {
                                                        var t = e.length;
                                                        switch (e[0]) {
                                                            case "G":
                                                                v.era = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                                break;
                                                            case "y":
                                                                v.year = 2 === t ? "2-digit" : "numeric";
                                                                break;
                                                            case "Y":
                                                            case "u":
                                                            case "U":
                                                            case "r":
                                                                throw RangeError("`Y/u/U/r` (year) patterns are not supported, use `y` instead");
                                                            case "q":
                                                            case "Q":
                                                                throw RangeError("`q/Q` (quarter) patterns are not supported");
                                                            case "M":
                                                            case "L":
                                                                v.month = ["numeric", "2-digit", "short", "long", "narrow"][t - 1];
                                                                break;
                                                            case "w":
                                                            case "W":
                                                                throw RangeError("`w/W` (week) patterns are not supported");
                                                            case "d":
                                                                v.day = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "D":
                                                            case "F":
                                                            case "g":
                                                                throw RangeError("`D/F/g` (day) patterns are not supported, use `d` instead");
                                                            case "E":
                                                                v.weekday = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                                break;
                                                            case "e":
                                                                if (t < 4) throw RangeError("`e..eee` (weekday) patterns are not supported");
                                                                v.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                                break;
                                                            case "c":
                                                                if (t < 4) throw RangeError("`c..ccc` (weekday) patterns are not supported");
                                                                v.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                                break;
                                                            case "a":
                                                                v.hour12 = !0;
                                                                break;
                                                            case "b":
                                                            case "B":
                                                                throw RangeError("`b/B` (period) patterns are not supported, use `a` instead");
                                                            case "h":
                                                                v.hourCycle = "h12", v.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "H":
                                                                v.hourCycle = "h23", v.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "K":
                                                                v.hourCycle = "h11", v.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "k":
                                                                v.hourCycle = "h24", v.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "j":
                                                            case "J":
                                                            case "C":
                                                                throw RangeError("`j/J/C` (hour) patterns are not supported, use `h/H/K/k` instead");
                                                            case "m":
                                                                v.minute = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "s":
                                                                v.second = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "S":
                                                            case "A":
                                                                throw RangeError("`S/A` (second) patterns are not supported, use `s` instead");
                                                            case "z":
                                                                v.timeZoneName = t < 4 ? "short" : "long";
                                                                break;
                                                            case "Z":
                                                            case "O":
                                                            case "v":
                                                            case "V":
                                                            case "X":
                                                            case "x":
                                                                throw RangeError("`Z/O/v/V/X/x` (timeZone) patterns are not supported, use `z` instead")
                                                        }
                                                        return ""
                                                    }), v) : {}
                                                }
                                            },
                                            err: null
                                        }
                                    }
                                    return {
                                        val: {
                                            type: "number" === o ? 2 : "date" === o ? 3 : 4,
                                            value: n,
                                            location: h,
                                            style: null != (s = null == l ? void 0 : l.style) ? s : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var y = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, ez(y, Z({}, y)));
                                    this.bumpSpace();
                                    var b = this.parseIdentifierIfPossible(),
                                        E = 0;
                                    if ("select" !== o && "offset" === b.value) {
                                        if (!this.bumpIf(":")) return this.error(13, ez(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var S = this.tryParseDecimalInteger(13, 14);
                                        if (S.err) return S;
                                        this.bumpSpace(), b = this.parseIdentifierIfPossible(), E = S.val
                                    }
                                    var w = this.tryParsePluralOrSelectOptions(e, o, t, b);
                                    if (w.err) return w;
                                    var A = this.tryParseArgumentClose(r);
                                    if (A.err) return A;
                                    var T = ez(r, this.clonePosition());
                                    if ("select" === o) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: eq(w.val),
                                            location: T
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: eq(w.val),
                                            offset: E,
                                            pluralType: "plural" === o ? "cardinal" : "ordinal",
                                            location: T
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, ez(i, a))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, ez(e, this.clonePosition())) : (this.bump(), {
                                val: !0,
                                err: null
                            })
                        }
                    }, {
                        key: "parseSimpleArgStyleIfPossible",
                        value: function() {
                            for (var e = 0, t = this.clonePosition(); !this.isEOF();) switch (this.char()) {
                                case 39:
                                    this.bump();
                                    var n = this.clonePosition();
                                    if (!this.bumpUntil("'")) return this.error(11, ez(n, this.clonePosition()));
                                    this.bump();
                                    break;
                                case 123:
                                    e += 1, this.bump();
                                    break;
                                case 125:
                                    if (!(e > 0)) return {
                                        val: this.message.slice(t.offset, this.offset()),
                                        err: null
                                    };
                                    e -= 1;
                                    break;
                                default:
                                    this.bump()
                            }
                            return {
                                val: this.message.slice(t.offset, this.offset()),
                                err: null
                            }
                        }
                    }, {
                        key: "parseNumberSkeletonFromString",
                        value: function(e, t) {
                            var n = [];
                            try {
                                n = function(e) {
                                    if (0 === e.length) throw Error("Number skeleton cannot be empty");
                                    var t = e.split(eR).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        i = !1,
                                        o = void 0;
                                    try {
                                        for (var a, s = t[Symbol.iterator](); !(r = (a = s.next()).done); r = !0) {
                                            var l = a.value.split("/");
                                            if (0 === l.length) throw Error("Invalid number skeleton");
                                            var u = eO(l),
                                                c = u[0],
                                                d = u.slice(1),
                                                f = !0,
                                                h = !1,
                                                p = void 0;
                                            try {
                                                for (var m, v = d[Symbol.iterator](); !(f = (m = v.next()).done); f = !0) {
                                                    var g = m.value;
                                                    if (0 === g.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                h = !0, p = e
                                            } finally {
                                                try {
                                                    f || null == v.return || v.return()
                                                } finally {
                                                    if (h) throw p
                                                }
                                            }
                                            n.push({
                                                stem: c,
                                                options: d
                                            })
                                        }
                                    } catch (e) {
                                        i = !0, o = e
                                    } finally {
                                        try {
                                            r || null == s.return || s.return()
                                        } finally {
                                            if (i) throw o
                                        }
                                    }
                                    return n
                                }(e)
                            } catch (e) {
                                return this.error(7, t)
                            }
                            return {
                                val: {
                                    type: 0,
                                    tokens: n,
                                    location: t,
                                    parsedOptions: this.shouldParseSkeletons ? function(e) {
                                        var t = {},
                                            n = !0,
                                            r = !1,
                                            i = void 0;
                                        try {
                                            for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                                var s = o.value;
                                                switch (s.stem) {
                                                    case "percent":
                                                    case "%":
                                                        t.style = "percent";
                                                        continue;
                                                    case "%x100":
                                                        t.style = "percent", t.scale = 100;
                                                        continue;
                                                    case "currency":
                                                        t.style = "currency", t.currency = s.options[0];
                                                        continue;
                                                    case "group-off":
                                                    case ",_":
                                                        t.useGrouping = !1;
                                                        continue;
                                                    case "precision-integer":
                                                    case ".":
                                                        t.maximumFractionDigits = 0;
                                                        continue;
                                                    case "measure-unit":
                                                    case "unit":
                                                        t.style = "unit", t.unit = s.options[0].replace(/^(.*?)-/, "");
                                                        continue;
                                                    case "compact-short":
                                                    case "K":
                                                        t.notation = "compact", t.compactDisplay = "short";
                                                        continue;
                                                    case "compact-long":
                                                    case "KK":
                                                        t.notation = "compact", t.compactDisplay = "long";
                                                        continue;
                                                    case "scientific":
                                                        t = Z(et(Z({}, t), {
                                                            notation: "scientific"
                                                        }), s.options.reduce(function(e, t) {
                                                            return Z({}, e, eH(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = Z(et(Z({}, t), {
                                                            notation: "engineering"
                                                        }), s.options.reduce(function(e, t) {
                                                            return Z({}, e, eH(t))
                                                        }, {}));
                                                        continue;
                                                    case "notation-simple":
                                                        t.notation = "standard";
                                                        continue;
                                                    case "unit-width-narrow":
                                                        t.currencyDisplay = "narrowSymbol", t.unitDisplay = "narrow";
                                                        continue;
                                                    case "unit-width-short":
                                                        t.currencyDisplay = "code", t.unitDisplay = "short";
                                                        continue;
                                                    case "unit-width-full-name":
                                                        t.currencyDisplay = "name", t.unitDisplay = "long";
                                                        continue;
                                                    case "unit-width-iso-code":
                                                        t.currencyDisplay = "symbol";
                                                        continue;
                                                    case "scale":
                                                        t.scale = parseFloat(s.options[0]);
                                                        continue;
                                                    case "rounding-mode-floor":
                                                        t.roundingMode = "floor";
                                                        continue;
                                                    case "rounding-mode-ceiling":
                                                        t.roundingMode = "ceil";
                                                        continue;
                                                    case "rounding-mode-down":
                                                        t.roundingMode = "trunc";
                                                        continue;
                                                    case "rounding-mode-up":
                                                        t.roundingMode = "expand";
                                                        continue;
                                                    case "rounding-mode-half-even":
                                                        t.roundingMode = "halfEven";
                                                        continue;
                                                    case "rounding-mode-half-down":
                                                        t.roundingMode = "halfTrunc";
                                                        continue;
                                                    case "rounding-mode-half-up":
                                                        t.roundingMode = "halfExpand";
                                                        continue;
                                                    case "integer-width":
                                                        if (s.options.length > 1) throw RangeError("integer-width stems only accept a single optional option");
                                                        s.options[0].replace(eM, function(e, n, r, i, o, a) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && o) throw Error("We currently do not support maximum integer digits");
                                                            else if (a) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (eI.test(s.stem)) {
                                                    t.minimumIntegerDigits = s.stem.length;
                                                    continue
                                                }
                                                if (eL.test(s.stem)) {
                                                    if (s.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    s.stem.replace(eL, function(e, n, r, i, o, a) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : o && a ? (t.minimumFractionDigits = o.length, t.maximumFractionDigits = o.length + a.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var l = s.options[0];
                                                    "w" === l ? t = et(Z({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : l && (t = Z({}, t, eB(l)));
                                                    continue
                                                }
                                                if (eD.test(s.stem)) {
                                                    t = Z({}, t, eB(s.stem));
                                                    continue
                                                }
                                                var u = eU(s.stem);
                                                u && (t = Z({}, t, u));
                                                var c = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !eI.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(s.stem);
                                                c && (t = Z({}, t, c))
                                            }
                                        } catch (e) {
                                            r = !0, i = e
                                        } finally {
                                            try {
                                                n || null == a.return || a.return()
                                            } finally {
                                                if (r) throw i
                                            }
                                        }
                                        return t
                                    }(n) : {}
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParsePluralOrSelectOptions",
                        value: function(e, t, n, r) {
                            for (var i = !1, o = [], a = new Set, s = r.value, l = r.location;;) {
                                if (0 === s.length) {
                                    var u, c = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var d = this.tryParseDecimalInteger(16, 19);
                                        if (d.err) return d;
                                        l = ez(c, this.clonePosition()), s = this.message.slice(c.offset, this.offset())
                                    } else break
                                }
                                if (a.has(s)) return this.error("select" === t ? 21 : 20, l);
                                "other" === s && (i = !0), this.bumpSpace();
                                var f = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, ez(this.clonePosition(), this.clonePosition()));
                                var h = this.parseMessage(e + 1, t, n);
                                if (h.err) return h;
                                var p = this.tryParseArgumentClose(f);
                                if (p.err) return p;
                                o.push([s, {
                                    value: h.val,
                                    location: ez(f, this.clonePosition())
                                }]), a.add(s), this.bumpSpace(), s = (u = this.parseIdentifierIfPossible()).value, l = u.location
                            }
                            return 0 === o.length ? this.error("select" === t ? 15 : 16, ez(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, ez(this.clonePosition(), this.clonePosition())) : {
                                val: o,
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseDecimalInteger",
                        value: function(e, t) {
                            var n = 1,
                                r = this.clonePosition();
                            this.bumpIf("+") || this.bumpIf("-") && (n = -1);
                            for (var i = !1, o = 0; !this.isEOF();) {
                                var a = this.char();
                                if (a >= 48 && a <= 57) i = !0, o = 10 * o + (a - 48), this.bump();
                                else break
                            }
                            var s = ez(r, this.clonePosition());
                            return i ? Number.isSafeInteger(o *= n) ? {
                                val: o,
                                err: null
                            } : this.error(t, s) : this.error(e, s)
                        }
                    }, {
                        key: "offset",
                        value: function() {
                            return this.position.offset
                        }
                    }, {
                        key: "isEOF",
                        value: function() {
                            return this.offset() === this.message.length
                        }
                    }, {
                        key: "clonePosition",
                        value: function() {
                            return {
                                offset: this.position.offset,
                                line: this.position.line,
                                column: this.position.column
                            }
                        }
                    }, {
                        key: "char",
                        value: function() {
                            var e = this.position.offset;
                            if (e >= this.message.length) throw Error("out of bound");
                            var t = this.message.codePointAt(e);
                            if (void 0 === t) throw Error("Offset ".concat(e, " is at invalid UTF-16 code unit boundary"));
                            return t
                        }
                    }, {
                        key: "error",
                        value: function(e, t) {
                            return {
                                val: null,
                                err: {
                                    kind: e,
                                    message: this.message,
                                    location: t
                                }
                            }
                        }
                    }, {
                        key: "bump",
                        value: function() {
                            if (!this.isEOF()) {
                                var e = this.char();
                                10 === e ? (this.position.line += 1, this.position.column = 1, this.position.offset += 1) : (this.position.column += 1, this.position.offset += e < 65536 ? 1 : 2)
                            }
                        }
                    }, {
                        key: "bumpIf",
                        value: function(e) {
                            if (this.message.startsWith(e, this.offset())) {
                                for (var t = 0; t < e.length; t++) this.bump();
                                return !0
                            }
                            return !1
                        }
                    }, {
                        key: "bumpUntil",
                        value: function(e) {
                            var t = this.offset(),
                                n = this.message.indexOf(e, t);
                            return n >= 0 ? (this.bumpTo(n), !0) : (this.bumpTo(this.message.length), !1)
                        }
                    }, {
                        key: "bumpTo",
                        value: function(e) {
                            if (this.offset() > e) throw Error("targetOffset ".concat(e, " must be greater than or equal to the current offset ").concat(this.offset()));
                            for (e = Math.min(e, this.message.length);;) {
                                var t = this.offset();
                                if (t === e) break;
                                if (t > e) throw Error("targetOffset ".concat(e, " is at invalid UTF-16 code unit boundary"));
                                if (this.bump(), this.isEOF()) break
                            }
                        }
                    }, {
                        key: "bumpSpace",
                        value: function() {
                            for (var e; !this.isEOF() && ((e = this.char()) >= 9 && e <= 13 || 32 === e || 133 === e || e >= 8206 && e <= 8207 || 8232 === e || 8233 === e);) this.bump()
                        }
                    }, {
                        key: "peek",
                        value: function() {
                            if (this.isEOF()) return null;
                            var e, t = this.char(),
                                n = this.offset();
                            return null != (e = this.message.charCodeAt(n + (t >= 65536 ? 2 : 1))) ? e : null
                        }
                    }]), e
                }();

            function e1(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var e2 = function(e) {
                    function t(e, n, r) {
                        var i;
                        return es(this, t), (i = eo(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return ec(t, e), em(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(eh(Error)),
                e3 = function(e) {
                    function t(e, n, r, i) {
                        return es(this, t), eo(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return ec(t, e), t
                }(e2),
                e4 = function(e) {
                    function t(e, n, r) {
                        return es(this, t), eo(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return ec(t, e), t
                }(e2),
                e5 = function(e) {
                    function t(e, n) {
                        return es(this, t), eo(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return ec(t, e), t
                }(e2);

            function e6(e) {
                return {
                    create: function() {
                        return {
                            get: function(t) {
                                return e[t]
                            },
                            set: function(t, n) {
                                e[t] = n
                            }
                        }
                    }
                }
            }
            var e7 = ((_ = function() {
                function e(t) {
                    var n, r = this,
                        i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        o = arguments.length > 2 ? arguments[2] : void 0,
                        a = arguments.length > 3 ? arguments[3] : void 0;
                    if (es(this, e), this.formatterCache = {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        }, this.format = function(e) {
                            var t = r.formatToParts(e);
                            if (1 === t.length) return t[0].value;
                            var n = t.reduce(function(e, t) {
                                return e.length && 0 === t.type && "string" == typeof e[e.length - 1] ? e[e.length - 1] += t.value : e.push(t.value), e
                            }, []);
                            return n.length <= 1 ? n[0] || "" : n
                        }, this.formatToParts = function(e) {
                            return function e(t, n, r, i, o, a, s) {
                                if (1 === t.length && 0 === t[0].type) return [{
                                    type: 0,
                                    value: t[0].value
                                }];
                                var l = [],
                                    u = !0,
                                    c = !1,
                                    d = void 0;
                                try {
                                    for (var f, h = t[Symbol.iterator](); !(u = (f = h.next()).done); u = !0) {
                                        var p = f.value;
                                        if (0 === p.type) {
                                            l.push({
                                                type: 0,
                                                value: p.value
                                            });
                                            continue
                                        }
                                        if (7 === p.type) {
                                            "number" == typeof a && l.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(a)
                                            });
                                            continue
                                        }
                                        var m = p.value;
                                        if (!(o && m in o)) throw new e5(m, s);
                                        var v = o[m];
                                        if (1 === p.type) {
                                            v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : ei(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : ei(v)) === "bigint" ? String(v) : ""), l.push({
                                                type: +("string" != typeof v),
                                                value: v
                                            });
                                            continue
                                        }
                                        if (3 === p.type) {
                                            var g = "string" == typeof p.style ? i.date[p.style] : eF(p.style) ? p.style.parsedOptions : void 0;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(v)
                                            });
                                            continue
                                        }
                                        if (4 === p.type) {
                                            var y = "string" == typeof p.style ? i.time[p.style] : eF(p.style) ? p.style.parsedOptions : i.time.medium;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, y).format(v)
                                            });
                                            continue
                                        }
                                        if (2 === p.type) {
                                            var b = "string" == typeof p.style ? i.number[p.style] : ej(p.style) ? p.style.parsedOptions : void 0;
                                            if (b && b.scale) {
                                                var E = b.scale || 1;
                                                if ((void 0 === v ? "undefined" : ei(v)) === "bigint") {
                                                    if (!Number.isInteger(E)) throw TypeError("Cannot apply fractional scale ".concat(E, " to bigint value. Scale must be an integer when formatting bigint."));
                                                    v *= BigInt(E)
                                                } else v *= E
                                            }
                                            l.push({
                                                type: 0,
                                                value: r.getNumberFormat(n, b).format(v)
                                            });
                                            continue
                                        }
                                        if (8 === p.type) {
                                            var S = p.children,
                                                w = p.value,
                                                A = o[w];
                                            if ("function" != typeof A) throw new e4(w, "function", s);
                                            var T = A(e(S, n, r, i, o, a).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(T) || (T = [T]), l.push.apply(l, ef(T.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === p.type) {
                                            var x = v,
                                                _ = (Object.prototype.hasOwnProperty.call(p.options, x) ? p.options[x] : void 0) || p.options.other;
                                            if (!_) throw new e3(p.value, v, Object.keys(p.options), s);
                                            l.push.apply(l, ef(e(_.value, n, r, i, o)));
                                            continue
                                        }
                                        if (6 === p.type) {
                                            var P = "=".concat(v),
                                                C = Object.prototype.hasOwnProperty.call(p.options, P) ? p.options[P] : void 0;
                                            if (!C) {
                                                if (!Intl.PluralRules) throw new e2('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", s);
                                                var O = (void 0 === v ? "undefined" : ei(v)) === "bigint" ? Number(v) : v,
                                                    N = r.getPluralRules(n, {
                                                        type: p.pluralType
                                                    }).select(O - (p.offset || 0));
                                                C = (Object.prototype.hasOwnProperty.call(p.options, N) ? p.options[N] : void 0) || p.options.other
                                            }
                                            if (!C) throw new e3(p.value, v, Object.keys(p.options), s);
                                            var R = (void 0 === v ? "undefined" : ei(v)) === "bigint" ? Number(v) : v;
                                            l.push.apply(l, ef(e(C.value, n, r, i, o, R - (p.offset || 0))));
                                            continue
                                        }
                                    }
                                } catch (e) {
                                    c = !0, d = e
                                } finally {
                                    try {
                                        u || null == h.return || h.return()
                                    } finally {
                                        if (c) throw d
                                    }
                                }
                                return l.length < 2 ? l : l.reduce(function(e, t) {
                                    var n = e[e.length - 1];
                                    return n && 0 === n.type && 0 === t.type ? n.value += t.value : e.push(t), e
                                }, [])
                            }(r.ast, r.locales, r.formatters, r.formats, e, void 0, r.message)
                        }, this.resolvedOptions = function() {
                            var e;
                            return {
                                locale: (null == (e = r.resolvedLocale) ? void 0 : e.toString()) || Intl.NumberFormat.supportedLocalesOf(r.locales)[0]
                            }
                        }, this.getAst = function() {
                            return r.ast
                        }, this.locales = i, this.resolvedLocale = e.resolveLocale(i), "string" == typeof t) {
                        if (this.message = t, !e.__parse) throw TypeError("IntlMessageFormat.__parse must be set to process `message` of type `string`");
                        var s = a || {},
                            l = (function(e) {
                                if (null == e) throw TypeError("Cannot destructure " + e)
                            }(s), eC({}, s));
                        this.ast = e.__parse(t, et(Z({}, l), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, o ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = o[t]) ? Z({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = Z({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, Z({}, n)) : n), this.formatters = a && a.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: ev(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return eu(Intl.NumberFormat, ef(t))
                            }, {
                                cache: e6(e.number),
                                strategy: ew.variadic
                            }),
                            getDateTimeFormat: ev(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return eu(Intl.DateTimeFormat, ef(t))
                            }, {
                                cache: e6(e.dateTime),
                                strategy: ew.variadic
                            }),
                            getPluralRules: ev(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return eu(Intl.PluralRules, ef(t))
                            }, {
                                cache: e6(e.pluralRules),
                                strategy: ew.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return em(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, _.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, _.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new e0(e, t = Z({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(ek[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && ej(t.style) || (3 === t.type || 4 === t.type) && eF(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, _.formats = {
                number: {
                    integer: {
                        maximumFractionDigits: 0
                    },
                    currency: {
                        style: "currency"
                    },
                    percent: {
                        style: "percent"
                    }
                },
                date: {
                    short: {
                        month: "numeric",
                        day: "numeric",
                        year: "2-digit"
                    },
                    medium: {
                        month: "short",
                        day: "numeric",
                        year: "numeric"
                    },
                    long: {
                        month: "long",
                        day: "numeric",
                        year: "numeric"
                    },
                    full: {
                        weekday: "long",
                        month: "long",
                        day: "numeric",
                        year: "numeric"
                    }
                },
                time: {
                    short: {
                        hour: "numeric",
                        minute: "numeric"
                    },
                    medium: {
                        hour: "numeric",
                        minute: "numeric",
                        second: "numeric"
                    },
                    long: {
                        hour: "numeric",
                        minute: "numeric",
                        second: "numeric",
                        timeZoneName: "short"
                    },
                    full: {
                        hour: "numeric",
                        minute: "numeric",
                        second: "numeric",
                        timeZoneName: "short"
                    }
                }
            }, _);

            function e8() {
                for (var e, t, n, r, i, o = arguments.length, a = Array(o), s = 0; s < o; s++) a[s] = arguments[s];
                var l = ee(a, 4),
                    u = (l[0], l[1]),
                    c = l[2],
                    d = l[3];
                if (Array.isArray(u)) throw new eA(eT.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === u ? "undefined" : ei(u))) throw new eA(eT.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof u) {
                    var f = c || /'[{}<#|']/.test(u) ? void 0 : u;
                    if (f) return f
                }
                var h = d.cache,
                    p = d.formats,
                    m = d.formatters,
                    v = d.globalFormats,
                    g = d.locale,
                    y = d.timeZone;
                m.getMessageFormat || (m.getMessageFormat = ex(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new e7(t[0], t[1], t[2], Z({
                        formatters: m
                    }, t[3]))
                }, h.message));
                try {
                    i = m.getMessageFormat(u, g, (e = e7.formats.date, t = e7.formats.time, n = Z({}, null == v ? void 0 : v.dateTime, null == p ? void 0 : p.dateTime), r = {
                        date: Z({}, e, n),
                        time: Z({}, t, n),
                        number: Z({}, null == v ? void 0 : v.number, null == p ? void 0 : p.number)
                    }, y && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var a, s = Object.entries(t)[Symbol.iterator](); !(n = (a = s.next()).done); n = !0) {
                                var l = ee(a.value, 2),
                                    u = l[0],
                                    c = l[1];
                                t[u] = Z({
                                    timeZone: y
                                }, c)
                            }
                        } catch (e) {
                            i = !0, o = e
                        } finally {
                            try {
                                n || null == s.return || s.return()
                            } finally {
                                if (i) throw o
                            }
                        }
                    }), r), {
                        formatters: et(Z({}, m), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return m.getDateTimeFormat(e, et(Z({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : y
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new eA(eT.INVALID_MESSAGE, void 0)
                }
                var b = i.format(c);
                return (0, U.isValidElement)(b) || Array.isArray(b) || "string" == typeof b ? b : String(b)
            }

            function e9() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function te(e) {
                return e9(e.namespace, e.key)
            }

            function tt(e) {
                console.error(e)
            }

            function tn(e, t, n, r) {
                var i = e9(r, n);
                if (!t) throw Error(i);
                var o = t;
                return n.split(".").forEach(function(t) {
                    var n = o[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    o = n
                }), o
            }
            e8.raw = !0;
            var tr = (0, U.createContext)(void 0);

            function ti(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    o = e.messages,
                    a = e.now,
                    s = e.onError,
                    l = e.timeZone,
                    u = (0, U.useContext)(tr),
                    c = (0, U.useMemo)(function() {
                        return (null == u ? void 0 : u.cache) || {
                            dateTime: {},
                            number: {},
                            message: {},
                            relativeTime: {},
                            pluralRules: {},
                            list: {},
                            displayNames: {}
                        }
                    }, [i, null == u ? void 0 : u.cache]),
                    d = (0, U.useMemo)(function() {
                        return (null == u ? void 0 : u.formatters) || {
                            getDateTimeFormat: e_(Intl.DateTimeFormat, c.dateTime),
                            getNumberFormat: e_(Intl.NumberFormat, c.number),
                            getPluralRules: e_(Intl.PluralRules, c.pluralRules),
                            getRelativeTimeFormat: e_(Intl.RelativeTimeFormat, c.relativeTime),
                            getListFormat: e_(Intl.ListFormat, c.list),
                            getDisplayNames: e_(Intl.DisplayNames, c.displayNames)
                        }
                    }, [c, null == u ? void 0 : u.formatters]),
                    f = (0, U.useMemo)(function() {
                        var e, t, f, h, p;
                        return et(Z({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == u ? void 0 : u.formats : n,
                            getMessageFallback: r || (null == u ? void 0 : u.getMessageFallback),
                            messages: void 0 === o ? null == u ? void 0 : u.messages : o,
                            now: a || (null == u ? void 0 : u.now),
                            onError: s || (null == u ? void 0 : u.onError),
                            timeZone: l || (null == u ? void 0 : u.timeZone)
                        }).formats, f = e.getMessageFallback, h = e.messages, p = e.onError, et(Z({}, eP(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: h || void 0,
                            onError: p || tt,
                            getMessageFallback: f || te
                        }))), {
                            formatters: d,
                            cache: c
                        })
                    }, [c, n, d, r, i, o, a, s, u, l]);
                return (0, B.jsx)(tr.Provider, {
                    value: f,
                    children: t
                })
            }

            function to() {
                var e = (0, U.useContext)(tr);
                if (!e) throw Error(void 0);
                return e
            }
            var ta = !1,
                ts = "u" < typeof window,
                tl = window.Roblox["core-lib"].index;
            ef(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(ef(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var tu = ef(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(ef(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                tc = ef(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(ef(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            ef(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(ef(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var td = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                tf = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                th = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                tp = function(e) {
                    return e >= "0" && e <= "9"
                },
                tm = /^[0-9a-f]{4}$/i,
                tv = ["number", "date", "time"],
                tg = ["plural", "selectordinal"],
                ty = function() {
                    function e(t) {
                        es(this, e), K(this, "source", void 0), K(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return em(e, [{
                        key: "parse",
                        value: function() {
                            var e = this.pattern();
                            return null != e && this.position === this.source.length ? e : null
                        }
                    }, {
                        key: "peek",
                        value: function() {
                            return this.source.charAt(this.position)
                        }
                    }, {
                        key: "consume",
                        value: function(e) {
                            return !!this.source.startsWith(e, this.position) && (this.position += e.length, !0)
                        }
                    }, {
                        key: "whitespace",
                        value: function() {
                            for (var e, t = this.position; e = this.peek(), " 	\n\r".includes(e) && "" !== e;) this.position += 1;
                            return this.source.slice(t, this.position)
                        }
                    }, {
                        key: "textChar",
                        value: function() {
                            var e = this.peek();
                            if ("\\" === e) {
                                var t = this.source.charAt(this.position + 1);
                                if ("\\" === t || "{" === t || "}" === t) return this.position += 2, t;
                                if ("#" === t) return this.position += 2, "\\#";
                                var n = "u" === t ? this.source.slice(this.position + 2, this.position + 6) : "",
                                    r = tm.test(n) ? tf(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return th(e) ? (this.position += 1, e) : null
                        }
                    }, {
                        key: "chars",
                        value: function() {
                            for (var e = "", t = this.textChar(); null != t; t = this.textChar()) e += t;
                            return e
                        }
                    }, {
                        key: "number",
                        value: function() {
                            var e = this.position;
                            if ("0" === this.peek()) this.position += 1;
                            else
                                for (; tp(this.peek());) this.position += 1;
                            return this.position === e ? null : this.source.slice(e, this.position)
                        }
                    }, {
                        key: "options",
                        value: function() {
                            for (var e = [];;) {
                                var t = this.position;
                                this.whitespace();
                                var n = this.position,
                                    r = "";
                                if (this.consume("=")) {
                                    var i = this.number();
                                    null == i ? this.position = n : r = "=".concat(i)
                                }
                                if ("" === r && (r = this.chars()), "" === r) return this.position = t, 0 === e.length ? null : e;
                                if (this.whitespace(), !this.consume("{")) return null;
                                this.whitespace();
                                var o = this.pattern();
                                if (this.whitespace(), null == o || !this.consume("}")) return null;
                                e.push({
                                    selector: r,
                                    elements: o
                                })
                            }
                        }
                    }, {
                        key: "format",
                        value: function(e) {
                            var t, n = this,
                                r = tv.find(function(e) {
                                    return n.consume(e)
                                });
                            if (null != r) {
                                if (this.whitespace(), !this.consume(",")) return {
                                    type: "argument",
                                    id: e,
                                    format: r
                                };
                                this.whitespace();
                                var i = this.chars();
                                return "" === i ? null : {
                                    type: "argument",
                                    id: e,
                                    format: "".concat(r, ", ").concat(i)
                                }
                            }
                            var o = tg.find(function(e) {
                                    return n.consume(e)
                                }),
                                a = null != o ? o : this.consume("select") ? "select" : null;
                            if (null == a || (this.whitespace(), !this.consume(","))) return null;
                            if (this.whitespace(), "select" !== a && this.consume("offset:")) {
                                this.whitespace();
                                var s = this.number();
                                if (null == s) return null;
                                t = s
                            }
                            var l = this.options();
                            return null == l ? null : {
                                type: "argument",
                                id: e,
                                format: a,
                                offset: t,
                                options: l
                            }
                        }
                    }, {
                        key: "argument",
                        value: function() {
                            if (this.consume("{"), this.whitespace(), tp(this.peek())) t = this.number();
                            else {
                                for (var e, t, n = this.position;
                                    "" !== (e = this.peek()) && !" 	\n\r,.+={}#".includes(e);) this.position += 1;
                                t = this.source.slice(n, this.position)
                            }
                            if (null == t || "" === t) return null;
                            this.whitespace();
                            var r = {
                                type: "argument",
                                id: t
                            };
                            return this.consume(",") && (this.whitespace(), r = this.format(t)), this.whitespace(), null != r && this.consume("}") ? r : null
                        }
                    }, {
                        key: "pattern",
                        value: function() {
                            for (var e = [];;) {
                                if ("{" === this.peek()) {
                                    var t = this.argument();
                                    if (null == t) return null;
                                    e.push(t);
                                    continue
                                }
                                for (var n = "";;) {
                                    var r = this.position,
                                        i = this.whitespace(),
                                        o = this.chars();
                                    if ("" === o) {
                                        this.position = r;
                                        break
                                    }
                                    n += i + o + this.whitespace()
                                }
                                if ("" === n && (n = this.whitespace()), "" === n) return e;
                                e.push({
                                    type: "text",
                                    value: n
                                })
                            }
                        }
                    }]), e
                }(),
                tb = function(e, t) {
                    var n = "",
                        r = !1,
                        i = !0,
                        o = !1,
                        a = void 0;
                    try {
                        for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                            var u = s.value;
                            "'" === u ? n += "''" : (("{}<".includes(u) || t && "#" === u) && (r || (n += "'", r = !0)), n += u)
                        }
                    } catch (e) {
                        o = !0, a = e
                    } finally {
                        try {
                            i || null == l.return || l.return()
                        } finally {
                            if (o) throw a
                        }
                    }
                    return r ? "".concat(n, "'") : n
                },
                tE = function(e, t) {
                    return (t ? e.flatMap(function(e) {
                        if ("text" !== e.type) return [e];
                        for (var t = [], n = "", r = -2, i = 0; i < e.value.length; i += 1) {
                            var o = e.value.charAt(i);
                            "#" === o && (0 === i || "\\" !== e.value[i - 1] && r !== i - 1) ? (r = i, "" !== n && t.push({
                                type: "text",
                                value: n
                            }), t.push({
                                type: "pound"
                            }), n = "") : n += o
                        }
                        return "" !== n && t.push({
                            type: "text",
                            value: n
                        }), t
                    }) : e).map(function(e) {
                        if ("text" === e.type) return tb(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = ee(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(tE(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                tS = function(e) {
                    var t = new ty(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? tb(e, !1) : tE(t, !1)
                },
                tw = function(e) {
                    return e.replaceAll(".", ":")
                },
                tA = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                tT = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = ee(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [tw(n), tS(r)]
                        ]
                    }))
                },
                tx = function(e) {
                    var t = tA(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [tw(e), Z({}, tT(null == i ? void 0 : i[e]), tT(null == n ? void 0 : n[e]), tT(null == r ? void 0 : r[e]))]
                    }))
                },
                t_ = function(e) {
                    var t, n, r = e.namespaces,
                        i = e.locale,
                        o = e.children,
                        a = r.join(","),
                        s = (0, U.useMemo)(function() {
                            return tx(r)
                        }, [a]);
                    return (0, B.jsx)(ti, {
                        locale: null != i ? i : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, tl.arrayIncludes)(tc, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if (ea(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = td.get(n)) ? e : n;
                                    if ((0, tl.arrayIncludes)(tu, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: s,
                        children: o
                    })
                },
                tP = function(e) {
                    if (!e.trim()) return null;
                    try {
                        return BigInt(e)
                    } catch (e) {
                        return null
                    }
                },
                tC = function(e) {
                    return e > 0 && e <= Number.MAX_SAFE_INTEGER ? e.toString() : null
                },
                tO = function(e) {
                    var t = tP(e);
                    return null == t ? null : tC(t)
                },
                tN = "blackbird",
                tR = function(e) {
                    var t, n, r, i, o = null != (t = e.userid) ? t : e.user,
                        a = null == o ? void 0 : null != (n = tO(o)) ? n : void 0;
                    if ("string" == typeof a) return {
                        isAuthenticated: !0,
                        id: a,
                        userName: null != (r = e.name) ? r : e.userName,
                        displayName: null != (i = e.displayname) ? i : e.userDisplayName,
                        isPremiumUser: "true" === e.ispremiumuser || "true" === e.userIsPremium,
                        membership: e.membership === tN || e.userMembership === tN ? tN : void 0,
                        isVerified: "true" === e.hasverifiedbadge || "true" === e.userHasVerifiedBadge,
                        isUnder13: "true" === e.isunder13 || "AgeUnder13" === e.userAgeBracket
                    }
                },
                tL = window.Roblox["core-scripts"].environmentUrls,
                tD = n.n(tL),
                tM = null != (P = tD().apiGatewayUrl) ? P : "URL_NOT_FOUND",
                tI = "".concat(tM, "/account-security-service"),
                tB = ((i = {})[i.UNKNOWN = 1] = "UNKNOWN", i[i.REQUEST_TYPE_WAS_INVALID = 2] = "REQUEST_TYPE_WAS_INVALID", i[i.PROMPT_ASSIGNMENT_WAS_NOT_UPDATED = 3] = "PROMPT_ASSIGNMENT_WAS_NOT_UPDATED", i[i.UNKNOWN_PROMPT_TYPE = 4] = "UNKNOWN_PROMPT_TYPE", i),
                tU = ((o = {}).TEXT_ONLY_BANNER = "DISPLAY_TYPE_TEXT_ONLY_BANNER", o),
                tH = ((a = {}).GLOBAL = "PAGE_RESTRICTION_GLOBAL", a.HOME_PAGE_ONLY = "PAGE_RESTRICTION_HOME_PAGE", a),
                tk = ((s = {}).CHANGE_PASSWORD__SUSPECTED_COMPROMISE = "PROMPT_TYPE_CHANGE_PASSWORD__SUSPECTED_COMPROMISE", s.CHANGE_PASSWORD__BREACHED_CREDENTIAL = "PROMPT_TYPE_CHANGE_PASSWORD__BREACHED_CREDENTIAL", s.AUTHENTICATOR_UPSELL = "PROMPT_TYPE_AUTHENTICATOR_UPSELL", s.ACCOUNT_RESTORES_POLICY_UPDATE = "PROMPT_TYPE_ACCOUNT_RESTORES_POLICY_UPDATE", s.ACCOUNT_RESTORES_POLICY_UPDATE_V2 = "PROMPT_TYPE_ACCOUNT_RESTORES_POLICY_UPDATE_V2", s.ACCOUNT_RESTORES_POLICY_UPDATE_V3 = "PROMPT_TYPE_ACCOUNT_RESTORES_POLICY_UPDATE_V3", s.ACCOUNT_RESTORES_POLICY_UPSELL = "PROMPT_TYPE_ACCOUNT_RESTORES_POLICY_UPSELL", s.BROADER_AUTHENTICATOR_UPSELL = "PROMPT_TYPE_BROADER_AUTHENTICATOR_UPSELL", s.EMAIL_2SV_UPSELL = "PROMPT_TYPE_EMAIL_2SV_UPSELL", s),
                tj = {
                    withCredentials: !0,
                    url: "".concat(tI, "/v1/prompt-assignments"),
                    timeout: 1e4
                },
                tF = ((l = {}).DISMISS_PROMPT = "DISMISS_PROMPT", l.DISABLE_PROMPT = "DISABLE_PROMPT", l),
                tV = {
                    withCredentials: !0,
                    url: "".concat(tI, "/v1/prompt-assignments"),
                    timeout: 1e4
                },
                tW = function() {
                    for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, i = "";
                        if ("string" == typeof t || "number" == typeof t) i += t;
                        else if ("object" == (void 0 === t ? "undefined" : ei(t)))
                            if (Array.isArray(t)) {
                                var o = t.length;
                                for (n = 0; n < o; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                            } else
                                for (r in t) t[r] && (i && (i += " "), i += r);
                        return i
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                tG = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                tY = function(e) {
                    var t = e.className;
                    return H().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: tW("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                tz = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                tX = H().forwardRef(function(e, t) {
                    var n = eO([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.name,
                        a = r.size,
                        s = r.className,
                        l = (r.children, eP(r, ["name", "size", "className", "children"])),
                        u = ee(i, 1)[0];
                    return H().createElement("span", Z({
                        ref: u,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: tW("grow-0 shrink-0 basis-auto icon", o, tz[void 0 === a ? "Medium" : a], s)
                    }, l))
                });
            tX.displayName = "Icon";
            var tK = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                tZ = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                tq = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        o = eP(e, ["variant", "size", "isCircular", "className"]);
                    return H().createElement("button", Z({
                        type: "button",
                        className: tW("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", tG, tZ[t], tK[n], r && "radius-circle", i)
                    }, o), H().createElement(tY, null), H().createElement(tX, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function tJ(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function t$(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function tQ() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = t$(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : t$(t[e], null)
                        }
                    }
                }
            }

            function t0() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return U.useCallback(tQ.apply(void 0, ef(t)), t)
            }

            function t1() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var i = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                i = n.scopeName;
                            return Z({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return U.useMemo(function() {
                            return K({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var t2 = (null == (C = globalThis) ? void 0 : C.document) ? U.useLayoutEffect : function() {},
                t3 = U[" useId ".trim().toString()] || function() {},
                t4 = 0;

            function t5(e) {
                var t = ee(U.useState(t3()), 2),
                    n = t[0],
                    r = t[1];
                return t2(function() {
                    e || r(function(e) {
                        return null != e ? e : String(t4++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function t6(e) {
                var t = U.useRef(e);
                return U.useEffect(function() {
                    t.current = e
                }), U.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(ef(r)))
                    }
                }, [])
            }
            var t7 = window.RadixUI["react-dismissable-layer"],
                t8 = window.RadixUI["react-focus-scope"];

            function t9(e) {
                var t, n, r = (t = e, (n = U.forwardRef(function(e, t) {
                        var n = e.children,
                            r = eP(e, ["children"]);
                        if (U.isValidElement(n)) {
                            var i, o, a, s, l, u = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                c = function(e, t) {
                                    var n = Z({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            o = t[r];
                                        /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            o.apply(void 0, ef(t)), i.apply(void 0, ef(t))
                                        } : i && (n[r] = i) : "style" === r ? n[r] = Z({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                    }(r);
                                    return Z({}, e, n)
                                }(r, n.props);
                            return n.type !== U.Fragment && (c.ref = t ? tQ(t, u) : u), U.cloneElement(n, c)
                        }
                        return U.Children.count(n) > 1 ? U.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = U.forwardRef(function(e, t) {
                        var n = e.children,
                            i = eP(e, ["children"]),
                            o = U.Children.toArray(n),
                            a = o.find(nt);
                        if (a) {
                            var s = a.props.children,
                                l = o.map(function(e) {
                                    return e !== a ? e : U.Children.count(s) > 1 ? U.Children.only(null) : U.isValidElement(s) ? s.props.children : null
                                });
                            return (0, B.jsx)(r, et(Z({}, i), {
                                ref: t,
                                children: U.isValidElement(s) ? U.cloneElement(s, void 0, l) : null
                            }))
                        }
                        return (0, B.jsx)(r, et(Z({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            var ne = Symbol("radix.slottable");

            function nt(e) {
                return U.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === ne
            }
            var nn = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = t9("Primitive.".concat(t)),
                        r = U.forwardRef(function(e, r) {
                            var i = e.asChild,
                                o = eP(e, ["asChild"]),
                                a = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, B.jsx)(a, et(Z({}, o), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), et(Z({}, e), K({}, t, r))
                }, {}),
                nr = U.forwardRef(function(e, t) {
                    var n, r, i = e.container,
                        o = eP(e, ["container"]),
                        a = ee(U.useState(!1), 2),
                        s = a[0],
                        l = a[1];
                    t2(function() {
                        return l(!0)
                    }, []);
                    var u = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return u ? j().createPortal((0, B.jsx)(nn.div, et(Z({}, o), {
                        ref: t
                    })), u) : null
                });
            nr.displayName = "Portal";
            var ni = function(e) {
                var t, n, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y = e.present,
                    b = e.children,
                    E = (t = y, o = (i = ee(U.useState(), 2))[0], a = i[1], s = U.useRef({}), l = U.useRef(t), u = U.useRef("none"), d = (c = ee((n = t ? "mounted" : "unmounted", r = {
                        mounted: {
                            UNMOUNT: "unmounted",
                            ANIMATION_OUT: "unmountSuspended"
                        },
                        unmountSuspended: {
                            MOUNT: "mounted",
                            ANIMATION_END: "unmounted"
                        },
                        unmounted: {
                            MOUNT: "mounted"
                        }
                    }, U.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = c[1], U.useEffect(function() {
                        var e = no(s.current);
                        u.current = "mounted" === d ? e : "none"
                    }, [d]), t2(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = u.current,
                                i = no(e);
                            t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                        }
                    }, [t, f]), t2(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = no(s.current).includes(e.animationName);
                                    if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (u.current = no(s.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [o, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: U.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    S = "function" == typeof b ? b({
                        present: E.isPresent
                    }) : U.Children.only(b),
                    w = t0(E.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = S).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
                return "function" == typeof b || E.isPresent ? U.cloneElement(S, {
                    ref: w
                }) : null
            };

            function no(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            ni.displayName = "Presence";
            var na = window.RadixUI["react-focus-guards"],
                ns = function() {
                    return (ns = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function nl(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var nu = "right-scroll-bar-position",
                nc = "width-before-scroll-bar";

            function nd(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var nf = "u" > typeof window ? U.useLayoutEffect : U.useEffect,
                nh = new WeakMap,
                np = (void 0 === u && (u = {}), (void 0 === c && (c = function(e) {
                    return e
                }), d = [], f = !1, h = {
                    read: function() {
                        if (f) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return d.length ? d[d.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = c(e, f);
                        return d.push(t),
                            function() {
                                d = d.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (f = !0; d.length;) {
                            var t = d;
                            d = [], t.forEach(e)
                        }
                        d = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return d
                            }
                        }
                    },
                    assignMedium: function(e) {
                        f = !0;
                        var t = [];
                        if (d.length) {
                            var n = d;
                            d = [], n.forEach(e), t = d
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), d = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), d
                            }
                        }
                    }
                }).options = ns({
                    async: !0,
                    ssr: !1
                }, u), h),
                nm = function() {},
                nv = U.forwardRef(function(e, t) {
                    var n, r, i, o, a = U.useRef(null),
                        s = U.useState({
                            onScrollCapture: nm,
                            onWheelCapture: nm,
                            onTouchMoveCapture: nm
                        }),
                        l = s[0],
                        u = s[1],
                        c = e.forwardProps,
                        d = e.children,
                        f = e.className,
                        h = e.removeScrollBar,
                        p = e.enabled,
                        m = e.shards,
                        v = e.sideCar,
                        g = e.noRelative,
                        y = e.noIsolation,
                        b = e.inert,
                        E = e.allowPinchZoom,
                        S = e.as,
                        w = e.gapMode,
                        A = nl(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        T = (n = [a, t], r = function(e) {
                            return n.forEach(function(t) {
                                return nd(t, e)
                            })
                        }, (i = (0, U.useState)(function() {
                            return {
                                value: null,
                                callback: r,
                                facade: {
                                    get current() {
                                        return i.value
                                    },
                                    set current(value) {
                                        var e = i.value;
                                        e !== value && (i.value = value, i.callback(value, e))
                                    }
                                }
                            }
                        })[0]).callback = r, o = i.facade, nf(function() {
                            var e = nh.get(o);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = o.current;
                                t.forEach(function(e) {
                                    r.has(e) || nd(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || nd(e, i)
                                })
                            }
                            nh.set(o, n)
                        }, [n]), o),
                        x = ns(ns({}, A), l);
                    return U.createElement(U.Fragment, null, p && U.createElement(v, {
                        sideCar: np,
                        removeScrollBar: h,
                        shards: m,
                        noRelative: g,
                        noIsolation: y,
                        inert: b,
                        setCallbacks: u,
                        allowPinchZoom: !!E,
                        lockRef: a,
                        gapMode: w
                    }), c ? U.cloneElement(U.Children.only(d), ns(ns({}, x), {
                        ref: T
                    })) : U.createElement(void 0 === S ? "div" : S, ns({}, x, {
                        className: f,
                        ref: T
                    }), d))
                });
            nv.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, nv.classNames = {
                fullWidth: nc,
                zeroRight: nu
            };
            var ng = function(e) {
                var t = e.sideCar,
                    n = nl(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return U.createElement(r, ns({}, n))
            };
            ng.isSideCarExport = !0;
            var ny = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = O || n.nc;
                                    return t && e.setAttribute("nonce", t), e
                                }())) {
                                var i, o;
                                (i = t).styleSheet ? i.styleSheet.cssText = r : i.appendChild(document.createTextNode(r)), o = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(o)
                            }
                            e++
                        },
                        remove: function() {
                            --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                        }
                    }
                },
                nb = function() {
                    var e = ny();
                    return function(t, n) {
                        U.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                nE = function() {
                    var e = nb();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                nS = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                nw = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                nA = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [nw(n), nw(r), nw(i)]
                },
                nT = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return nS;
                    var t = nA(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                nx = nE(),
                n_ = "data-scroll-locked",
                nP = function(e, t, n, r) {
                    var i = e.left,
                        o = e.top,
                        a = e.right,
                        s = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(s, "px ").concat(r, ";\n  }\n  body[").concat(n_, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(o, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(s, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(s, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(nu, " {\n    right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(nc, " {\n    margin-right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(nu, " .").concat(nu, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(nc, " .").concat(nc, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(n_, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(s, "px;\n  }\n")
                },
                nC = function() {
                    var e = parseInt(document.body.getAttribute(n_) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                nO = function() {
                    U.useEffect(function() {
                        return document.body.setAttribute(n_, (nC() + 1).toString()),
                            function() {
                                var e = nC() - 1;
                                e <= 0 ? document.body.removeAttribute(n_) : document.body.setAttribute(n_, e.toString())
                            }
                    }, [])
                },
                nN = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    nO();
                    var o = U.useMemo(function() {
                        return nT(i)
                    }, [i]);
                    return U.createElement(nx, {
                        styles: nP(o, !t, i, n ? "" : "!important")
                    })
                },
                nR = !1;
            if ("u" > typeof window) try {
                var nL = Object.defineProperty({}, "passive", {
                    get: function() {
                        return nR = !0, !0
                    }
                });
                window.addEventListener("test", nL, nL), window.removeEventListener("test", nL, nL)
            } catch (e) {
                nR = !1
            }
            var nD = !!nR && {
                    passive: !1
                },
                nM = function(e, t) {
                    if (!ea(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                nI = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && ea(r, ShadowRoot) && (r = r.host), nB(e, r)) {
                            var i = nU(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                nB = function(e, t) {
                    return "v" === e ? nM(t, "overflowY") : nM(t, "overflowX")
                },
                nU = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                nH = function(e, t, n, r, i) {
                    var o, a = (o = window.getComputedStyle(t).direction, "h" === e && "rtl" === o ? -1 : 1),
                        s = a * r,
                        l = n.target,
                        u = t.contains(l),
                        c = !1,
                        d = s > 0,
                        f = 0,
                        h = 0;
                    do {
                        if (!l) break;
                        var p = nU(e, l),
                            m = p[0],
                            v = p[1] - p[2] - a * m;
                        (m || v) && nB(e, l) && (f += v, h += m);
                        var g = l.parentNode;
                        l = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
                    } while (!u && l !== document.body || u && (t.contains(l) || t === l));
                    return d && (i && 1 > Math.abs(f) || !i && s > f) ? c = !0 : !d && (i && 1 > Math.abs(h) || !i && -s > h) && (c = !0), c
                },
                nk = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                nj = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                nF = function(e) {
                    return e && "current" in e ? e.current : e
                },
                nV = 0,
                nW = [],
                nG = (p = function(e) {
                    var t = U.useRef([]),
                        n = U.useRef([0, 0]),
                        r = U.useRef(),
                        i = U.useState(nV++)[0],
                        o = U.useState(nE)[0],
                        a = U.useRef(e);
                    U.useEffect(function() {
                        a.current = e
                    }, [e]), U.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(i));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, i = 0, o = t.length; i < o; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(nF), !0).filter(Boolean);
                            return t.forEach(function(e) {
                                    return e.classList.add("allow-interactivity-".concat(i))
                                }),
                                function() {
                                    document.body.classList.remove("block-interactivity-".concat(i)), t.forEach(function(e) {
                                        return e.classList.remove("allow-interactivity-".concat(i))
                                    })
                                }
                        }
                    }, [e.inert, e.lockRef.current, e.shards]);
                    var s = U.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                            var i, o = nk(e),
                                s = n.current,
                                l = "deltaX" in e ? e.deltaX : s[0] - o[0],
                                u = "deltaY" in e ? e.deltaY : s[1] - o[1],
                                c = e.target,
                                d = Math.abs(l) > Math.abs(u) ? "h" : "v";
                            if ("touches" in e && "h" === d && "range" === c.type) return !1;
                            var f = nI(d, c);
                            if (!f) return !0;
                            if (f ? i = d : (i = "v" === d ? "h" : "v", f = nI(d, c)), !f) return !1;
                            if (!r.current && "changedTouches" in e && (l || u) && (r.current = i), !i) return !0;
                            var h = r.current || i;
                            return nH(h, t, e, "h" === h ? l : u, !0)
                        }, []),
                        l = U.useCallback(function(e) {
                            if (nW.length && nW[nW.length - 1] === o) {
                                var n = "deltaY" in e ? nj(e) : nk(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var i = (a.current.shards || []).map(nF).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (i.length > 0 ? s(e, i[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        u = U.useCallback(function(e, n, r, i) {
                            var o = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;) ea(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(o), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== o
                                })
                            }, 1)
                        }, []),
                        c = U.useCallback(function(e) {
                            n.current = nk(e), r.current = void 0
                        }, []),
                        d = U.useCallback(function(t) {
                            u(t.type, nj(t), t.target, s(t, e.lockRef.current))
                        }, []),
                        f = U.useCallback(function(t) {
                            u(t.type, nk(t), t.target, s(t, e.lockRef.current))
                        }, []);
                    U.useEffect(function() {
                        return nW.push(o), e.setCallbacks({
                                onScrollCapture: d,
                                onWheelCapture: d,
                                onTouchMoveCapture: f
                            }), document.addEventListener("wheel", l, nD), document.addEventListener("touchmove", l, nD), document.addEventListener("touchstart", c, nD),
                            function() {
                                nW = nW.filter(function(e) {
                                    return e !== o
                                }), document.removeEventListener("wheel", l, nD), document.removeEventListener("touchmove", l, nD), document.removeEventListener("touchstart", c, nD)
                            }
                    }, []);
                    var h = e.removeScrollBar,
                        p = e.inert;
                    return U.createElement(U.Fragment, null, p ? U.createElement(o, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, h ? U.createElement(nN, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, np.useMedium(p), ng),
                nY = U.forwardRef(function(e, t) {
                    return U.createElement(nv, ns({}, e, {
                        ref: t,
                        sideCar: nG
                    }))
                });
            nY.classNames = nv.classNames;
            var nz = new WeakMap,
                nX = new WeakMap,
                nK = {},
                nZ = 0,
                nq = function(e) {
                    return e && (e.host || nq(e.parentNode))
                },
                nJ = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = nq(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    nK[n] || (nK[n] = new WeakMap);
                    var o = nK[n],
                        a = [],
                        s = new Set,
                        l = new Set(i),
                        u = function(e) {
                            !e || s.has(e) || (s.add(e), u(e.parentNode))
                        };
                    i.forEach(u);
                    var c = function(e) {
                        !e || l.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (s.has(e)) c(e);
                            else try {
                                var t = e.getAttribute(r),
                                    i = null !== t && "false" !== t,
                                    l = (nz.get(e) || 0) + 1,
                                    u = (o.get(e) || 0) + 1;
                                nz.set(e, l), o.set(e, u), a.push(e), 1 === l && i && nX.set(e, !0), 1 === u && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return c(t), s.clear(), nZ++,
                        function() {
                            a.forEach(function(e) {
                                var t = nz.get(e) - 1,
                                    i = o.get(e) - 1;
                                nz.set(e, t), o.set(e, i), t || (nX.has(e) || e.removeAttribute(r), nX.delete(e)), i || e.removeAttribute(n)
                            }), --nZ || (nz = new WeakMap, nz = new WeakMap, nX = new WeakMap, nK = {})
                        }
                },
                n$ = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), nJ(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                nQ = "Dialog",
                n0 = ee(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return U.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return U.useMemo(function() {
                                    return K({}, "__scope".concat(e), et(Z({}, n), K({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var i = U.createContext(r),
                            o = n.length;
                        n = ef(n).concat([r]);
                        var a = function(t) {
                            var n, r = t.scope,
                                a = t.children,
                                s = eP(t, ["scope", "children"]),
                                l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                                u = U.useMemo(function() {
                                    return s
                                }, Object.values(s));
                            return (0, B.jsx)(l.Provider, {
                                value: u,
                                children: a
                            })
                        };
                        return a.displayName = t + "Provider", [a, function(n, a) {
                            var s, l = (null == a || null == (s = a[e]) ? void 0 : s[o]) || i,
                                u = U.useContext(l);
                            if (u) return u;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, t1.apply(void 0, [r].concat(ef(t)))]
                }(nQ), 2),
                n1 = n0[0];
            n0[1];
            var n2 = ee(n1(nQ), 2),
                n3 = n2[0],
                n4 = n2[1],
                n5 = function(e) {
                    var t, n, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y = e.__scopeDialog,
                        b = e.children,
                        E = e.open,
                        S = e.defaultOpen,
                        w = e.onOpenChange,
                        A = e.modal,
                        T = U.useRef(null),
                        x = U.useRef(null),
                        _ = ee((u = (l = {
                            prop: E,
                            defaultProp: S,
                            onChange: w
                        }).prop, h = (f = ee((n = (t = {
                            defaultProp: l.defaultProp,
                            onChange: d = void 0 === (c = l.onChange) ? function() {} : c
                        }).defaultProp, r = t.onChange, o = ee(i = U.useState(n), 1)[0], a = U.useRef(o), s = t6(r), U.useEffect(function() {
                            a.current !== o && (s(o), a.current = o)
                        }, [o, a, s]), i), 2))[0], p = f[1], v = (m = void 0 !== u) ? u : h, g = t6(d), [v, U.useCallback(function(e) {
                            if (m) {
                                var t = "function" == typeof e ? e(u) : e;
                                t !== u && g(t)
                            } else p(e)
                        }, [m, u, p, g])]), 2),
                        P = _[0],
                        C = _[1];
                    return (0, B.jsx)(n3, {
                        scope: y,
                        triggerRef: T,
                        contentRef: x,
                        contentId: t5(),
                        titleId: t5(),
                        descriptionId: t5(),
                        open: void 0 !== P && P,
                        onOpenChange: C,
                        onOpenToggle: U.useCallback(function() {
                            return C(function(e) {
                                return !e
                            })
                        }, [C]),
                        modal: void 0 === A || A,
                        children: b
                    })
                };
            n5.displayName = nQ;
            var n6 = "DialogTrigger";
            U.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = eP(e, ["__scopeDialog"]),
                    i = n4(n6, n),
                    o = t0(t, i.triggerRef);
                return (0, B.jsx)(nn.button, et(Z({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": rv(i.open)
                }, r), {
                    ref: o,
                    onClick: tJ(e.onClick, i.onOpenToggle)
                }))
            }).displayName = n6;
            var n7 = "DialogPortal",
                n8 = ee(n1(n7, {
                    forceMount: void 0
                }), 2),
                n9 = n8[0],
                re = n8[1],
                rt = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = n4(n7, t);
                    return (0, B.jsx)(n9, {
                        scope: t,
                        forceMount: n,
                        children: U.Children.map(r, function(e) {
                            return (0, B.jsx)(ni, {
                                present: n || o.open,
                                children: (0, B.jsx)(nr, {
                                    asChild: !0,
                                    container: i,
                                    children: e
                                })
                            })
                        })
                    })
                };
            rt.displayName = n7;
            var rn = "DialogOverlay",
                rr = U.forwardRef(function(e, t) {
                    var n = re(rn, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = eP(e, ["forceMount"]),
                        a = n4(rn, e.__scopeDialog);
                    return a.modal ? (0, B.jsx)(ni, {
                        present: i || a.open,
                        children: (0, B.jsx)(ro, et(Z({}, o), {
                            ref: t
                        }))
                    }) : null
                });
            rr.displayName = rn;
            var ri = t9("DialogOverlay.RemoveScroll"),
                ro = U.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = eP(e, ["__scopeDialog"]),
                        i = n4(rn, n);
                    return (0, B.jsx)(nY, {
                        as: ri,
                        allowPinchZoom: !0,
                        shards: [i.contentRef],
                        children: (0, B.jsx)(nn.div, et(Z({
                            "data-state": rv(i.open)
                        }, r), {
                            ref: t,
                            style: Z({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                ra = "DialogContent",
                rs = U.forwardRef(function(e, t) {
                    var n = re(ra, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = eP(e, ["forceMount"]),
                        a = n4(ra, e.__scopeDialog);
                    return (0, B.jsx)(ni, {
                        present: i || a.open,
                        children: a.modal ? (0, B.jsx)(rl, et(Z({}, o), {
                            ref: t
                        })) : (0, B.jsx)(ru, et(Z({}, o), {
                            ref: t
                        }))
                    })
                });
            rs.displayName = ra;
            var rl = U.forwardRef(function(e, t) {
                    var n = n4(ra, e.__scopeDialog),
                        r = U.useRef(null),
                        i = t0(t, n.contentRef, r);
                    return U.useEffect(function() {
                        var e = r.current;
                        if (e) return n$(e)
                    }, []), (0, B.jsx)(rc, et(Z({}, e), {
                        ref: i,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: tJ(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: tJ(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: tJ(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                ru = U.forwardRef(function(e, t) {
                    var n = n4(ra, e.__scopeDialog),
                        r = U.useRef(!1),
                        i = U.useRef(!1);
                    return (0, B.jsx)(rc, et(Z({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var o, a;
                            null == (o = e.onCloseAutoFocus) || o.call(e, t), t.defaultPrevented || (r.current || null == (a = n.triggerRef.current) || a.focus(), t.preventDefault()), r.current = !1, i.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (o = e.onInteractOutside) || o.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                            var o, a, s = t.target;
                            (null == (a = n.triggerRef.current) ? void 0 : a.contains(s)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                        }
                    }))
                }),
                rc = U.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        o = e.onCloseAutoFocus,
                        a = eP(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        s = n4(ra, n),
                        l = U.useRef(null),
                        u = t0(t, l);
                    return (0, na.useFocusGuards)(), (0, B.jsxs)(B.Fragment, {
                        children: [(0, B.jsx)(t8.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: i,
                            onUnmountAutoFocus: o,
                            children: (0, B.jsx)(t7.DismissableLayer, et(Z({
                                role: "dialog",
                                id: s.contentId,
                                "aria-describedby": s.descriptionId,
                                "aria-labelledby": s.titleId,
                                "data-state": rv(s.open)
                            }, a), {
                                ref: u,
                                onDismiss: function() {
                                    return s.onOpenChange(!1)
                                }
                            }))
                        }), (0, B.jsxs)(B.Fragment, {
                            children: [(0, B.jsx)(rE, {
                                titleId: s.titleId
                            }), (0, B.jsx)(rS, {
                                contentRef: l,
                                descriptionId: s.descriptionId
                            })]
                        })]
                    })
                }),
                rd = "DialogTitle",
                rf = U.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = eP(e, ["__scopeDialog"]),
                        i = n4(rd, n);
                    return (0, B.jsx)(nn.h2, et(Z({
                        id: i.titleId
                    }, r), {
                        ref: t
                    }))
                });
            rf.displayName = rd;
            var rh = "DialogDescription";
            U.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = eP(e, ["__scopeDialog"]),
                    i = n4(rh, n);
                return (0, B.jsx)(nn.p, et(Z({
                    id: i.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = rh;
            var rp = "DialogClose",
                rm = U.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = eP(e, ["__scopeDialog"]),
                        i = n4(rp, n);
                    return (0, B.jsx)(nn.button, et(Z({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: tJ(e.onClick, function() {
                            return i.onOpenChange(!1)
                        })
                    }))
                });

            function rv(e) {
                return e ? "open" : "closed"
            }
            rm.displayName = rp;
            var rg = "DialogTitleWarning",
                ry = ee((m = {
                    contentName: ra,
                    titleName: rd,
                    docsSlug: "dialog"
                }, v = U.createContext(m), (g = function(e) {
                    var t = e.children,
                        n = eP(e, ["children"]),
                        r = U.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, B.jsx)(v.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = rg + "Provider", [g, function(e) {
                    var t = U.useContext(v);
                    if (t) return t;
                    if (void 0 !== m) return m;
                    throw Error("`".concat(e, "` must be used within `").concat(rg, "`"))
                }]), 2),
                rb = (ry[0], ry[1]),
                rE = function(e) {
                    var t = e.titleId,
                        n = rb(rg),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return U.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                rS = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = rb("DialogDescriptionWarning"),
                        i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return U.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(i))
                    }, [i, t, n]), null
                },
                rw = Symbol("radix.slottable");

            function rA(e) {
                return U.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === rw
            }
            var rT = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, i, o, a, s = (n = i = "Primitive.".concat(t), (r = U.forwardRef(function(e, t) {
                            var n = e.children,
                                r = eP(e, ["children"]);
                            if (U.isValidElement(n)) {
                                var i, o, a, s, l, u = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                    c = function(e, t) {
                                        var n = Z({}, t);
                                        for (var r in t) ! function(r) {
                                            var i = e[r],
                                                o = t[r];
                                            /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = o.apply(void 0, ef(t));
                                                return i.apply(void 0, ef(t)), r
                                            } : i && (n[r] = i) : "style" === r ? n[r] = Z({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                        }(r);
                                        return Z({}, e, n)
                                    }(r, n.props);
                                return n.type !== U.Fragment && (c.ref = t ? tQ(t, u) : u), U.cloneElement(n, c)
                            }
                            return U.Children.count(n) > 1 ? U.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), o = r, (a = U.forwardRef(function(e, t) {
                            var n = e.children,
                                r = eP(e, ["children"]),
                                i = U.Children.toArray(n),
                                a = i.find(rA);
                            if (a) {
                                var s = a.props.children,
                                    l = i.map(function(e) {
                                        return e !== a ? e : U.Children.count(s) > 1 ? U.Children.only(null) : U.isValidElement(s) ? s.props.children : null
                                    });
                                return (0, B.jsx)(o, et(Z({}, r), {
                                    ref: t,
                                    children: U.isValidElement(s) ? U.cloneElement(s, void 0, l) : null
                                }))
                            }
                            return (0, B.jsx)(o, et(Z({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(i, ".Slot"), a),
                        l = U.forwardRef(function(e, n) {
                            var r = e.asChild,
                                i = eP(e, ["asChild"]),
                                o = r ? s : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, B.jsx)(o, et(Z({}, i), {
                                ref: n
                            }))
                        });
                    return l.displayName = "Primitive.".concat(t), et(Z({}, e), K({}, t, l))
                }, {}),
                rx = Object.freeze({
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
                r_ = U.forwardRef(function(e, t) {
                    return (0, B.jsx)(rT.span, et(Z({}, e), {
                        ref: t,
                        style: Z({}, rx, e.style)
                    }))
                });
            r_.displayName = "VisuallyHidden";
            var rP = (0, U.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                rC = function() {
                    var e = (0, U.useContext)(rP);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                rO = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                rN = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                rR = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                rL = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        i = e.size,
                        o = e.type,
                        a = void 0 === o ? "Default" : o,
                        s = e.isModal,
                        l = e.hasCloseAffordance,
                        u = e.closeLabel,
                        c = e.hasMarginTop,
                        d = void 0 === c || c,
                        f = e.hasMarginBottom,
                        h = void 0 === f || f,
                        p = e.hasDescription,
                        m = void 0 !== p && p,
                        v = e.experimentalDisablePointerEventsStylingOnBody,
                        g = void 0 !== v && v,
                        y = (0, U.useMemo)(function() {
                            return {
                                size: i,
                                isModal: s,
                                type: a,
                                hasCloseAffordance: l,
                                closeLabel: u,
                                hasMarginTop: d,
                                hasMarginBottom: h,
                                hasDescription: m
                            }
                        }, [i, s, a, l, u, d, h, m]);
                    return (0, U.useEffect)(function() {
                        g && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [g, t]), H().createElement(rP.Provider, {
                        value: y
                    }, H().createElement(n5, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            rL.displayName = "Dialog";
            var rD = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    o = e.overlayStyle,
                    a = e.onOpenAutoFocus,
                    s = eP(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    l = rC(),
                    u = l.size,
                    c = l.isModal,
                    d = l.hasCloseAffordance,
                    f = l.closeLabel,
                    h = l.hasDescription,
                    p = tW("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", c && "bg-common-backdrop", i),
                    m = tW("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return H().createElement(rt, null, H().createElement(rr, {
                    className: p,
                    style: o
                }, H().createElement(rs, Z({
                    className: m,
                    "data-size": u,
                    style: r,
                    onOpenAutoFocus: a
                }, !h && {
                    "aria-describedby": void 0
                }, s), d && H().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, H().createElement(rm, {
                    asChild: !0
                }, H().createElement(tq, {
                    variant: "OverMedia",
                    size: u,
                    isCircular: !0,
                    "aria-label": f
                }))), t)))
            };
            rD.displayName = "DialogContent";
            var rM = function(e) {
                var t = e.children,
                    n = e.className,
                    r = eP(e, ["children", "className"]),
                    i = rC(),
                    o = i.size,
                    a = i.hasMarginTop,
                    s = i.hasMarginBottom,
                    l = tW(rO[o], a && rN[o], s && rR[o], n);
                return H().createElement("div", Z({
                    className: l
                }, r), t)
            };
            rM.displayName = "DialogBody";
            var rI = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = eP(e, ["children", "className", "hidden"]),
                    o = H().createElement(rf, Z({
                        className: n
                    }, i), t);
                return r ? H().createElement(r_, null, o) : o
            };
            rI.displayName = "DialogTitle";
            var rB = function(e) {
                var t = e.children,
                    n = e.className,
                    r = eP(e, ["children", "className"]),
                    i = rC().size,
                    o = tW(rO[i], rR[i], n);
                return H().createElement("div", Z({
                    className: o
                }, r), t)
            };
            rB.displayName = "DialogFooter";
            var rU = function(e) {
                    return e.preventDefault()
                },
                rH = function(e) {
                    var t = e.open,
                        n = e.onClose,
                        r = e.isKeyboardDismissible,
                        i = e.isBackdropDismissible,
                        o = void 0 !== i && i,
                        a = e.hiddenTitle,
                        s = e.className,
                        l = e.children;
                    return (0, B.jsx)(rL, {
                        open: t,
                        onOpenChange: function(e) {
                            e || n()
                        },
                        size: "Medium",
                        isModal: !0,
                        hasMarginTop: !1,
                        hasMarginBottom: !1,
                        hasCloseAffordance: !1,
                        experimentalDisablePointerEventsStylingOnBody: !0,
                        children: (0, B.jsxs)(rD, et(Z({
                            className: "account-security-dialog account-security-text-base".concat(s ? " ".concat(s) : ""),
                            "data-testid": "account-security-dialog"
                        }, {
                            onPointerDownOutside: o ? void 0 : rU,
                            onInteractOutside: o ? void 0 : rU,
                            onEscapeKeyDown: void 0 === r || r ? void 0 : rU
                        }), {
                            children: [void 0 !== a && (0, B.jsx)(rI, {
                                hidden: !0,
                                children: a
                            }), l]
                        }))
                    })
                };

            function rk(e, t, n, r, i, o, a) {
                try {
                    var s = e[o](a),
                        l = s.value
                } catch (e) {
                    n(e);
                    return
                }
                s.done ? t(l) : Promise.resolve(l).then(r, i)
            }

            function rj(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var o = e.apply(t, n);

                        function a(e) {
                            rk(o, r, i, a, s, "next", e)
                        }

                        function s(e) {
                            rk(o, r, i, a, s, "throw", e)
                        }
                        a(void 0)
                    })
                }
            }

            function rF(e, t) {
                var n, r, i, o = {
                        label: 0,
                        sent: function() {
                            if (1 & i[0]) throw i[1];
                            return i[1]
                        },
                        trys: [],
                        ops: []
                    },
                    a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    s = Object.defineProperty;
                return s(a, "next", {
                    value: l(0)
                }), s(a, "throw", {
                    value: l(1)
                }), s(a, "return", {
                    value: l(2)
                }), "function" == typeof Symbol && s(a, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), a;

                function l(s) {
                    return function(l) {
                        var u = [s, l];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; a && (a = 0, u[0] && (o = 0)), o;) try {
                            if (n = 1, r && (i = 2 & u[0] ? r.return : u[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, u[1])).done) return i;
                            switch (r = 0, i && (u = [2 & u[0], i.value]), u[0]) {
                                case 0:
                                case 1:
                                    i = u;
                                    break;
                                case 4:
                                    return o.label++, {
                                        value: u[1],
                                        done: !1
                                    };
                                case 5:
                                    o.label++, r = u[1], u = [0];
                                    continue;
                                case 7:
                                    u = o.ops.pop(), o.trys.pop();
                                    continue;
                                default:
                                    if (!(i = (i = o.trys).length > 0 && i[i.length - 1]) && (6 === u[0] || 2 === u[0])) {
                                        o = 0;
                                        continue
                                    }
                                    if (3 === u[0] && (!i || u[1] > i[0] && u[1] < i[3])) {
                                        o.label = u[1];
                                        break
                                    }
                                    if (6 === u[0] && o.label < i[1]) {
                                        o.label = i[1], i = u;
                                        break
                                    }
                                    if (i && o.label < i[2]) {
                                        o.label = i[2], o.ops.push(u);
                                        break
                                    }
                                    i[2] && o.ops.pop(), o.trys.pop();
                                    continue
                            }
                            u = t.call(e, o)
                        } catch (e) {
                            u = [6, e], r = 0
                        } finally {
                            n = i = 0
                        }
                        if (5 & u[0]) throw u[1];
                        return {
                            value: u[0] ? u[1] : void 0,
                            done: !0
                        }
                    }
                }
            }
            var rV = "opacity-[0.5]",
                rW = function(e) {
                    var t = e.width,
                        n = e.height;
                    return H().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, H().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                rG = Symbol.for("react.lazy"),
                rY = U[" use ".trim().toString()];

            function rz(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : ei(e)) === "object" && "$$typeof" in e && e.$$typeof === rG && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : ei(t)) === "object" && null !== t && "then" in t
            }
            var rX = ((e = U.forwardRef(function(e, t) {
                    var n = e.children,
                        r = eP(e, ["children"]);
                    if (rz(n) && "function" == typeof rY && (n = rY(n._payload)), U.isValidElement(n)) {
                        var i, o, a, s, l, u = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            c = function(e, t) {
                                var n = Z({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        o = t[r];
                                    /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = o.apply(void 0, ef(t));
                                        return i.apply(void 0, ef(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = Z({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                }(r);
                                return Z({}, e, n)
                            }(r, n.props);
                        return n.type !== U.Fragment && (c.ref = t ? tQ(t, u) : u), U.cloneElement(n, c)
                    }
                    return U.Children.count(n) > 1 ? U.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), y = e, (b = U.forwardRef(function(e, t) {
                    var n = e.children,
                        r = eP(e, ["children"]);
                    rz(n) && "function" == typeof rY && (n = rY(n._payload));
                    var i = U.Children.toArray(n),
                        o = i.find(rZ);
                    if (o) {
                        var a = o.props.children,
                            s = i.map(function(e) {
                                return e !== o ? e : U.Children.count(a) > 1 ? U.Children.only(null) : U.isValidElement(a) ? a.props.children : null
                            });
                        return (0, B.jsx)(y, et(Z({}, r), {
                            ref: t,
                            children: U.isValidElement(a) ? U.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, B.jsx)(y, et(Z({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), b),
                rK = Symbol("radix.slottable");

            function rZ(e) {
                return U.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === rK
            }
            var rq = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                rJ = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                r$ = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                rQ = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                r0 = (0, U.forwardRef)(function(e, t) {
                    var n = eO([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.children,
                        a = r.className,
                        s = r.style,
                        l = r.isDisabled,
                        u = void 0 !== l && l,
                        c = r.isLoading,
                        d = void 0 !== c && c,
                        f = r.icon,
                        h = r.size,
                        p = void 0 === h ? "Large" : h,
                        m = r.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        g = r.asChild,
                        y = eP(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        b = ee(i, 1)[0],
                        E = tW("foundation-web-button", u ? rV : [tG, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", rJ[p], u ? rQ[v] : r$[v], a),
                        S = Z({
                            textDecoration: "none"
                        }, s),
                        w = function(e) {
                            return H().createElement(H().Fragment, null, H().createElement(tY, null), d && H().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, H().createElement(rW, {
                                width: rq[p],
                                height: rq[p]
                            })), H().createElement("span", {
                                className: tW("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, f && H().createElement(tX, {
                                name: f,
                                size: p
                            }), H().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        y.as;
                        var A = eP(y, ["as"]),
                            T = H().Children.only(o);
                        return H().createElement(rX, et(Z({
                            ref: b
                        }, A), {
                            className: E,
                            style: S,
                            "aria-disabled": u || void 0
                        }), H().cloneElement(T, {}, w(T.props.children)))
                    }
                    if ("a" === y.as) {
                        y.as;
                        var x = y.href,
                            _ = eP(y, ["as", "href"]);
                        return H().createElement("a", et(Z({
                            ref: b
                        }, _), {
                            "aria-disabled": u,
                            href: u ? void 0 : x,
                            className: E,
                            style: S
                        }), w(o))
                    }
                    y.as;
                    var P = eP(y, ["as"]);
                    return H().createElement("button", et(Z({
                        ref: b,
                        type: "button"
                    }, P), {
                        disabled: u,
                        className: E,
                        style: S
                    }), w(o))
                }),
                r1 = {
                    Small: {
                        dimension: 16,
                        strokeWidth: 2,
                        textClass: "text-caption-small"
                    },
                    Medium: {
                        dimension: 32,
                        strokeWidth: 3,
                        textClass: "text-caption-small",
                        valueContainerSize: 36
                    },
                    Large: {
                        dimension: 48,
                        strokeWidth: 4,
                        textClass: "text-caption-medium",
                        valueContainerSize: 52
                    }
                },
                r2 = H().forwardRef(function(e, t) {
                    var n = eO([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.className,
                        a = r.size,
                        s = void 0 === a ? "Large" : a,
                        l = r.variant,
                        u = r.value,
                        c = r.showValue,
                        d = void 0 !== c && c,
                        f = r.ariaLabel,
                        h = eP(r, ["className", "size", "variant", "value", "showValue", "ariaLabel"]),
                        p = ee(i, 1)[0],
                        m = r1[s],
                        v = m.dimension,
                        g = m.strokeWidth,
                        y = m.textClass,
                        b = m.valueContainerSize,
                        E = (v - g) / 2,
                        S = 2 * Math.PI * E,
                        w = v / 2,
                        A = Math.min(100, Math.max(0, void 0 === u ? 0 : u)),
                        T = d && void 0 !== b ? b : v,
                        x = "Determinate" === (void 0 === l ? "Determinate" : l);
                    return H().createElement("div", Z({
                        ref: p,
                        className: tW("foundation-web-progress-circle inline-flex items-center justify-center", o),
                        role: "progressbar",
                        "aria-label": f,
                        "aria-valuemin": x ? 0 : void 0,
                        "aria-valuemax": x ? 100 : void 0,
                        "aria-valuenow": x ? A : void 0,
                        style: {
                            width: T,
                            height: T
                        }
                    }, h), H().createElement("svg", {
                        width: v,
                        height: v,
                        viewBox: "0 0 ".concat(v, " ").concat(v),
                        className: "relative"
                    }, H().createElement("circle", {
                        cx: w,
                        cy: w,
                        r: E,
                        fill: "none",
                        strokeWidth: g,
                        style: {
                            stroke: "var(--color-shift-200)"
                        }
                    }), H().createElement("circle", {
                        cx: w,
                        cy: w,
                        r: E,
                        fill: "none",
                        strokeWidth: g,
                        strokeDasharray: x ? S : "".concat(.75 * S, " ").concat(.25 * S),
                        strokeDashoffset: x ? S * (1 - A / 100) : 0,
                        strokeLinecap: "round",
                        className: tW(!x && "foundation-web-progress-circle-indeterminate"),
                        style: x ? {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transform: "rotate(-90deg)",
                            transformOrigin: "50% 50%",
                            transition: "stroke-dashoffset 0.3s ease-out"
                        } : {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transformOrigin: "50% 50%"
                        }
                    })), x && d && "Large" === s && H().createElement("div", {
                        className: tW("absolute content-emphasis flex items-center justify-center", y),
                        "aria-hidden": "true"
                    }, H().createElement("span", null, Math.round(A)), H().createElement("span", null, "%")))
                });
            r2.displayName = "ProgressCircle";
            var r3 = "Account Security Prompt:",
                r4 = "account-security-prompt-container",
                r5 = "authpopup",
                r6 = "emailhighlight",
                r7 = "/my/account#!/security?src=",
                r8 = "https://en.help.roblox.com/hc/articles/212459863-Add-2-Step-Verification-to-Your-Account",
                r9 = "modalStateViewed",
                ie = "__FN_nvfToKPAOuiV__",
                it = "__FN_END_nvfToKPAOuiV__",
                ir = new RegExp("".concat(ie, "(\\d+)\\|")),
                ii = new RegExp("".concat(it, "(\\d+)\\|")),
                io = function(e, t, n) {
                    var r = Z({}, n),
                        i = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            o = "".concat(ie).concat(n, "|"),
                            a = "".concat(it).concat(n, "|");
                        r[e.opening] = o, r[e.closing] = a, i[n] = {
                            start: o,
                            end: a,
                            render: e.render
                        }
                    });
                    var o = function(e) {
                            var t = [],
                                n = ir.exec(e),
                                r = ii.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var a = null == n[1] ? void 0 : i[n[1]];
                            if (null == a) return null;
                            var s = e.indexOf(a.end);
                            if (s < n.index + n[0].length) return null;
                            var l = o(e.slice(n.index + n[0].length, s));
                            if (null == l) return null;
                            t.push(a.render(l));
                            var u = e.slice(s + a.end.length);
                            if (u.length > 0) {
                                var c = o(u);
                                if (null == c) return null;
                                t.push.apply(t, ef(c))
                            }
                            return t
                        },
                        a = o(e(r));
                    return null == a ? null : a.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, B.jsx)(U.Fragment, {
                            children: e
                        }, t)
                    })
                };

            function ia(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }

            function is() {
                return null != N || (N = "".concat(tD().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), N
            }
            var il = function() {},
                iu = function(e, t) {
                    return e << 3 | t
                },
                ic = iu(1, 2),
                id = iu(2, 2),
                ih = iu(5, 2),
                ip = iu(6, 2),
                im = iu(8, 2),
                iv = iu(1, 2),
                ig = iu(2, 1),
                iy = iu(3, 0),
                ib = iu(5, 2);
            iu(1, 2), iu(2, 1), iu(3, 0), iu(4, 2), iu(5, 2), iu(6, 0), iu(8, 2);
            var iE = iu(4, 0),
                iS = iu(6, 2),
                iw = iu(7, 2);
            iu(1, 0), iu(2, 2);
            var iA = iu(1, 2),
                iT = iu(2, 2),
                ix = iu(1, 2);
            iu(1, 2), iu(2, 2), iu(1, 2);
            var i_ = new TextEncoder,
                iP = function() {
                    function e() {
                        es(this, e), K(this, "buf", [])
                    }
                    return em(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            var t = (void 0 === e ? "undefined" : ei(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                            this.buf.push(Number(t))
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = i_.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var o, a = t[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                    var s = o.value;
                                    this.buf.push(s)
                                }
                            } catch (e) {
                                r = !0, i = e
                            } finally {
                                try {
                                    n || null == a.return || a.return()
                                } finally {
                                    if (r) throw i
                                }
                            }
                        }
                    }, {
                        key: "writeBytes",
                        value: function(e) {
                            this.writeVarint(e.length);
                            var t = !0,
                                n = !1,
                                r = void 0;
                            try {
                                for (var i, o = e[Symbol.iterator](); !(t = (i = o.next()).done); t = !0) {
                                    var a = i.value;
                                    this.buf.push(a)
                                }
                            } catch (e) {
                                n = !0, r = e
                            } finally {
                                try {
                                    t || null == o.return || o.return()
                                } finally {
                                    if (n) throw r
                                }
                            }
                        }
                    }, {
                        key: "writeDouble",
                        value: function(e) {
                            var t = new DataView(new ArrayBuffer(8));
                            t.setFloat64(0, e, !0);
                            for (var n = 0; n < 8; n += 1) this.buf.push(t.getUint8(n))
                        }
                    }, {
                        key: "toBytes",
                        value: function() {
                            return new Uint8Array(this.buf)
                        }
                    }]), e
                }();

            function iC(e, t, n) {
                var r = new iP;
                return r.writeVarint(iu(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function iO(e) {
                var t = new iP;
                if (t.writeVarint(iv), t.writeString(e.name), t.writeVarint(ig), t.writeDouble(e.value), t.writeVarint(iy), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new iP,
                            n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var o, a = Object.entries(e)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) ! function() {
                                var e = ee(o.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var i = iC(n, iu(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(ih), t.writeBytes(i)
                                } else if ("boolean" == typeof r) {
                                    var a = iC(n, iu(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(ip), t.writeBytes(a)
                                } else if ((void 0 === r ? "undefined" : ei(r)) === "bigint") {
                                    var s = iC(n, iu(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(id), t.writeBytes(s)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var l = iC(n, iu(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(ic), t.writeBytes(l)
                                        } else if (Number.isInteger(r)) {
                                    var u = iC(n, iu(2, 0), function(e) {
                                        e.writeVarint(BigInt(r))
                                    });
                                    t.writeVarint(id), t.writeBytes(u)
                                } else {
                                    var c = iC(n, iu(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(im), t.writeBytes(c)
                                } else {
                                    var d = iC(n, iu(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(ih), t.writeBytes(d)
                                }
                            }()
                        } catch (e) {
                            r = !0, i = e
                        } finally {
                            try {
                                n || null == a.return || a.return()
                            } finally {
                                if (r) throw i
                            }
                        }
                        return t.toBytes()
                    }(e.attributes);
                    t.writeVarint(ib), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function iN(e, t, n) {
                var r = new iP;
                r.writeVarint(iE), r.writeVarint(n);
                var i = !0,
                    o = !1,
                    a = void 0;
                try {
                    for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                        var u = s.value;
                        r.writeVarint(iS), r.writeBytes(u)
                    }
                } catch (e) {
                    o = !0, a = e
                } finally {
                    try {
                        i || null == l.return || l.return()
                    } finally {
                        if (o) throw a
                    }
                }
                var c = !0,
                    d = !1,
                    f = void 0;
                try {
                    for (var h, p = t[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                        var m = h.value;
                        r.writeVarint(iw), r.writeBytes(m)
                    }
                } catch (e) {
                    d = !0, f = e
                } finally {
                    try {
                        c || null == p.return || p.return()
                    } finally {
                        if (d) throw f
                    }
                }
                return r.toBytes()
            }

            function iR(e) {
                var t = new iP;
                t.writeVarint(iA), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(iT), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new iP;
                return r.writeVarint(ix), r.writeBytes(n), r.toBytes()
            }
            var iL = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function iD(e) {
                return iL.test(e)
            }
            var iM = [],
                iI = !1,
                iB = !1;

            function iU(e, t, n) {
                try {
                    ! function(e, t) {
                        var n, r, i = e.map(function(e) {
                                return {
                                    name: e.name,
                                    value: e.value,
                                    timestampMs: e.timestampMs,
                                    attributes: e.attributes
                                }
                            }),
                            o = BigInt(Date.now());
                        !0 === t || iB || "u" > typeof document && "hidden" === document.visibilityState ? (n = iR(iN(i.map(iO), [], o)).buffer, fetch("".concat(is()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(il)) : (r = iR(iN(i.map(iO), [], o)), rj(function() {
                            var e, t, n, i, o, a, s, l, u, c, d, f, h;
                            return rF(this, function(p) {
                                switch (p.label) {
                                    case 0:
                                        if ("u" < typeof CompressionStream) return [2, {
                                            body: r.buffer,
                                            compressed: !1
                                        }];
                                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(il), t.close().catch(il), n = [], [4, (i = e.readable.getReader()).read()];
                                    case 1:
                                        o = p.sent(), p.label = 2;
                                    case 2:
                                        if (o.done) return [3, 4];
                                        return n.push(o.value), [4, i.read()];
                                    case 3:
                                        return o = p.sent(), [3, 2];
                                    case 4:
                                        a = new Uint8Array(n.reduce(function(e, t) {
                                            return e + t.length
                                        }, 0)), s = 0, l = !0, u = !1, c = void 0;
                                        try {
                                            for (d = n[Symbol.iterator](); !(l = (f = d.next()).done); l = !0) h = f.value, a.set(h, s), s += h.length
                                        } catch (e) {
                                            u = !0, c = e
                                        } finally {
                                            try {
                                                l || null == d.return || d.return()
                                            } finally {
                                                if (u) throw c
                                            }
                                        }
                                        return [2, {
                                            body: a.buffer,
                                            compressed: !0
                                        }]
                                }
                            })
                        })()).then(function(e) {
                            var t = e.body,
                                n = e.compressed,
                                r = {
                                    "Content-Type": "application/x-protobuf"
                                };
                            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(is()).concat("/v1/events/single"), {
                                method: "POST",
                                headers: r,
                                body: t,
                                credentials: "include",
                                keepalive: !0
                            })
                        }).catch(il)
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function iH() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, i = iM[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                        var o = r.value,
                            a = o.items,
                            s = o.onFlushError,
                            l = a.splice(0);
                        0 !== l.length && iU(l, s, !0)
                    }
                } catch (e) {
                    t = !0, n = e
                } finally {
                    try {
                        e || null == i.return || i.return()
                    } finally {
                        if (t) throw n
                    }
                }
            }

            function ik(e, t) {
                var n, r, i, o = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
                    a = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

                function s(e, n) {
                    if (null == t ? void 0 : t.onError) try {
                        t.onError(e, n)
                    } catch (t) {
                        console.error(e, n, t)
                    } else console.error(e, n)
                }
                if (!iD(e)) return s('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                        name: e
                    }),
                    function() {};
                if ("function" != typeof BigInt) return function() {};

                function l(t) {
                    s("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                        name: e
                    })
                }
                var u = [];
                return iM.push({
                        items: u,
                        onFlushError: l
                    }), iI || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                        "hidden" === document.visibilityState && iH()
                    }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                        iB = !0, iH()
                    }), iI = !0),
                    function(t, n, r) {
                        var c = "".concat(e, "_").concat(t);
                        if (! function(e, t) {
                                if (!iD(e)) return !1;
                                if (t) {
                                    var n = !0,
                                        r = !1,
                                        i = void 0;
                                    try {
                                        for (var o, a = Object.keys(t)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                            var s = o.value;
                                            if (!iD(s)) return !1
                                        }
                                    } catch (e) {
                                        r = !0, i = e
                                    } finally {
                                        try {
                                            n || null == a.return || a.return()
                                        } finally {
                                            if (r) throw i
                                        }
                                    }
                                }
                                return !0
                            }(c, n)) return void s("@rbx/web-telemetry: invalid event name or attribute key", {
                            name: t,
                            attributes: n
                        });
                        var d = null != r ? r : 1;
                        if (!Number.isFinite(d)) return void s("@rbx/web-telemetry: value must be a finite number", {
                            name: t,
                            attributes: n
                        });
                        var f = n && Object.keys(n).length > 0 ? n : void 0;
                        u.push({
                            name: c,
                            attributes: f,
                            value: d,
                            timestampMs: BigInt(Date.now())
                        }), u.length >= o ? (void 0 !== i && (clearTimeout(i), i = void 0), iU(u.splice(0, o), l)) : void 0 === i && (i = setTimeout(function() {
                            for (i = void 0; u.length > 0;) iU(u.splice(0, o), l)
                        }, a))
                    }
            }
            var ij = "WwwCommon",
                iF = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var o = ea(i, Error) ? i.name || "Error" : "UnknownError",
                                a = r ? "".concat(r, "_").concat(e) : e;
                            return ia("captureException", function() {
                                null == n || n(i, {
                                    error_counter: a
                                })
                            }), et(Z({}, t), {
                                errorType: o
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = ee(n, 2),
                                o = i[0],
                                a = i[1];
                            ia("publish", function() {
                                t(o, a)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = ee(n, 3),
                                a = o[0],
                                s = o[1],
                                l = o[2],
                                u = i(a, et(Z({}, null != s ? s : {}), {
                                    severity: "error"
                                }), l);
                            ia("publish", function() {
                                t(a, u)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = ee(n, 3),
                                a = o[0],
                                s = o[1],
                                l = o[2],
                                u = i(a, et(Z({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), l);
                            ia("publish", function() {
                                t(a, u)
                            })
                        }
                    }
                }({
                    publish: ik(ij)
                });
            iF.trackCounter;
            var iV = iF.trackError;
            iF.trackCriticalError;
            var iW = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                iG = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                iY = function(e, t, n) {
                    var r;
                    "u" > typeof window && iV(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = iW()) ? r : "unknown"
                    })
                },
                iz = function(e) {
                    var t, n, r, i, o, a, s, l, u, c, d, f, h, p = (t = tw(e), n = {
                        "!": to().messages
                    }, r = t ? "!.".concat(t) : "!", o = (i = to()).cache, a = i.formats, s = i.formatters, l = i.getMessageFallback, u = i.locale, c = i.onError, d = i.timeZone, f = n["!"], h = "!" === r ? void 0 : r.slice(2), d || ta || !ts || (ta = !0, c(new eA(eT.ENVIRONMENT_FALLBACK, void 0))), (0, U.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? tn(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new eA(eT.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: o,
                                formatters: s,
                                getMessageFallback: l,
                                messages: f,
                                namespace: h,
                                onError: c,
                                formats: a,
                                locale: u,
                                timeZone: d
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    o = void 0 === i ? te : i,
                                    a = e.locale,
                                    s = e.messagesOrError,
                                    l = e.namespace,
                                    u = e.onError,
                                    c = e.timeZone,
                                    d = ea(s, eA);

                                function f(e, t, n, r) {
                                    var i = new eA(t, n);
                                    return u(i), null != r ? r : o({
                                        error: i,
                                        key: e,
                                        namespace: l
                                    })
                                }

                                function h(e, i, h, p) {
                                    var m, v, g;
                                    if (d) {
                                        if (!p) return u(s), o({
                                            error: s,
                                            key: e,
                                            namespace: l
                                        });
                                        m = p
                                    } else try {
                                        m = tn(a, s, e, l)
                                    } catch (t) {
                                        if (!p) return f(e, eT.MISSING_MESSAGE, t.message, p);
                                        m = p
                                    }
                                    try {
                                        var y, b = e9(l, e);
                                        return e8(b, m, i ? (y = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, U.isValidElement)(i) ? (0, U.cloneElement)(i, {
                                                    key: e + n++
                                                }) : i
                                            } : r, y[e] = t
                                        }), y) : i, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: h,
                                            locale: a,
                                            timeZone: c
                                        })
                                    } catch (t) {
                                        return ea(t, eA) ? (v = t.code, g = t.originalMessage) : (v = eT.FORMATTING_ERROR, g = t.message), f(e, v, g, p)
                                    }
                                }

                                function p(e, t, n, r) {
                                    var i = h(e, t, n, r);
                                    return "string" != typeof i ? f(e, eT.INVALID_MESSAGE, void 0) : i
                                }
                                return p.rich = h, p.markup = function(e, t, n, r) {
                                    return h(e, t, n, r)
                                }, p.raw = function(e) {
                                    if (d) return u(s), o({
                                        error: s,
                                        key: e,
                                        namespace: l
                                    });
                                    try {
                                        return tn(a, s, e, l)
                                    } catch (t) {
                                        return f(e, eT.MISSING_MESSAGE, t.message)
                                    }
                                }, p.has = function(e) {
                                    if (d) return !1;
                                    try {
                                        return tn(a, s, e, l), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, p
                            }(et(Z({}, e), {
                                messagesOrError: t
                            }))
                    }, [o, s, l, f, h, c, a, u, d]));
                    return (0, U.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = tw(t);
                            return void 0 === r || p.has(i) ? p(i, n) : (iY("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return p.rich(tw(e), t)
                            },
                            has: function(e) {
                                return iG(e) && p.has(tw(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!iG(t)) return iY("TranslationKeyNotFound", e, String(t)), r;
                                var i = tw(t),
                                    o = p.has(i);
                                return o || iY("TranslationKeyNotFound", e, i), o ? p(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!iG(t)) return iY("TranslationKeyNotFound", e, String(t)), null;
                                var i = tw(t);
                                if (!p.has(i)) return iY("TranslationKeyNotFound", e, i), null;
                                var o = io(function(e) {
                                    return p(i, e)
                                }, n, r);
                                return null == o && iY("TranslationMalformed", e, i), o
                            }
                        })
                    }, [p, e])
                },
                iX = "Feature.AccountSecurityPrompt",
                iK = [iX, "CommonUI.Controls"],
                iZ = null != (R = tD().authApi) ? R : "URL_NOT_FOUND",
                iq = ((E = {})[E.FLOODED = 2] = "FLOODED", E[E.INVALID_PASSWORD = 7] = "INVALID_PASSWORD", E[E.INVALID_CURRENT_PASSWORD = 8] = "INVALID_CURRENT_PASSWORD", E[E.PASSWORD_LOW_COMPLEXITY = 17] = "PASSWORD_LOW_COMPLEXITY", E[E.PASSWORD_TOO_SIMILAR_TO_USERNAME = 18] = "PASSWORD_TOO_SIMILAR_TO_USERNAME", E),
                iJ = {
                    withCredentials: !0,
                    url: "".concat(iZ, "/v2/user/passwords/change"),
                    timeout: 1e4
                },
                i$ = ((S = {})[S.USER_DOES_NOT_HAVE_EMAIL = 22] = "USER_DOES_NOT_HAVE_EMAIL", S),
                iQ = {
                    withCredentials: !0,
                    url: "".concat(iZ, "/v2/passwords/reset/send-prompted"),
                    timeout: 1e4
                },
                i0 = ((w = {})[w.VALID_PASSWORD = 0] = "VALID_PASSWORD", w[w.WEAK_PASSWORD = 1] = "WEAK_PASSWORD", w[w.SHORT_PASSWORD = 2] = "SHORT_PASSWORD", w[w.PASSWORD_SAME_AS_USERNAME = 3] = "PASSWORD_SAME_AS_USERNAME", w[w.FORBIDDEN_PASSWORD = 4] = "FORBIDDEN_PASSWORD", w[w.DUMB_STRINGS = 5] = "DUMB_STRINGS", w[w.PASSWORD_LOW_COMPLEXITY = 6] = "PASSWORD_LOW_COMPLEXITY", w[w.PASSWORD_TOO_SIMILAR_TO_USERNAME = 7] = "PASSWORD_TOO_SIMILAR_TO_USERNAME", w),
                i1 = {
                    withCredentials: !0,
                    url: "".concat(iZ, "/v2/passwords/validate"),
                    timeout: 1e4
                },
                i2 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "linkStart",
                        n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "linkEnd";
                    return {
                        opening: t,
                        closing: n,
                        render: function(t) {
                            return (0, B.jsx)("a", {
                                href: e,
                                className: "text-link",
                                target: "_blank",
                                rel: "noreferrer",
                                children: t
                            })
                        }
                    }
                },
                i3 = function(e, t) {
                    switch (t) {
                        case iq.FLOODED:
                            return e.Message.Error.Passwords.Flooded;
                        case iq.INVALID_PASSWORD:
                            return e.Message.Error.Passwords.InvalidPassword;
                        case iq.INVALID_CURRENT_PASSWORD:
                            return e.Message.Error.Passwords.InvalidCurrentPassword;
                        case iq.PASSWORD_LOW_COMPLEXITY:
                            return e.Response.PasswordLowComplexity;
                        case iq.PASSWORD_TOO_SIMILAR_TO_USERNAME:
                            return e.Response.PasswordTooSimilarToUsername;
                        default:
                            return e.Message.Error.Passwords.Default
                    }
                },
                i4 = function(e, t) {
                    switch (t) {
                        case i0.VALID_PASSWORD:
                            return null;
                        case i0.WEAK_PASSWORD:
                            return e.Message.Error.PasswordValidation.WeakPassword;
                        case i0.SHORT_PASSWORD:
                            return e.Message.Error.PasswordValidation.ShortPassword;
                        case i0.PASSWORD_SAME_AS_USERNAME:
                            return e.Message.Error.PasswordValidation.PasswordSameAsUsername;
                        case i0.FORBIDDEN_PASSWORD:
                            return e.Message.Error.PasswordValidation.ForbiddenPassword;
                        case i0.DUMB_STRINGS:
                            return e.Message.Error.PasswordValidation.DumbStrings;
                        case i0.PASSWORD_LOW_COMPLEXITY:
                            return e.Response.PasswordLowComplexity;
                        case i0.PASSWORD_TOO_SIMILAR_TO_USERNAME:
                            return e.Response.PasswordTooSimilarToUsername;
                        default:
                            return e.Message.Error.PasswordValidation.Default
                    }
                },
                i5 = ((A = i5 || {}).NONE = "NONE", A.CHANGE_PASSWORD_INTRO = "CHANGE_PASSWORD_INTRO", A.CHANGE_PASSWORD_FORM = "CHANGE_PASSWORD_FORM", A.CHANGE_PASSWORD_CONFIRMATION = "CHANGE_PASSWORD_CONFIRMATION", A.CHANGE_PASSWORD_DISMISS_CONFIRMATION = "CHANGE_PASSWORD_DISMISS_CONFIRMATION", A.AUTHENTICATOR_UPSELL_OPENING = "AUTHENTICATOR_UPSELL_OPENING", A.AUTHENTICATOR_UPSELL_DOWNLOAD_APPS = "AUTHENTICATOR_UPSELL_DOWNLOAD_APPS", A.ACCOUNT_RESTORE_POLICY_UPSELL = "ACCOUNT_RESTORE_POLICY_UPSELL", A.EMAIL_2SV_UPSELL = "EMAIL_2SV_UPSELL", A);

            function i6(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }
            var i7 = n(773),
                i8 = "AccountSecurity",
                i9 = {
                    challenge: {
                        counters: [{
                            name: "ChallengeShown",
                            dimensions: ["host", "challengeType"]
                        }, {
                            name: "ChallengeCompleted",
                            dimensions: ["host", "challengeType"]
                        }, {
                            name: "ChallengeAbandoned",
                            dimensions: ["host", "challengeType"]
                        }, {
                            name: "ChallengeInvalidated",
                            dimensions: ["host", "challengeType"]
                        }],
                        errors: [{
                            name: "ChallengeParseFailed",
                            dimensions: ["host"]
                        }],
                        criticalErrors: [{
                            name: "ChallengeRenderFailed",
                            dimensions: ["host", "challengeType"]
                        }],
                        flows: [{
                            id: "account_security_challenge",
                            title: "Challenges (outcome vs shown)",
                            steps: [{
                                counter: "ChallengeShown",
                                role: "start",
                                title: "Shown",
                                dimensions: ["challengeType"]
                            }, {
                                counter: "ChallengeCompleted",
                                role: "success",
                                title: "Completed",
                                dimensions: ["challengeType"]
                            }, {
                                counter: "ChallengeAbandoned",
                                role: "drop",
                                title: "Abandoned",
                                dimensions: ["challengeType"]
                            }, {
                                counter: "ChallengeInvalidated",
                                role: "error",
                                title: "Invalidated",
                                dimensions: ["challengeType"]
                            }]
                        }]
                    },
                    prompt: {
                        counters: [{
                            name: "PromptShown",
                            dimensions: ["host", "promptType"]
                        }, {
                            name: "PromptModalViewed",
                            dimensions: ["host", "promptType", "state"]
                        }, {
                            name: "PromptUpdated",
                            dimensions: ["host", "promptType", "action"]
                        }],
                        errors: [{
                            name: "PromptAssignmentsFetchFailed",
                            dimensions: ["host"]
                        }, {
                            name: "PromptUpdateFailed",
                            dimensions: ["host", "promptType", "action"]
                        }]
                    }
                },
                oe = "true" === i7.env.NEXT_PUBLIC_IS_NEXTJS ? "nextjs" : "dotnet",
                ot = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var o = ea(i, Error) ? i.name || "Error" : "UnknownError",
                                a = r ? "".concat(r, "_").concat(e) : e;
                            return i6("captureException", function() {
                                null == n || n(i, {
                                    error_counter: a
                                })
                            }), et(Z({}, t), {
                                errorType: o
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = ee(n, 2),
                                o = i[0],
                                a = i[1];
                            i6("publish", function() {
                                t(o, a)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = ee(n, 3),
                                a = o[0],
                                s = o[1],
                                l = o[2],
                                u = i(a, et(Z({}, null != s ? s : {}), {
                                    severity: "error"
                                }), l);
                            i6("publish", function() {
                                t(a, u)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = ee(n, 3),
                                a = o[0],
                                s = o[1],
                                l = o[2],
                                u = i(a, et(Z({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), l);
                            i6("publish", function() {
                                t(a, u)
                            })
                        }
                    }
                }({
                    publish: ik(i8),
                    featureName: i8
                }),
                on = ot.trackCounter,
                or = ot.trackError;
            ot.trackCriticalError;
            var oi = function(e) {
                    on("PromptShown", {
                        host: oe,
                        promptType: e
                    })
                },
                oo = function(e, t) {
                    on("PromptModalViewed", {
                        host: oe,
                        promptType: e,
                        state: t
                    })
                },
                oa = function(e, t) {
                    on("PromptUpdated", {
                        host: oe,
                        promptType: e,
                        action: t
                    })
                },
                os = function(e, t) {
                    or("PromptUpdateFailed", {
                        host: oe,
                        promptType: e,
                        action: t
                    })
                },
                ol = function() {
                    or("PromptAssignmentsFetchFailed", {
                        host: oe
                    })
                },
                ou = function(e, t, n, r) {
                    n !== r && (e.sendModalStateViewedEvent(n), n !== i5.NONE && oo(t, n))
                },
                oc = ((T = {})[T.DISMISS_TEMPORARY = 0] = "DISMISS_TEMPORARY", T[T.DISMISS_FOREVER = 1] = "DISMISS_FOREVER", T[T.SET_FLOW_COMPLETE = 2] = "SET_FLOW_COMPLETE", T[T.SET_MODAL_STATE = 3] = "SET_MODAL_STATE", T[T.SET_EMAIL_ADDRESS = 4] = "SET_EMAIL_ADDRESS", T),
                od = function(e, t) {
                    var n = Z({}, e);
                    switch (t.type) {
                        case oc.DISMISS_TEMPORARY:
                        case oc.DISMISS_FOREVER:
                            return n.isFlowComplete = !0, n;
                        case oc.SET_MODAL_STATE:
                            return n.lastModalState = e.modalState, n.modalState = t.modalState, n.modalState === i5.CHANGE_PASSWORD_CONFIRMATION && (n.isFlowComplete = !0), n;
                        case oc.SET_EMAIL_ADDRESS:
                            return n.emailAddress = t.emailAddress, n;
                        default:
                            return e
                    }
                },
                of = (0, U.createContext)(null),
                oh = function(e) {
                    var t = e.promptAssignment,
                        n = e.username,
                        r = e.isUserUnder13,
                        i = e.eventService,
                        o = e.requestService,
                        a = e.children,
                        s = iz(iX),
                        l = i5.NONE,
                        u = t.promptType === tk.BROADER_AUTHENTICATOR_UPSELL && !0 !== t.isGeneric && !t.metadata.showBanner,
                        c = t.promptType === tk.EMAIL_2SV_UPSELL && !0 !== t.isGeneric && !t.metadata.showBanner;
                    t.promptType === tk.AUTHENTICATOR_UPSELL || u ? l = i5.AUTHENTICATOR_UPSELL_OPENING : t.promptType === tk.ACCOUNT_RESTORES_POLICY_UPSELL ? l = i5.ACCOUNT_RESTORE_POLICY_UPSELL : t.promptType === tk.EMAIL_2SV_UPSELL && c && (l = i5.EMAIL_2SV_UPSELL);
                    var d = ee((0, U.useState)(function() {
                            return {
                                Action: {
                                    AbortDismissForeverAddEmail: s("Action.AbortDismissForeverAddEmail"),
                                    AbortDismissForeverChangePassword: s("Action.AbortDismissForeverChangePassword"),
                                    AccountRestoreOpenSettings: s("Action.OpenSettings"),
                                    AuthenticatorUpsellSetupAuthenticatorButtonMessage: s("Label.AuthenticatorUpsellSetupAuthenticatorButtonMessage"),
                                    AuthenticatorUpsellNextButtonMessage: s("Action.AuthenticatorUpsellNextButtonMessage"),
                                    ChangeEmail: s("Action.ChangeEmail"),
                                    ConfirmDismissForeverAddEmail: s("Action.ConfirmDismissForeverAddEmail"),
                                    ConfirmDismissForeverChangePassword: s("Action.ConfirmDismissForeverChangePassword"),
                                    ContinueAddEmail: s("Action.ContinueAddEmail"),
                                    ContinueChangePassword: s("Action.ContinueChangePassword"),
                                    DismissForever: s("Action.DismissForever"),
                                    RemindMeLater: s("Action.RemindMeLater"),
                                    ResendPasswordResetEmail: s("Action.ResendPasswordResetEmail"),
                                    SecureAccount: s("Action.SecureAccount"),
                                    SetUpAuthenticatorInBanner: s("Action.SetUpAuthenticatorInBanner"),
                                    SetUpAuthenticatorAccountRestoresPolicyUpsell: s("Action.SetUpAuthenticatorAccountRestoresPolicyUpsell"),
                                    SetUpEmail2SV: s("Action.SetUpEmail2SV"),
                                    SubmitChangePassword: s("Action.SubmitChangePassword")
                                },
                                Message: {
                                    Error: {
                                        Email: {
                                            FeatureDisabled: s("Message.Error.Email.FeatureDisabled"),
                                            TooManyAccountsOnEmail: s("Message.Error.Email.TooManyAccountsOnEmail"),
                                            TooManyAttemptsToUpdateEmail: s("Message.Error.Email.TooManyAttemptsToUpdateEmail"),
                                            InvalidEmailAddress: s("Message.Error.Email.InvalidEmailAddress"),
                                            Default: s("Message.Error.Email.Default")
                                        },
                                        Input: {
                                            InvalidEmail: s("Message.Error.Input.InvalidEmail"),
                                            PasswordsDoNotMatch: s("Message.Error.Input.PasswordsDoNotMatch")
                                        },
                                        Passwords: {
                                            Flooded: s("Message.Error.Password.Flooded"),
                                            InvalidPassword: s("Message.Error.Password.InvalidPassword"),
                                            InvalidCurrentPassword: s("Message.Error.Password.InvalidCurrentPassword"),
                                            Default: s("Message.Error.Password.Default")
                                        },
                                        PasswordReset: {
                                            UserDoesNotHaveEmail: s("Message.Error.PasswordReset.UserDoesNotHaveEmail"),
                                            Default: s("Message.Error.PasswordReset.Default")
                                        },
                                        PasswordValidation: {
                                            WeakPassword: s("Message.Error.PasswordValidation.WeakPassword"),
                                            ShortPassword: s("Message.Error.PasswordValidation.ShortPassword"),
                                            PasswordSameAsUsername: s("Message.Error.PasswordValidation.PasswordSameAsUsername"),
                                            ForbiddenPassword: s("Message.Error.PasswordValidation.ForbiddenPassword"),
                                            DumbStrings: s("Message.Error.PasswordValidation.DumbStrings"),
                                            Default: s("Message.Error.PasswordValidation.Default")
                                        },
                                        PromptAssignments: {
                                            Default: s("Message.Error.PromptAssignments.Default")
                                        }
                                    }
                                },
                                Description: {
                                    AccountRestoresPolicyUpdateV3: function(e) {
                                        return s.html("Description.AccountRestoresPolicyUpdateV3", [i2(e)])
                                    },
                                    AccountRestoresPolicyUpsellMessageBody: function(e) {
                                        return s.html("Description.AccountRestoresPolicyUpsellMessageBody", [i2(e, "linkStartSettings", "linkEndSettings")])
                                    },
                                    AccountRestoresPolicyWithDate: function(e) {
                                        return s("Description.AccountRestoresPolicyWithDate", {
                                            date: e
                                        })
                                    },
                                    AddYourEmail: s(r ? "Description.AddYourEmailUnder13" : "Description.AddYourEmail"),
                                    AreYouSureDismissForeverAddEmail: s(r ? "Description.AreYouSureDismissForeverAddEmailUnder13" : "Description.AreYouSureDismissForeverAddEmail"),
                                    AreYouSureDismissForeverChangePassword: s("Description.AreYouSureDismissForeverChangePassword"),
                                    AuthenticatorSetupPrompt: function(e) {
                                        return s.html("Description.AuthenticatorSetupPrompt", [i2(e)])
                                    },
                                    AuthenticatorSetupPromptNew: function(e) {
                                        return s.html("Description.AuthenticatorSetupPromptNew", [i2(e)])
                                    },
                                    ChangeYourPassword: s("Description.ChangeYourPassword"),
                                    ChangeYourPasswordImmediately: s("Description.ChangeYourPasswordImmediately"),
                                    ChangeYourPasswordSuccess: s("Description.ChangeYourPasswordSuccess"),
                                    Email2SVUpsellMessageBody: function(e) {
                                        return s.html("Description.Email2SVUpsellMessageBody", [i2(e)])
                                    },
                                    GenericTextOnlyBanner: function(e) {
                                        return s.dynamic(e)
                                    },
                                    LearnMoreHere: function(e) {
                                        return s.html("Description.LearnMoreHere", [i2(e)])
                                    },
                                    NoChangeForceReset: function(e) {
                                        return s(e <= 1 ? "Description.NoChangeForceResetSingular" : "Description.NoChangeForceReset", {
                                            days: e,
                                            boldStart: "\x02",
                                            boldEnd: "\x03"
                                        }).replace("1", e < 1 ? "< 1" : "1").split(new RegExp("(".concat("\x02", "[^").concat("\x03", "]*").concat("\x03", ")"))).map(function(e, t) {
                                            return e.startsWith("\x02") ? (0, B.jsx)("b", {
                                                children: e.slice(1, -1)
                                            }, t) : e
                                        })
                                    },
                                    ReceiveSecurityCodesMessage: s("Description.ReceiveSecurityCodesMessage"),
                                    UnusualActivity: s("Description.UnusualActivity")
                                },
                                Header: {
                                    AccountRestoresPolicyUpdate: s("Header.AccountRestoresPolicyUpdate"),
                                    AccountRestoresPolicyUpdateV3: s("Header.AccountRestoresPolicyUpdateV3"),
                                    AccountRestoresPolicyUpsell: s("Header.AccountRestoresPolicyUpsell"),
                                    AddYourEmail: s(r ? "Header.AddYourEmailUnder13" : "Header.AddYourEmail"),
                                    AreYouSure: s("Header.AreYouSure"),
                                    AuthenticatorUpsellDownloadAuthenticator: s("Header.AuthenticatorUpsellDownloadAuthenticator"),
                                    AuthenticatorUpsellWelcomeMessage: s("Header.AuthenticatorUpsellWelcomeMessage"),
                                    BoostYourAccountSecurity: s("Header.BoostYourAccountSecurity"),
                                    ChangeYourPassword: s("Header.ChangeYourPassword"),
                                    CheckYourEmail: s(r ? "Header.CheckYourEmailUnder13" : "Header.CheckYourEmail"),
                                    CreateAStrongPassword: s("Header.CreateAStrongPassword"),
                                    GenericTextOnlyBanner: function(e) {
                                        return s.dynamic(e)
                                    },
                                    Email2SVUpsell: s("Header.Email2SVUpsell"),
                                    KeepYourAccountSafeLong: s("Header.KeepYourAccountSafeLong"),
                                    Success: s("Header.Success"),
                                    UnusualActivityDetected: s("Header.UnusualActivityDetected"),
                                    YourPasswordMightBeStolen: s("Header.YourPasswordMightBeStolen")
                                },
                                Label: {
                                    AtLeastCharacters: function(e) {
                                        return s("Label.AtLeastCharacters", {
                                            count: e
                                        })
                                    },
                                    AuthenticatorUpsellBadActorHeadline: s("Label.AuthenticatorUpsellBadActorHeadline"),
                                    AuthenticatorUpsellBadActorMessage: s("Label.AuthenticatorUpsellBadActorMessage"),
                                    AuthenticatorUpsellDownloadInstruction: s("Label.AuthenticatorUpsellDownloadInstruction"),
                                    AuthenticatorUpsellGoogleOption: s("Label.AuthenticatorUpsellGoogleOption"),
                                    AuthenticatorUpsellMicrosoftOption: s("Label.AuthenticatorUpsellMicrosoftOption"),
                                    AuthenticatorUpsellProtectRobuxHeadline: s("Label.AuthenticatorUpsellProtectRobuxHeadline"),
                                    AuthenticatorUpsellProtectRobuxMessage: s("Label.AuthenticatorUpsellProtectRobuxMessage"),
                                    AuthenticatorUpsellTwilioOption: s("Label.AuthenticatorUpsellTwilioOption"),
                                    AuthenticatorUpsellTwoFactorHeadline: s("Label.AuthenticatorUpsellTwoFactorHeadline"),
                                    AuthenticatorUpsellTwoFactorMessage: s("Label.AuthenticatorUpsellTwoFactorMessage"),
                                    ConfirmNewPassword: s("Label.ConfirmNewPassword"),
                                    CurrentPassword: s("Label.CurrentPassword"),
                                    IForgotMyPassword: s("Label.IForgotMyPassword"),
                                    MinutesSeconds: function(e, t) {
                                        return s("Label.MinutesSeconds", {
                                            minutes: e,
                                            seconds: t
                                        })
                                    },
                                    NewPassword: s("Label.NewPassword"),
                                    TimeRemaining: s("Label.TimeRemaining"),
                                    UseAUniquePassword: s("Label.UseAUniquePassword"),
                                    YourEmail: s(r ? "Label.YourEmailUnder13" : "Label.YourEmail")
                                },
                                Response: {
                                    PasswordLowComplexity: s("Response.PasswordLowComplexity"),
                                    PasswordTooSimilarToUsername: s("Response.PasswordTooSimilarToUsername")
                                }
                            }
                        }), 1)[0],
                        f = ee((0, U.useState)(function() {
                            return {
                                promptAssignment: t,
                                username: n,
                                resources: d,
                                requestService: o,
                                isFlowComplete: !1,
                                modalState: l,
                                lastModalState: null,
                                emailAddress: ""
                            }
                        }), 1)[0],
                        h = ee((0, U.useReducer)(od, f), 2),
                        p = h[0],
                        m = h[1];
                    return (0, U.useEffect)(function() {
                        return ou(i, t.promptType, p.modalState, p.lastModalState)
                    }, [i, t.promptType, p.modalState, p.lastModalState]), (0, B.jsx)(of.Provider, {
                        value: {
                            state: p,
                            dispatch: m
                        },
                        children: a
                    })
                },
                op = function() {
                    var e = (0, U.useContext)(of);
                    if (null === e) throw Error("AccountSecurityPromptContext was not provided in the current scope");
                    return e
                },
                om = function(e) {
                    var t = parseInt(e, 10);
                    return Number.isNaN(t) || !Number.isSafeInteger(t) ? 14 : Math.floor(Math.max(0, t - Date.now()) / 864e5)
                },
                ov = function() {
                    var e, t, n = op(),
                        r = n.state,
                        i = r.promptAssignment,
                        o = r.resources,
                        a = r.requestService,
                        s = n.dispatch,
                        l = ee((0, U.useState)(!1), 2),
                        u = l[0],
                        c = l[1],
                        d = function() {
                            return rj(function() {
                                var e;
                                return rF(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return c(!0), [4, a.promptAssignments.updateForCurrentUser(tF.DISABLE_PROMPT, i.promptType)];
                                        case 1:
                                            return (e = t.sent()).isError && (c(!1), console.warn(r3, "Disabling prompt failed with error", e.error && tB[e.error])), s({
                                                type: oc.DISMISS_FOREVER
                                            }), [2]
                                    }
                                })
                            })()
                        },
                        f = function() {
                            return rj(function() {
                                var e;
                                return rF(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return c(!0), [4, a.promptAssignments.updateForCurrentUser(tF.DISMISS_PROMPT, i.promptType)];
                                        case 1:
                                            return (e = t.sent()).isError && (c(!1), console.warn(r3, "Dismissing prompt failed with error", e.error && tB[e.error])), s({
                                                type: oc.DISMISS_TEMPORARY
                                            }), [2]
                                    }
                                })
                            })()
                        },
                        h = [tk.BROADER_AUTHENTICATOR_UPSELL.toString(), tk.ACCOUNT_RESTORES_POLICY_UPDATE_V3.toString(), tk.EMAIL_2SV_UPSELL.toString()].includes(i.promptType.toString()),
                        p = !h,
                        m = tk.ACCOUNT_RESTORES_POLICY_UPDATE_V3 !== i.promptType,
                        v = tk.CHANGE_PASSWORD__SUSPECTED_COMPROMISE === i.promptType,
                        g = [tk.CHANGE_PASSWORD__SUSPECTED_COMPROMISE.toString(), tk.ACCOUNT_RESTORES_POLICY_UPDATE.toString(), tk.ACCOUNT_RESTORES_POLICY_UPDATE_V2.toString(), tk.ACCOUNT_RESTORES_POLICY_UPDATE_V3.toString(), tk.BROADER_AUTHENTICATOR_UPSELL.toString(), tk.EMAIL_2SV_UPSELL.toString()].includes(i.promptType.toString());
                    i.isGeneric && (p = i.metadata.showAlertIcon, m = !1, v = !1, g = i.metadata.showXButtonForDisable);
                    var y = o.Action.SubmitChangePassword;
                    if (i.promptType === tk.ACCOUNT_RESTORES_POLICY_UPDATE || i.promptType === tk.ACCOUNT_RESTORES_POLICY_UPDATE_V2 ? y = o.Action.AccountRestoreOpenSettings : i.promptType === tk.BROADER_AUTHENTICATOR_UPSELL ? y = o.Action.SetUpAuthenticatorInBanner : i.promptType === tk.EMAIL_2SV_UPSELL && (y = o.Action.SetUpEmail2SV), i.isGeneric) e = i.metadata.displayType === tU.TEXT_ONLY_BANNER ? o.Description.GenericTextOnlyBanner(i.metadata.headerResource) : "";
                    else switch (i.promptType) {
                        case tk.CHANGE_PASSWORD__SUSPECTED_COMPROMISE:
                            e = o.Header.UnusualActivityDetected;
                            break;
                        case tk.CHANGE_PASSWORD__BREACHED_CREDENTIAL:
                            e = o.Header.YourPasswordMightBeStolen;
                            break;
                        case tk.ACCOUNT_RESTORES_POLICY_UPDATE:
                            e = o.Header.AccountRestoresPolicyUpdate;
                            break;
                        case tk.ACCOUNT_RESTORES_POLICY_UPDATE_V2:
                            e = o.Header.KeepYourAccountSafeLong;
                            break;
                        case tk.ACCOUNT_RESTORES_POLICY_UPDATE_V3:
                            e = o.Header.AccountRestoresPolicyUpdateV3;
                            break;
                        case tk.BROADER_AUTHENTICATOR_UPSELL:
                            e = o.Header.BoostYourAccountSecurity;
                            break;
                        case tk.EMAIL_2SV_UPSELL:
                            e = o.Header.Email2SVUpsell;
                            break;
                        default:
                            e = ""
                    }
                    if (i.isGeneric) t = i.metadata.displayType === tU.TEXT_ONLY_BANNER ? o.Header.GenericTextOnlyBanner(i.metadata.bodyResource) : "";
                    else switch (i.promptType) {
                        case tk.ACCOUNT_RESTORES_POLICY_UPDATE:
                            var b = new Date(i.metadata.accountRestoresPolicyEffectiveTimestamp).toLocaleDateString(void 0, {
                                year: "numeric",
                                month: "short",
                                day: "numeric"
                            });
                            t = (0, B.jsxs)(H().Fragment, {
                                children: [o.Description.AccountRestoresPolicyWithDate(b), " ", o.Description.AuthenticatorSetupPrompt(r8)]
                            });
                            break;
                        case tk.ACCOUNT_RESTORES_POLICY_UPDATE_V2:
                            t = o.Description.AuthenticatorSetupPromptNew(r8);
                            break;
                        case tk.ACCOUNT_RESTORES_POLICY_UPDATE_V3:
                            t = o.Description.AccountRestoresPolicyUpdateV3(r7);
                            break;
                        case tk.CHANGE_PASSWORD__SUSPECTED_COMPROMISE:
                            t = "".concat(o.Description.UnusualActivity, " ").concat(o.Description.ChangeYourPassword);
                            break;
                        case tk.CHANGE_PASSWORD__BREACHED_CREDENTIAL:
                            t = (0, B.jsxs)(H().Fragment, {
                                children: [o.Description.ChangeYourPasswordImmediately, " ", o.Description.NoChangeForceReset(om(i.metadata.forceResetTimestamp)), " ", o.Description.LearnMoreHere("https://en.help.roblox.com/hc/articles/4416940180500-Why-am-I-seeing-a-banner-asking-me-to-change-my-password-")]
                            });
                            break;
                        case tk.BROADER_AUTHENTICATOR_UPSELL:
                            t = o.Description.ReceiveSecurityCodesMessage;
                            break;
                        case tk.EMAIL_2SV_UPSELL:
                            t = o.Description.Email2SVUpsellMessageBody(r7);
                            break;
                        default:
                            t = ""
                    }
                    return "" === e || "" === t || null == t ? (0, B.jsx)(H().Fragment, {}) : (0, B.jsx)("div", {
                        className: "security-banner-wrapper",
                        children: (0, B.jsxs)("div", {
                            className: "security-banner",
                            "data-testid": "account-security-banner",
                            children: [(0, B.jsxs)("div", {
                                className: "banner-start",
                                children: [p && (0, B.jsx)("div", {
                                    className: "banner-icon",
                                    children: (0, B.jsx)(tX, {
                                        name: "icon-regular-triangle-exclamation",
                                        className: "banner-warning-icon"
                                    })
                                }), h && (0, B.jsx)("div", {
                                    className: "banner-icon-lock"
                                }), (0, B.jsxs)("div", {
                                    className: "banner-content",
                                    children: [(0, B.jsx)("h2", {
                                        className: "banner-header padding-bottom-xsmall text-heading-small max-[767px]:text-title-large",
                                        children: e
                                    }), (0, B.jsx)("div", {
                                        className: "banner-description text-body-large max-[767px]:text-body-small",
                                        children: t
                                    })]
                                }), g && (0, B.jsx)("button", {
                                    type: "button",
                                    className: "banner-close flex bg-none stroke-none padding-none",
                                    "aria-label": o.Action.RemindMeLater,
                                    onClick: f,
                                    children: (0, B.jsx)(tX, {
                                        name: "icon-regular-x",
                                        size: "XLarge"
                                    })
                                })]
                            }), (0, B.jsxs)("div", {
                                className: "banner-buttons",
                                children: [v && (0, B.jsx)("span", {
                                    className: "banner-button",
                                    children: (0, B.jsx)(r0, {
                                        variant: "Standard",
                                        size: "Medium",
                                        className: "!text-label-large max-[991px]:!height-800 max-[767px]:!height-700",
                                        "data-testid": "banner-secondary",
                                        "aria-label": o.Action.DismissForever,
                                        onClick: function() {
                                            s({
                                                type: oc.SET_MODAL_STATE,
                                                modalState: i5.CHANGE_PASSWORD_DISMISS_CONFIRMATION
                                            })
                                        },
                                        isDisabled: u,
                                        children: o.Action.DismissForever
                                    })
                                }), m && (0, B.jsx)("span", {
                                    className: "banner-button banner-button-last",
                                    children: (0, B.jsx)(r0, {
                                        variant: "Emphasis",
                                        size: "Medium",
                                        className: "!text-label-large !bg-[var(--color-content-emphasis)] !content-[var(--color-surface-0)] max-[991px]:!height-800 max-[767px]:!height-700",
                                        "data-testid": "banner-primary",
                                        "aria-label": y,
                                        onClick: function() {
                                            return rj(function() {
                                                return rF(this, function(e) {
                                                    switch (e.label) {
                                                        case 0:
                                                            if (i.promptType !== tk.ACCOUNT_RESTORES_POLICY_UPDATE && i.promptType !== tk.ACCOUNT_RESTORES_POLICY_UPDATE_V2) return [3, 2];
                                                            return [4, d()];
                                                        case 1:
                                                            return e.sent(), null == W || W.open(r7 + r5, "_self"), [3, 3];
                                                        case 2:
                                                            i.promptType === tk.BROADER_AUTHENTICATOR_UPSELL ? s({
                                                                type: oc.SET_MODAL_STATE,
                                                                modalState: i5.AUTHENTICATOR_UPSELL_OPENING
                                                            }) : i.promptType === tk.EMAIL_2SV_UPSELL ? null == W || W.open(r7 + r6, "_self") : s({
                                                                type: oc.SET_MODAL_STATE,
                                                                modalState: i5.CHANGE_PASSWORD_INTRO
                                                            }), e.label = 3;
                                                        case 3:
                                                            return [2]
                                                    }
                                                })
                                            })()
                                        },
                                        isDisabled: u,
                                        children: y
                                    })
                                }), g && (0, B.jsx)(U.Fragment, {
                                    children: u ? (0, B.jsx)(r2, {
                                        variant: "Indeterminate",
                                        size: "Small",
                                        ariaLabel: o.Action.RemindMeLater,
                                        className: "banner-close banner-close-progress"
                                    }) : (0, B.jsx)("button", {
                                        type: "button",
                                        className: "banner-close flex bg-none stroke-none padding-none",
                                        "data-testid": "banner-close",
                                        "aria-label": o.Action.RemindMeLater,
                                        onClick: function() {
                                            return rj(function() {
                                                return rF(this, function(e) {
                                                    switch (e.label) {
                                                        case 0:
                                                            if (!(i.promptType === tk.ACCOUNT_RESTORES_POLICY_UPDATE || i.promptType === tk.ACCOUNT_RESTORES_POLICY_UPDATE_V2 || i.promptType === tk.ACCOUNT_RESTORES_POLICY_UPDATE_V3 || i.isGeneric && i.metadata.displayType === tU.TEXT_ONLY_BANNER)) return [3, 2];
                                                            return [4, d()];
                                                        case 1:
                                                            return e.sent(), [3, 4];
                                                        case 2:
                                                            return [4, f()];
                                                        case 3:
                                                            e.sent(), e.label = 4;
                                                        case 4:
                                                            return [2]
                                                    }
                                                })
                                            })()
                                        },
                                        children: (0, B.jsx)(tX, {
                                            name: "icon-regular-x",
                                            size: "XLarge"
                                        })
                                    })
                                })]
                            })]
                        })
                    })
                },
                og = function(e) {
                    var t = e.positiveButton,
                        n = e.negativeButton,
                        r = e.children;
                    return (0, B.jsxs)(rB, {
                        className: "account-security-dialog-footer flex flex-col gap-large",
                        "data-testid": "account-security-dialog-footer",
                        children: [(0, B.jsxs)("div", {
                            className: "flex gap-small width-full",
                            children: [null !== n && (0, B.jsx)(r0, {
                                variant: "Standard",
                                size: "Medium",
                                className: "grow-1 basis-0 min-width-0 !text-label-large max-[767px]:!height-800",
                                "aria-label": n.label,
                                isDisabled: !n.enabled,
                                onClick: n.action,
                                children: n.content
                            }), (0, B.jsx)(r0, {
                                variant: "Emphasis",
                                size: "Medium",
                                className: "grow-1 basis-0 min-width-0 !text-label-large !bg-[var(--color-content-emphasis)] !content-[var(--color-surface-0)] max-[767px]:!height-800",
                                "aria-label": t.label,
                                isDisabled: !t.enabled,
                                onClick: t.action,
                                children: t.content
                            })]
                        }), r]
                    })
                },
                oy = (0, U.forwardRef)(function(e, t) {
                    var n = eO([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.className,
                        a = r.style,
                        s = r.orientation,
                        l = void 0 === s ? "horizontal" : s,
                        u = r.variant,
                        c = void 0 === u ? "Standard" : u,
                        d = eP(r, ["className", "style", "orientation", "variant"]),
                        f = ee(i, 1)[0],
                        h = "vertical" === l,
                        p = {};
                    return h || "Inset" !== c ? h || "InsetLeft" !== c ? h || "InsetRight" !== c || (p = {
                        marginRight: "var(--padding-xlarge)"
                    }) : p = {
                        marginLeft: "var(--padding-xlarge)"
                    } : p = {
                        marginLeft: "var(--padding-xlarge)",
                        marginRight: "var(--padding-xlarge)"
                    }, H().createElement("div", et(Z({
                        ref: f
                    }, d), {
                        role: "separator",
                        "data-orientation": l,
                        "aria-orientation": l,
                        style: Z({
                            borderRightWidth: 0,
                            borderBottomWidth: 0,
                            boxSizing: "border-box",
                            borderStyle: "solid"
                        }, h ? {
                            height: "100%",
                            width: 0,
                            borderLeftWidth: "var(--stroke-standard)",
                            borderTopWidth: 0
                        } : "Thick" === c ? {
                            height: "var(--size-250)",
                            borderTop: "var(--stroke-standard)",
                            borderLeftWidth: 0,
                            background: "var(--color-common-heavydivider, rgba(0, 0, 0, 0.50))"
                        } : {
                            height: 0,
                            borderTopWidth: "var(--stroke-standard)",
                            borderLeftWidth: 0
                        }, p, a),
                        className: tW("stroke-default self-stretch", o)
                    }))
                });
            oy.displayName = "Divider";
            var ob = ((x = {}).BACK = "BACK", x.CLOSE = "CLOSE", x.HIDDEN = "HIDDEN", x),
                oE = function(e) {
                    var t = e.headerText,
                        n = e.buttonType,
                        r = e.buttonAction,
                        i = e.buttonEnabled,
                        o = e.headerInfo,
                        a = e.buttonAriaLabel,
                        s = iz("CommonUI.Controls");
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsxs)("div", {
                            "data-testid": "account-security-dialog-header",
                            className: "grid [grid-template-columns:minmax(0,1fr)_auto_minmax(0,1fr)] items-center gap-large padding-x-small",
                            children: ["HIDDEN" === n ? (0, B.jsx)("div", {}) : (0, B.jsx)("button", {
                                type: "button",
                                className: "justify-self-start bg-none stroke-none padding-none",
                                onClick: r,
                                disabled: !i,
                                "aria-label": null != a ? a : s("Action.Close"),
                                "data-testid": "account-security-dialog-header-button",
                                children: (0, B.jsx)(tX, {
                                    name: "BACK" === n ? "icon-regular-chevron-large-left" : "icon-regular-x",
                                    size: "XLarge"
                                })
                            }), (0, B.jsx)(rI, {
                                className: "account-security-dialog-title text-heading-small text-align-x-center text-truncate-end text-no-wrap min-width-0",
                                children: t
                            }), (0, B.jsx)("div", {
                                className: "justify-self-end",
                                children: o
                            })]
                        }), (0, B.jsx)(oy, {
                            className: "account-security-dialog-divider"
                        })]
                    })
                },
                oS = function(e) {
                    var t = e.closeModal,
                        n = op().state,
                        r = n.resources,
                        i = n.requestService,
                        o = n.promptAssignment,
                        a = ee((0, U.useState)(null), 2),
                        s = a[0],
                        l = a[1],
                        u = ee((0, U.useState)(!1), 2),
                        c = u[0],
                        d = u[1],
                        f = function() {
                            return rj(function() {
                                var e;
                                return rF(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return [4, i.promptAssignments.updateForCurrentUser(tF.DISMISS_PROMPT, o.promptType)];
                                        case 1:
                                            return (e = t.sent()).isError && console.warn(r3, "Dismissing Account Restores Policy Upsell prompt failed with error", e.error && tB[e.error]), [2]
                                    }
                                })
                            })()
                        },
                        h = {
                            content: c ? (0, B.jsx)(r2, {
                                variant: "Indeterminate",
                                size: "Small",
                                ariaLabel: r.Action.SetUpAuthenticatorAccountRestoresPolicyUpsell
                            }) : r.Action.SetUpAuthenticatorAccountRestoresPolicyUpsell,
                            label: r.Action.SetUpAuthenticatorAccountRestoresPolicyUpsell,
                            enabled: !c,
                            action: function() {
                                return rj(function() {
                                    return rF(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return l(null), d(!0), [4, f()];
                                            case 1:
                                                return e.sent(), null == W || W.open(r7 + r5, "_self"), [2]
                                        }
                                    })
                                })()
                            }
                        };
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsx)(oE, {
                            headerText: r.Header.AccountRestoresPolicyUpsell,
                            buttonType: ob.CLOSE,
                            buttonAction: function() {
                                return rj(function() {
                                    return rF(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return t(), [4, f()];
                                            case 1:
                                                return e.sent(), [2]
                                        }
                                    })
                                })()
                            },
                            buttonEnabled: !0,
                            headerInfo: null
                        }), (0, B.jsxs)(rM, {
                            children: [(0, B.jsx)("div", {
                                className: "modal-lock-icon"
                            }), (0, B.jsx)("p", {
                                className: "modal-margin-bottom-sm",
                                children: r.Description.AccountRestoresPolicyUpsellMessageBody(r7)
                            }), (0, B.jsx)("p", {
                                className: "text-caption-small content-system-alert xsmall",
                                children: s
                            })]
                        }), (0, B.jsx)(og, {
                            positiveButton: h,
                            negativeButton: null
                        })]
                    })
                },
                ow = function(e) {
                    var t = e.closeModal,
                        n = op().state,
                        r = n.resources,
                        i = n.requestService,
                        o = n.promptAssignment,
                        a = ee((0, U.useState)(null), 2),
                        s = a[0],
                        l = a[1],
                        u = ee((0, U.useState)(!1), 2),
                        c = u[0],
                        d = u[1],
                        f = function() {
                            return rj(function() {
                                var e;
                                return rF(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return [4, i.promptAssignments.updateForCurrentUser(tF.DISMISS_PROMPT, o.promptType)];
                                        case 1:
                                            return (e = t.sent()).isError && console.warn(r3, "Dismissing Authenticator Upsell prompt failed with error", e.error && tB[e.error]), [2]
                                    }
                                })
                            })()
                        },
                        h = {
                            content: c ? (0, B.jsx)(r2, {
                                variant: "Indeterminate",
                                size: "Small",
                                ariaLabel: r.Action.AuthenticatorUpsellNextButtonMessage
                            }) : r.Action.AuthenticatorUpsellNextButtonMessage,
                            label: r.Action.AuthenticatorUpsellNextButtonMessage,
                            enabled: !c,
                            action: function() {
                                return rj(function() {
                                    return rF(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return l(null), d(!0), [4, f()];
                                            case 1:
                                                return e.sent(), null == W || W.open(r7 + r5, "_self"), [2]
                                        }
                                    })
                                })()
                            }
                        };
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsx)(oE, {
                            headerText: r.Header.AuthenticatorUpsellDownloadAuthenticator,
                            buttonType: ob.CLOSE,
                            buttonAction: function() {
                                return rj(function() {
                                    return rF(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return t(), [4, f()];
                                            case 1:
                                                return e.sent(), [2]
                                        }
                                    })
                                })()
                            },
                            buttonEnabled: !c,
                            headerInfo: null
                        }), (0, B.jsxs)(rM, {
                            children: [(0, B.jsx)("div", {
                                children: (0, B.jsx)("p", {
                                    children: r.Label.AuthenticatorUpsellDownloadInstruction
                                })
                            }), (0, B.jsx)("div", {
                                className: "authenticator-upsell-download-grid",
                                children: (0, B.jsxs)("div", {
                                    className: "grid-container",
                                    children: [(0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            className: "modal-checkmark-icon"
                                        })
                                    }), (0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            children: r.Label.AuthenticatorUpsellMicrosoftOption
                                        })
                                    }), (0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            className: "modal-checkmark-icon"
                                        })
                                    }), (0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            children: r.Label.AuthenticatorUpsellGoogleOption
                                        })
                                    }), (0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            className: "modal-checkmark-icon"
                                        })
                                    }), (0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            children: r.Label.AuthenticatorUpsellTwilioOption
                                        })
                                    })]
                                })
                            }), (0, B.jsx)("p", {
                                className: "text-caption-small content-system-alert xsmall",
                                children: s
                            })]
                        }), (0, B.jsx)(og, {
                            positiveButton: h,
                            negativeButton: null
                        })]
                    })
                },
                oA = function(e) {
                    var t = e.closeModal,
                        n = op(),
                        r = n.state,
                        i = r.resources,
                        o = r.requestService,
                        a = r.promptAssignment,
                        s = n.dispatch,
                        l = ee((0, U.useState)(null), 2),
                        u = l[0],
                        c = l[1],
                        d = ee((0, U.useState)(!1), 2),
                        f = d[0],
                        h = d[1],
                        p = {
                            content: f ? (0, B.jsx)(r2, {
                                variant: "Indeterminate",
                                size: "Small",
                                ariaLabel: i.Action.AuthenticatorUpsellSetupAuthenticatorButtonMessage
                            }) : i.Action.AuthenticatorUpsellSetupAuthenticatorButtonMessage,
                            label: i.Action.AuthenticatorUpsellSetupAuthenticatorButtonMessage,
                            enabled: !f,
                            action: function() {
                                c(null), h(!0), s({
                                    type: oc.SET_MODAL_STATE,
                                    modalState: i5.AUTHENTICATOR_UPSELL_DOWNLOAD_APPS
                                })
                            }
                        };
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsx)(oE, {
                            headerText: i.Header.AuthenticatorUpsellWelcomeMessage,
                            buttonType: ob.CLOSE,
                            buttonAction: function() {
                                return rj(function() {
                                    return rF(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return t(), [4, rj(function() {
                                                    var e;
                                                    return rF(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return [4, o.promptAssignments.updateForCurrentUser(tF.DISMISS_PROMPT, a.promptType)];
                                                            case 1:
                                                                return (e = t.sent()).isError && console.warn(r3, "Dismissing Authenticator Upsell prompt failed with error", e.error && tB[e.error]), [2]
                                                        }
                                                    })
                                                })()];
                                            case 1:
                                                return e.sent(), [2]
                                        }
                                    })
                                })()
                            },
                            buttonEnabled: !f,
                            headerInfo: null
                        }), (0, B.jsxs)(rM, {
                            children: [(0, B.jsx)("div", {
                                className: "authenticator-upsell-intro-grid",
                                children: (0, B.jsxs)("div", {
                                    className: "grid-container",
                                    children: [(0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            className: "modal-two-factors-icon"
                                        })
                                    }), (0, B.jsxs)("div", {
                                        className: "grid-item",
                                        children: [(0, B.jsx)("b", {
                                            children: i.Label.AuthenticatorUpsellTwoFactorHeadline
                                        }), (0, B.jsx)("div", {
                                            children: i.Label.AuthenticatorUpsellTwoFactorMessage
                                        })]
                                    }), (0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            className: "modal-protect-icon"
                                        })
                                    }), (0, B.jsxs)("div", {
                                        className: "grid-item",
                                        children: [(0, B.jsx)("b", {
                                            children: i.Label.AuthenticatorUpsellProtectRobuxHeadline
                                        }), (0, B.jsx)("div", {
                                            children: i.Label.AuthenticatorUpsellProtectRobuxMessage
                                        })]
                                    }), (0, B.jsx)("div", {
                                        className: "grid-item",
                                        children: (0, B.jsx)("div", {
                                            className: "modal-keep-bad-icon"
                                        })
                                    }), (0, B.jsxs)("div", {
                                        className: "grid-item",
                                        children: [(0, B.jsx)("b", {
                                            children: i.Label.AuthenticatorUpsellBadActorHeadline
                                        }), (0, B.jsx)("div", {
                                            children: i.Label.AuthenticatorUpsellBadActorMessage
                                        })]
                                    })]
                                })
                            }), (0, B.jsx)("p", {
                                className: "text-caption-small content-system-alert xsmall",
                                children: u
                            })]
                        }), (0, B.jsx)(og, {
                            positiveButton: p,
                            negativeButton: null
                        })]
                    })
                },
                oT = function(e) {
                    var t = e.closeModal,
                        n = op().state.resources;
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsx)(oE, {
                            headerText: n.Header.Success,
                            buttonType: ob.CLOSE,
                            buttonAction: t,
                            buttonEnabled: !0,
                            headerInfo: null
                        }), (0, B.jsxs)(rM, {
                            children: [(0, B.jsx)("div", {
                                className: "modal-lock-icon"
                            }), (0, B.jsx)("p", {
                                className: "modal-margin-bottom-large",
                                children: n.Description.ChangeYourPasswordSuccess
                            })]
                        })]
                    })
                },
                ox = 0,
                o_ = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                        t = (0, U.useRef)();
                    return t.current || (ox += 1, t.current = "".concat(e).concat(ox)), t.current
                };

            function oP(e) {
                var t = e.className;
                return H().createElement("svg", {
                    xmlns: "http://www.w3.org/2000/svg",
                    width: "13",
                    height: "6",
                    viewBox: "0 0 13 6",
                    fill: "none",
                    className: tW("block", t),
                    style: {
                        marginTop: -1
                    }
                }, H().createElement("path", {
                    d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
                    fill: "currentColor"
                }))
            }

            function oC(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function oO(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function oN() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = oO(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : oO(t[e], null)
                        }
                    }
                }
            }

            function oR() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return U.useCallback(oN.apply(void 0, ef(t)), t)
            }

            function oL(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return U.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return U.useMemo(function() {
                                return K({}, "__scope".concat(e), et(Z({}, n), K({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var i = U.createContext(r),
                        o = n.length;
                    n = ef(n).concat([r]);
                    var a = function(t) {
                        var n, r = t.scope,
                            a = t.children,
                            s = eP(t, ["scope", "children"]),
                            l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                            u = U.useMemo(function() {
                                return s
                            }, Object.values(s));
                        return (0, B.jsx)(l.Provider, {
                            value: u,
                            children: a
                        })
                    };
                    return a.displayName = t + "Provider", [a, function(n, a) {
                        var s, l = (null == a || null == (s = a[e]) ? void 0 : s[o]) || i,
                            u = U.useContext(l);
                        if (u) return u;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, oD.apply(void 0, [r].concat(ef(t)))]
            }

            function oD() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var i = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                i = n.scopeName;
                            return Z({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return U.useMemo(function() {
                            return K({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var oM = (null == (L = globalThis) ? void 0 : L.document) ? U.useLayoutEffect : function() {},
                oI = U["useId".toString()] || function() {},
                oB = 0,
                oU = ["top", "right", "bottom", "left"],
                oH = Math.min,
                ok = Math.max,
                oj = Math.round,
                oF = Math.floor,
                oV = function(e) {
                    return {
                        x: e,
                        y: e
                    }
                },
                oW = {
                    left: "right",
                    right: "left",
                    bottom: "top",
                    top: "bottom"
                },
                oG = {
                    start: "end",
                    end: "start"
                };

            function oY(e, t) {
                return "function" == typeof e ? e(t) : e
            }

            function oz(e) {
                return e.split("-")[0]
            }

            function oX(e) {
                return e.split("-")[1]
            }

            function oK(e) {
                return "x" === e ? "y" : "x"
            }

            function oZ(e) {
                return "y" === e ? "height" : "width"
            }
            var oq = new Set(["top", "bottom"]);

            function oJ(e) {
                return oq.has(oz(e)) ? "y" : "x"
            }

            function o$(e) {
                return e.replace(/start|end/g, function(e) {
                    return oG[e]
                })
            }
            var oQ = ["left", "right"],
                o0 = ["right", "left"],
                o1 = ["top", "bottom"],
                o2 = ["bottom", "top"];

            function o3(e) {
                return e.replace(/left|right|bottom|top/g, function(e) {
                    return oW[e]
                })
            }

            function o4(e) {
                return "number" != typeof e ? Z({
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0
                }, e) : {
                    top: e,
                    right: e,
                    bottom: e,
                    left: e
                }
            }

            function o5(e) {
                var t = e.x,
                    n = e.y,
                    r = e.width,
                    i = e.height;
                return {
                    width: r,
                    height: i,
                    top: n,
                    left: t,
                    right: t + r,
                    bottom: n + i,
                    x: t,
                    y: n
                }
            }

            function o6(e, t, n) {
                var r, i = e.reference,
                    o = e.floating,
                    a = oJ(t),
                    s = oK(oJ(t)),
                    l = oZ(s),
                    u = oz(t),
                    c = "y" === a,
                    d = i.x + i.width / 2 - o.width / 2,
                    f = i.y + i.height / 2 - o.height / 2,
                    h = i[l] / 2 - o[l] / 2;
                switch (u) {
                    case "top":
                        r = {
                            x: d,
                            y: i.y - o.height
                        };
                        break;
                    case "bottom":
                        r = {
                            x: d,
                            y: i.y + i.height
                        };
                        break;
                    case "right":
                        r = {
                            x: i.x + i.width,
                            y: f
                        };
                        break;
                    case "left":
                        r = {
                            x: i.x - o.width,
                            y: f
                        };
                        break;
                    default:
                        r = {
                            x: i.x,
                            y: i.y
                        }
                }
                switch (oX(t)) {
                    case "start":
                        r[s] -= h * (n && c ? -1 : 1);
                        break;
                    case "end":
                        r[s] += h * (n && c ? -1 : 1)
                }
                return r
            }

            function o7(e, t) {
                return rj(function() {
                    var n, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S, w, A, T, x, _, P, C, O, N, R, L;
                    return rF(this, function(D) {
                        switch (D.label) {
                            case 0:
                                return void 0 === t && (t = {}), r = e.x, i = e.y, o = e.platform, a = e.rects, s = e.elements, l = e.strategy, d = void 0 === (c = (u = oY(t, e)).boundary) ? "clippingAncestors" : c, h = void 0 === (f = u.rootBoundary) ? "viewport" : f, m = void 0 === (p = u.elementContext) ? "floating" : p, g = void 0 !== (v = u.altBoundary) && v, b = o4(void 0 === (y = u.padding) ? 0 : y), E = "floating" === m ? "reference" : "floating", S = s[g ? E : m], A = o.getClippingRect, T = {}, [4, null == o.isElement ? void 0 : o.isElement(S)];
                            case 1:
                                if (!(null == (n = D.sent()) || n)) return [3, 2];
                                return x = S, [3, 5];
                            case 2:
                                if (_ = S.contextElement) return [3, 4];
                                return [4, null == o.getDocumentElement ? void 0 : o.getDocumentElement(s.floating)];
                            case 3:
                                _ = D.sent(), D.label = 4;
                            case 4:
                                x = _, D.label = 5;
                            case 5:
                                return [4, A.apply(o, [(T.element = x, T.boundary = d, T.rootBoundary = h, T.strategy = l, T)])];
                            case 6:
                                return w = o5.apply(void 0, [D.sent()]), P = "floating" === m ? {
                                    x: r,
                                    y: i,
                                    width: a.floating.width,
                                    height: a.floating.height
                                } : a.reference, [4, null == o.getOffsetParent ? void 0 : o.getOffsetParent(s.floating)];
                            case 7:
                                return C = D.sent(), [4, null == o.isElement ? void 0 : o.isElement(C)];
                            case 8:
                                if (!D.sent()) return [3, 10];
                                return [4, null == o.getScale ? void 0 : o.getScale(C)];
                            case 9:
                                return N = D.sent() || {
                                    x: 1,
                                    y: 1
                                }, [3, 11];
                            case 10:
                                N = {
                                    x: 1,
                                    y: 1
                                }, D.label = 11;
                            case 11:
                                if (O = N, !o.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                                return [4, o.convertOffsetParentRelativeRectToViewportRelativeRect({
                                    elements: s,
                                    rect: P,
                                    offsetParent: C,
                                    strategy: l
                                })];
                            case 12:
                                return L = D.sent(), [3, 14];
                            case 13:
                                L = P, D.label = 14;
                            case 14:
                                return R = o5.apply(void 0, [L]), [2, {
                                    top: (w.top - R.top + b.top) / O.y,
                                    bottom: (R.bottom - w.bottom + b.bottom) / O.y,
                                    left: (w.left - R.left + b.left) / O.x,
                                    right: (R.right - w.right + b.right) / O.x
                                }]
                        }
                    })
                })()
            }

            function o8(e, t) {
                return {
                    top: e.top - t.height,
                    right: e.right - t.width,
                    bottom: e.bottom - t.height,
                    left: e.left - t.width
                }
            }

            function o9(e) {
                return oU.some(function(t) {
                    return e[t] >= 0
                })
            }
            var ae = new Set(["left", "top"]);

            function at() {
                return "u" > typeof window
            }

            function an(e) {
                return ao(e) ? (e.nodeName || "").toLowerCase() : "#document"
            }

            function ar(e) {
                var t;
                return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
            }

            function ai(e) {
                var t;
                return null == (t = (ao(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
            }

            function ao(e) {
                return !!at() && (ea(e, Node) || ea(e, ar(e).Node))
            }

            function aa(e) {
                return !!at() && (ea(e, Element) || ea(e, ar(e).Element))
            }

            function as(e) {
                return !!at() && (ea(e, HTMLElement) || ea(e, ar(e).HTMLElement))
            }

            function al(e) {
                return !(!at() || "u" < typeof ShadowRoot) && (ea(e, ShadowRoot) || ea(e, ar(e).ShadowRoot))
            }
            var au = new Set(["inline", "contents"]);

            function ac(e) {
                var t = aS(e),
                    n = t.overflow,
                    r = t.overflowX,
                    i = t.overflowY,
                    o = t.display;
                return /auto|scroll|overlay|hidden|clip/.test(n + i + r) && !au.has(o)
            }
            var ad = new Set(["table", "td", "th"]),
                af = [":popover-open", ":modal"];

            function ah(e) {
                return af.some(function(t) {
                    try {
                        return e.matches(t)
                    } catch (e) {
                        return !1
                    }
                })
            }
            var ap = ["transform", "translate", "scale", "rotate", "perspective"],
                am = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
                av = ["paint", "layout", "strict", "content"];

            function ag(e) {
                var t = ay(),
                    n = aa(e) ? aS(e) : e;
                return ap.some(function(e) {
                    return !!n[e] && "none" !== n[e]
                }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || am.some(function(e) {
                    return (n.willChange || "").includes(e)
                }) || av.some(function(e) {
                    return (n.contain || "").includes(e)
                })
            }

            function ay() {
                return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
            }
            var ab = new Set(["html", "body", "#document"]);

            function aE(e) {
                return ab.has(an(e))
            }

            function aS(e) {
                return ar(e).getComputedStyle(e)
            }

            function aw(e) {
                return aa(e) ? {
                    scrollLeft: e.scrollLeft,
                    scrollTop: e.scrollTop
                } : {
                    scrollLeft: e.scrollX,
                    scrollTop: e.scrollY
                }
            }

            function aA(e) {
                if ("html" === an(e)) return e;
                var t = e.assignedSlot || e.parentNode || al(e) && e.host || ai(e);
                return al(t) ? t.host : t
            }

            function aT(e, t, n) {
                void 0 === t && (t = []), void 0 === n && (n = !0);
                var r, i = function e(t) {
                        var n = aA(t);
                        return aE(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : as(n) && ac(n) ? n : e(n)
                    }(e),
                    o = i === (null == (r = e.ownerDocument) ? void 0 : r.body),
                    a = ar(i);
                if (o) {
                    var s = ax(a);
                    return t.concat(a, a.visualViewport || [], ac(i) ? i : [], s && n ? aT(s) : [])
                }
                return t.concat(i, aT(i, [], n))
            }

            function ax(e) {
                return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
            }

            function a_(e) {
                var t = aS(e),
                    n = parseFloat(t.width) || 0,
                    r = parseFloat(t.height) || 0,
                    i = as(e),
                    o = i ? e.offsetWidth : n,
                    a = i ? e.offsetHeight : r,
                    s = oj(n) !== o || oj(r) !== a;
                return s && (n = o, r = a), {
                    width: n,
                    height: r,
                    $: s
                }
            }

            function aP(e) {
                return aa(e) ? e : e.contextElement
            }

            function aC(e) {
                var t = aP(e);
                if (!as(t)) return oV(1);
                var n = t.getBoundingClientRect(),
                    r = a_(t),
                    i = r.width,
                    o = r.height,
                    a = r.$,
                    s = (a ? oj(n.width) : n.width) / i,
                    l = (a ? oj(n.height) : n.height) / o;
                return s && Number.isFinite(s) || (s = 1), l && Number.isFinite(l) || (l = 1), {
                    x: s,
                    y: l
                }
            }
            var aO = oV(0);

            function aN(e) {
                var t = ar(e);
                return ay() && t.visualViewport ? {
                    x: t.visualViewport.offsetLeft,
                    y: t.visualViewport.offsetTop
                } : aO
            }

            function aR(e, t, n, r) {
                void 0 === t && (t = !1), void 0 === n && (n = !1);
                var i, o = e.getBoundingClientRect(),
                    a = aP(e),
                    s = oV(1);
                t && (r ? aa(r) && (s = aC(r)) : s = aC(e));
                var l = (void 0 === (i = n) && (i = !1), r && (!i || r === ar(a)) && i) ? aN(a) : oV(0),
                    u = (o.left + l.x) / s.x,
                    c = (o.top + l.y) / s.y,
                    d = o.width / s.x,
                    f = o.height / s.y;
                if (a)
                    for (var h = ar(a), p = r && aa(r) ? ar(r) : r, m = h, v = ax(m); v && r && p !== m;) {
                        var g = aC(v),
                            y = v.getBoundingClientRect(),
                            b = aS(v),
                            E = y.left + (v.clientLeft + parseFloat(b.paddingLeft)) * g.x,
                            S = y.top + (v.clientTop + parseFloat(b.paddingTop)) * g.y;
                        u *= g.x, c *= g.y, d *= g.x, f *= g.y, u += E, c += S, v = ax(m = ar(v))
                    }
                return o5({
                    width: d,
                    height: f,
                    x: u,
                    y: c
                })
            }

            function aL(e, t) {
                var n = aw(e).scrollLeft;
                return t ? t.left + n : aR(ai(e)).left + n
            }

            function aD(e, t) {
                var n = e.getBoundingClientRect();
                return {
                    x: n.left + t.scrollLeft - aL(e, n),
                    y: n.top + t.scrollTop
                }
            }
            var aM = new Set(["absolute", "fixed"]);

            function aI(e, t, n) {
                if ("viewport" === t) r = function(e, t) {
                    var n = ar(e),
                        r = ai(e),
                        i = n.visualViewport,
                        o = r.clientWidth,
                        a = r.clientHeight,
                        s = 0,
                        l = 0;
                    if (i) {
                        o = i.width, a = i.height;
                        var u = ay();
                        (!u || u && "fixed" === t) && (s = i.offsetLeft, l = i.offsetTop)
                    }
                    var c = aL(r);
                    if (c <= 0) {
                        var d = r.ownerDocument,
                            f = d.body,
                            h = getComputedStyle(f),
                            p = "CSS1Compat" === d.compatMode && parseFloat(h.marginLeft) + parseFloat(h.marginRight) || 0,
                            m = Math.abs(r.clientWidth - f.clientWidth - p);
                        m <= 25 && (o -= m)
                    } else c <= 25 && (o += c);
                    return {
                        width: o,
                        height: a,
                        x: s,
                        y: l
                    }
                }(e, n);
                else if ("document" === t) i = ai(e), o = ai(i), a = aw(i), s = i.ownerDocument.body, l = ok(o.scrollWidth, o.clientWidth, s.scrollWidth, s.clientWidth), u = ok(o.scrollHeight, o.clientHeight, s.scrollHeight, s.clientHeight), c = -a.scrollLeft + aL(i), d = -a.scrollTop, "rtl" === aS(s).direction && (c += ok(o.clientWidth, s.clientWidth) - l), r = {
                    width: l,
                    height: u,
                    x: c,
                    y: d
                };
                else if (aa(t)) h = (f = aR(t, !0, "fixed" === n)).top + t.clientTop, p = f.left + t.clientLeft, m = as(t) ? aC(t) : oV(1), r = {
                    width: t.clientWidth * m.x,
                    height: t.clientHeight * m.y,
                    x: p * m.x,
                    y: h * m.y
                };
                else {
                    var r, i, o, a, s, l, u, c, d, f, h, p, m, v = aN(e);
                    r = {
                        x: t.x - v.x,
                        y: t.y - v.y,
                        width: t.width,
                        height: t.height
                    }
                }
                return o5(r)
            }

            function aB(e, t, n) {
                var r = as(t),
                    i = ai(t),
                    o = "fixed" === n,
                    a = aR(e, !0, o, t),
                    s = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    l = oV(0);
                if (r || !r && !o)
                    if (("body" !== an(t) || ac(i)) && (s = aw(t)), r) {
                        var u = aR(t, !0, o, t);
                        l.x = u.x + t.clientLeft, l.y = u.y + t.clientTop
                    } else i && (l.x = aL(i));
                o && !r && i && (l.x = aL(i));
                var c = !i || r || o ? oV(0) : aD(i, s);
                return {
                    x: a.left + s.scrollLeft - l.x - c.x,
                    y: a.top + s.scrollTop - l.y - c.y,
                    width: a.width,
                    height: a.height
                }
            }

            function aU(e) {
                return "static" === aS(e).position
            }

            function aH(e, t) {
                if (!as(e) || "fixed" === aS(e).position) return null;
                if (t) return t(e);
                var n = e.offsetParent;
                return ai(e) === n && (n = n.ownerDocument.body), n
            }

            function ak(e, t) {
                var n, r = ar(e);
                if (ah(e)) return r;
                if (!as(e)) {
                    for (var i = aA(e); i && !aE(i);) {
                        if (aa(i) && !aU(i)) return i;
                        i = aA(i)
                    }
                    return r
                }
                for (var o = aH(e, t); o && (n = o, ad.has(an(n))) && aU(o);) o = aH(o, t);
                return o && aE(o) && aU(o) && !ag(o) ? r : o || function(e) {
                    for (var t = aA(e); as(t) && !aE(t);) {
                        if (ag(t)) return t;
                        if (ah(t)) break;
                        t = aA(t)
                    }
                    return null
                }(e) || r
            }
            var aj = {
                convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
                    var t = e.elements,
                        n = e.rect,
                        r = e.offsetParent,
                        i = "fixed" === e.strategy,
                        o = ai(r),
                        a = !!t && ah(t.floating);
                    if (r === o || a && i) return n;
                    var s = {
                            scrollLeft: 0,
                            scrollTop: 0
                        },
                        l = oV(1),
                        u = oV(0),
                        c = as(r);
                    if ((c || !c && !i) && (("body" !== an(r) || ac(o)) && (s = aw(r)), as(r))) {
                        var d = aR(r);
                        l = aC(r), u.x = d.x + r.clientLeft, u.y = d.y + r.clientTop
                    }
                    var f = !o || c || i ? oV(0) : aD(o, s);
                    return {
                        width: n.width * l.x,
                        height: n.height * l.y,
                        x: n.x * l.x - s.scrollLeft * l.x + u.x + f.x,
                        y: n.y * l.y - s.scrollTop * l.y + u.y + f.y
                    }
                },
                getDocumentElement: ai,
                getClippingRect: function(e) {
                    var t = e.element,
                        n = e.boundary,
                        r = e.rootBoundary,
                        i = e.strategy,
                        o = ef("clippingAncestors" === n ? ah(t) ? [] : function(e, t) {
                            var n = t.get(e);
                            if (n) return n;
                            for (var r = aT(e, [], !1).filter(function(e) {
                                    return aa(e) && "body" !== an(e)
                                }), i = null, o = "fixed" === aS(e).position, a = o ? aA(e) : e; aa(a) && !aE(a);) {
                                var s = aS(a),
                                    l = ag(a);
                                l || "fixed" !== s.position || (i = null), (o ? !l && !i : !l && "static" === s.position && !!i && aM.has(i.position) || ac(a) && !l && function e(t, n) {
                                    var r = aA(t);
                                    return !(r === n || !aa(r) || aE(r)) && ("fixed" === aS(r).position || e(r, n))
                                }(e, a)) ? r = r.filter(function(e) {
                                    return e !== a
                                }) : i = s, a = aA(a)
                            }
                            return t.set(e, r), r
                        }(t, this._c) : [].concat(n)).concat([r]),
                        a = o[0],
                        s = o.reduce(function(e, n) {
                            var r = aI(t, n, i);
                            return e.top = ok(r.top, e.top), e.right = oH(r.right, e.right), e.bottom = oH(r.bottom, e.bottom), e.left = ok(r.left, e.left), e
                        }, aI(t, a, i));
                    return {
                        width: s.right - s.left,
                        height: s.bottom - s.top,
                        x: s.left,
                        y: s.top
                    }
                },
                getOffsetParent: ak,
                getElementRects: function(e) {
                    return rj(function() {
                        var t, n, r, i;
                        return rF(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    return t = this.getOffsetParent || ak, [4, (0, this.getDimensions)(e.floating)];
                                case 1:
                                    return n = o.sent(), r = {}, i = [e.reference], [4, t(e.floating)];
                                case 2:
                                    return [2, (r.reference = aB.apply(void 0, i.concat([o.sent(), e.strategy])), r.floating = {
                                        x: 0,
                                        y: 0,
                                        width: n.width,
                                        height: n.height
                                    }, r)]
                            }
                        })
                    }).call(this)
                },
                getClientRects: function(e) {
                    return Array.from(e.getClientRects())
                },
                getDimensions: function(e) {
                    var t = a_(e);
                    return {
                        width: t.width,
                        height: t.height
                    }
                },
                getScale: aC,
                isElement: aa,
                isRTL: function(e) {
                    return "rtl" === aS(e).direction
                }
            };

            function aF(e, t) {
                return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
            }

            function aV(e, t, n, r) {
                void 0 === r && (r = {});
                var i, o = r.ancestorScroll,
                    a = void 0 === o || o,
                    s = r.ancestorResize,
                    l = void 0 === s || s,
                    u = r.elementResize,
                    c = void 0 === u ? "function" == typeof ResizeObserver : u,
                    d = r.layoutShift,
                    f = void 0 === d ? "function" == typeof IntersectionObserver : d,
                    h = r.animationFrame,
                    p = void 0 !== h && h,
                    m = aP(e),
                    v = a || l ? ef(m ? aT(m) : []).concat(ef(aT(t))) : [];
                v.forEach(function(e) {
                    a && e.addEventListener("scroll", n, {
                        passive: !0
                    }), l && e.addEventListener("resize", n)
                });
                var g = m && f ? function(e, t) {
                        var n, r = null,
                            i = ai(e);

                        function o() {
                            var e;
                            clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                        }
                        return ! function a(s, l) {
                            void 0 === s && (s = !1), void 0 === l && (l = 1), o();
                            var u = e.getBoundingClientRect(),
                                c = u.left,
                                d = u.top,
                                f = u.width,
                                h = u.height;
                            if (s || t(), f && h) {
                                var p = {
                                        rootMargin: -oF(d) + "px " + -oF(i.clientWidth - (c + f)) + "px " + -oF(i.clientHeight - (d + h)) + "px " + -oF(c) + "px",
                                        threshold: ok(0, oH(1, l)) || 1
                                    },
                                    m = !0;
                                try {
                                    r = new IntersectionObserver(v, et(Z({}, p), {
                                        root: i.ownerDocument
                                    }))
                                } catch (e) {
                                    r = new IntersectionObserver(v, p)
                                }
                                r.observe(e)
                            }

                            function v(t) {
                                var r = t[0].intersectionRatio;
                                if (r !== l) {
                                    if (!m) return a();
                                    r ? a(!1, r) : n = setTimeout(function() {
                                        a(!1, 1e-7)
                                    }, 1e3)
                                }
                                1 !== r || aF(u, e.getBoundingClientRect()) || a(), m = !1
                            }
                        }(!0), o
                    }(m, n) : null,
                    y = -1,
                    b = null;
                c && (b = new ResizeObserver(function(e) {
                    var r = ee(e, 1)[0];
                    r && r.target === m && b && (b.unobserve(t), cancelAnimationFrame(y), y = requestAnimationFrame(function() {
                        var e;
                        null == (e = b) || e.observe(t)
                    })), n()
                }), m && !p && b.observe(m), b.observe(t));
                var E = p ? aR(e) : null;
                return p && function t() {
                        var r = aR(e);
                        E && !aF(E, r) && n(), E = r, i = requestAnimationFrame(t)
                    }(), n(),
                    function() {
                        var e;
                        v.forEach(function(e) {
                            a && e.removeEventListener("scroll", n), l && e.removeEventListener("resize", n)
                        }), null == g || g(), null == (e = b) || e.disconnect(), b = null, p && cancelAnimationFrame(i)
                    }
            }
            var aW = function(e) {
                    return {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            return rj(function() {
                                var n, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S, w, A, T, x, _, P, C, O, N, R, L, D, M, I, B, U, H;
                                return rF(this, function(k) {
                                    switch (k.label) {
                                        case 0:
                                            if (n = t.x, r = t.y, i = t.placement, o = t.rects, a = t.platform, s = t.elements, l = t.middlewareData, c = (u = oY(e, t) || {}).element, f = void 0 === (d = u.padding) ? 0 : d, null == c) return [2, {}];
                                            return h = o4(f), p = {
                                                x: n,
                                                y: r
                                            }, v = oZ(m = oK(oJ(i))), [4, a.getDimensions(c)];
                                        case 1:
                                            return g = k.sent(), b = (y = "y" === m) ? "top" : "left", E = y ? "bottom" : "right", S = y ? "clientHeight" : "clientWidth", w = o.reference[v] + o.reference[m] - p[m] - o.floating[v], A = p[m] - o.reference[m], [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(c)];
                                        case 2:
                                            if (_ = !(x = (T = k.sent()) ? T[S] : 0)) return [3, 4];
                                            return [4, null == a.isElement ? void 0 : a.isElement(T)];
                                        case 3:
                                            _ = !k.sent(), k.label = 4;
                                        case 4:
                                            return _ && (x = s.floating[S] || o.floating[v]), P = w / 2 - A / 2, C = x / 2 - g[v] / 2 - 1, O = oH(h[b], C), N = oH(h[E], C), R = O, L = x - g[v] - N, M = ok(R, oH(D = x / 2 - g[v] / 2 + P, L)), B = (I = !l.arrow && null != oX(i) && D !== M && o.reference[v] / 2 - (D < R ? O : N) - g[v] / 2 < 0) ? D < R ? D - R : D - L : 0, [2, (K(H = {}, m, p[m] + B), K(H, "data", Z((K(U = {}, m, M), K(U, "centerOffset", D - M - B), U), I && {
                                                alignmentOffset: B
                                            })), K(H, "reset", I), H)]
                                    }
                                })
                            })()
                        }
                    }
                },
                aG = function(e, t, n) {
                    var r, i = new Map,
                        o = Z({
                            platform: aj
                        }, n),
                        a = et(Z({}, o.platform), {
                            _c: i
                        });
                    return r = et(Z({}, o), {
                        platform: a
                    }), rj(function() {
                        var n, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S, w, A, T, x, _, P, C;
                        return rF(this, function(O) {
                            switch (O.label) {
                                case 0:
                                    return i = void 0 === (n = r.placement) ? "bottom" : n, a = void 0 === (o = r.strategy) ? "absolute" : o, l = void 0 === (s = r.middleware) ? [] : s, u = r.platform, c = l.filter(Boolean), [4, null == u.isRTL ? void 0 : u.isRTL(t)];
                                case 1:
                                    return d = O.sent(), [4, u.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 2:
                                    p = (h = o6(f = O.sent(), i, d)).x, m = h.y, v = i, g = {}, y = 0, b = 0, O.label = 3;
                                case 3:
                                    if (!(b < c.length)) return [3, 11];
                                    return S = (E = c[b]).name, [4, (0, E.fn)({
                                        x: p,
                                        y: m,
                                        initialPlacement: i,
                                        placement: v,
                                        strategy: a,
                                        middlewareData: g,
                                        rects: f,
                                        platform: u,
                                        elements: {
                                            reference: e,
                                            floating: t
                                        }
                                    })];
                                case 4:
                                    if (A = (w = O.sent()).x, T = w.y, x = w.data, _ = w.reset, p = null != A ? A : p, m = null != T ? T : m, g = et(Z({}, g), K({}, S, Z({}, g[S], x))), !(_ && y <= 50)) return [3, 10];
                                    if (y++, (void 0 === _ ? "undefined" : ei(_)) !== "object") return [3, 9];
                                    if (_.placement && (v = _.placement), !_.rects) return [3, 8];
                                    if (!0 !== _.rects) return [3, 6];
                                    return [4, u.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 5:
                                    return P = O.sent(), [3, 7];
                                case 6:
                                    P = _.rects, O.label = 7;
                                case 7:
                                    f = P, O.label = 8;
                                case 8:
                                    p = (C = o6(f, v, d)).x, m = C.y, O.label = 9;
                                case 9:
                                    b = -1, O.label = 10;
                                case 10:
                                    return b++, [3, 3];
                                case 11:
                                    return [2, {
                                        x: p,
                                        y: m,
                                        placement: v,
                                        strategy: a,
                                        middlewareData: g
                                    }]
                            }
                        })
                    })()
                },
                aY = "u" > typeof document ? U.useLayoutEffect : function() {};

            function az(e, t) {
                if (e === t) return !0;
                if ((void 0 === e ? "undefined" : ei(e)) !== (void 0 === t ? "undefined" : ei(t))) return !1;
                if ("function" == typeof e && e.toString() === t.toString()) return !0;
                if (e && t && (void 0 === e ? "undefined" : ei(e)) === "object") {
                    if (Array.isArray(e)) {
                        if ((n = e.length) !== t.length) return !1;
                        for (r = n; 0 != r--;)
                            if (!az(e[r], t[r])) return !1;
                        return !0
                    }
                    if ((n = (i = Object.keys(e)).length) !== Object.keys(t).length) return !1;
                    for (r = n; 0 != r--;)
                        if (!({}).hasOwnProperty.call(t, i[r])) return !1;
                    for (r = n; 0 != r--;) {
                        var n, r, i, o = i[r];
                        if (("_owner" !== o || !e.$$typeof) && !az(e[o], t[o])) return !1
                    }
                    return !0
                }
                return e != e && t != t
            }

            function aX(e) {
                return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
            }

            function aK(e, t) {
                var n = aX(e);
                return Math.round(t * n) / n
            }

            function aZ(e) {
                var t = U.useRef(e);
                return aY(function() {
                    t.current = e
                }), t
            }
            var aq = function(e, t) {
                    var n;
                    return et(Z({}, (void 0 === (n = e) && (n = 0), {
                        name: "offset",
                        options: n,
                        fn: function(e) {
                            return rj(function() {
                                var t, r, i, o, a, s, l;
                                return rF(this, function(u) {
                                    switch (u.label) {
                                        case 0:
                                            var c;
                                            return i = e.x, o = e.y, a = e.placement, s = e.middlewareData, [4, (c = n, rj(function() {
                                                var t, n, r, i, o, a, s, l, u, d, f, h, p, m;
                                                return rF(this, function(v) {
                                                    switch (v.label) {
                                                        case 0:
                                                            return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                        case 1:
                                                            return i = v.sent(), o = oz(t), a = oX(t), s = "y" === oJ(t), l = ae.has(o) ? -1 : 1, u = i && s ? -1 : 1, h = (f = "number" == typeof(d = oY(c, e)) ? {
                                                                mainAxis: d,
                                                                crossAxis: 0,
                                                                alignmentAxis: null
                                                            } : {
                                                                mainAxis: d.mainAxis || 0,
                                                                crossAxis: d.crossAxis || 0,
                                                                alignmentAxis: d.alignmentAxis
                                                            }).mainAxis, p = f.crossAxis, m = f.alignmentAxis, a && "number" == typeof m && (p = "end" === a ? -1 * m : m), [2, s ? {
                                                                x: p * u,
                                                                y: h * l
                                                            } : {
                                                                x: h * l,
                                                                y: p * u
                                                            }]
                                                    }
                                                })
                                            })())];
                                        case 1:
                                            if (l = u.sent(), a === (null == (t = s.offset) ? void 0 : t.placement) && null != (r = s.arrow) && r.alignmentOffset) return [2, {}];
                                            return [2, {
                                                x: i + l.x,
                                                y: o + l.y,
                                                data: et(Z({}, l), {
                                                    placement: a
                                                })
                                            }]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                aJ = function(e, t) {
                    var n;
                    return et(Z({}, (void 0 === (n = e) && (n = {}), {
                        name: "shift",
                        options: n,
                        fn: function(e) {
                            return rj(function() {
                                var t, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S, w, A, T, x, _, P, C, O;
                                return rF(this, function(N) {
                                    switch (N.label) {
                                        case 0:
                                            return t = e.x, r = e.y, i = e.placement, s = void 0 === (a = (o = oY(n, e)).mainAxis) || a, u = void 0 !== (l = o.crossAxis) && l, d = void 0 === (c = o.limiter) ? {
                                                fn: function(e) {
                                                    return {
                                                        x: e.x,
                                                        y: e.y
                                                    }
                                                }
                                            } : c, f = eP(o, ["mainAxis", "crossAxis", "limiter"]), h = {
                                                x: t,
                                                y: r
                                            }, [4, o7(e, f)];
                                        case 1:
                                            return p = N.sent(), g = h[v = oK(m = oJ(oz(i)))], y = h[m], s && (b = "y" === v ? "top" : "left", E = "y" === v ? "bottom" : "right", S = g + p[b], w = g - p[E], g = ok(S, oH(g, w))), u && (A = "y" === m ? "top" : "left", T = "y" === m ? "bottom" : "right", x = y + p[A], _ = y - p[T], y = ok(x, oH(y, _))), C = d.fn(et(Z({}, e), (K(P = {}, v, g), K(P, m, y), P))), [2, et(Z({}, C), {
                                                data: {
                                                    x: C.x - t,
                                                    y: C.y - r,
                                                    enabled: (K(O = {}, v, s), K(O, m, u), O)
                                                }
                                            })]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                a$ = function(e, t) {
                    var n;
                    return et(Z({}, (void 0 === (n = e) && (n = {}), {
                        options: n,
                        fn: function(e) {
                            var t, r = e.x,
                                i = e.y,
                                o = e.placement,
                                a = e.rects,
                                s = e.middlewareData,
                                l = oY(n, e),
                                u = l.offset,
                                c = l.mainAxis,
                                d = l.crossAxis,
                                f = {
                                    x: r,
                                    y: i
                                },
                                h = oJ(o),
                                p = oK(h),
                                m = f[p],
                                v = f[h],
                                g = oY(void 0 === u ? 0 : u, e),
                                y = "number" == typeof g ? {
                                    mainAxis: g,
                                    crossAxis: 0
                                } : Z({
                                    mainAxis: 0,
                                    crossAxis: 0
                                }, g);
                            if (void 0 === c || c) {
                                var b = "y" === p ? "height" : "width",
                                    E = a.reference[p] - a.floating[b] + y.mainAxis,
                                    S = a.reference[p] + a.reference[b] - y.mainAxis;
                                m < E ? m = E : m > S && (m = S)
                            }
                            if (void 0 === d || d) {
                                var w, A, T = "y" === p ? "width" : "height",
                                    x = ae.has(oz(o)),
                                    _ = a.reference[h] - a.floating[T] + (x && (null == (w = s.offset) ? void 0 : w[h]) || 0) + (x ? 0 : y.crossAxis),
                                    P = a.reference[h] + a.reference[T] + (x ? 0 : (null == (A = s.offset) ? void 0 : A[h]) || 0) - (x ? y.crossAxis : 0);
                                v < _ ? v = _ : v > P && (v = P)
                            }
                            return K(t = {}, p, m), K(t, h, v), t
                        }
                    })), {
                        options: [e, t]
                    })
                },
                aQ = function(e, t) {
                    var n;
                    return et(Z({}, (void 0 === (n = e) && (n = {}), {
                        name: "flip",
                        options: n,
                        fn: function(e) {
                            return rj(function() {
                                var t, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S, w, A, T, x, _, P, C, O, N, R, L, D, M, I, B, U, H, k, j, F;
                                return rF(this, function(V) {
                                    var W, G, Y, z, X, K, Z, q, J, $, Q, ee, et, en, er;
                                    switch (V.label) {
                                        case 0:
                                            if (i = e.placement, o = e.middlewareData, a = e.rects, s = e.initialPlacement, l = e.platform, u = e.elements, f = void 0 === (d = (c = oY(n, e)).mainAxis) || d, p = void 0 === (h = c.crossAxis) || h, m = c.fallbackPlacements, g = void 0 === (v = c.fallbackStrategy) ? "bestFit" : v, b = void 0 === (y = c.fallbackAxisSideDirection) ? "none" : y, S = void 0 === (E = c.flipAlignment) || E, w = eP(c, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = o.arrow) && t.alignmentOffset) return [2, {}];
                                            return A = oz(i), T = oJ(s), x = oz(s) === s, [4, null == l.isRTL ? void 0 : l.isRTL(u.floating)];
                                        case 1:
                                            return _ = V.sent(), P = m || (x || !S ? [o3(s)] : (G = o3(W = s), [o$(W), G, o$(G)])), C = "none" !== b, !m && C && (O = P).push.apply(O, ef((Y = s, z = S, X = b, K = _, Z = oX(Y), q = function(e, t, n) {
                                                switch (e) {
                                                    case "top":
                                                    case "bottom":
                                                        if (n) return t ? o0 : oQ;
                                                        return t ? oQ : o0;
                                                    case "left":
                                                    case "right":
                                                        return t ? o1 : o2;
                                                    default:
                                                        return []
                                                }
                                            }(oz(Y), "start" === X, K), Z && (q = q.map(function(e) {
                                                return e + "-" + Z
                                            }), z && (q = q.concat(q.map(o$)))), q))), N = [s].concat(ef(P)), [4, o7(e, w)];
                                        case 2:
                                            if (R = V.sent(), L = [], D = (null == (r = o.flip) ? void 0 : r.overflows) || [], f && L.push(R[A]), p && (J = i, $ = a, void 0 === (Q = _) && (Q = !1), ee = oX(J), en = oZ(et = oK(oJ(J))), er = "x" === et ? ee === (Q ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", $.reference[en] > $.floating[en] && (er = o3(er)), M = [er, o3(er)], L.push(R[M[0]], R[M[1]])), D = ef(D).concat([{
                                                    placement: i,
                                                    overflows: L
                                                }]), !L.every(function(e) {
                                                    return e <= 0
                                                })) {
                                                if ((H = N[U = ((null == (I = o.flip) ? void 0 : I.index) || 0) + 1]) && ("alignment" !== p || T === oJ(H) || D.every(function(e) {
                                                        return oJ(e.placement) !== T || e.overflows[0] > 0
                                                    }))) return [2, {
                                                    data: {
                                                        index: U,
                                                        overflows: D
                                                    },
                                                    reset: {
                                                        placement: H
                                                    }
                                                }];
                                                if (!(k = null == (B = D.filter(function(e) {
                                                        return e.overflows[0] <= 0
                                                    }).sort(function(e, t) {
                                                        return e.overflows[1] - t.overflows[1]
                                                    })[0]) ? void 0 : B.placement)) switch (g) {
                                                    case "bestFit":
                                                        (F = null == (j = D.filter(function(e) {
                                                            if (C) {
                                                                var t = oJ(e.placement);
                                                                return t === T || "y" === t
                                                            }
                                                            return !0
                                                        }).map(function(e) {
                                                            return [e.placement, e.overflows.filter(function(e) {
                                                                return e > 0
                                                            }).reduce(function(e, t) {
                                                                return e + t
                                                            }, 0)]
                                                        }).sort(function(e, t) {
                                                            return e[1] - t[1]
                                                        })[0]) ? void 0 : j[0]) && (k = F);
                                                        break;
                                                    case "initialPlacement":
                                                        k = s
                                                }
                                                if (i !== k) return [2, {
                                                    reset: {
                                                        placement: k
                                                    }
                                                }]
                                            }
                                            return [2, {}]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                a0 = function(e, t) {
                    var n;
                    return et(Z({}, (void 0 === (n = e) && (n = {}), {
                        name: "size",
                        options: n,
                        fn: function(e) {
                            return rj(function() {
                                var t, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S, w, A, T, x, _, P, C, O, N, R;
                                return rF(this, function(L) {
                                    switch (L.label) {
                                        case 0:
                                            return i = e.placement, o = e.rects, a = e.platform, s = e.elements, c = void 0 === (u = (l = oY(n, e)).apply) ? function() {} : u, [4, o7(e, eP(l, ["apply"]))];
                                        case 1:
                                            if (d = L.sent(), f = oz(i), h = oX(i), p = "y" === oJ(i), v = (m = o.floating).width, g = m.height, "top" !== f && "bottom" !== f) return [3, 3];
                                            return y = f, [4, null == a.isRTL ? void 0 : a.isRTL(s.floating)];
                                        case 2:
                                            return b = h === (L.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                        case 3:
                                            b = f, y = "end" === h ? "top" : "bottom", L.label = 4;
                                        case 4:
                                            return E = g - d.top - d.bottom, S = v - d.left - d.right, w = oH(g - d[y], E), A = oH(v - d[b], S), T = !e.middlewareData.shift, x = w, _ = A, null != (t = e.middlewareData.shift) && t.enabled.x && (_ = S), null != (r = e.middlewareData.shift) && r.enabled.y && (x = E), T && !h && (P = ok(d.left, 0), C = ok(d.right, 0), O = ok(d.top, 0), N = ok(d.bottom, 0), p ? _ = v - 2 * (0 !== P || 0 !== C ? P + C : ok(d.left, d.right)) : x = g - 2 * (0 !== O || 0 !== N ? O + N : ok(d.top, d.bottom))), [4, c(et(Z({}, e), {
                                                availableWidth: _,
                                                availableHeight: x
                                            }))];
                                        case 5:
                                            return L.sent(), [4, a.getDimensions(s.floating)];
                                        case 6:
                                            if (R = L.sent(), v !== R.width || g !== R.height) return [2, {
                                                reset: {
                                                    rects: !0
                                                }
                                            }];
                                            return [2, {}]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                a1 = function(e, t) {
                    var n;
                    return et(Z({}, (void 0 === (n = e) && (n = {}), {
                        name: "hide",
                        options: n,
                        fn: function(e) {
                            return rj(function() {
                                var t, r, i, o, a, s, l;
                                return rF(this, function(u) {
                                    switch (u.label) {
                                        case 0:
                                            switch (t = e.rects, o = void 0 === (i = (r = oY(n, e)).strategy) ? "referenceHidden" : i, a = eP(r, ["strategy"]), o) {
                                                case "referenceHidden":
                                                    return [3, 1];
                                                case "escaped":
                                                    return [3, 3]
                                            }
                                            return [3, 5];
                                        case 1:
                                            return [4, o7(e, et(Z({}, a), {
                                                elementContext: "reference"
                                            }))];
                                        case 2:
                                            return [2, {
                                                data: {
                                                    referenceHiddenOffsets: s = o8(u.sent(), t.reference),
                                                    referenceHidden: o9(s)
                                                }
                                            }];
                                        case 3:
                                            return [4, o7(e, et(Z({}, a), {
                                                altBoundary: !0
                                            }))];
                                        case 4:
                                            return [2, {
                                                data: {
                                                    escapedOffsets: l = o8(u.sent(), t.floating),
                                                    escaped: o9(l)
                                                }
                                            }];
                                        case 5:
                                            return [2, {}];
                                        case 6:
                                            return [2]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                a2 = function(e, t) {
                    return et(Z({}, {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            var n = "function" == typeof e ? e(t) : e,
                                r = n.element,
                                i = n.padding;
                            return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? aW({
                                element: r.current,
                                padding: i
                            }).fn(t) : {} : r ? aW({
                                element: r,
                                padding: i
                            }).fn(t) : {}
                        }
                    }), {
                        options: [e, t]
                    })
                },
                a3 = U.forwardRef(function(e, t) {
                    var n = e.children,
                        r = eP(e, ["children"]),
                        i = U.Children.toArray(n),
                        o = i.find(a6);
                    if (o) {
                        var a = o.props.children,
                            s = i.map(function(e) {
                                return e !== o ? e : U.Children.count(a) > 1 ? U.Children.only(null) : U.isValidElement(a) ? a.props.children : null
                            });
                        return (0, B.jsx)(a4, et(Z({}, r), {
                            ref: t,
                            children: U.isValidElement(a) ? U.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, B.jsx)(a4, et(Z({}, r), {
                        ref: t,
                        children: n
                    }))
                });
            a3.displayName = "Slot";
            var a4 = U.forwardRef(function(e, t) {
                var n = e.children,
                    r = eP(e, ["children"]);
                if (U.isValidElement(n)) {
                    var i, o, a, s, l, u = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref;
                    return U.cloneElement(n, et(Z({}, function(e, t) {
                        var n = Z({}, t);
                        for (var r in t) ! function(r) {
                            var i = e[r],
                                o = t[r];
                            /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                o.apply(void 0, ef(t)), i.apply(void 0, ef(t))
                            } : i && (n[r] = i) : "style" === r ? n[r] = Z({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                        }(r);
                        return Z({}, e, n)
                    }(r, n.props)), {
                        ref: t ? oN(t, u) : u
                    }))
                }
                return U.Children.count(n) > 1 ? U.Children.only(null) : null
            });
            a4.displayName = "SlotClone";
            var a5 = function(e) {
                var t = e.children;
                return (0, B.jsx)(B.Fragment, {
                    children: t
                })
            };

            function a6(e) {
                return U.isValidElement(e) && e.type === a5
            }
            var a7 = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = U.forwardRef(function(e, n) {
                        var r = e.asChild,
                            i = eP(e, ["asChild"]),
                            o = r ? a3 : t;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, B.jsx)(o, et(Z({}, i), {
                            ref: n
                        }))
                    });
                    return n.displayName = "Primitive.".concat(t), et(Z({}, e), K({}, t, n))
                }, {}),
                a8 = U.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e.width,
                        i = e.height,
                        o = eP(e, ["children", "width", "height"]);
                    return (0, B.jsx)(a7.svg, et(Z({}, o), {
                        ref: t,
                        width: void 0 === r ? 10 : r,
                        height: void 0 === i ? 5 : i,
                        viewBox: "0 0 30 10",
                        preserveAspectRatio: "none",
                        children: e.asChild ? n : (0, B.jsx)("polygon", {
                            points: "0,0 30,0 15,10"
                        })
                    }))
                });

            function a9(e) {
                var t = U.useRef(e);
                return U.useEffect(function() {
                    t.current = e
                }), U.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(ef(r)))
                    }
                }, [])
            }
            a8.displayName = "Arrow";
            var se = "Popper",
                st = ee(oL(se), 2),
                sn = st[0],
                sr = st[1],
                si = ee(sn(se), 2),
                so = si[0],
                sa = si[1],
                ss = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = ee(U.useState(null), 2),
                        i = r[0],
                        o = r[1];
                    return (0, B.jsx)(so, {
                        scope: t,
                        anchor: i,
                        onAnchorChange: o,
                        children: n
                    })
                };
            ss.displayName = se;
            var sl = "PopperAnchor",
                su = U.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        i = eP(e, ["__scopePopper", "virtualRef"]),
                        o = sa(sl, n),
                        a = U.useRef(null),
                        s = oR(t, a);
                    return U.useEffect(function() {
                        o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
                    }), r ? null : (0, B.jsx)(a7.div, et(Z({}, i), {
                        ref: s
                    }))
                });
            su.displayName = sl;
            var sc = "PopperContent",
                sd = ee(sn(sc), 2),
                sf = sd[0],
                sh = sd[1],
                sp = U.forwardRef(function(e, t) {
                    var n, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S, w, A, T, x, _, P, C, O, N, R, L, D, M, I, H, j, F, V, W, G, Y, z, X, q, J, $, Q, en, er, ei, eo, ea, es, el, eu, ec = e.__scopePopper,
                        ed = e.side,
                        eh = e.sideOffset,
                        ep = e.align,
                        em = void 0 === ep ? "center" : ep,
                        ev = e.alignOffset,
                        eg = e.arrowPadding,
                        ey = e.avoidCollisions,
                        eb = void 0 === ey || ey,
                        eE = e.collisionBoundary,
                        eS = void 0 === eE ? [] : eE,
                        ew = e.collisionPadding,
                        eA = void 0 === ew ? 0 : ew,
                        eT = e.sticky,
                        ex = e.hideWhenDetached,
                        e_ = e.updatePositionStrategy,
                        eC = void 0 === e_ ? "optimized" : e_,
                        eO = e.onPlaced,
                        eN = eP(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        eR = sa(sc, ec),
                        eL = ee(U.useState(null), 2),
                        eD = eL[0],
                        eM = eL[1],
                        eI = oR(t, function(e) {
                            return eM(e)
                        }),
                        eB = ee(U.useState(null), 2),
                        eU = eB[0],
                        eH = eB[1],
                        ek = (r = (n = ee(U.useState(void 0), 2))[0], i = n[1], oM(function() {
                            if (eU) {
                                i({
                                    width: eU.offsetWidth,
                                    height: eU.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var o = r.borderBoxSize,
                                                a = Array.isArray(o) ? o[0] : o;
                                            t = a.inlineSize, n = a.blockSize
                                        } else t = eU.offsetWidth, n = eU.offsetHeight;
                                        i({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(eU, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(eU)
                                    }
                            }
                            i(void 0)
                        }, [eU]), r),
                        ej = null != (en = null == ek ? void 0 : ek.width) ? en : 0,
                        eF = null != (er = null == ek ? void 0 : ek.height) ? er : 0,
                        eV = "number" == typeof eA ? eA : Z({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, eA),
                        eW = Array.isArray(eS) ? eS : [eS],
                        eG = eW.length > 0,
                        eY = {
                            padding: eV,
                            boundary: eW.filter(sy),
                            altBoundary: eG
                        },
                        ez = (s = void 0 === (a = (o = {
                            strategy: "fixed",
                            placement: (void 0 === ed ? "bottom" : ed) + ("center" !== em ? "-" + em : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return aV.apply(void 0, ef(t).concat([{
                                    animationFrame: "always" === eC
                                }]))
                            },
                            elements: {
                                reference: eR.anchor
                            },
                            middleware: [aq({
                                mainAxis: (void 0 === eh ? 0 : eh) + eF,
                                alignmentAxis: void 0 === ev ? 0 : ev
                            }), eb && aJ(Z({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === eT ? "partial" : eT) ? a$() : void 0
                            }, eY)), eb && aQ(Z({}, eY)), a0(et(Z({}, eY), {
                                apply: function(e) {
                                    var t = e.elements,
                                        n = e.rects,
                                        r = e.availableWidth,
                                        i = e.availableHeight,
                                        o = n.reference,
                                        a = o.width,
                                        s = o.height,
                                        l = t.floating.style;
                                    l.setProperty("--radix-popper-available-width", "".concat(r, "px")), l.setProperty("--radix-popper-available-height", "".concat(i, "px")), l.setProperty("--radix-popper-anchor-width", "".concat(a, "px")), l.setProperty("--radix-popper-anchor-height", "".concat(s, "px"))
                                }
                            })), eU && a2({
                                element: eU,
                                padding: void 0 === eg ? 0 : eg
                            }), sb({
                                arrowWidth: ej,
                                arrowHeight: eF
                            }), void 0 !== ex && ex && a1(Z({
                                strategy: "referenceHidden"
                            }, eY))]
                        }).placement) ? "bottom" : a, u = void 0 === (l = o.strategy) ? "absolute" : l, d = void 0 === (c = o.middleware) ? [] : c, f = o.platform, m = (p = void 0 === (h = o.elements) ? {} : h).reference, v = p.floating, y = void 0 === (g = o.transform) || g, b = o.whileElementsMounted, E = o.open, w = (S = ee(U.useState({
                            x: 0,
                            y: 0,
                            strategy: u,
                            placement: s,
                            middlewareData: {},
                            isPositioned: !1
                        }), 2))[0], A = S[1], x = (T = ee(U.useState(d), 2))[0], _ = T[1], az(x, d) || _(d), C = (P = ee(U.useState(null), 2))[0], O = P[1], R = (N = ee(U.useState(null), 2))[0], L = N[1], D = U.useCallback(function(e) {
                            e !== j.current && (j.current = e, O(e))
                        }, []), M = U.useCallback(function(e) {
                            e !== F.current && (F.current = e, L(e))
                        }, []), I = m || C, H = v || R, j = U.useRef(null), F = U.useRef(null), V = U.useRef(w), W = null != b, G = aZ(b), Y = aZ(f), z = aZ(E), X = U.useCallback(function() {
                            if (j.current && F.current) {
                                var e = {
                                    placement: s,
                                    strategy: u,
                                    middleware: x
                                };
                                Y.current && (e.platform = Y.current), aG(j.current, F.current, e).then(function(e) {
                                    var t = et(Z({}, e), {
                                        isPositioned: !1 !== z.current
                                    });
                                    q.current && !az(V.current, t) && (V.current = t, k.flushSync(function() {
                                        A(t)
                                    }))
                                })
                            }
                        }, [x, s, u, Y, z]), aY(function() {
                            !1 === E && V.current.isPositioned && (V.current.isPositioned = !1, A(function(e) {
                                return et(Z({}, e), {
                                    isPositioned: !1
                                })
                            }))
                        }, [E]), q = U.useRef(!1), aY(function() {
                            return q.current = !0,
                                function() {
                                    q.current = !1
                                }
                        }, []), aY(function() {
                            if (I && (j.current = I), H && (F.current = H), I && H) {
                                if (G.current) return G.current(I, H, X);
                                X()
                            }
                        }, [I, H, X, G, W]), J = U.useMemo(function() {
                            return {
                                reference: j,
                                floating: F,
                                setReference: D,
                                setFloating: M
                            }
                        }, [D, M]), $ = U.useMemo(function() {
                            return {
                                reference: I,
                                floating: H
                            }
                        }, [I, H]), Q = U.useMemo(function() {
                            var e = {
                                position: u,
                                left: 0,
                                top: 0
                            };
                            if (!$.floating) return e;
                            var t = aK($.floating, w.x),
                                n = aK($.floating, w.y);
                            return y ? Z(et(Z({}, e), {
                                transform: "translate(" + t + "px, " + n + "px)"
                            }), aX($.floating) >= 1.5 && {
                                willChange: "transform"
                            }) : {
                                position: u,
                                left: t,
                                top: n
                            }
                        }, [u, y, $.floating, w.x, w.y]), U.useMemo(function() {
                            return et(Z({}, w), {
                                update: X,
                                refs: J,
                                elements: $,
                                floatingStyles: Q
                            })
                        }, [w, X, J, $, Q])),
                        eX = ez.refs,
                        eK = ez.floatingStyles,
                        eZ = ez.placement,
                        eq = ez.isPositioned,
                        eJ = ez.middlewareData,
                        e$ = ee(sE(eZ), 2),
                        eQ = e$[0],
                        e0 = e$[1],
                        e1 = a9(eO);
                    oM(function() {
                        eq && (null == e1 || e1())
                    }, [eq, e1]);
                    var e2 = null == (ei = eJ.arrow) ? void 0 : ei.x,
                        e3 = null == (eo = eJ.arrow) ? void 0 : eo.y,
                        e4 = (null == (ea = eJ.arrow) ? void 0 : ea.centerOffset) !== 0,
                        e5 = ee(U.useState(), 2),
                        e6 = e5[0],
                        e7 = e5[1];
                    return oM(function() {
                        eD && e7(window.getComputedStyle(eD).zIndex)
                    }, [eD]), (0, B.jsx)("div", {
                        ref: eX.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: Z(et(Z({}, eK), K({
                            transform: eq ? eK.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: e6
                        }, "--radix-popper-transform-origin", [null == (es = eJ.transformOrigin) ? void 0 : es.x, null == (el = eJ.transformOrigin) ? void 0 : el.y].join(" "))), (null == (eu = eJ.hide) ? void 0 : eu.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, B.jsx)(sf, {
                            scope: ec,
                            placedSide: eQ,
                            onArrowChange: eH,
                            arrowX: e2,
                            arrowY: e3,
                            shouldHideArrow: e4,
                            children: (0, B.jsx)(a7.div, et(Z({
                                "data-side": eQ,
                                "data-align": e0
                            }, eN), {
                                ref: eI,
                                style: et(Z({}, eN.style), {
                                    animation: eq ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            sp.displayName = sc;
            var sm = "PopperArrow",
                sv = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                sg = U.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        i = eP(e, ["__scopePopper"]),
                        o = sh(sm, r),
                        a = sv[o.placedSide];
                    return (0, B.jsx)("span", {
                        ref: o.onArrowChange,
                        style: (K(n = {
                            position: "absolute",
                            left: o.arrowX,
                            top: o.arrowY
                        }, a, 0), K(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [o.placedSide]), K(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [o.placedSide]), K(n, "visibility", o.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, B.jsx)(a8, et(Z({}, i), {
                            ref: t,
                            style: et(Z({}, i.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function sy(e) {
                return null !== e
            }
            sg.displayName = sm;
            var sb = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, i, o, a, s = t.placement,
                            l = t.rects,
                            u = t.middlewareData,
                            c = (null == (i = u.arrow) ? void 0 : i.centerOffset) !== 0,
                            d = c ? 0 : e.arrowWidth,
                            f = c ? 0 : e.arrowHeight,
                            h = ee(sE(s), 2),
                            p = h[0],
                            m = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [h[1]],
                            v = (null != (n = null == (o = u.arrow) ? void 0 : o.x) ? n : 0) + d / 2,
                            g = (null != (r = null == (a = u.arrow) ? void 0 : a.y) ? r : 0) + f / 2,
                            y = "",
                            b = "";
                        return "bottom" === p ? (y = c ? m : "".concat(v, "px"), b = "".concat(-f, "px")) : "top" === p ? (y = c ? m : "".concat(v, "px"), b = "".concat(l.floating.height + f, "px")) : "right" === p ? (y = "".concat(-f, "px"), b = c ? m : "".concat(g, "px")) : "left" === p && (y = "".concat(l.floating.width + f, "px"), b = c ? m : "".concat(g, "px")), {
                            data: {
                                x: y,
                                y: b
                            }
                        }
                    }
                }
            };

            function sE(e) {
                var t = ee(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var sS = U.forwardRef(function(e, t) {
                var n, r, i = e.container,
                    o = eP(e, ["container"]),
                    a = ee(U.useState(!1), 2),
                    s = a[0],
                    l = a[1];
                oM(function() {
                    return l(!0)
                }, []);
                var u = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                return u ? j().createPortal((0, B.jsx)(a7.div, et(Z({}, o), {
                    ref: t
                })), u) : null
            });
            sS.displayName = "Portal";
            var sw = function(e) {
                var t, n, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y = e.present,
                    b = e.children,
                    E = (t = y, o = (i = ee(U.useState(), 2))[0], a = i[1], s = U.useRef({}), l = U.useRef(t), u = U.useRef("none"), d = (c = ee((n = t ? "mounted" : "unmounted", r = {
                        mounted: {
                            UNMOUNT: "unmounted",
                            ANIMATION_OUT: "unmountSuspended"
                        },
                        unmountSuspended: {
                            MOUNT: "mounted",
                            ANIMATION_END: "unmounted"
                        },
                        unmounted: {
                            MOUNT: "mounted"
                        }
                    }, U.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = c[1], U.useEffect(function() {
                        var e = sA(s.current);
                        u.current = "mounted" === d ? e : "none"
                    }, [d]), oM(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = u.current,
                                i = sA(e);
                            t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                        }
                    }, [t, f]), oM(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = sA(s.current).includes(e.animationName);
                                    if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (u.current = sA(s.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [o, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: U.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    S = "function" == typeof b ? b({
                        present: E.isPresent
                    }) : U.Children.only(b),
                    w = oR(E.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = S).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
                return "function" == typeof b || E.isPresent ? U.cloneElement(S, {
                    ref: w
                }) : null
            };

            function sA(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            sw.displayName = "Presence";
            var sT = U.forwardRef(function(e, t) {
                return (0, B.jsx)(a7.span, et(Z({}, e), {
                    ref: t,
                    style: Z({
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
                    }, e.style)
                }))
            });
            sT.displayName = "VisuallyHidden";
            var sx = ee(oL("Tooltip", [sr]), 2),
                s_ = sx[0];
            sx[1];
            var sP = sr(),
                sC = "TooltipProvider",
                sO = "tooltip.open",
                sN = ee(s_(sC), 2),
                sR = sN[0],
                sL = sN[1],
                sD = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.delayDuration,
                        r = e.skipDelayDuration,
                        i = void 0 === r ? 300 : r,
                        o = e.disableHoverableContent,
                        a = e.children,
                        s = ee(U.useState(!0), 2),
                        l = s[0],
                        u = s[1],
                        c = U.useRef(!1),
                        d = U.useRef(0);
                    return U.useEffect(function() {
                        var e = d.current;
                        return function() {
                            return window.clearTimeout(e)
                        }
                    }, []), (0, B.jsx)(sR, {
                        scope: t,
                        isOpenDelayed: l,
                        delayDuration: void 0 === n ? 700 : n,
                        onOpen: U.useCallback(function() {
                            window.clearTimeout(d.current), u(!1)
                        }, []),
                        onClose: U.useCallback(function() {
                            window.clearTimeout(d.current), d.current = window.setTimeout(function() {
                                return u(!0)
                            }, i)
                        }, [i]),
                        isPointerInTransitRef: c,
                        onPointerInTransitChange: U.useCallback(function(e) {
                            c.current = e
                        }, []),
                        disableHoverableContent: void 0 !== o && o,
                        children: a
                    })
                };
            sD.displayName = sC;
            var sM = "Tooltip",
                sI = ee(s_(sM), 2),
                sB = sI[0],
                sU = sI[1],
                sH = function(e) {
                    var t, n, r, i, o, a, s, l, u, c, d, f, h, p, m, v, g, y, b, E, S = e.__scopeTooltip,
                        w = e.children,
                        A = e.open,
                        T = e.defaultOpen,
                        x = e.onOpenChange,
                        _ = e.disableHoverableContent,
                        P = e.delayDuration,
                        C = sL(sM, e.__scopeTooltip),
                        O = sP(S),
                        N = ee(U.useState(null), 2),
                        R = N[0],
                        L = N[1],
                        D = (u = (l = ee(U.useState(oI()), 2))[0], c = l[1], oM(function() {
                            c(function(e) {
                                return null != e ? e : String(oB++)
                            })
                        }, [void 0]), u ? "radix-".concat(u) : ""),
                        M = U.useRef(0),
                        I = null != _ ? _ : C.disableHoverableContent,
                        H = null != P ? P : C.delayDuration,
                        k = U.useRef(!1),
                        j = ee((f = (d = {
                            prop: A,
                            defaultProp: void 0 !== T && T,
                            onChange: function(e) {
                                e ? (C.onOpen(), document.dispatchEvent(new CustomEvent(sO))) : C.onClose(), null == x || x(e)
                            }
                        }).prop, v = (m = ee((n = (t = {
                            defaultProp: d.defaultProp,
                            onChange: p = void 0 === (h = d.onChange) ? function() {} : h
                        }).defaultProp, r = t.onChange, o = ee(i = U.useState(n), 1)[0], a = U.useRef(o), s = a9(r), U.useEffect(function() {
                            a.current !== o && (s(o), a.current = o)
                        }, [o, a, s]), i), 2))[0], g = m[1], b = (y = void 0 !== f) ? f : v, E = a9(p), [b, U.useCallback(function(e) {
                            if (y) {
                                var t = "function" == typeof e ? e(f) : e;
                                t !== f && E(t)
                            } else g(e)
                        }, [y, f, g, E])]), 2),
                        F = j[0],
                        V = void 0 !== F && F,
                        W = j[1],
                        G = U.useMemo(function() {
                            return V ? k.current ? "delayed-open" : "instant-open" : "closed"
                        }, [V]),
                        Y = U.useCallback(function() {
                            window.clearTimeout(M.current), M.current = 0, k.current = !1, W(!0)
                        }, [W]),
                        z = U.useCallback(function() {
                            window.clearTimeout(M.current), M.current = 0, W(!1)
                        }, [W]),
                        X = U.useCallback(function() {
                            window.clearTimeout(M.current), M.current = window.setTimeout(function() {
                                k.current = !0, W(!0), M.current = 0
                            }, H)
                        }, [H, W]);
                    return U.useEffect(function() {
                        return function() {
                            M.current && (window.clearTimeout(M.current), M.current = 0)
                        }
                    }, []), (0, B.jsx)(ss, et(Z({}, O), {
                        children: (0, B.jsx)(sB, {
                            scope: S,
                            contentId: D,
                            open: V,
                            stateAttribute: G,
                            trigger: R,
                            onTriggerChange: L,
                            onTriggerEnter: U.useCallback(function() {
                                C.isOpenDelayed ? X() : Y()
                            }, [C.isOpenDelayed, X, Y]),
                            onTriggerLeave: U.useCallback(function() {
                                I ? z() : (window.clearTimeout(M.current), M.current = 0)
                            }, [z, I]),
                            onOpen: Y,
                            onClose: z,
                            disableHoverableContent: I,
                            children: w
                        })
                    }))
                };
            sH.displayName = sM;
            var sk = "TooltipTrigger",
                sj = U.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = eP(e, ["__scopeTooltip"]),
                        i = sU(sk, n),
                        o = sL(sk, n),
                        a = sP(n),
                        s = oR(t, U.useRef(null), i.onTriggerChange),
                        l = U.useRef(!1),
                        u = U.useRef(!1),
                        c = U.useCallback(function() {
                            return l.current = !1
                        }, []);
                    return U.useEffect(function() {
                        return function() {
                            return document.removeEventListener("pointerup", c)
                        }
                    }, [c]), (0, B.jsx)(su, et(Z({
                        asChild: !0
                    }, a), {
                        children: (0, B.jsx)(a7.button, et(Z({
                            "aria-describedby": i.open ? i.contentId : void 0,
                            "data-state": i.stateAttribute
                        }, r), {
                            ref: s,
                            onPointerMove: oC(e.onPointerMove, function(e) {
                                "touch" !== e.pointerType && (u.current || o.isPointerInTransitRef.current || (i.onTriggerEnter(), u.current = !0))
                            }),
                            onPointerLeave: oC(e.onPointerLeave, function() {
                                i.onTriggerLeave(), u.current = !1
                            }),
                            onPointerDown: oC(e.onPointerDown, function() {
                                l.current = !0, document.addEventListener("pointerup", c, {
                                    once: !0
                                })
                            }),
                            onFocus: oC(e.onFocus, function() {
                                l.current || i.onOpen()
                            }),
                            onBlur: oC(e.onBlur, i.onClose),
                            onClick: oC(e.onClick, i.onClose)
                        }))
                    }))
                });
            sj.displayName = sk;
            var sF = "TooltipPortal",
                sV = ee(s_(sF, {
                    forceMount: void 0
                }), 2),
                sW = sV[0],
                sG = sV[1],
                sY = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = sU(sF, t);
                    return (0, B.jsx)(sW, {
                        scope: t,
                        forceMount: n,
                        children: (0, B.jsx)(sw, {
                            present: n || o.open,
                            children: (0, B.jsx)(sS, {
                                asChild: !0,
                                container: i,
                                children: r
                            })
                        })
                    })
                };
            sY.displayName = sF;
            var sz = "TooltipContent",
                sX = U.forwardRef(function(e, t) {
                    var n = sG(sz, e.__scopeTooltip),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = e.side,
                        a = void 0 === o ? "top" : o,
                        s = eP(e, ["forceMount", "side"]),
                        l = sU(sz, e.__scopeTooltip);
                    return (0, B.jsx)(sw, {
                        present: i || l.open,
                        children: l.disableHoverableContent ? (0, B.jsx)(s$, et(Z({
                            side: a
                        }, s), {
                            ref: t
                        })) : (0, B.jsx)(sK, et(Z({
                            side: a
                        }, s), {
                            ref: t
                        }))
                    })
                }),
                sK = U.forwardRef(function(e, t) {
                    var n = sU(sz, e.__scopeTooltip),
                        r = sL(sz, e.__scopeTooltip),
                        i = U.useRef(null),
                        o = oR(t, i),
                        a = ee(U.useState(null), 2),
                        s = a[0],
                        l = a[1],
                        u = n.trigger,
                        c = n.onClose,
                        d = i.current,
                        f = r.onPointerInTransitChange,
                        h = U.useCallback(function() {
                            l(null), f(!1)
                        }, [f]),
                        p = U.useCallback(function(e, t) {
                            var n, r, i, o, a, s, u = e.currentTarget,
                                c = {
                                    x: e.clientX,
                                    y: e.clientY
                                },
                                d = function(e, t) {
                                    var n = Math.abs(t.top - e.y),
                                        r = Math.abs(t.bottom - e.y),
                                        i = Math.abs(t.right - e.x),
                                        o = Math.abs(t.left - e.x);
                                    switch (Math.min(n, r, i, o)) {
                                        case o:
                                            return "left";
                                        case i:
                                            return "right";
                                        case n:
                                            return "top";
                                        case r:
                                            return "bottom";
                                        default:
                                            throw Error("unreachable")
                                    }
                                }(c, u.getBoundingClientRect()),
                                h = function(e, t) {
                                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 5,
                                        r = [];
                                    switch (t) {
                                        case "top":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y + n
                                            }, {
                                                x: e.x + n,
                                                y: e.y + n
                                            });
                                            break;
                                        case "bottom":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y - n
                                            }, {
                                                x: e.x + n,
                                                y: e.y - n
                                            });
                                            break;
                                        case "left":
                                            r.push({
                                                x: e.x + n,
                                                y: e.y - n
                                            }, {
                                                x: e.x + n,
                                                y: e.y + n
                                            });
                                            break;
                                        case "right":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y - n
                                            }, {
                                                x: e.x - n,
                                                y: e.y + n
                                            })
                                    }
                                    return r
                                }(c, d),
                                p = (r = (n = t.getBoundingClientRect()).top, i = n.right, o = n.bottom, [{
                                    x: a = n.left,
                                    y: r
                                }, {
                                    x: i,
                                    y: r
                                }, {
                                    x: i,
                                    y: o
                                }, {
                                    x: a,
                                    y: o
                                }]);
                            l(((s = ef(h).concat(ef(p)).slice()).sort(function(e, t) {
                                return e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)
                            }), function(e) {
                                if (e.length <= 1) return e.slice();
                                for (var t = [], n = 0; n < e.length; n++) {
                                    for (var r = e[n]; t.length >= 2;) {
                                        var i = t[t.length - 1],
                                            o = t[t.length - 2];
                                        if ((i.x - o.x) * (r.y - o.y) >= (i.y - o.y) * (r.x - o.x)) t.pop();
                                        else break
                                    }
                                    t.push(r)
                                }
                                t.pop();
                                for (var a = [], s = e.length - 1; s >= 0; s--) {
                                    for (var l = e[s]; a.length >= 2;) {
                                        var u = a[a.length - 1],
                                            c = a[a.length - 2];
                                        if ((u.x - c.x) * (l.y - c.y) >= (u.y - c.y) * (l.x - c.x)) a.pop();
                                        else break
                                    }
                                    a.push(l)
                                }
                                return (a.pop(), 1 === t.length && 1 === a.length && t[0].x === a[0].x && t[0].y === a[0].y) ? t : t.concat(a)
                            }(s))), f(!0)
                        }, [f]);
                    return U.useEffect(function() {
                        return function() {
                            return h()
                        }
                    }, [h]), U.useEffect(function() {
                        if (u && d) {
                            var e = function(e) {
                                    return p(e, d)
                                },
                                t = function(e) {
                                    return p(e, u)
                                };
                            return u.addEventListener("pointerleave", e), d.addEventListener("pointerleave", t),
                                function() {
                                    u.removeEventListener("pointerleave", e), d.removeEventListener("pointerleave", t)
                                }
                        }
                    }, [u, d, p, h]), U.useEffect(function() {
                        if (s) {
                            var e = function(e) {
                                var t = e.target,
                                    n = {
                                        x: e.clientX,
                                        y: e.clientY
                                    },
                                    r = (null == u ? void 0 : u.contains(t)) || (null == d ? void 0 : d.contains(t)),
                                    i = ! function(e, t) {
                                        for (var n = e.x, r = e.y, i = !1, o = 0, a = t.length - 1; o < t.length; a = o++) {
                                            var s = t[o].x,
                                                l = t[o].y,
                                                u = t[a].x,
                                                c = t[a].y;
                                            l > r != c > r && n < (u - s) * (r - l) / (c - l) + s && (i = !i)
                                        }
                                        return i
                                    }(n, s);
                                r ? h() : i && (h(), c())
                            };
                            return document.addEventListener("pointermove", e),
                                function() {
                                    return document.removeEventListener("pointermove", e)
                                }
                        }
                    }, [u, d, s, c, h]), (0, B.jsx)(s$, et(Z({}, e), {
                        ref: o
                    }))
                }),
                sZ = ee(s_(sM, {
                    isInside: !1
                }), 2),
                sq = sZ[0],
                sJ = sZ[1],
                s$ = U.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e.children,
                        i = e["aria-label"],
                        o = e.onEscapeKeyDown,
                        a = e.onPointerDownOutside,
                        s = eP(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                        l = sU(sz, n),
                        u = sP(n),
                        c = l.onClose;
                    return U.useEffect(function() {
                        return document.addEventListener(sO, c),
                            function() {
                                return document.removeEventListener(sO, c)
                            }
                    }, [c]), U.useEffect(function() {
                        if (l.trigger) {
                            var e = function(e) {
                                var t = e.target;
                                (null == t ? void 0 : t.contains(l.trigger)) && c()
                            };
                            return window.addEventListener("scroll", e, {
                                    capture: !0
                                }),
                                function() {
                                    return window.removeEventListener("scroll", e, {
                                        capture: !0
                                    })
                                }
                        }
                    }, [l.trigger, c]), (0, B.jsx)(t7.DismissableLayer, {
                        asChild: !0,
                        disableOutsidePointerEvents: !1,
                        onEscapeKeyDown: o,
                        onPointerDownOutside: a,
                        onFocusOutside: function(e) {
                            return e.preventDefault()
                        },
                        onDismiss: c,
                        children: (0, B.jsxs)(sp, et(Z({
                            "data-state": l.stateAttribute
                        }, u, s), {
                            ref: t,
                            style: Z({}, s.style, {
                                "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                                "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                                "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                                "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                                "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                            }),
                            children: [(0, B.jsx)(a5, {
                                children: r
                            }), (0, B.jsx)(sq, {
                                scope: n,
                                isInside: !0,
                                children: (0, B.jsx)(sT, {
                                    id: l.contentId,
                                    role: "tooltip",
                                    children: i || r
                                })
                            })]
                        }))
                    })
                });
            sX.displayName = sz;
            var sQ = "TooltipArrow",
                s0 = U.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = eP(e, ["__scopeTooltip"]),
                        i = sP(n);
                    return sJ(sQ, n).isInside ? null : (0, B.jsx)(sg, et(Z({}, i, r), {
                        ref: t
                    }))
                });

            function s1(e) {
                var t = e.position,
                    n = e.hasBeak,
                    r = e.title,
                    i = e.description,
                    o = e.ariaLabel,
                    a = e.delayDurationMs,
                    s = e.children,
                    l = e.open,
                    u = e.onOpenChange,
                    c = e.contentClassName,
                    d = ee(t.split("-"), 2),
                    f = d[0],
                    h = d[1],
                    p = null != o ? o : "string" == typeof r && null == i ? r : void 0;
                return U.createElement(sD, {
                    delayDuration: void 0 === a ? 500 : a
                }, U.createElement(sH, {
                    open: l,
                    onOpenChange: u
                }, s, U.createElement(sY, null, U.createElement(sX, {
                    side: f,
                    align: h,
                    "aria-label": p,
                    className: tW("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", c),
                    sideOffset: 5
                }, (void 0 === n || n) && U.createElement(s0, {
                    asChild: !0
                }, U.createElement(oP, {
                    className: "content-[var(--inverse-surface-0)]"
                })), U.createElement("div", {
                    className: "flex flex-col text-truncate-split"
                }, U.createElement("div", {
                    className: "text-caption-medium content-inverse-default"
                }, r), i && U.createElement("div", {
                    className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
                }, i))))))
            }

            function s2(e) {
                var t = e.children,
                    n = e.asChild,
                    r = e.className;
                return U.createElement(sj, {
                    asChild: n,
                    className: r
                }, t)
            }
            s0.displayName = sQ;
            var s3 = function(e) {
                    var t = e.title,
                        n = e.description,
                        r = e.position;
                    return H().createElement(s1, {
                        position: void 0 === r ? "top-center" : r,
                        title: t,
                        description: n
                    }, H().createElement(s2, {
                        asChild: !0
                    }, H().createElement("span", {
                        role: "button",
                        tabIndex: 0,
                        "aria-label": t,
                        className: "flex items-center content-muted",
                        "data-testid": "label-tooltip-trigger"
                    }, H().createElement(tX, {
                        name: "icon-regular-circle-i",
                        size: "Small"
                    }))))
                },
                s4 = {
                    Standard: "bg-none",
                    Contrast: "bg-shift-200",
                    Utility: "bg-none"
                },
                s5 = {
                    Standard: "stroke-standard",
                    Contrast: "stroke-none",
                    Utility: "stroke-none"
                },
                s6 = {
                    XSmall: "padding-x-small",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-medium"
                },
                s7 = {
                    XSmall: "gap-x-xsmall",
                    Small: "gap-x-small",
                    Medium: "gap-x-small",
                    Large: "gap-x-small"
                },
                s8 = {
                    XSmall: "height-600",
                    Small: "height-800",
                    Medium: "height-1000",
                    Large: "height-1200"
                },
                s9 = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                le = {
                    XSmall: "text-title-small",
                    Small: "text-title-small",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                lt = {
                    XSmall: ["text-body-small", "placeholder:text-body-small"],
                    Small: ["text-body-small", "placeholder:text-body-small"],
                    Medium: ["text-body-medium", "placeholder:text-body-medium"],
                    Large: ["text-body-large", "placeholder:text-body-large"]
                },
                ln = (0, U.forwardRef)(function(e, t) {
                    var n = eO([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.label,
                        a = r.labelTooltip,
                        s = r.leadingIconName,
                        l = r.trailingIconName,
                        u = r.leadingIconNode,
                        c = r.trailingIconNode,
                        d = r.hasError,
                        f = r.error,
                        h = r.helperText,
                        p = r.size,
                        m = r.variant,
                        v = void 0 === m ? "Standard" : m,
                        g = r.isRequired,
                        y = r.isDisabled,
                        b = r.className,
                        E = r.style,
                        S = r.inputContainerClassName,
                        w = r.inputContainerClassStyle,
                        A = r.id,
                        T = eP(r, ["label", "labelTooltip", "leadingIconName", "trailingIconName", "leadingIconNode", "trailingIconNode", "hasError", "error", "helperText", "size", "variant", "isRequired", "isDisabled", "className", "style", "inputContainerClassName", "inputContainerClassStyle", "id"]),
                        x = ee(i, 1)[0],
                        _ = o_(),
                        P = A || _,
                        C = "".concat(P, "-description"),
                        O = null != p ? p : "Large",
                        N = d || !!f,
                        R = f || h,
                        L = (0, U.useMemo)(function() {
                            return s ? H().createElement(tX, {
                                name: s,
                                size: O,
                                className: "content-emphasis",
                                "data-testid": "text-input-leading-icon"
                            }) : u
                        }, [s, u, O]),
                        D = (0, U.useMemo)(function() {
                            return l ? H().createElement(tX, {
                                name: l,
                                size: O,
                                className: "content-emphasis",
                                "data-testid": "text-input-trailing-icon"
                            }) : c
                        }, [O, l, c]),
                        M = o ? H().createElement("label", {
                            htmlFor: P,
                            className: tW(le[O], "content-emphasis")
                        }, o, g && H().createElement(H().Fragment, null, " ", H().createElement("span", {
                            className: "content-default"
                        }, "*"))) : null;
                    return H().createElement("div", {
                        "data-testid": "text-input-wrapper",
                        className: tW("flex width-full flex-col gap-small ".concat(b), K({}, rV, y)),
                        style: E
                    }, M && (a ? H().createElement("div", {
                        className: "flex items-center gap-xsmall"
                    }, M, H().createElement(s3, a)) : M), H().createElement("div", {
                        "data-testid": "text-input-container",
                        className: tW("foundation-web-input flex items-center width-full", s5[v], s4[v], S, s8[O], s9[O], s6[O], s7[O], N ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                        style: w
                    }, L, H().createElement("input", et(Z({
                        type: "text",
                        id: P,
                        ref: x,
                        className: tW("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", lt[O]),
                        style: {
                            appearance: "none"
                        },
                        "aria-invalid": N,
                        "aria-describedby": R ? C : void 0,
                        required: g
                    }, T), {
                        disabled: y
                    })), D), R && H().createElement("span", {
                        id: C,
                        className: tW("text-caption-small", {
                            "content-system-alert": N,
                            "content-default": !N
                        })
                    }, R))
                });
            ln.displayName = "TextInput";
            var lr = function() {
                    return Promise.resolve(null)
                },
                li = function(e, t) {
                    return function(n) {
                        return rj(function() {
                            return rF(this, function(r) {
                                return n === t ? [2, Promise.resolve(null)] : [2, Promise.resolve(e)]
                            })
                        })()
                    }
                },
                lo = function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return function(e) {
                        return rj(function() {
                            var n, r;
                            return rF(this, function(i) {
                                switch (i.label) {
                                    case 0:
                                        n = 0, i.label = 1;
                                    case 1:
                                        if (!(n < t.length)) return [3, 4];
                                        return [4, t[n](e)];
                                    case 2:
                                        if (null !== (r = i.sent())) return [2, r];
                                        i.label = 3;
                                    case 3:
                                        return n += 1, [3, 1];
                                    case 4:
                                        return [2, null]
                                }
                            })
                        })()
                    }
                },
                la = function(e) {
                    var t, n = e.id,
                        r = e.inputType,
                        i = e.placeholder,
                        o = e.disabled,
                        a = e.value,
                        s = e.error,
                        l = e.canSubmit,
                        u = e.validate,
                        c = e.setValue,
                        d = e.setError,
                        f = e.handleSubmit,
                        h = e.onChange,
                        p = e.inputMode,
                        m = e.autoComplete,
                        v = e.maxLength,
                        g = e.validCharactersRegEx,
                        y = e.concealInput,
                        b = e.autoFocus,
                        E = e.label,
                        S = e.bottomLabel,
                        w = e.className,
                        A = e.showFeedback,
                        T = o || "" === a || null === s ? null : s,
                        x = void 0 !== A && A && !o && "" !== a ? null === s ? "icon-regular-check" : "icon-regular-x" : void 0,
                        _ = {
                            id: n,
                            "data-testid": "account-security-input",
                            size: "Medium",
                            label: E,
                            type: r,
                            inputMode: p,
                            autoComplete: m,
                            maxLength: v,
                            placeholder: i,
                            "aria-label": void 0 === E ? i : void 0,
                            value: a,
                            isDisabled: o,
                            hasError: null !== T,
                            helperText: null != (t = null != T ? T : S) ? t : "\xa0",
                            className: ["[&_input::placeholder]:text-body-large [&_input]:text-body-large", y && a.length > 0 ? "account-security-input-concealed" : "", null != w ? w : ""].join(" "),
                            onChange: function(e) {
                                return rj(function() {
                                    var t;
                                    return rF(this, function(n) {
                                        switch (n.label) {
                                            case 0:
                                                return t = e.currentTarget.value, void 0 === g || g.test(t) || (t = a), void 0 !== h && h(t), c(t), [4, u(t)];
                                            case 1:
                                                return d.apply(void 0, [n.sent()]), [2]
                                        }
                                    })
                                })()
                            },
                            onKeyDown: function(e) {
                                "Enter" === e.key && l && (e.preventDefault(), e.stopPropagation(), f())
                            },
                            autoFocus: b
                        };
                    return void 0 === x ? (0, B.jsx)(ln, Z({}, _)) : (0, B.jsx)(ln, et(Z({}, _), {
                        trailingIconName: x
                    }))
                },
                ls = function(e, t, n, r) {
                    return function(i) {
                        return rj(function() {
                            var o;
                            return rF(this, function(a) {
                                switch (a.label) {
                                    case 0:
                                        return [4, e.password.validate(n, i)];
                                    case 1:
                                        if ((o = a.sent()).isError) return [2, r];
                                        return [2, i4(t, o.value)]
                                }
                            })
                        })()
                    }
                },
                ll = "!gap-xsmall [&_label]:text-label-small",
                lu = function() {
                    var e = op(),
                        t = e.state,
                        n = t.username,
                        r = t.resources,
                        i = t.requestService,
                        o = e.dispatch,
                        a = ee((0, U.useState)(""), 2),
                        s = a[0],
                        l = a[1],
                        u = ee((0, U.useState)(null), 2),
                        c = u[0],
                        d = u[1],
                        f = ee((0, U.useState)(""), 2),
                        h = f[0],
                        p = f[1],
                        m = ee((0, U.useState)(null), 2),
                        v = m[0],
                        g = m[1],
                        y = ee((0, U.useState)(""), 2),
                        b = y[0],
                        E = y[1],
                        S = ee((0, U.useState)(null), 2),
                        w = S[0],
                        A = S[1],
                        T = ee((0, U.useState)(null), 2),
                        x = T[0],
                        _ = T[1],
                        P = ee((0, U.useState)(!1), 2),
                        C = P[0],
                        O = P[1],
                        N = ee((0, U.useState)(!1), 2),
                        R = N[0],
                        L = N[1],
                        D = function() {
                            return _(null)
                        },
                        M = function() {
                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                            return function(e) {
                                t.forEach(function(t) {
                                    return t(e)
                                })
                            }
                        },
                        I = function() {
                            return rj(function() {
                                var e;
                                return rF(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return _(null), L(!0), [4, i.password.changeForCurrentUser(s, h)];
                                        case 1:
                                            if ((e = t.sent()).isError) return L(!1), e.error === iq.INVALID_CURRENT_PASSWORD ? O(!0) : O(!1), _(i3(r, e.error)), [2];
                                            return o({
                                                type: oc.SET_MODAL_STATE,
                                                modalState: i5.CHANGE_PASSWORD_CONFIRMATION
                                            }), [2]
                                    }
                                })
                            })()
                        },
                        k = "" !== s && null === c && "" !== h && null === v && "" !== b && null === w,
                        j = {
                            content: R ? (0, B.jsx)(r2, {
                                variant: "Indeterminate",
                                size: "Small",
                                ariaLabel: r.Action.SubmitChangePassword
                            }) : r.Action.SubmitChangePassword,
                            label: r.Action.SubmitChangePassword,
                            enabled: !R && k,
                            action: I
                        },
                        F = (0, B.jsx)("a", {
                            href: "https://en.help.roblox.com/hc/articles/203313070-I-Forgot-My-Password",
                            className: "bottom-label-link xsmall",
                            target: "_blank",
                            rel: "noreferrer",
                            children: r.Label.IForgotMyPassword
                        }),
                        V = (0, B.jsxs)("span", {
                            className: "flex items-center",
                            children: [(0, B.jsx)(tX, {
                                name: "icon-filled-shield-check",
                                size: "XSmall"
                            }), (0, B.jsx)("span", {
                                className: "bottom-label-text-with-start-margin text-label xsmall",
                                children: r.Label.UseAUniquePassword
                            })]
                        });
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsx)(oE, {
                            headerText: r.Header.CreateAStrongPassword,
                            buttonType: ob.BACK,
                            buttonAction: function() {
                                return o({
                                    type: oc.SET_MODAL_STATE,
                                    modalState: i5.CHANGE_PASSWORD_INTRO
                                })
                            },
                            buttonEnabled: !R,
                            headerInfo: null
                        }), (0, B.jsxs)(rM, {
                            className: "account-security-prompt-form flex flex-col gap-large max-[542px]:gap-small",
                            children: [(0, B.jsx)(la, {
                                showFeedback: !0,
                                className: ll,
                                id: "inputCurrentPassword",
                                label: r.Label.CurrentPassword,
                                bottomLabel: F,
                                inputType: "password",
                                autoComplete: "current-password",
                                placeholder: "",
                                disabled: R,
                                value: s,
                                setValue: l,
                                error: c || C && x || null,
                                setError: d,
                                validate: lr,
                                canSubmit: k,
                                handleSubmit: I,
                                onChange: D
                            }), (0, B.jsx)(la, {
                                showFeedback: !0,
                                className: ll,
                                id: "inputNewPassword",
                                label: r.Label.NewPassword,
                                bottomLabel: V,
                                inputType: "password",
                                autoComplete: "new-password",
                                placeholder: r.Label.AtLeastCharacters(8),
                                disabled: R,
                                value: h,
                                setValue: p,
                                error: v,
                                setError: M(function() {
                                    return A(null)
                                }, g),
                                validate: lo(ls(i, r, n, r.Message.Error.PasswordValidation.Default), "" !== b ? li(r.Message.Error.Input.PasswordsDoNotMatch, b) : lr),
                                canSubmit: k,
                                handleSubmit: I,
                                onChange: D
                            }), (0, B.jsx)(la, {
                                showFeedback: !0,
                                className: ll,
                                id: "inputNewPasswordAgain",
                                label: r.Label.ConfirmNewPassword,
                                inputType: "password",
                                autoComplete: "new-password",
                                placeholder: "",
                                disabled: R,
                                value: b,
                                setValue: E,
                                error: w || !C && x || null,
                                setError: M(function() {
                                    return g(null)
                                }, A),
                                validate: lo(li(r.Message.Error.Input.PasswordsDoNotMatch, h), ls(i, r, n, r.Message.Error.PasswordValidation.Default)),
                                canSubmit: k,
                                handleSubmit: I,
                                onChange: D
                            })]
                        }), (0, B.jsx)(og, {
                            positiveButton: j,
                            negativeButton: null
                        })]
                    })
                },
                lc = function(e) {
                    var t = e.closeModal,
                        n = op(),
                        r = n.state,
                        i = r.promptAssignment,
                        o = r.resources,
                        a = (r.requestService, n.dispatch),
                        s = ee((0, U.useState)(null), 2),
                        l = s[0],
                        u = s[1],
                        c = ee((0, U.useState)(!1), 2),
                        d = c[0],
                        f = c[1],
                        h = "An unexpected issue occurred while displaying this text.";
                    i.isGeneric || (h = i.promptType !== tk.CHANGE_PASSWORD__BREACHED_CREDENTIAL ? "".concat(o.Description.UnusualActivity, " ").concat(o.Description.ChangeYourPassword) : (0, B.jsxs)(H().Fragment, {
                        children: [o.Description.ChangeYourPasswordImmediately, " ", o.Description.NoChangeForceReset(om(i.metadata.forceResetTimestamp))]
                    }));
                    var p = {
                        content: d ? (0, B.jsx)(r2, {
                            variant: "Indeterminate",
                            size: "Small",
                            ariaLabel: o.Action.ContinueChangePassword
                        }) : o.Action.ContinueChangePassword,
                        label: o.Action.ContinueChangePassword,
                        enabled: !d,
                        action: function() {
                            u(null), f(!0), a({
                                type: oc.SET_MODAL_STATE,
                                modalState: i5.CHANGE_PASSWORD_FORM
                            })
                        }
                    };
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsx)(oE, {
                            headerText: o.Header.ChangeYourPassword,
                            buttonType: ob.CLOSE,
                            buttonAction: t,
                            buttonEnabled: !d,
                            headerInfo: null
                        }), (0, B.jsxs)(rM, {
                            children: [(0, B.jsx)("div", {
                                className: "modal-lock-icon"
                            }), (0, B.jsx)("p", {
                                className: "modal-margin-bottom",
                                children: h
                            }), (0, B.jsx)("p", {
                                className: "text-caption-small content-system-alert xsmall",
                                children: l
                            })]
                        }), (0, B.jsx)(og, {
                            positiveButton: p,
                            negativeButton: null
                        })]
                    })
                },
                ld = function(e) {
                    var t = e.closeModal,
                        n = op(),
                        r = n.state,
                        i = r.promptAssignment,
                        o = r.resources,
                        a = r.requestService,
                        s = n.dispatch,
                        l = ee((0, U.useState)(!1), 2),
                        u = l[0],
                        c = l[1],
                        d = o.Description.AreYouSureDismissForeverChangePassword,
                        f = o.Action.ConfirmDismissForeverChangePassword,
                        h = o.Action.AbortDismissForeverChangePassword,
                        p = {
                            content: u ? (0, B.jsx)(r2, {
                                variant: "Indeterminate",
                                size: "Small",
                                ariaLabel: f
                            }) : f,
                            label: f,
                            enabled: !u,
                            action: function() {
                                return rj(function() {
                                    var e;
                                    return rF(this, function(n) {
                                        switch (n.label) {
                                            case 0:
                                                return c(!0), [4, a.promptAssignments.updateForCurrentUser(tF.DISABLE_PROMPT, i.promptType)];
                                            case 1:
                                                if ((e = n.sent()).isError) return c(!1), console.warn(r3, "Disabling prompt failed with error", e.error && tB[e.error]), [2];
                                                return s({
                                                    type: oc.DISMISS_FOREVER
                                                }), t(), [2]
                                        }
                                    })
                                })()
                            }
                        };
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsx)(oE, {
                            headerText: o.Header.AreYouSure,
                            buttonType: ob.HIDDEN,
                            buttonAction: t,
                            buttonEnabled: !0,
                            headerInfo: null
                        }), (0, B.jsxs)(rM, {
                            children: [(0, B.jsx)("div", {
                                className: "modal-lock-icon"
                            }), (0, B.jsx)("p", {
                                children: d
                            })]
                        }), (0, B.jsx)(og, {
                            positiveButton: {
                                content: h,
                                label: h,
                                enabled: !u,
                                action: function() {
                                    s({
                                        type: oc.SET_MODAL_STATE,
                                        modalState: i5.CHANGE_PASSWORD_INTRO
                                    })
                                }
                            },
                            negativeButton: p
                        })]
                    })
                },
                lf = function(e) {
                    var t = e.closeModal,
                        n = op().state,
                        r = n.resources,
                        i = n.requestService,
                        o = n.promptAssignment,
                        a = ee((0, U.useState)(null), 2),
                        s = a[0],
                        l = a[1],
                        u = ee((0, U.useState)(!1), 2),
                        c = u[0],
                        d = u[1],
                        f = function() {
                            return rj(function() {
                                var e;
                                return rF(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return [4, i.promptAssignments.updateForCurrentUser(tF.DISMISS_PROMPT, o.promptType)];
                                        case 1:
                                            return (e = t.sent()).isError && console.warn(r3, "Dismissing Account Restores Policy Upsell prompt failed with error", e.error && tB[e.error]), [2]
                                    }
                                })
                            })()
                        },
                        h = {
                            content: c ? (0, B.jsx)(r2, {
                                variant: "Indeterminate",
                                size: "Small",
                                ariaLabel: r.Action.SetUpEmail2SV
                            }) : r.Action.SetUpEmail2SV,
                            label: r.Action.SetUpEmail2SV,
                            enabled: !c,
                            action: function() {
                                return rj(function() {
                                    return rF(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return l(null), d(!0), [4, f()];
                                            case 1:
                                                return e.sent(), null == W || W.open(r7 + r6, "_self"), [2]
                                        }
                                    })
                                })()
                            }
                        };
                    return (0, B.jsxs)(H().Fragment, {
                        children: [(0, B.jsx)(oE, {
                            headerText: r.Header.Email2SVUpsell,
                            buttonType: ob.CLOSE,
                            buttonAction: function() {
                                return rj(function() {
                                    return rF(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return t(), [4, f()];
                                            case 1:
                                                return e.sent(), [2]
                                        }
                                    })
                                })()
                            },
                            buttonEnabled: !0,
                            headerInfo: null
                        }), (0, B.jsxs)(rM, {
                            children: [(0, B.jsx)("div", {
                                className: "modal-lock-icon"
                            }), (0, B.jsx)("p", {
                                className: "modal-margin-bottom-sm",
                                children: r.Description.Email2SVUpsellMessageBody(r7)
                            }), (0, B.jsx)("p", {
                                className: "text-caption-small content-system-alert xsmall",
                                children: s
                            })]
                        }), (0, B.jsx)(og, {
                            positiveButton: h,
                            negativeButton: null
                        })]
                    })
                },
                lh = function(e) {
                    switch (e) {
                        case i5.CHANGE_PASSWORD_INTRO:
                            return {
                                innerFragment: lc, canClickBackdropToClose: !0
                            };
                        case i5.CHANGE_PASSWORD_FORM:
                            return {
                                innerFragment: lu, canClickBackdropToClose: !1
                            };
                        case i5.CHANGE_PASSWORD_CONFIRMATION:
                            return {
                                innerFragment: oT, canClickBackdropToClose: !0
                            };
                        case i5.CHANGE_PASSWORD_DISMISS_CONFIRMATION:
                            return {
                                innerFragment: ld, canClickBackdropToClose: !1
                            };
                        case i5.AUTHENTICATOR_UPSELL_OPENING:
                            return {
                                innerFragment: oA, canClickBackdropToClose: !1
                            };
                        case i5.AUTHENTICATOR_UPSELL_DOWNLOAD_APPS:
                            return {
                                innerFragment: ow, canClickBackdropToClose: !1
                            };
                        case i5.ACCOUNT_RESTORE_POLICY_UPSELL:
                            return {
                                innerFragment: oS, canClickBackdropToClose: !1
                            };
                        case i5.EMAIL_2SV_UPSELL:
                            return {
                                innerFragment: lf, canClickBackdropToClose: !1
                            };
                        default:
                            return null
                    }
                },
                lp = function() {
                    var e = op(),
                        t = e.state,
                        n = t.isFlowComplete,
                        r = t.modalState,
                        i = t.promptAssignment,
                        o = e.dispatch,
                        a = function() {
                            return o({
                                type: oc.SET_MODAL_STATE,
                                modalState: i5.NONE
                            })
                        },
                        s = lh(r),
                        l = i.promptType === tk.AUTHENTICATOR_UPSELL || i.promptType === tk.ACCOUNT_RESTORES_POLICY_UPSELL || i.promptType === tk.BROADER_AUTHENTICATOR_UPSELL && !0 !== i.isGeneric && !i.metadata.showBanner || i.promptType === tk.EMAIL_2SV_UPSELL && !0 !== i.isGeneric && !i.metadata.showBanner;
                    return (0, B.jsxs)(H().Fragment, {
                        children: [!n && !l && (0, B.jsx)(ov, {}), s && (0, B.jsx)(rH, {
                            open: !0,
                            onClose: a,
                            isBackdropDismissible: s.canClickBackdropToClose,
                            className: "account-security-prompt-dialog content-default",
                            children: (0, B.jsx)(s.innerFragment, {
                                closeModal: a
                            })
                        })]
                    })
                },
                lm = function(e) {
                    var t = e.promptAssignment,
                        n = e.username,
                        r = e.isUserUnder13,
                        i = e.eventService,
                        o = e.requestService;
                    return (0, B.jsx)(oh, {
                        promptAssignment: t,
                        username: n,
                        isUserUnder13: r,
                        eventService: i,
                        requestService: o,
                        children: (0, B.jsx)(lp, {})
                    })
                },
                lv = function(e, t) {
                    var n;
                    return t.includes(r5) || t.includes(".com/my/account") ? null : null != (n = e.find(function(e) {
                        return e.promptType !== tk.BROADER_AUTHENTICATOR_UPSELL && e.promptType !== tk.EMAIL_2SV_UPSELL || !1 !== e.isGeneric || e.metadata.pageRestriction !== tH.HOME_PAGE_ONLY || !!t.includes(".com/home")
                    })) ? n : null
                },
                lg = window.Roblox["core-scripts"].eventStream,
                ly = function() {
                    function e(t) {
                        es(this, e), K(this, "promptType", void 0), this.promptType = t
                    }
                    return em(e, [{
                        key: "sendModalStateViewedEvent",
                        value: function(e) {
                            (0, lg.sendEventWithTarget)("accountSecurityPromptEvent", r9, {
                                promptType: this.promptType,
                                state: e
                            }, lg.targetTypes.WWW)
                        }
                    }]), e
                }(),
                lb = function(e) {
                    var t = e.href,
                        n = e.username,
                        r = e.isUserUnder13,
                        i = e.requestService,
                        o = ee((0, U.useState)(null), 2),
                        a = o[0],
                        s = o[1];
                    (0, U.useEffect)(function() {
                        var e = !1;
                        return i.promptAssignments.getAllForCurrentUser().then(function(n) {
                                if (!e) {
                                    if (n.isError) return void console.warn(r3, "Retrieving prompt assignments failed with error", n.error && tB[n.error]);
                                    if (0 === n.value.length) return void console.log(r3, "No assignments were retrieved");
                                    var r = lv(n.value, t);
                                    null != r && oi(r.promptType), s(r)
                                }
                            }),
                            function() {
                                e = !0
                            }
                    }, [i, t]);
                    var l = (0, U.useMemo)(function() {
                        return a && new ly(a.promptType)
                    }, [a]);
                    return null == a || null == l ? null : (0, B.jsx)(lm, {
                        promptAssignment: a,
                        username: n,
                        isUserUnder13: r,
                        eventService: l,
                        requestService: i
                    })
                },
                lE = window.Roblox["core-scripts"].http.http,
                lS = window.Roblox["core-lib"].http.index,
                lw = window.Roblox["core-lib"].url.index,
                lA = function(e) {
                    return "string" == typeof e || "number" == typeof e || "boolean" == typeof e ? String(e) : JSON.stringify(e)
                },
                lT = function(e, t) {
                    var n = lw.Url.parse(new URL(e.url, window.location.origin).href).getOrThrow();
                    return t ? n.withSearchParams(Object.entries(t).flatMap(function(e) {
                        var t = ee(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : Array.isArray(r) ? r.map(function(e) {
                            return ["".concat(n, "[]"), lA(e)]
                        }) : [
                            [n, lA(r)]
                        ]
                    })) : n
                },
                lx = function(e) {
                    return Z({
                        includeBodyOnError: !0
                    }, e.withCredentials ? {
                        credentials: "include"
                    } : {}, e.headers ? {
                        headers: e.headers
                    } : {})
                },
                l_ = function(e) {
                    function t(e, n, r) {
                        var i;
                        return es(this, t), K(i = eo(this, t, ["Request failed with status ".concat(e), r]), "status", void 0), K(i, "data", void 0), i.status = e, i.data = n, i
                    }
                    return ec(t, e), t
                }(eh(Error)),
                lP = function(e) {
                    if (ea(e, lS.HttpError)) {
                        var t = e.response,
                            n = t.status,
                            r = t.body,
                            i = r;
                        if ("string" == typeof r) try {
                            i = JSON.parse(r)
                        } catch (e) {
                            i = r
                        }
                        return new l_(n, i, {
                            cause: e
                        })
                    }
                    return ea(e, Error) ? e : Error(String(e), {
                        cause: e
                    })
                },
                lC = "true" === n(773).env.NEXT_PUBLIC_IS_NEXTJS ? {
                    get: function(e, t) {
                        return Promise.resolve().then(function() {
                            return lS.getUntyped(lT(e, t), lx(e)).getOrThrow()
                        }).catch(function(e) {
                            throw lP(e)
                        })
                    },
                    post: function(e, t) {
                        var n = null != t ? t : {};
                        return Promise.resolve().then(function() {
                            return lS.postUntyped(lT(e), n, lx(e)).getOrThrow()
                        }).catch(function(e) {
                            throw lP(e)
                        })
                    }
                } : {
                    get: function(e, t) {
                        return lE.get(e, t).then(function(e) {
                            return e.data
                        })
                    },
                    post: function(e, t) {
                        return lE.post(e, t).then(function(e) {
                            return e.data
                        })
                    }
                },
                lO = function(e) {
                    return {
                        isError: !1,
                        value: e
                    }
                },
                lN = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : null;
                    return {
                        isError: !0,
                        error: e,
                        errorRaw: t,
                        errorStatusCode: n
                    }
                },
                lR = function(e) {
                    var t = [];
                    if (!e || (void 0 === e ? "undefined" : ei(e)) !== "object") return [];
                    var n = e.errors;
                    return ea(n, Array) ? (n.forEach(function(e) {
                        if (e && (void 0 === e ? "undefined" : ei(e)) === "object") {
                            var n = e.code;
                            "number" == typeof n && t.push(n)
                        }
                    }), t) : []
                },
                lL = function(e, t) {
                    return null == e ? null : Object.values(e).includes(t) ? t : null
                },
                lD = function(e) {
                    if ((void 0 === e ? "undefined" : ei(e)) !== "object" || null === e) return null;
                    var t = e.status || null;
                    return "number" != typeof t ? null : t
                },
                lM = function(e, t, n) {
                    return rj(function() {
                        var r, i, o, a;
                        return rF(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    return s.trys.push([0, 2, , 3]), [4, e];
                                case 1:
                                    if (r = s.sent(), void 0 !== n) return [2, lO(n(r))];
                                    return [2, lO(r)];
                                case 2:
                                    var l;
                                    return o = (void 0 === (l = i = s.sent()) ? "undefined" : ei(l)) !== "object" ? null : lR(l.data)[0] || null, a = lD(i), [2, lN(lL(t, o), i, a)];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                lI = function(e, t) {
                    return lM(lC.post(iJ, {
                        currentPassword: e,
                        newPassword: t
                    }), iq)
                },
                lB = function() {
                    return lM(lC.post(iQ), i$)
                },
                lU = function(e, t) {
                    return rj(function() {
                        return rF(this, function(n) {
                            return [2, lM(lC.post(i1, {
                                username: e,
                                password: t
                            }), null).then(function(e) {
                                var t, n;
                                return t = e, n = function(e) {
                                    return lL(i0, e.code)
                                }, t.isError ? t : lO(n(t.value))
                            })]
                        })
                    })()
                },
                lH = function() {
                    return rj(function() {
                        var e;
                        return rF(this, function(t) {
                            switch (t.label) {
                                case 0:
                                    return [4, lM(lC.get(tj, {
                                        shouldReturnMetadata: !0
                                    }), tB)];
                                case 1:
                                    if ((e = t.sent()).isError) return [2, e];
                                    return [2, e = et(Z({}, e), {
                                        value: e.value.filter(function(e) {
                                            return e.isGeneric ? Object.values(tU).includes(e.metadata.displayType) : Object.values(tk).includes(e.promptType)
                                        })
                                    })]
                            }
                        })
                    })()
                },
                lk = function(e, t) {
                    return lM(lC.post(tV, {
                        action: e,
                        promptType: t
                    }), tB)
                },
                lj = {
                    password: M,
                    promptAssignments: et(Z({}, I), {
                        getAllForCurrentUser: function() {
                            return rj(function() {
                                var e;
                                return rF(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return [4, lH()];
                                        case 1:
                                            return (e = t.sent()).isError && ol(), [2, e]
                                    }
                                })
                            })()
                        },
                        updateForCurrentUser: function(e, t) {
                            return rj(function() {
                                var n;
                                return rF(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            return [4, lk(e, t)];
                                        case 1:
                                            return (n = r.sent()).isError ? os(t, e) : oa(t, e), [2, n]
                                    }
                                })
                            })()
                        }
                    })
                },
                lF = function(e) {
                    var t, n, r = null == G ? void 0 : G.getElementById(r4);
                    null != r && (0, k.render)((0, B.jsx)(t_, {
                        namespaces: iK,
                        children: (0, B.jsx)(lb, {
                            href: null != (t = null == W ? void 0 : W.location.href) ? t : "",
                            username: null != (n = e.userName) ? n : "",
                            isUserUnder13: e.isUnder13,
                            requestService: lj
                        })
                    }), r)
                },
                lV = function() {
                    if ("u" > typeof document) {
                        var e, t;
                        return tR(null != (e = null == (t = document.querySelector('meta[name="user-data"]')) ? void 0 : t.dataset) ? e : document.documentElement.dataset)
                    }
                }();
            null != lV && (null == (D = (0, Y.getDeviceMeta)()) ? void 0 : D.appType) === "unknown" && ((null == W ? void 0 : W.Roblox) != null && Object.assign(W.Roblox, {
                AccountSecurityPrompt: {
                    render: function(e, t, n) {
                        var r = null == G ? void 0 : G.getElementById(r4);
                        if (null != r) {
                            (0, k.unmountComponentAtNode)(r);
                            var i = new ly(e.promptType);
                            (0, k.render)((0, B.jsx)(t_, {
                                namespaces: iK,
                                children: (0, B.jsx)(lm, {
                                    promptAssignment: e,
                                    username: t,
                                    isUserUnder13: n,
                                    eventService: i,
                                    requestService: lj
                                })
                            }), r)
                        }
                    },
                    PromptType: tk
                }
            }), X()(function() {
                return lF(lV)
            }))
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "AccountSecurityPrompt");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/accountSecurityPrompt-a9488c7b70e19ff3.js.map