! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "bfab2ccb121b7561d535366fcaeb890051a1317e"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "e6b1182d-d3ba-440e-97c2-003a7ef81d98", e._sentryDebugIdIdentifier = "sentry-dbid-e6b1182d-d3ba-440e-97c2-003a7ef81d98")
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
                    f = !1,
                    d = -1;

                function h() {
                    f && i && (f = !1, i.length ? c = i.concat(c) : d = -1, c.length && p())
                }

                function p() {
                    if (!f) {
                        var e = u(h);
                        f = !0;
                        for (var t = c.length; t;) {
                            for (i = c, c = []; ++d < t;) i && i[d].run();
                            d = -1, t = c.length
                        }
                        i = null, f = !1,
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
                    c.push(new m(e, t)), 1 !== c.length || f || u(p)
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
                    w = "browser",
                    x = "browser",
                    T = "browser",
                    C = [],
                    S = {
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
                        platform: w,
                        arch: x,
                        execPath: T,
                        execArgv: C
                    };
                t.addListener = o.exports.addListener, t.arch = x, t.argv = o.exports.argv, t.binding = b, t.browser = y, t.chdir = o.exports.chdir, t.cwd = o.exports.cwd, t.default = S, t.dlopen = g, t.emit = o.exports.emit, t.emitWarning = g, t.env = o.exports.env, t.execArgv = C, t.execPath = T, t.exit = g, t.features = E, t.kill = g, t.listeners = o.exports.listeners, t.memoryUsage = g, t.nextTick = o.exports.nextTick, t.off = o.exports.off, t.on = o.exports.on, t.once = o.exports.once, t.pid = 1, t.platform = w, t.prependListener = o.exports.prependListener, t.prependOnceListener = o.exports.prependOnceListener, t.removeAllListeners = o.exports.removeAllListeners, t.removeListener = o.exports.removeListener, t.title = o.exports.title, t.umask = o.exports.umask, t.uptime = g, t.uvCounters = g, t.version = o.exports.version, t.versions = o.exports.versions, e.exports = S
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
            var e, t, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, w = window.ReactJSX,
                x = window.Roblox,
                T = n.n(x),
                C = window.React,
                S = n.n(C),
                _ = window.ReactDOM,
                N = n.n(_);

            function A(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function O(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        A(e, t, n[t])
                    })
                }
                return e
            }

            function R(e) {
                if (Array.isArray(e)) return e
            }

            function B() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function M(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function k(e, t) {
                if (e) {
                    if ("string" == typeof e) return M(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return M(e, t)
                }
            }

            function L(e, t) {
                return R(e) || function(e, t) {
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
                }(e, t) || k(e, t) || B()
            }

            function P(e, t) {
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

            function I(e) {
                return (I = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function H() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (H = function() {
                    return !!e
                })()
            }

            function D(e) {
                return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
            }

            function j(e, t, n) {
                t = I(t);
                var r = H() ? Reflect.construct(t, n || [], I(e).constructor) : t.apply(e, n);
                if (r && ("object" === D(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function F(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }

            function U(e, t) {
                if (!F(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function V(e, t) {
                return (V = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function G(e, t, n) {
                return (G = H() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && V(i, n.prototype), i
                }).apply(null, arguments)
            }

            function W(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && V(e, t)
            }

            function z(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function K(e) {
                return function(e) {
                    if (Array.isArray(e)) return M(e)
                }(e) || z(e) || k(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function X(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (X = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return G(e, arguments, I(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), V(n, e)
                })(e)
            }

            function Z(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function Y(e, t, n) {
                return t && Z(e.prototype, t), n && Z(e, n), e
            }

            function q(e, t) {
                var n = t && t.cache ? t.cache : et,
                    r = t && t.serializer ? t.serializer : Q;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? $ : J;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function $(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.call(this, r), t.set(i, o)), o
            }

            function J(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.apply(this, r), t.set(i, o)), o
            }
            var Q = function() {
                    return JSON.stringify(arguments)
                },
                ee = function() {
                    function e() {
                        U(this, e), this.cache = Object.create(null)
                    }
                    return Y(e, [{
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
                et = {
                    create: function() {
                        return new ee
                    }
                },
                en = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, J.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, $.bind(this, e, n, r)
                    }
                },
                er = function(e) {
                    function t(e, n) {
                        U(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = j(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return W(t, e), t
                }(X(Error)),
                ei = ((t = ei || {}).MISSING_MESSAGE = "MISSING_MESSAGE", t.MISSING_FORMAT = "MISSING_FORMAT", t.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", t.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", t.INVALID_MESSAGE = "INVALID_MESSAGE", t.INVALID_KEY = "INVALID_KEY", t.FORMATTING_ERROR = "FORMATTING_ERROR", t);

            function eo(e, t) {
                return q(e, {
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
                    strategy: en.variadic
                })
            }

            function ea(e, t) {
                return eo(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return G(e, K(n))
                }, t)
            }

            function es(e, t) {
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

            function el() {
                return (el = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }

            function eu(e) {
                return R(e) || z(e) || k(e) || B()
            }
            var ec = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                ef = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                ed = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                eh = /^(@+)?(\+|#+)?[rs]?$/g,
                ep = /(\*)(0+)|(#+)(0+)|(0+)/g,
                em = /^(0+)$/;

            function ev(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(eh, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function eg(e) {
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

            function ey(e) {
                var t = eg(e);
                return t || {}
            }
            var eb = ((r = {})[r.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", r[r.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", r[r.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", r[r.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", r[r.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", r[r.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", r[r.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", r[r.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", r[r.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", r[r.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", r[r.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", r[r.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", r[r.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", r[r.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", r[r.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", r[r.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", r[r.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", r[r.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", r[r.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", r[r.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", r[r.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", r[r.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", r[r.INVALID_TAG = 23] = "INVALID_TAG", r[r.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", r[r.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", r[r.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", r);

            function eE(e) {
                return !!(e && (void 0 === e ? "undefined" : D(e)) === "object" && 0 === e.type)
            }

            function ew(e) {
                return !!(e && (void 0 === e ? "undefined" : D(e)) === "object" && 1 === e.type)
            }
            var ex = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                eT = {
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
                eC = new RegExp("^".concat(ex.source, "*")),
                eS = new RegExp("".concat(ex.source, "*$"));

            function e_(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var eN = !!Object.fromEntries,
                eA = !!String.prototype.trimStart,
                eO = !!String.prototype.trimEnd,
                eR = eN ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                            var s = L(o.value, 2),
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
                eB = eA ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(eC, "")
                },
                eM = eO ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(eS, "")
                },
                ek = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                eL = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        U(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return Y(e, [{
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
                                                location: e_(n, this.clonePosition())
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
                                        location: e_(a, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && eP(this.peek() || 0)) {
                                        var s = this.parseTag(e, t);
                                        if (s.err) return s;
                                        r.push(s.val)
                                    } else {
                                        var l = this.parseLiteral(e, t);
                                        if (l.err) return l;
                                        r.push(l.val)
                                    }
                                else if (!n) return this.error(26, e_(this.clonePosition(), this.clonePosition()));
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
                                    location: e_(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, e_(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var o = i.val,
                                a = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, e_(n, this.clonePosition()));
                            if (this.isEOF() || !eP(this.char())) return this.error(23, e_(a, this.clonePosition()));
                            var s = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, e_(s, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: o,
                                    location: e_(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, e_(a, this.clonePosition()))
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
                                    location: e_(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (eP(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                            return (t = String).fromCodePoint.apply(t, K(n))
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
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, e_(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, e_(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, e_(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, e_(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: e_(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, e_(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, e_(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, ek.lastIndex = r, null != (t = ek.exec(e)[1]) ? t : ""),
                                o = r + i.length;
                            return this.bumpTo(o), {
                                value: i,
                                location: e_(n, this.clonePosition())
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
                                    return this.error(4, e_(i, a));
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
                                        var f = eM(c.val);
                                        if (0 === f.length) return this.error(6, e_(this.clonePosition(), this.clonePosition()));
                                        l = {
                                            style: f,
                                            styleLocation: e_(u, this.clonePosition())
                                        }
                                    }
                                    var d = this.tryParseArgumentClose(r);
                                    if (d.err) return d;
                                    var h = e_(r, this.clonePosition());
                                    if (l && l.style.startsWith("::")) {
                                        var p = eB(l.style.slice(2));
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
                                                            return "root" !== r && (t = e.maximize().region), (eT[t || ""] || eT[r || ""] || eT["".concat(r, "-001")] || eT["001"])[0]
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
                                                    parsedOptions: this.shouldParseSkeletons ? (v = {}, g.replace(ec, function(e) {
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
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, e_(y, O({}, y)));
                                    this.bumpSpace();
                                    var b = this.parseIdentifierIfPossible(),
                                        E = 0;
                                    if ("select" !== o && "offset" === b.value) {
                                        if (!this.bumpIf(":")) return this.error(13, e_(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var w = this.tryParseDecimalInteger(13, 14);
                                        if (w.err) return w;
                                        this.bumpSpace(), b = this.parseIdentifierIfPossible(), E = w.val
                                    }
                                    var x = this.tryParsePluralOrSelectOptions(e, o, t, b);
                                    if (x.err) return x;
                                    var T = this.tryParseArgumentClose(r);
                                    if (T.err) return T;
                                    var C = e_(r, this.clonePosition());
                                    if ("select" === o) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: eR(x.val),
                                            location: C
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: eR(x.val),
                                            offset: E,
                                            pluralType: "plural" === o ? "cardinal" : "ordinal",
                                            location: C
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, e_(i, a))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, e_(e, this.clonePosition())) : (this.bump(), {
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
                                    if (!this.bumpUntil("'")) return this.error(11, e_(n, this.clonePosition()));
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
                                    var t = e.split(ef).filter(function(e) {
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
                                            var u = eu(l),
                                                c = u[0],
                                                f = u.slice(1),
                                                d = !0,
                                                h = !1,
                                                p = void 0;
                                            try {
                                                for (var m, v = f[Symbol.iterator](); !(d = (m = v.next()).done); d = !0) {
                                                    var g = m.value;
                                                    if (0 === g.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                h = !0, p = e
                                            } finally {
                                                try {
                                                    d || null == v.return || v.return()
                                                } finally {
                                                    if (h) throw p
                                                }
                                            }
                                            n.push({
                                                stem: c,
                                                options: f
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
                                                        t = O(P(O({}, t), {
                                                            notation: "scientific"
                                                        }), s.options.reduce(function(e, t) {
                                                            return O({}, e, ey(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = O(P(O({}, t), {
                                                            notation: "engineering"
                                                        }), s.options.reduce(function(e, t) {
                                                            return O({}, e, ey(t))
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
                                                        s.options[0].replace(ep, function(e, n, r, i, o, a) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && o) throw Error("We currently do not support maximum integer digits");
                                                            else if (a) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (em.test(s.stem)) {
                                                    t.minimumIntegerDigits = s.stem.length;
                                                    continue
                                                }
                                                if (ed.test(s.stem)) {
                                                    if (s.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    s.stem.replace(ed, function(e, n, r, i, o, a) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : o && a ? (t.minimumFractionDigits = o.length, t.maximumFractionDigits = o.length + a.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var l = s.options[0];
                                                    "w" === l ? t = P(O({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : l && (t = O({}, t, ev(l)));
                                                    continue
                                                }
                                                if (eh.test(s.stem)) {
                                                    t = O({}, t, ev(s.stem));
                                                    continue
                                                }
                                                var u = eg(s.stem);
                                                u && (t = O({}, t, u));
                                                var c = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !em.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(s.stem);
                                                c && (t = O({}, t, c))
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
                                        var f = this.tryParseDecimalInteger(16, 19);
                                        if (f.err) return f;
                                        l = e_(c, this.clonePosition()), s = this.message.slice(c.offset, this.offset())
                                    } else break
                                }
                                if (a.has(s)) return this.error("select" === t ? 21 : 20, l);
                                "other" === s && (i = !0), this.bumpSpace();
                                var d = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, e_(this.clonePosition(), this.clonePosition()));
                                var h = this.parseMessage(e + 1, t, n);
                                if (h.err) return h;
                                var p = this.tryParseArgumentClose(d);
                                if (p.err) return p;
                                o.push([s, {
                                    value: h.val,
                                    location: e_(d, this.clonePosition())
                                }]), a.add(s), this.bumpSpace(), s = (u = this.parseIdentifierIfPossible()).value, l = u.location
                            }
                            return 0 === o.length ? this.error("select" === t ? 15 : 16, e_(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, e_(this.clonePosition(), this.clonePosition())) : {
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
                            var s = e_(r, this.clonePosition());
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

            function eP(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var eI = function(e) {
                    function t(e, n, r) {
                        var i;
                        return U(this, t), (i = j(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return W(t, e), Y(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(X(Error)),
                eH = function(e) {
                    function t(e, n, r, i) {
                        return U(this, t), j(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return W(t, e), t
                }(eI),
                eD = function(e) {
                    function t(e, n, r) {
                        return U(this, t), j(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return W(t, e), t
                }(eI),
                ej = function(e) {
                    function t(e, n) {
                        return U(this, t), j(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return W(t, e), t
                }(eI);

            function eF(e) {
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
            var eU = ((v = function() {
                function e(t) {
                    var n, r = this,
                        i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        o = arguments.length > 2 ? arguments[2] : void 0,
                        a = arguments.length > 3 ? arguments[3] : void 0;
                    if (U(this, e), this.formatterCache = {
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
                                    f = void 0;
                                try {
                                    for (var d, h = t[Symbol.iterator](); !(u = (d = h.next()).done); u = !0) {
                                        var p = d.value;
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
                                        if (!(o && m in o)) throw new ej(m, s);
                                        var v = o[m];
                                        if (1 === p.type) {
                                            v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : D(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : D(v)) === "bigint" ? String(v) : ""), l.push({
                                                type: +("string" != typeof v),
                                                value: v
                                            });
                                            continue
                                        }
                                        if (3 === p.type) {
                                            var g = "string" == typeof p.style ? i.date[p.style] : ew(p.style) ? p.style.parsedOptions : void 0;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(v)
                                            });
                                            continue
                                        }
                                        if (4 === p.type) {
                                            var y = "string" == typeof p.style ? i.time[p.style] : ew(p.style) ? p.style.parsedOptions : i.time.medium;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, y).format(v)
                                            });
                                            continue
                                        }
                                        if (2 === p.type) {
                                            var b = "string" == typeof p.style ? i.number[p.style] : eE(p.style) ? p.style.parsedOptions : void 0;
                                            if (b && b.scale) {
                                                var E = b.scale || 1;
                                                if ((void 0 === v ? "undefined" : D(v)) === "bigint") {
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
                                            var w = p.children,
                                                x = p.value,
                                                T = o[x];
                                            if ("function" != typeof T) throw new eD(x, "function", s);
                                            var C = T(e(w, n, r, i, o, a).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(C) || (C = [C]), l.push.apply(l, K(C.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === p.type) {
                                            var S = v,
                                                _ = (Object.prototype.hasOwnProperty.call(p.options, S) ? p.options[S] : void 0) || p.options.other;
                                            if (!_) throw new eH(p.value, v, Object.keys(p.options), s);
                                            l.push.apply(l, K(e(_.value, n, r, i, o)));
                                            continue
                                        }
                                        if (6 === p.type) {
                                            var N = "=".concat(v),
                                                A = Object.prototype.hasOwnProperty.call(p.options, N) ? p.options[N] : void 0;
                                            if (!A) {
                                                if (!Intl.PluralRules) throw new eI('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", s);
                                                var O = (void 0 === v ? "undefined" : D(v)) === "bigint" ? Number(v) : v,
                                                    R = r.getPluralRules(n, {
                                                        type: p.pluralType
                                                    }).select(O - (p.offset || 0));
                                                A = (Object.prototype.hasOwnProperty.call(p.options, R) ? p.options[R] : void 0) || p.options.other
                                            }
                                            if (!A) throw new eH(p.value, v, Object.keys(p.options), s);
                                            var B = (void 0 === v ? "undefined" : D(v)) === "bigint" ? Number(v) : v;
                                            l.push.apply(l, K(e(A.value, n, r, i, o, B - (p.offset || 0))));
                                            continue
                                        }
                                    }
                                } catch (e) {
                                    c = !0, f = e
                                } finally {
                                    try {
                                        u || null == h.return || h.return()
                                    } finally {
                                        if (c) throw f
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
                            }(s), el({}, s));
                        this.ast = e.__parse(t, P(O({}, l), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, o ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = o[t]) ? O({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = O({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, O({}, n)) : n), this.formatters = a && a.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: q(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return G(Intl.NumberFormat, K(t))
                            }, {
                                cache: eF(e.number),
                                strategy: en.variadic
                            }),
                            getDateTimeFormat: q(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return G(Intl.DateTimeFormat, K(t))
                            }, {
                                cache: eF(e.dateTime),
                                strategy: en.variadic
                            }),
                            getPluralRules: q(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return G(Intl.PluralRules, K(t))
                            }, {
                                cache: eF(e.pluralRules),
                                strategy: en.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return Y(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, v.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, v.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new eL(e, t = O({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(eb[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && eE(t.style) || (3 === t.type || 4 === t.type) && ew(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, v.formats = {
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
            }, v);

            function eV() {
                for (var e, t, n, r, i, o = arguments.length, a = Array(o), s = 0; s < o; s++) a[s] = arguments[s];
                var l = L(a, 4),
                    u = (l[0], l[1]),
                    c = l[2],
                    f = l[3];
                if (Array.isArray(u)) throw new er(ei.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === u ? "undefined" : D(u))) throw new er(ei.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof u) {
                    var d = c || /'[{}<#|']/.test(u) ? void 0 : u;
                    if (d) return d
                }
                var h = f.cache,
                    p = f.formats,
                    m = f.formatters,
                    v = f.globalFormats,
                    g = f.locale,
                    y = f.timeZone;
                m.getMessageFormat || (m.getMessageFormat = eo(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new eU(t[0], t[1], t[2], O({
                        formatters: m
                    }, t[3]))
                }, h.message));
                try {
                    i = m.getMessageFormat(u, g, (e = eU.formats.date, t = eU.formats.time, n = O({}, null == v ? void 0 : v.dateTime, null == p ? void 0 : p.dateTime), r = {
                        date: O({}, e, n),
                        time: O({}, t, n),
                        number: O({}, null == v ? void 0 : v.number, null == p ? void 0 : p.number)
                    }, y && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var a, s = Object.entries(t)[Symbol.iterator](); !(n = (a = s.next()).done); n = !0) {
                                var l = L(a.value, 2),
                                    u = l[0],
                                    c = l[1];
                                t[u] = O({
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
                        formatters: P(O({}, m), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return m.getDateTimeFormat(e, P(O({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : y
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new er(ei.INVALID_MESSAGE, void 0)
                }
                var b = i.format(c);
                return (0, C.isValidElement)(b) || Array.isArray(b) || "string" == typeof b ? b : String(b)
            }

            function eG() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function eW(e) {
                return eG(e.namespace, e.key)
            }

            function ez(e) {
                console.error(e)
            }

            function eK(e, t, n, r) {
                var i = eG(r, n);
                if (!t) throw Error(i);
                var o = t;
                return n.split(".").forEach(function(t) {
                    var n = o[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    o = n
                }), o
            }
            eV.raw = !0;
            var eX = (0, C.createContext)(void 0);

            function eZ(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    o = e.messages,
                    a = e.now,
                    s = e.onError,
                    l = e.timeZone,
                    u = (0, C.useContext)(eX),
                    c = (0, C.useMemo)(function() {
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
                    f = (0, C.useMemo)(function() {
                        return (null == u ? void 0 : u.formatters) || {
                            getDateTimeFormat: ea(Intl.DateTimeFormat, c.dateTime),
                            getNumberFormat: ea(Intl.NumberFormat, c.number),
                            getPluralRules: ea(Intl.PluralRules, c.pluralRules),
                            getRelativeTimeFormat: ea(Intl.RelativeTimeFormat, c.relativeTime),
                            getListFormat: ea(Intl.ListFormat, c.list),
                            getDisplayNames: ea(Intl.DisplayNames, c.displayNames)
                        }
                    }, [c, null == u ? void 0 : u.formatters]),
                    d = (0, C.useMemo)(function() {
                        var e, t, d, h, p;
                        return P(O({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == u ? void 0 : u.formats : n,
                            getMessageFallback: r || (null == u ? void 0 : u.getMessageFallback),
                            messages: void 0 === o ? null == u ? void 0 : u.messages : o,
                            now: a || (null == u ? void 0 : u.now),
                            onError: s || (null == u ? void 0 : u.onError),
                            timeZone: l || (null == u ? void 0 : u.timeZone)
                        }).formats, d = e.getMessageFallback, h = e.messages, p = e.onError, P(O({}, es(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: h || void 0,
                            onError: p || ez,
                            getMessageFallback: d || eW
                        }))), {
                            formatters: f,
                            cache: c
                        })
                    }, [c, n, f, r, i, o, a, s, u, l]);
                return (0, w.jsx)(eX.Provider, {
                    value: d,
                    children: t
                })
            }

            function eY() {
                var e = (0, C.useContext)(eX);
                if (!e) throw Error(void 0);
                return e
            }
            var eq = !1,
                e$ = "u" < typeof window,
                eJ = window.Roblox["core-lib"].index;
            K(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(K(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var eQ = K(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(K(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                e0 = K(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(K(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            K(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(K(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var e1 = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                e2 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                e3 = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                e5 = function(e) {
                    return e >= "0" && e <= "9"
                },
                e4 = /^[0-9a-f]{4}$/i,
                e6 = ["number", "date", "time"],
                e8 = ["plural", "selectordinal"],
                e7 = function() {
                    function e(t) {
                        U(this, e), A(this, "source", void 0), A(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return Y(e, [{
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
                                    r = e4.test(n) ? e2(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return e3(e) ? (this.position += 1, e) : null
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
                                for (; e5(this.peek());) this.position += 1;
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
                                r = e6.find(function(e) {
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
                            var o = e8.find(function(e) {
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
                            if (this.consume("{"), this.whitespace(), e5(this.peek())) t = this.number();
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
                e9 = function(e, t) {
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
                te = function(e, t) {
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
                        if ("text" === e.type) return e9(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = L(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(te(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                tt = function(e) {
                    var t = new e7(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? e9(e, !1) : te(t, !1)
                },
                tn = function(e) {
                    return e.replaceAll(".", ":")
                },
                tr = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                ti = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = L(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [tn(n), tt(r)]
                        ]
                    }))
                },
                to = function(e) {
                    var t = tr(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [tn(e), O({}, ti(null == i ? void 0 : i[e]), ti(null == n ? void 0 : n[e]), ti(null == r ? void 0 : r[e]))]
                    }))
                },
                ta = function(e) {
                    var t, n, r = e.namespaces,
                        i = e.locale,
                        o = e.children,
                        a = r.join(","),
                        s = (0, C.useMemo)(function() {
                            return to(r)
                        }, [a]);
                    return (0, w.jsx)(eZ, {
                        locale: null != i ? i : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, eJ.arrayIncludes)(e0, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if (F(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = e1.get(n)) ? e : n;
                                    if ((0, eJ.arrayIncludes)(eQ, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: s,
                        children: o
                    })
                };

            function ts(e, t, n, r, i, o, a) {
                try {
                    var s = e[o](a),
                        l = s.value
                } catch (e) {
                    n(e);
                    return
                }
                s.done ? t(l) : Promise.resolve(l).then(r, i)
            }

            function tl(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var o = e.apply(t, n);

                        function a(e) {
                            ts(o, r, i, a, s, "next", e)
                        }

                        function s(e) {
                            ts(o, r, i, a, s, "throw", e)
                        }
                        a(void 0)
                    })
                }
            }

            function tu(e, t) {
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
            var tc = function() {
                    for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, i = "";
                        if ("string" == typeof t || "number" == typeof t) i += t;
                        else if ("object" == (void 0 === t ? "undefined" : D(t)))
                            if (Array.isArray(t)) {
                                var o = t.length;
                                for (n = 0; n < o; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                            } else
                                for (r in t) t[r] && (i && (i += " "), i += r);
                        return i
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                tf = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                td = function(e) {
                    var t = e.className;
                    return S().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: tc("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                th = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                tp = S().forwardRef(function(e, t) {
                    var n = eu([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.name,
                        a = r.size,
                        s = r.className,
                        l = (r.children, es(r, ["name", "size", "className", "children"])),
                        u = L(i, 1)[0];
                    return S().createElement("span", O({
                        ref: u,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: tc("grow-0 shrink-0 basis-auto icon", o, th[void 0 === a ? "Medium" : a], s)
                    }, l))
                });
            tp.displayName = "Icon";
            var tm = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                tv = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                tg = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        o = es(e, ["variant", "size", "isCircular", "className"]);
                    return S().createElement("button", O({
                        type: "button",
                        className: tc("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", tf, tv[t], tm[n], r && "radius-circle", i)
                    }, o), S().createElement(td, null), S().createElement(tp, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function ty(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function tb(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function tE() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = tb(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : tb(t[e], null)
                        }
                    }
                }
            }

            function tw() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return C.useCallback(tE.apply(void 0, K(t)), t)
            }

            function tx() {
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
                            return O({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return C.useMemo(function() {
                            return A({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var tT = (null == (g = globalThis) ? void 0 : g.document) ? C.useLayoutEffect : function() {},
                tC = C[" useId ".trim().toString()] || function() {},
                tS = 0;

            function t_(e) {
                var t = L(C.useState(tC()), 2),
                    n = t[0],
                    r = t[1];
                return tT(function() {
                    e || r(function(e) {
                        return null != e ? e : String(tS++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function tN(e) {
                var t = C.useRef(e);
                return C.useEffect(function() {
                    t.current = e
                }), C.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(K(r)))
                    }
                }, [])
            }
            var tA = window.RadixUI["react-dismissable-layer"],
                tO = window.RadixUI["react-focus-scope"];

            function tR(e) {
                var t, n, r = (t = e, (n = C.forwardRef(function(e, t) {
                        var n = e.children,
                            r = es(e, ["children"]);
                        if (C.isValidElement(n)) {
                            var i, o, a, s, l, u = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                c = function(e, t) {
                                    var n = O({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            o = t[r];
                                        /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            o.apply(void 0, K(t)), i.apply(void 0, K(t))
                                        } : i && (n[r] = i) : "style" === r ? n[r] = O({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                    }(r);
                                    return O({}, e, n)
                                }(r, n.props);
                            return n.type !== C.Fragment && (c.ref = t ? tE(t, u) : u), C.cloneElement(n, c)
                        }
                        return C.Children.count(n) > 1 ? C.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = C.forwardRef(function(e, t) {
                        var n = e.children,
                            i = es(e, ["children"]),
                            o = C.Children.toArray(n),
                            a = o.find(tM);
                        if (a) {
                            var s = a.props.children,
                                l = o.map(function(e) {
                                    return e !== a ? e : C.Children.count(s) > 1 ? C.Children.only(null) : C.isValidElement(s) ? s.props.children : null
                                });
                            return (0, w.jsx)(r, P(O({}, i), {
                                ref: t,
                                children: C.isValidElement(s) ? C.cloneElement(s, void 0, l) : null
                            }))
                        }
                        return (0, w.jsx)(r, P(O({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            var tB = Symbol("radix.slottable");

            function tM(e) {
                return C.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === tB
            }
            var tk = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = tR("Primitive.".concat(t)),
                        r = C.forwardRef(function(e, r) {
                            var i = e.asChild,
                                o = es(e, ["asChild"]),
                                a = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, w.jsx)(a, P(O({}, o), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), P(O({}, e), A({}, t, r))
                }, {}),
                tL = C.forwardRef(function(e, t) {
                    var n, r, i = e.container,
                        o = es(e, ["container"]),
                        a = L(C.useState(!1), 2),
                        s = a[0],
                        l = a[1];
                    tT(function() {
                        return l(!0)
                    }, []);
                    var u = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return u ? N().createPortal((0, w.jsx)(tk.div, P(O({}, o), {
                        ref: t
                    })), u) : null
                });
            tL.displayName = "Portal";
            var tP = function(e) {
                var t, n, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y = e.present,
                    b = e.children,
                    E = (t = y, o = (i = L(C.useState(), 2))[0], a = i[1], s = C.useRef({}), l = C.useRef(t), u = C.useRef("none"), f = (c = L((n = t ? "mounted" : "unmounted", r = {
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
                    }, C.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], d = c[1], C.useEffect(function() {
                        var e = tI(s.current);
                        u.current = "mounted" === f ? e : "none"
                    }, [f]), tT(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = u.current,
                                i = tI(e);
                            t ? d("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? d("UNMOUNT") : n && r !== i ? d("ANIMATION_OUT") : d("UNMOUNT"), l.current = t
                        }
                    }, [t, d]), tT(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = tI(s.current).includes(e.animationName);
                                    if (e.target === o && r && (d("ANIMATION_END"), !l.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (u.current = tI(s.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        d("ANIMATION_END")
                    }, [o, d]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(f),
                        ref: C.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    w = "function" == typeof b ? b({
                        present: E.isPresent
                    }) : C.Children.only(b),
                    x = tw(E.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = w).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
                return "function" == typeof b || E.isPresent ? C.cloneElement(w, {
                    ref: x
                }) : null
            };

            function tI(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            tP.displayName = "Presence";
            var tH = window.RadixUI["react-focus-guards"],
                tD = function() {
                    return (tD = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function tj(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var tF = "right-scroll-bar-position",
                tU = "width-before-scroll-bar";

            function tV(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var tG = "u" > typeof window ? C.useLayoutEffect : C.useEffect,
                tW = new WeakMap,
                tz = (void 0 === i && (i = {}), (void 0 === o && (o = function(e) {
                    return e
                }), a = [], s = !1, l = {
                    read: function() {
                        if (s) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return a.length ? a[a.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = o(e, s);
                        return a.push(t),
                            function() {
                                a = a.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (s = !0; a.length;) {
                            var t = a;
                            a = [], t.forEach(e)
                        }
                        a = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return a
                            }
                        }
                    },
                    assignMedium: function(e) {
                        s = !0;
                        var t = [];
                        if (a.length) {
                            var n = a;
                            a = [], n.forEach(e), t = a
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), a = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), a
                            }
                        }
                    }
                }).options = tD({
                    async: !0,
                    ssr: !1
                }, i), l),
                tK = function() {},
                tX = C.forwardRef(function(e, t) {
                    var n, r, i, o, a = C.useRef(null),
                        s = C.useState({
                            onScrollCapture: tK,
                            onWheelCapture: tK,
                            onTouchMoveCapture: tK
                        }),
                        l = s[0],
                        u = s[1],
                        c = e.forwardProps,
                        f = e.children,
                        d = e.className,
                        h = e.removeScrollBar,
                        p = e.enabled,
                        m = e.shards,
                        v = e.sideCar,
                        g = e.noRelative,
                        y = e.noIsolation,
                        b = e.inert,
                        E = e.allowPinchZoom,
                        w = e.as,
                        x = e.gapMode,
                        T = tj(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        S = (n = [a, t], r = function(e) {
                            return n.forEach(function(t) {
                                return tV(t, e)
                            })
                        }, (i = (0, C.useState)(function() {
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
                        })[0]).callback = r, o = i.facade, tG(function() {
                            var e = tW.get(o);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = o.current;
                                t.forEach(function(e) {
                                    r.has(e) || tV(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || tV(e, i)
                                })
                            }
                            tW.set(o, n)
                        }, [n]), o),
                        _ = tD(tD({}, T), l);
                    return C.createElement(C.Fragment, null, p && C.createElement(v, {
                        sideCar: tz,
                        removeScrollBar: h,
                        shards: m,
                        noRelative: g,
                        noIsolation: y,
                        inert: b,
                        setCallbacks: u,
                        allowPinchZoom: !!E,
                        lockRef: a,
                        gapMode: x
                    }), c ? C.cloneElement(C.Children.only(f), tD(tD({}, _), {
                        ref: S
                    })) : C.createElement(void 0 === w ? "div" : w, tD({}, _, {
                        className: d,
                        ref: S
                    }), f))
                });
            tX.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, tX.classNames = {
                fullWidth: tU,
                zeroRight: tF
            };
            var tZ = function(e) {
                var t = e.sideCar,
                    n = tj(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return C.createElement(r, tD({}, n))
            };
            tZ.isSideCarExport = !0;
            var tY = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = y || n.nc;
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
                tq = function() {
                    var e = tY();
                    return function(t, n) {
                        C.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                t$ = function() {
                    var e = tq();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                tJ = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                tQ = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                t0 = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [tQ(n), tQ(r), tQ(i)]
                },
                t1 = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return tJ;
                    var t = t0(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                t2 = t$(),
                t3 = "data-scroll-locked",
                t5 = function(e, t, n, r) {
                    var i = e.left,
                        o = e.top,
                        a = e.right,
                        s = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(s, "px ").concat(r, ";\n  }\n  body[").concat(t3, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(o, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(s, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(s, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(tF, " {\n    right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(tU, " {\n    margin-right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(tF, " .").concat(tF, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(tU, " .").concat(tU, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(t3, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(s, "px;\n  }\n")
                },
                t4 = function() {
                    var e = parseInt(document.body.getAttribute(t3) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                t6 = function() {
                    C.useEffect(function() {
                        return document.body.setAttribute(t3, (t4() + 1).toString()),
                            function() {
                                var e = t4() - 1;
                                e <= 0 ? document.body.removeAttribute(t3) : document.body.setAttribute(t3, e.toString())
                            }
                    }, [])
                },
                t8 = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    t6();
                    var o = C.useMemo(function() {
                        return t1(i)
                    }, [i]);
                    return C.createElement(t2, {
                        styles: t5(o, !t, i, n ? "" : "!important")
                    })
                },
                t7 = !1;
            if ("u" > typeof window) try {
                var t9 = Object.defineProperty({}, "passive", {
                    get: function() {
                        return t7 = !0, !0
                    }
                });
                window.addEventListener("test", t9, t9), window.removeEventListener("test", t9, t9)
            } catch (e) {
                t7 = !1
            }
            var ne = !!t7 && {
                    passive: !1
                },
                nt = function(e, t) {
                    if (!F(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                nn = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && F(r, ShadowRoot) && (r = r.host), nr(e, r)) {
                            var i = ni(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                nr = function(e, t) {
                    return "v" === e ? nt(t, "overflowY") : nt(t, "overflowX")
                },
                ni = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                no = function(e, t, n, r, i) {
                    var o, a = (o = window.getComputedStyle(t).direction, "h" === e && "rtl" === o ? -1 : 1),
                        s = a * r,
                        l = n.target,
                        u = t.contains(l),
                        c = !1,
                        f = s > 0,
                        d = 0,
                        h = 0;
                    do {
                        if (!l) break;
                        var p = ni(e, l),
                            m = p[0],
                            v = p[1] - p[2] - a * m;
                        (m || v) && nr(e, l) && (d += v, h += m);
                        var g = l.parentNode;
                        l = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
                    } while (!u && l !== document.body || u && (t.contains(l) || t === l));
                    return f && (i && 1 > Math.abs(d) || !i && s > d) ? c = !0 : !f && (i && 1 > Math.abs(h) || !i && -s > h) && (c = !0), c
                },
                na = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                ns = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                nl = function(e) {
                    return e && "current" in e ? e.current : e
                },
                nu = 0,
                nc = [],
                nf = (u = function(e) {
                    var t = C.useRef([]),
                        n = C.useRef([0, 0]),
                        r = C.useRef(),
                        i = C.useState(nu++)[0],
                        o = C.useState(t$)[0],
                        a = C.useRef(e);
                    C.useEffect(function() {
                        a.current = e
                    }, [e]), C.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(i));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, i = 0, o = t.length; i < o; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(nl), !0).filter(Boolean);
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
                    var s = C.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                            var i, o = na(e),
                                s = n.current,
                                l = "deltaX" in e ? e.deltaX : s[0] - o[0],
                                u = "deltaY" in e ? e.deltaY : s[1] - o[1],
                                c = e.target,
                                f = Math.abs(l) > Math.abs(u) ? "h" : "v";
                            if ("touches" in e && "h" === f && "range" === c.type) return !1;
                            var d = nn(f, c);
                            if (!d) return !0;
                            if (d ? i = f : (i = "v" === f ? "h" : "v", d = nn(f, c)), !d) return !1;
                            if (!r.current && "changedTouches" in e && (l || u) && (r.current = i), !i) return !0;
                            var h = r.current || i;
                            return no(h, t, e, "h" === h ? l : u, !0)
                        }, []),
                        l = C.useCallback(function(e) {
                            if (nc.length && nc[nc.length - 1] === o) {
                                var n = "deltaY" in e ? ns(e) : na(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var i = (a.current.shards || []).map(nl).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (i.length > 0 ? s(e, i[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        u = C.useCallback(function(e, n, r, i) {
                            var o = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;) F(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(o), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== o
                                })
                            }, 1)
                        }, []),
                        c = C.useCallback(function(e) {
                            n.current = na(e), r.current = void 0
                        }, []),
                        f = C.useCallback(function(t) {
                            u(t.type, ns(t), t.target, s(t, e.lockRef.current))
                        }, []),
                        d = C.useCallback(function(t) {
                            u(t.type, na(t), t.target, s(t, e.lockRef.current))
                        }, []);
                    C.useEffect(function() {
                        return nc.push(o), e.setCallbacks({
                                onScrollCapture: f,
                                onWheelCapture: f,
                                onTouchMoveCapture: d
                            }), document.addEventListener("wheel", l, ne), document.addEventListener("touchmove", l, ne), document.addEventListener("touchstart", c, ne),
                            function() {
                                nc = nc.filter(function(e) {
                                    return e !== o
                                }), document.removeEventListener("wheel", l, ne), document.removeEventListener("touchmove", l, ne), document.removeEventListener("touchstart", c, ne)
                            }
                    }, []);
                    var h = e.removeScrollBar,
                        p = e.inert;
                    return C.createElement(C.Fragment, null, p ? C.createElement(o, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, h ? C.createElement(t8, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, tz.useMedium(u), tZ),
                nd = C.forwardRef(function(e, t) {
                    return C.createElement(tX, tD({}, e, {
                        ref: t,
                        sideCar: nf
                    }))
                });
            nd.classNames = tX.classNames;
            var nh = new WeakMap,
                np = new WeakMap,
                nm = {},
                nv = 0,
                ng = function(e) {
                    return e && (e.host || ng(e.parentNode))
                },
                ny = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = ng(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    nm[n] || (nm[n] = new WeakMap);
                    var o = nm[n],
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
                                    l = (nh.get(e) || 0) + 1,
                                    u = (o.get(e) || 0) + 1;
                                nh.set(e, l), o.set(e, u), a.push(e), 1 === l && i && np.set(e, !0), 1 === u && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return c(t), s.clear(), nv++,
                        function() {
                            a.forEach(function(e) {
                                var t = nh.get(e) - 1,
                                    i = o.get(e) - 1;
                                nh.set(e, t), o.set(e, i), t || (np.has(e) || e.removeAttribute(r), np.delete(e)), i || e.removeAttribute(n)
                            }), --nv || (nh = new WeakMap, nh = new WeakMap, np = new WeakMap, nm = {})
                        }
                },
                nb = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), ny(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                nE = "Dialog",
                nw = L(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return C.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return C.useMemo(function() {
                                    return A({}, "__scope".concat(e), P(O({}, n), A({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var i = C.createContext(r),
                            o = n.length;
                        n = K(n).concat([r]);
                        var a = function(t) {
                            var n, r = t.scope,
                                a = t.children,
                                s = es(t, ["scope", "children"]),
                                l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                                u = C.useMemo(function() {
                                    return s
                                }, Object.values(s));
                            return (0, w.jsx)(l.Provider, {
                                value: u,
                                children: a
                            })
                        };
                        return a.displayName = t + "Provider", [a, function(n, a) {
                            var s, l = (null == a || null == (s = a[e]) ? void 0 : s[o]) || i,
                                u = C.useContext(l);
                            if (u) return u;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, tx.apply(void 0, [r].concat(K(t)))]
                }(nE), 2),
                nx = nw[0];
            nw[1];
            var nT = L(nx(nE), 2),
                nC = nT[0],
                nS = nT[1],
                n_ = function(e) {
                    var t, n, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y = e.__scopeDialog,
                        b = e.children,
                        E = e.open,
                        x = e.defaultOpen,
                        T = e.onOpenChange,
                        S = e.modal,
                        _ = C.useRef(null),
                        N = C.useRef(null),
                        A = L((u = (l = {
                            prop: E,
                            defaultProp: x,
                            onChange: T
                        }).prop, h = (d = L((n = (t = {
                            defaultProp: l.defaultProp,
                            onChange: f = void 0 === (c = l.onChange) ? function() {} : c
                        }).defaultProp, r = t.onChange, o = L(i = C.useState(n), 1)[0], a = C.useRef(o), s = tN(r), C.useEffect(function() {
                            a.current !== o && (s(o), a.current = o)
                        }, [o, a, s]), i), 2))[0], p = d[1], v = (m = void 0 !== u) ? u : h, g = tN(f), [v, C.useCallback(function(e) {
                            if (m) {
                                var t = "function" == typeof e ? e(u) : e;
                                t !== u && g(t)
                            } else p(e)
                        }, [m, u, p, g])]), 2),
                        O = A[0],
                        R = A[1];
                    return (0, w.jsx)(nC, {
                        scope: y,
                        triggerRef: _,
                        contentRef: N,
                        contentId: t_(),
                        titleId: t_(),
                        descriptionId: t_(),
                        open: void 0 !== O && O,
                        onOpenChange: R,
                        onOpenToggle: C.useCallback(function() {
                            return R(function(e) {
                                return !e
                            })
                        }, [R]),
                        modal: void 0 === S || S,
                        children: b
                    })
                };
            n_.displayName = nE;
            var nN = "DialogTrigger";
            C.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = es(e, ["__scopeDialog"]),
                    i = nS(nN, n),
                    o = tw(t, i.triggerRef);
                return (0, w.jsx)(tk.button, P(O({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": nX(i.open)
                }, r), {
                    ref: o,
                    onClick: ty(e.onClick, i.onOpenToggle)
                }))
            }).displayName = nN;
            var nA = "DialogPortal",
                nO = L(nx(nA, {
                    forceMount: void 0
                }), 2),
                nR = nO[0],
                nB = nO[1],
                nM = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = nS(nA, t);
                    return (0, w.jsx)(nR, {
                        scope: t,
                        forceMount: n,
                        children: C.Children.map(r, function(e) {
                            return (0, w.jsx)(tP, {
                                present: n || o.open,
                                children: (0, w.jsx)(tL, {
                                    asChild: !0,
                                    container: i,
                                    children: e
                                })
                            })
                        })
                    })
                };
            nM.displayName = nA;
            var nk = "DialogOverlay",
                nL = C.forwardRef(function(e, t) {
                    var n = nB(nk, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = es(e, ["forceMount"]),
                        a = nS(nk, e.__scopeDialog);
                    return a.modal ? (0, w.jsx)(tP, {
                        present: i || a.open,
                        children: (0, w.jsx)(nI, P(O({}, o), {
                            ref: t
                        }))
                    }) : null
                });
            nL.displayName = nk;
            var nP = tR("DialogOverlay.RemoveScroll"),
                nI = C.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = es(e, ["__scopeDialog"]),
                        i = nS(nk, n);
                    return (0, w.jsx)(nd, {
                        as: nP,
                        allowPinchZoom: !0,
                        shards: [i.contentRef],
                        children: (0, w.jsx)(tk.div, P(O({
                            "data-state": nX(i.open)
                        }, r), {
                            ref: t,
                            style: O({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                nH = "DialogContent",
                nD = C.forwardRef(function(e, t) {
                    var n = nB(nH, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = es(e, ["forceMount"]),
                        a = nS(nH, e.__scopeDialog);
                    return (0, w.jsx)(tP, {
                        present: i || a.open,
                        children: a.modal ? (0, w.jsx)(nj, P(O({}, o), {
                            ref: t
                        })) : (0, w.jsx)(nF, P(O({}, o), {
                            ref: t
                        }))
                    })
                });
            nD.displayName = nH;
            var nj = C.forwardRef(function(e, t) {
                    var n = nS(nH, e.__scopeDialog),
                        r = C.useRef(null),
                        i = tw(t, n.contentRef, r);
                    return C.useEffect(function() {
                        var e = r.current;
                        if (e) return nb(e)
                    }, []), (0, w.jsx)(nU, P(O({}, e), {
                        ref: i,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: ty(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: ty(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: ty(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                nF = C.forwardRef(function(e, t) {
                    var n = nS(nH, e.__scopeDialog),
                        r = C.useRef(!1),
                        i = C.useRef(!1);
                    return (0, w.jsx)(nU, P(O({}, e), {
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
                nU = C.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        o = e.onCloseAutoFocus,
                        a = es(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        s = nS(nH, n),
                        l = C.useRef(null),
                        u = tw(t, l);
                    return (0, tH.useFocusGuards)(), (0, w.jsxs)(w.Fragment, {
                        children: [(0, w.jsx)(tO.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: i,
                            onUnmountAutoFocus: o,
                            children: (0, w.jsx)(tA.DismissableLayer, P(O({
                                role: "dialog",
                                id: s.contentId,
                                "aria-describedby": s.descriptionId,
                                "aria-labelledby": s.titleId,
                                "data-state": nX(s.open)
                            }, a), {
                                ref: u,
                                onDismiss: function() {
                                    return s.onOpenChange(!1)
                                }
                            }))
                        }), (0, w.jsxs)(w.Fragment, {
                            children: [(0, w.jsx)(n$, {
                                titleId: s.titleId
                            }), (0, w.jsx)(nJ, {
                                contentRef: l,
                                descriptionId: s.descriptionId
                            })]
                        })]
                    })
                }),
                nV = "DialogTitle",
                nG = C.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = es(e, ["__scopeDialog"]),
                        i = nS(nV, n);
                    return (0, w.jsx)(tk.h2, P(O({
                        id: i.titleId
                    }, r), {
                        ref: t
                    }))
                });
            nG.displayName = nV;
            var nW = "DialogDescription";
            C.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = es(e, ["__scopeDialog"]),
                    i = nS(nW, n);
                return (0, w.jsx)(tk.p, P(O({
                    id: i.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = nW;
            var nz = "DialogClose",
                nK = C.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = es(e, ["__scopeDialog"]),
                        i = nS(nz, n);
                    return (0, w.jsx)(tk.button, P(O({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: ty(e.onClick, function() {
                            return i.onOpenChange(!1)
                        })
                    }))
                });

            function nX(e) {
                return e ? "open" : "closed"
            }
            nK.displayName = nz;
            var nZ = "DialogTitleWarning",
                nY = L((c = {
                    contentName: nH,
                    titleName: nV,
                    docsSlug: "dialog"
                }, f = C.createContext(c), (d = function(e) {
                    var t = e.children,
                        n = es(e, ["children"]),
                        r = C.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, w.jsx)(f.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = nZ + "Provider", [d, function(e) {
                    var t = C.useContext(f);
                    if (t) return t;
                    if (void 0 !== c) return c;
                    throw Error("`".concat(e, "` must be used within `").concat(nZ, "`"))
                }]), 2),
                nq = (nY[0], nY[1]),
                n$ = function(e) {
                    var t = e.titleId,
                        n = nq(nZ),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return C.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                nJ = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = nq("DialogDescriptionWarning"),
                        i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return C.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(i))
                    }, [i, t, n]), null
                },
                nQ = Symbol("radix.slottable");

            function n0(e) {
                return C.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === nQ
            }
            var n1 = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, i, o, a, s = (n = i = "Primitive.".concat(t), (r = C.forwardRef(function(e, t) {
                            var n = e.children,
                                r = es(e, ["children"]);
                            if (C.isValidElement(n)) {
                                var i, o, a, s, l, u = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                    c = function(e, t) {
                                        var n = O({}, t);
                                        for (var r in t) ! function(r) {
                                            var i = e[r],
                                                o = t[r];
                                            /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = o.apply(void 0, K(t));
                                                return i.apply(void 0, K(t)), r
                                            } : i && (n[r] = i) : "style" === r ? n[r] = O({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                        }(r);
                                        return O({}, e, n)
                                    }(r, n.props);
                                return n.type !== C.Fragment && (c.ref = t ? tE(t, u) : u), C.cloneElement(n, c)
                            }
                            return C.Children.count(n) > 1 ? C.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), o = r, (a = C.forwardRef(function(e, t) {
                            var n = e.children,
                                r = es(e, ["children"]),
                                i = C.Children.toArray(n),
                                a = i.find(n0);
                            if (a) {
                                var s = a.props.children,
                                    l = i.map(function(e) {
                                        return e !== a ? e : C.Children.count(s) > 1 ? C.Children.only(null) : C.isValidElement(s) ? s.props.children : null
                                    });
                                return (0, w.jsx)(o, P(O({}, r), {
                                    ref: t,
                                    children: C.isValidElement(s) ? C.cloneElement(s, void 0, l) : null
                                }))
                            }
                            return (0, w.jsx)(o, P(O({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(i, ".Slot"), a),
                        l = C.forwardRef(function(e, n) {
                            var r = e.asChild,
                                i = es(e, ["asChild"]),
                                o = r ? s : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, w.jsx)(o, P(O({}, i), {
                                ref: n
                            }))
                        });
                    return l.displayName = "Primitive.".concat(t), P(O({}, e), A({}, t, l))
                }, {}),
                n2 = Object.freeze({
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
                n3 = C.forwardRef(function(e, t) {
                    return (0, w.jsx)(n1.span, P(O({}, e), {
                        ref: t,
                        style: O({}, n2, e.style)
                    }))
                });
            n3.displayName = "VisuallyHidden";
            var n5 = (0, C.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                n4 = function() {
                    var e = (0, C.useContext)(n5);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                n6 = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                n8 = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                n7 = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                n9 = function(e) {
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
                        f = void 0 === c || c,
                        d = e.hasMarginBottom,
                        h = void 0 === d || d,
                        p = e.hasDescription,
                        m = void 0 !== p && p,
                        v = e.experimentalDisablePointerEventsStylingOnBody,
                        g = void 0 !== v && v,
                        y = (0, C.useMemo)(function() {
                            return {
                                size: i,
                                isModal: s,
                                type: a,
                                hasCloseAffordance: l,
                                closeLabel: u,
                                hasMarginTop: f,
                                hasMarginBottom: h,
                                hasDescription: m
                            }
                        }, [i, s, a, l, u, f, h, m]);
                    return (0, C.useEffect)(function() {
                        g && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [g, t]), S().createElement(n5.Provider, {
                        value: y
                    }, S().createElement(n_, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            n9.displayName = "Dialog";
            var re = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    o = e.overlayStyle,
                    a = e.onOpenAutoFocus,
                    s = es(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    l = n4(),
                    u = l.size,
                    c = l.isModal,
                    f = l.hasCloseAffordance,
                    d = l.closeLabel,
                    h = l.hasDescription,
                    p = tc("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", c && "bg-common-backdrop", i),
                    m = tc("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return S().createElement(nM, null, S().createElement(nL, {
                    className: p,
                    style: o
                }, S().createElement(nD, O({
                    className: m,
                    "data-size": u,
                    style: r,
                    onOpenAutoFocus: a
                }, !h && {
                    "aria-describedby": void 0
                }, s), f && S().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, S().createElement(nK, {
                    asChild: !0
                }, S().createElement(tg, {
                    variant: "OverMedia",
                    size: u,
                    isCircular: !0,
                    "aria-label": d
                }))), t)))
            };
            re.displayName = "DialogContent";
            var rt = function(e) {
                var t = e.children,
                    n = e.className,
                    r = es(e, ["children", "className"]),
                    i = n4(),
                    o = i.size,
                    a = i.hasMarginTop,
                    s = i.hasMarginBottom,
                    l = tc(n6[o], a && n8[o], s && n7[o], n);
                return S().createElement("div", O({
                    className: l
                }, r), t)
            };
            rt.displayName = "DialogBody";
            var rn = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = es(e, ["children", "className", "hidden"]),
                    o = S().createElement(nG, O({
                        className: n
                    }, i), t);
                return r ? S().createElement(n3, null, o) : o
            };
            rn.displayName = "DialogTitle";
            var rr = function(e, t) {
                    var n = (0, C.useState)(e),
                        r = n[0],
                        i = n[1];
                    return (0, C.useEffect)(function() {
                        var n = setTimeout(function() {
                            i(e)
                        }, t);
                        return function() {
                            clearTimeout(n)
                        }
                    }, [e, t]), r
                },
                ri = "__FN_nvfToKPAOuiV__",
                ro = "__FN_END_nvfToKPAOuiV__",
                ra = new RegExp("".concat(ri, "(\\d+)\\|")),
                rs = new RegExp("".concat(ro, "(\\d+)\\|")),
                rl = function(e, t, n) {
                    var r = O({}, n),
                        i = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            o = "".concat(ri).concat(n, "|"),
                            a = "".concat(ro).concat(n, "|");
                        r[e.opening] = o, r[e.closing] = a, i[n] = {
                            start: o,
                            end: a,
                            render: e.render
                        }
                    });
                    var o = function(e) {
                            var t = [],
                                n = ra.exec(e),
                                r = rs.exec(e);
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
                                t.push.apply(t, K(c))
                            }
                            return t
                        },
                        a = o(e(r));
                    return null == a ? null : a.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, w.jsx)(C.Fragment, {
                            children: e
                        }, t)
                    })
                };

            function ru(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }
            var rc = window.Roblox["core-scripts"].environmentUrls,
                rf = n.n(rc);

            function rd() {
                return null != b || (b = "".concat(rf().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), b
            }
            var rh = function() {},
                rp = function(e, t) {
                    return e << 3 | t
                },
                rm = rp(1, 2),
                rv = rp(2, 2),
                rg = rp(5, 2),
                ry = rp(6, 2),
                rb = rp(8, 2),
                rE = rp(1, 2),
                rw = rp(2, 1),
                rx = rp(3, 0),
                rT = rp(5, 2);
            rp(1, 2), rp(2, 1), rp(3, 0), rp(4, 2), rp(5, 2), rp(6, 0), rp(8, 2);
            var rC = rp(4, 0),
                rS = rp(6, 2),
                r_ = rp(7, 2);
            rp(1, 0), rp(2, 2);
            var rN = rp(1, 2),
                rA = rp(2, 2),
                rO = rp(1, 2);
            rp(1, 2), rp(2, 2), rp(1, 2);
            var rR = new TextEncoder,
                rB = function() {
                    function e() {
                        U(this, e), A(this, "buf", [])
                    }
                    return Y(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            var t = (void 0 === e ? "undefined" : D(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                            this.buf.push(Number(t))
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = rR.encode(e);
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

            function rM(e, t, n) {
                var r = new rB;
                return r.writeVarint(rp(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function rk(e) {
                var t = new rB;
                if (t.writeVarint(rE), t.writeString(e.name), t.writeVarint(rw), t.writeDouble(e.value), t.writeVarint(rx), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new rB,
                            n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var o, a = Object.entries(e)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) ! function() {
                                var e = L(o.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var i = rM(n, rp(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(rg), t.writeBytes(i)
                                } else if ("boolean" == typeof r) {
                                    var a = rM(n, rp(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(ry), t.writeBytes(a)
                                } else if ((void 0 === r ? "undefined" : D(r)) === "bigint") {
                                    var s = rM(n, rp(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(rv), t.writeBytes(s)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var l = rM(n, rp(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(rm), t.writeBytes(l)
                                        } else if (Number.isInteger(r)) {
                                    var u = rM(n, rp(2, 0), function(e) {
                                        e.writeVarint(BigInt(r))
                                    });
                                    t.writeVarint(rv), t.writeBytes(u)
                                } else {
                                    var c = rM(n, rp(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(rb), t.writeBytes(c)
                                } else {
                                    var f = rM(n, rp(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(rg), t.writeBytes(f)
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
                    t.writeVarint(rT), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function rL(e, t, n) {
                var r = new rB;
                r.writeVarint(rC), r.writeVarint(n);
                var i = !0,
                    o = !1,
                    a = void 0;
                try {
                    for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                        var u = s.value;
                        r.writeVarint(rS), r.writeBytes(u)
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
                    f = !1,
                    d = void 0;
                try {
                    for (var h, p = t[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                        var m = h.value;
                        r.writeVarint(r_), r.writeBytes(m)
                    }
                } catch (e) {
                    f = !0, d = e
                } finally {
                    try {
                        c || null == p.return || p.return()
                    } finally {
                        if (f) throw d
                    }
                }
                return r.toBytes()
            }

            function rP(e) {
                var t = new rB;
                t.writeVarint(rN), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(rA), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new rB;
                return r.writeVarint(rO), r.writeBytes(n), r.toBytes()
            }
            var rI = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function rH(e) {
                return rI.test(e)
            }
            var rD = [],
                rj = !1,
                rF = !1;

            function rU(e, t, n) {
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
                        !0 === t || rF || "u" > typeof document && "hidden" === document.visibilityState ? (n = rP(rL(i.map(rk), [], o)).buffer, fetch("".concat(rd()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(rh)) : (r = rP(rL(i.map(rk), [], o)), tl(function() {
                            var e, t, n, i, o, a, s, l, u, c, f, d, h;
                            return tu(this, function(p) {
                                switch (p.label) {
                                    case 0:
                                        if ("u" < typeof CompressionStream) return [2, {
                                            body: r.buffer,
                                            compressed: !1
                                        }];
                                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(rh), t.close().catch(rh), n = [], [4, (i = e.readable.getReader()).read()];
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
                                            for (f = n[Symbol.iterator](); !(l = (d = f.next()).done); l = !0) h = d.value, a.set(h, s), s += h.length
                                        } catch (e) {
                                            u = !0, c = e
                                        } finally {
                                            try {
                                                l || null == f.return || f.return()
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
                            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(rd()).concat("/v1/events/single"), {
                                method: "POST",
                                headers: r,
                                body: t,
                                credentials: "include",
                                keepalive: !0
                            })
                        }).catch(rh)
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function rV() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, i = rD[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                        var o = r.value,
                            a = o.items,
                            s = o.onFlushError,
                            l = a.splice(0);
                        0 !== l.length && rU(l, s, !0)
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
            var rG = "WwwCommon",
                rW = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var o = F(i, Error) ? i.name || "Error" : "UnknownError",
                                a = r ? "".concat(r, "_").concat(e) : e;
                            return ru("captureException", function() {
                                null == n || n(i, {
                                    error_counter: a
                                })
                            }), P(O({}, t), {
                                errorType: o
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = L(n, 2),
                                o = i[0],
                                a = i[1];
                            ru("publish", function() {
                                t(o, a)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = L(n, 3),
                                a = o[0],
                                s = o[1],
                                l = o[2],
                                u = i(a, P(O({}, null != s ? s : {}), {
                                    severity: "error"
                                }), l);
                            ru("publish", function() {
                                t(a, u)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = L(n, 3),
                                a = o[0],
                                s = o[1],
                                l = o[2],
                                u = i(a, P(O({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), l);
                            ru("publish", function() {
                                t(a, u)
                            })
                        }
                    }
                }({
                    publish: function(e) {
                        var t, n = Math.max(1, 10),
                            r = 250;

                        function i(e, t) {
                            console.error(e, t)
                        }
                        if (!rH(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                                name: e
                            }),
                            function() {};
                        if ("function" != typeof BigInt) return function() {};

                        function o(t) {
                            i("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                                name: e
                            })
                        }
                        var a = [];
                        return rD.push({
                                items: a,
                                onFlushError: o
                            }), rj || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                                "hidden" === document.visibilityState && rV()
                            }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                                rF = !0, rV()
                            }), rj = !0),
                            function(s, l, u) {
                                var c = "".concat(e, "_").concat(s);
                                if (! function(e, t) {
                                        if (!rH(e)) return !1;
                                        if (t) {
                                            var n = !0,
                                                r = !1,
                                                i = void 0;
                                            try {
                                                for (var o, a = Object.keys(t)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                                    var s = o.value;
                                                    if (!rH(s)) return !1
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
                                    }(c, l)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                                    name: s,
                                    attributes: l
                                });
                                var f = null != u ? u : 1;
                                if (!Number.isFinite(f)) return void i("@rbx/web-telemetry: value must be a finite number", {
                                    name: s,
                                    attributes: l
                                });
                                var d = l && Object.keys(l).length > 0 ? l : void 0;
                                a.push({
                                    name: c,
                                    attributes: d,
                                    value: f,
                                    timestampMs: BigInt(Date.now())
                                }), a.length >= n ? (void 0 !== t && (clearTimeout(t), t = void 0), rU(a.splice(0, n), o)) : void 0 === t && (t = setTimeout(function() {
                                    for (t = void 0; a.length > 0;) rU(a.splice(0, n), o)
                                }, r))
                            }
                    }(rG)
                });
            rW.trackCounter;
            var rz = rW.trackError;
            rW.trackCriticalError;
            var rK = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                rX = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                rZ = function(e, t, n) {
                    var r;
                    "u" > typeof window && rz(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = rK()) ? r : "unknown"
                    })
                },
                rY = function(e) {
                    var t, n, r, i, o, a, s, l, u, c, f, d, h, p = (t = tn(e), n = {
                        "!": eY().messages
                    }, r = t ? "!.".concat(t) : "!", o = (i = eY()).cache, a = i.formats, s = i.formatters, l = i.getMessageFallback, u = i.locale, c = i.onError, f = i.timeZone, d = n["!"], h = "!" === r ? void 0 : r.slice(2), f || eq || !e$ || (eq = !0, c(new er(ei.ENVIRONMENT_FALLBACK, void 0))), (0, C.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? eK(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new er(ei.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: o,
                                formatters: s,
                                getMessageFallback: l,
                                messages: d,
                                namespace: h,
                                onError: c,
                                formats: a,
                                locale: u,
                                timeZone: f
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    o = void 0 === i ? eW : i,
                                    a = e.locale,
                                    s = e.messagesOrError,
                                    l = e.namespace,
                                    u = e.onError,
                                    c = e.timeZone,
                                    f = F(s, er);

                                function d(e, t, n, r) {
                                    var i = new er(t, n);
                                    return u(i), null != r ? r : o({
                                        error: i,
                                        key: e,
                                        namespace: l
                                    })
                                }

                                function h(e, i, h, p) {
                                    var m, v, g;
                                    if (f) {
                                        if (!p) return u(s), o({
                                            error: s,
                                            key: e,
                                            namespace: l
                                        });
                                        m = p
                                    } else try {
                                        m = eK(a, s, e, l)
                                    } catch (t) {
                                        if (!p) return d(e, ei.MISSING_MESSAGE, t.message, p);
                                        m = p
                                    }
                                    try {
                                        var y, b = eG(l, e);
                                        return eV(b, m, i ? (y = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, C.isValidElement)(i) ? (0, C.cloneElement)(i, {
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
                                        return F(t, er) ? (v = t.code, g = t.originalMessage) : (v = ei.FORMATTING_ERROR, g = t.message), d(e, v, g, p)
                                    }
                                }

                                function p(e, t, n, r) {
                                    var i = h(e, t, n, r);
                                    return "string" != typeof i ? d(e, ei.INVALID_MESSAGE, void 0) : i
                                }
                                return p.rich = h, p.markup = function(e, t, n, r) {
                                    return h(e, t, n, r)
                                }, p.raw = function(e) {
                                    if (f) return u(s), o({
                                        error: s,
                                        key: e,
                                        namespace: l
                                    });
                                    try {
                                        return eK(a, s, e, l)
                                    } catch (t) {
                                        return d(e, ei.MISSING_MESSAGE, t.message)
                                    }
                                }, p.has = function(e) {
                                    if (f) return !1;
                                    try {
                                        return eK(a, s, e, l), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, p
                            }(P(O({}, e), {
                                messagesOrError: t
                            }))
                    }, [o, s, l, d, h, c, a, u, f]));
                    return (0, C.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = tn(t);
                            return void 0 === r || p.has(i) ? p(i, n) : (rZ("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return p.rich(tn(e), t)
                            },
                            has: function(e) {
                                return rX(e) && p.has(tn(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!rX(t)) return rZ("TranslationKeyNotFound", e, String(t)), r;
                                var i = tn(t),
                                    o = p.has(i);
                                return o || rZ("TranslationKeyNotFound", e, i), o ? p(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!rX(t)) return rZ("TranslationKeyNotFound", e, String(t)), null;
                                var i = tn(t);
                                if (!p.has(i)) return rZ("TranslationKeyNotFound", e, i), null;
                                var o = rl(function(e) {
                                    return p(i, e)
                                }, n, r);
                                return null == o && rZ("TranslationMalformed", e, i), o
                            }
                        })
                    }, [p, e])
                },
                rq = "authFormInteraction",
                r$ = "authButtonClick",
                rJ = "authMsgShown",
                rQ = "authPageload",
                r0 = "sendOTP",
                r1 = "sendOtp",
                r2 = "enterOTP",
                r3 = "enterOtp",
                r5 = "validateOTP",
                r4 = "shown",
                r6 = "dismissed",
                r8 = "email",
                r7 = "code",
                r9 = "OTPcode",
                ie = "errorMessage",
                it = "resendErrorMessage",
                ir = "checked",
                ii = "unchecked",
                io = "cancel",
                ia = "sendCode",
                is = "resendCode",
                il = "login",
                iu = "signup",
                ic = "continue",
                id = "changeEmail",
                ih = "pc_checkbox",
                ip = "enterEmail",
                im = "enterCode",
                iv = "Label.Email",
                ig = "Label.SixDigitCode",
                iy = "Response.TooManyAttemptsPleaseWait",
                ib = "email",
                iE = ((h = {})[h.SET_ENTER_EMAIL_PAGE = 0] = "SET_ENTER_EMAIL_PAGE", h[h.SET_ENTER_CODE_PAGE = 1] = "SET_ENTER_CODE_PAGE", h[h.SET_EMAIL = 2] = "SET_EMAIL", h[h.SET_SESSION_TOKEN = 3] = "SET_SESSION_TOKEN", h[h.SET_OTP_CODE = 4] = "SET_OTP_CODE", h[h.SET_LEGAL_CHECK = 5] = "SET_LEGAL_CHECK", h[h.SET_CODE_VALID = 6] = "SET_CODE_VALID", h[h.SET_LOADING = 7] = "SET_LOADING", h[h.SET_CHECKBOX_AND_CONTINUE_BUTTON_STATE = 8] = "SET_CHECKBOX_AND_CONTINUE_BUTTON_STATE", h[h.SET_ERROR = 9] = "SET_ERROR", h[h.CLOSE_MODAL = 10] = "CLOSE_MODAL", h),
                iw = {
                    emailVerifyCodeModalPage: ip,
                    email: "",
                    sessionToken: "",
                    code: "",
                    isChecked: !1,
                    isCheckboxEnabled: !1,
                    isLoading: !1,
                    isCodeValid: !1,
                    isContinueButtonEnabled: !1,
                    errorMessage: "",
                    isModalOpen: !0
                },
                ix = (0, C.createContext)(null),
                iT = function(e, t) {
                    var n = O({}, e);
                    switch (t.type) {
                        case 0:
                            return n.emailVerifyCodeModalPage = ip, n;
                        case 1:
                            return n.emailVerifyCodeModalPage = im, n;
                        case 2:
                            return n.email = t.email, n;
                        case 3:
                            return n.sessionToken = t.sessionToken, n;
                        case 4:
                            return n.code = t.code, n;
                        case 5:
                            return n.isChecked = t.isChecked, n;
                        case 6:
                            return n.isCodeValid = t.isCodeValid, n;
                        case 7:
                            return n.isLoading = t.isLoading, n;
                        case 8:
                            return n.isContinueButtonEnabled = t.isContinueButtonEnabled, n.isCheckboxEnabled = t.isCheckboxEnabled, n;
                        case 9:
                            return n.errorMessage = t.errorMessage, n;
                        case 10:
                            return n.isModalOpen = !1, n;
                        default:
                            return e
                    }
                },
                iC = function(e) {
                    var t = e.children,
                        n = L((0, C.useReducer)(iT, iw), 2),
                        r = n[0],
                        i = n[1];
                    return (0, w.jsx)(ix.Provider, {
                        value: {
                            state: r,
                            dispatch: i
                        },
                        children: t
                    })
                },
                iS = function() {
                    var e = (0, C.useContext)(ix);
                    if (null === e) throw Error("EmailVerifyCodeModalContext was not provided in the current scope");
                    return e
                },
                i_ = "opacity-[0.5]",
                iN = 0,
                iA = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                        t = (0, C.useRef)();
                    return t.current || (iN += 1, t.current = "".concat(e).concat(iN)), t.current
                };

            function iO(e) {
                var t = e.className;
                return S().createElement("svg", {
                    xmlns: "http://www.w3.org/2000/svg",
                    width: "13",
                    height: "6",
                    viewBox: "0 0 13 6",
                    fill: "none",
                    className: tc("block", t),
                    style: {
                        marginTop: -1
                    }
                }, S().createElement("path", {
                    d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
                    fill: "currentColor"
                }))
            }

            function iR(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function iB(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function iM() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = iB(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : iB(t[e], null)
                        }
                    }
                }
            }

            function ik() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return C.useCallback(iM.apply(void 0, K(t)), t)
            }

            function iL(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return C.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return C.useMemo(function() {
                                return A({}, "__scope".concat(e), P(O({}, n), A({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var i = C.createContext(r),
                        o = n.length;
                    n = K(n).concat([r]);
                    var a = function(t) {
                        var n, r = t.scope,
                            a = t.children,
                            s = es(t, ["scope", "children"]),
                            l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                            u = C.useMemo(function() {
                                return s
                            }, Object.values(s));
                        return (0, w.jsx)(l.Provider, {
                            value: u,
                            children: a
                        })
                    };
                    return a.displayName = t + "Provider", [a, function(n, a) {
                        var s, l = (null == a || null == (s = a[e]) ? void 0 : s[o]) || i,
                            u = C.useContext(l);
                        if (u) return u;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, iP.apply(void 0, [r].concat(K(t)))]
            }

            function iP() {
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
                            return O({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return C.useMemo(function() {
                            return A({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var iI = (null == (E = globalThis) ? void 0 : E.document) ? C.useLayoutEffect : function() {},
                iH = C["useId".toString()] || function() {},
                iD = 0,
                ij = ["top", "right", "bottom", "left"],
                iF = Math.min,
                iU = Math.max,
                iV = Math.round,
                iG = Math.floor,
                iW = function(e) {
                    return {
                        x: e,
                        y: e
                    }
                },
                iz = {
                    left: "right",
                    right: "left",
                    bottom: "top",
                    top: "bottom"
                },
                iK = {
                    start: "end",
                    end: "start"
                };

            function iX(e, t) {
                return "function" == typeof e ? e(t) : e
            }

            function iZ(e) {
                return e.split("-")[0]
            }

            function iY(e) {
                return e.split("-")[1]
            }

            function iq(e) {
                return "x" === e ? "y" : "x"
            }

            function i$(e) {
                return "y" === e ? "height" : "width"
            }
            var iJ = new Set(["top", "bottom"]);

            function iQ(e) {
                return iJ.has(iZ(e)) ? "y" : "x"
            }

            function i0(e) {
                return e.replace(/start|end/g, function(e) {
                    return iK[e]
                })
            }
            var i1 = ["left", "right"],
                i2 = ["right", "left"],
                i3 = ["top", "bottom"],
                i5 = ["bottom", "top"];

            function i4(e) {
                return e.replace(/left|right|bottom|top/g, function(e) {
                    return iz[e]
                })
            }

            function i6(e) {
                return "number" != typeof e ? O({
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

            function i8(e) {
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

            function i7(e, t, n) {
                var r, i = e.reference,
                    o = e.floating,
                    a = iQ(t),
                    s = iq(iQ(t)),
                    l = i$(s),
                    u = iZ(t),
                    c = "y" === a,
                    f = i.x + i.width / 2 - o.width / 2,
                    d = i.y + i.height / 2 - o.height / 2,
                    h = i[l] / 2 - o[l] / 2;
                switch (u) {
                    case "top":
                        r = {
                            x: f,
                            y: i.y - o.height
                        };
                        break;
                    case "bottom":
                        r = {
                            x: f,
                            y: i.y + i.height
                        };
                        break;
                    case "right":
                        r = {
                            x: i.x + i.width,
                            y: d
                        };
                        break;
                    case "left":
                        r = {
                            x: i.x - o.width,
                            y: d
                        };
                        break;
                    default:
                        r = {
                            x: i.x,
                            y: i.y
                        }
                }
                switch (iY(t)) {
                    case "start":
                        r[s] -= h * (n && c ? -1 : 1);
                        break;
                    case "end":
                        r[s] += h * (n && c ? -1 : 1)
                }
                return r
            }

            function i9(e, t) {
                return tl(function() {
                    var n, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, w, x, T, C, S, _, N, A, O, R, B, M;
                    return tu(this, function(k) {
                        switch (k.label) {
                            case 0:
                                return void 0 === t && (t = {}), r = e.x, i = e.y, o = e.platform, a = e.rects, s = e.elements, l = e.strategy, f = void 0 === (c = (u = iX(t, e)).boundary) ? "clippingAncestors" : c, h = void 0 === (d = u.rootBoundary) ? "viewport" : d, m = void 0 === (p = u.elementContext) ? "floating" : p, g = void 0 !== (v = u.altBoundary) && v, b = i6(void 0 === (y = u.padding) ? 0 : y), E = "floating" === m ? "reference" : "floating", w = s[g ? E : m], T = o.getClippingRect, C = {}, [4, null == o.isElement ? void 0 : o.isElement(w)];
                            case 1:
                                if (!(null == (n = k.sent()) || n)) return [3, 2];
                                return S = w, [3, 5];
                            case 2:
                                if (_ = w.contextElement) return [3, 4];
                                return [4, null == o.getDocumentElement ? void 0 : o.getDocumentElement(s.floating)];
                            case 3:
                                _ = k.sent(), k.label = 4;
                            case 4:
                                S = _, k.label = 5;
                            case 5:
                                return [4, T.apply(o, [(C.element = S, C.boundary = f, C.rootBoundary = h, C.strategy = l, C)])];
                            case 6:
                                return x = i8.apply(void 0, [k.sent()]), N = "floating" === m ? {
                                    x: r,
                                    y: i,
                                    width: a.floating.width,
                                    height: a.floating.height
                                } : a.reference, [4, null == o.getOffsetParent ? void 0 : o.getOffsetParent(s.floating)];
                            case 7:
                                return A = k.sent(), [4, null == o.isElement ? void 0 : o.isElement(A)];
                            case 8:
                                if (!k.sent()) return [3, 10];
                                return [4, null == o.getScale ? void 0 : o.getScale(A)];
                            case 9:
                                return R = k.sent() || {
                                    x: 1,
                                    y: 1
                                }, [3, 11];
                            case 10:
                                R = {
                                    x: 1,
                                    y: 1
                                }, k.label = 11;
                            case 11:
                                if (O = R, !o.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                                return [4, o.convertOffsetParentRelativeRectToViewportRelativeRect({
                                    elements: s,
                                    rect: N,
                                    offsetParent: A,
                                    strategy: l
                                })];
                            case 12:
                                return M = k.sent(), [3, 14];
                            case 13:
                                M = N, k.label = 14;
                            case 14:
                                return B = i8.apply(void 0, [M]), [2, {
                                    top: (x.top - B.top + b.top) / O.y,
                                    bottom: (B.bottom - x.bottom + b.bottom) / O.y,
                                    left: (x.left - B.left + b.left) / O.x,
                                    right: (B.right - x.right + b.right) / O.x
                                }]
                        }
                    })
                })()
            }

            function oe(e, t) {
                return {
                    top: e.top - t.height,
                    right: e.right - t.width,
                    bottom: e.bottom - t.height,
                    left: e.left - t.width
                }
            }

            function ot(e) {
                return ij.some(function(t) {
                    return e[t] >= 0
                })
            }
            var on = new Set(["left", "top"]);

            function or() {
                return "u" > typeof window
            }

            function oi(e) {
                return os(e) ? (e.nodeName || "").toLowerCase() : "#document"
            }

            function oo(e) {
                var t;
                return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
            }

            function oa(e) {
                var t;
                return null == (t = (os(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
            }

            function os(e) {
                return !!or() && (F(e, Node) || F(e, oo(e).Node))
            }

            function ol(e) {
                return !!or() && (F(e, Element) || F(e, oo(e).Element))
            }

            function ou(e) {
                return !!or() && (F(e, HTMLElement) || F(e, oo(e).HTMLElement))
            }

            function oc(e) {
                return !(!or() || "u" < typeof ShadowRoot) && (F(e, ShadowRoot) || F(e, oo(e).ShadowRoot))
            }
            var of = new Set(["inline", "contents"]);

            function od(e) {
                var t = oT(e),
                    n = t.overflow,
                    r = t.overflowX,
                    i = t.overflowY,
                    o = t.display;
                return /auto|scroll|overlay|hidden|clip/.test(n + i + r) && !of.has(o)
            }
            var oh = new Set(["table", "td", "th"]),
                op = [":popover-open", ":modal"];

            function om(e) {
                return op.some(function(t) {
                    try {
                        return e.matches(t)
                    } catch (e) {
                        return !1
                    }
                })
            }
            var ov = ["transform", "translate", "scale", "rotate", "perspective"],
                og = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
                oy = ["paint", "layout", "strict", "content"];

            function ob(e) {
                var t = oE(),
                    n = ol(e) ? oT(e) : e;
                return ov.some(function(e) {
                    return !!n[e] && "none" !== n[e]
                }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || og.some(function(e) {
                    return (n.willChange || "").includes(e)
                }) || oy.some(function(e) {
                    return (n.contain || "").includes(e)
                })
            }

            function oE() {
                return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
            }
            var ow = new Set(["html", "body", "#document"]);

            function ox(e) {
                return ow.has(oi(e))
            }

            function oT(e) {
                return oo(e).getComputedStyle(e)
            }

            function oC(e) {
                return ol(e) ? {
                    scrollLeft: e.scrollLeft,
                    scrollTop: e.scrollTop
                } : {
                    scrollLeft: e.scrollX,
                    scrollTop: e.scrollY
                }
            }

            function oS(e) {
                if ("html" === oi(e)) return e;
                var t = e.assignedSlot || e.parentNode || oc(e) && e.host || oa(e);
                return oc(t) ? t.host : t
            }

            function o_(e, t, n) {
                void 0 === t && (t = []), void 0 === n && (n = !0);
                var r, i = function e(t) {
                        var n = oS(t);
                        return ox(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : ou(n) && od(n) ? n : e(n)
                    }(e),
                    o = i === (null == (r = e.ownerDocument) ? void 0 : r.body),
                    a = oo(i);
                if (o) {
                    var s = oN(a);
                    return t.concat(a, a.visualViewport || [], od(i) ? i : [], s && n ? o_(s) : [])
                }
                return t.concat(i, o_(i, [], n))
            }

            function oN(e) {
                return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
            }

            function oA(e) {
                var t = oT(e),
                    n = parseFloat(t.width) || 0,
                    r = parseFloat(t.height) || 0,
                    i = ou(e),
                    o = i ? e.offsetWidth : n,
                    a = i ? e.offsetHeight : r,
                    s = iV(n) !== o || iV(r) !== a;
                return s && (n = o, r = a), {
                    width: n,
                    height: r,
                    $: s
                }
            }

            function oO(e) {
                return ol(e) ? e : e.contextElement
            }

            function oR(e) {
                var t = oO(e);
                if (!ou(t)) return iW(1);
                var n = t.getBoundingClientRect(),
                    r = oA(t),
                    i = r.width,
                    o = r.height,
                    a = r.$,
                    s = (a ? iV(n.width) : n.width) / i,
                    l = (a ? iV(n.height) : n.height) / o;
                return s && Number.isFinite(s) || (s = 1), l && Number.isFinite(l) || (l = 1), {
                    x: s,
                    y: l
                }
            }
            var oB = iW(0);

            function oM(e) {
                var t = oo(e);
                return oE() && t.visualViewport ? {
                    x: t.visualViewport.offsetLeft,
                    y: t.visualViewport.offsetTop
                } : oB
            }

            function ok(e, t, n, r) {
                void 0 === t && (t = !1), void 0 === n && (n = !1);
                var i, o = e.getBoundingClientRect(),
                    a = oO(e),
                    s = iW(1);
                t && (r ? ol(r) && (s = oR(r)) : s = oR(e));
                var l = (void 0 === (i = n) && (i = !1), r && (!i || r === oo(a)) && i) ? oM(a) : iW(0),
                    u = (o.left + l.x) / s.x,
                    c = (o.top + l.y) / s.y,
                    f = o.width / s.x,
                    d = o.height / s.y;
                if (a)
                    for (var h = oo(a), p = r && ol(r) ? oo(r) : r, m = h, v = oN(m); v && r && p !== m;) {
                        var g = oR(v),
                            y = v.getBoundingClientRect(),
                            b = oT(v),
                            E = y.left + (v.clientLeft + parseFloat(b.paddingLeft)) * g.x,
                            w = y.top + (v.clientTop + parseFloat(b.paddingTop)) * g.y;
                        u *= g.x, c *= g.y, f *= g.x, d *= g.y, u += E, c += w, v = oN(m = oo(v))
                    }
                return i8({
                    width: f,
                    height: d,
                    x: u,
                    y: c
                })
            }

            function oL(e, t) {
                var n = oC(e).scrollLeft;
                return t ? t.left + n : ok(oa(e)).left + n
            }

            function oP(e, t) {
                var n = e.getBoundingClientRect();
                return {
                    x: n.left + t.scrollLeft - oL(e, n),
                    y: n.top + t.scrollTop
                }
            }
            var oI = new Set(["absolute", "fixed"]);

            function oH(e, t, n) {
                if ("viewport" === t) r = function(e, t) {
                    var n = oo(e),
                        r = oa(e),
                        i = n.visualViewport,
                        o = r.clientWidth,
                        a = r.clientHeight,
                        s = 0,
                        l = 0;
                    if (i) {
                        o = i.width, a = i.height;
                        var u = oE();
                        (!u || u && "fixed" === t) && (s = i.offsetLeft, l = i.offsetTop)
                    }
                    var c = oL(r);
                    if (c <= 0) {
                        var f = r.ownerDocument,
                            d = f.body,
                            h = getComputedStyle(d),
                            p = "CSS1Compat" === f.compatMode && parseFloat(h.marginLeft) + parseFloat(h.marginRight) || 0,
                            m = Math.abs(r.clientWidth - d.clientWidth - p);
                        m <= 25 && (o -= m)
                    } else c <= 25 && (o += c);
                    return {
                        width: o,
                        height: a,
                        x: s,
                        y: l
                    }
                }(e, n);
                else if ("document" === t) i = oa(e), o = oa(i), a = oC(i), s = i.ownerDocument.body, l = iU(o.scrollWidth, o.clientWidth, s.scrollWidth, s.clientWidth), u = iU(o.scrollHeight, o.clientHeight, s.scrollHeight, s.clientHeight), c = -a.scrollLeft + oL(i), f = -a.scrollTop, "rtl" === oT(s).direction && (c += iU(o.clientWidth, s.clientWidth) - l), r = {
                    width: l,
                    height: u,
                    x: c,
                    y: f
                };
                else if (ol(t)) h = (d = ok(t, !0, "fixed" === n)).top + t.clientTop, p = d.left + t.clientLeft, m = ou(t) ? oR(t) : iW(1), r = {
                    width: t.clientWidth * m.x,
                    height: t.clientHeight * m.y,
                    x: p * m.x,
                    y: h * m.y
                };
                else {
                    var r, i, o, a, s, l, u, c, f, d, h, p, m, v = oM(e);
                    r = {
                        x: t.x - v.x,
                        y: t.y - v.y,
                        width: t.width,
                        height: t.height
                    }
                }
                return i8(r)
            }

            function oD(e, t, n) {
                var r = ou(t),
                    i = oa(t),
                    o = "fixed" === n,
                    a = ok(e, !0, o, t),
                    s = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    l = iW(0);
                if (r || !r && !o)
                    if (("body" !== oi(t) || od(i)) && (s = oC(t)), r) {
                        var u = ok(t, !0, o, t);
                        l.x = u.x + t.clientLeft, l.y = u.y + t.clientTop
                    } else i && (l.x = oL(i));
                o && !r && i && (l.x = oL(i));
                var c = !i || r || o ? iW(0) : oP(i, s);
                return {
                    x: a.left + s.scrollLeft - l.x - c.x,
                    y: a.top + s.scrollTop - l.y - c.y,
                    width: a.width,
                    height: a.height
                }
            }

            function oj(e) {
                return "static" === oT(e).position
            }

            function oF(e, t) {
                if (!ou(e) || "fixed" === oT(e).position) return null;
                if (t) return t(e);
                var n = e.offsetParent;
                return oa(e) === n && (n = n.ownerDocument.body), n
            }

            function oU(e, t) {
                var n, r = oo(e);
                if (om(e)) return r;
                if (!ou(e)) {
                    for (var i = oS(e); i && !ox(i);) {
                        if (ol(i) && !oj(i)) return i;
                        i = oS(i)
                    }
                    return r
                }
                for (var o = oF(e, t); o && (n = o, oh.has(oi(n))) && oj(o);) o = oF(o, t);
                return o && ox(o) && oj(o) && !ob(o) ? r : o || function(e) {
                    for (var t = oS(e); ou(t) && !ox(t);) {
                        if (ob(t)) return t;
                        if (om(t)) break;
                        t = oS(t)
                    }
                    return null
                }(e) || r
            }
            var oV = {
                convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
                    var t = e.elements,
                        n = e.rect,
                        r = e.offsetParent,
                        i = "fixed" === e.strategy,
                        o = oa(r),
                        a = !!t && om(t.floating);
                    if (r === o || a && i) return n;
                    var s = {
                            scrollLeft: 0,
                            scrollTop: 0
                        },
                        l = iW(1),
                        u = iW(0),
                        c = ou(r);
                    if ((c || !c && !i) && (("body" !== oi(r) || od(o)) && (s = oC(r)), ou(r))) {
                        var f = ok(r);
                        l = oR(r), u.x = f.x + r.clientLeft, u.y = f.y + r.clientTop
                    }
                    var d = !o || c || i ? iW(0) : oP(o, s);
                    return {
                        width: n.width * l.x,
                        height: n.height * l.y,
                        x: n.x * l.x - s.scrollLeft * l.x + u.x + d.x,
                        y: n.y * l.y - s.scrollTop * l.y + u.y + d.y
                    }
                },
                getDocumentElement: oa,
                getClippingRect: function(e) {
                    var t = e.element,
                        n = e.boundary,
                        r = e.rootBoundary,
                        i = e.strategy,
                        o = K("clippingAncestors" === n ? om(t) ? [] : function(e, t) {
                            var n = t.get(e);
                            if (n) return n;
                            for (var r = o_(e, [], !1).filter(function(e) {
                                    return ol(e) && "body" !== oi(e)
                                }), i = null, o = "fixed" === oT(e).position, a = o ? oS(e) : e; ol(a) && !ox(a);) {
                                var s = oT(a),
                                    l = ob(a);
                                l || "fixed" !== s.position || (i = null), (o ? !l && !i : !l && "static" === s.position && !!i && oI.has(i.position) || od(a) && !l && function e(t, n) {
                                    var r = oS(t);
                                    return !(r === n || !ol(r) || ox(r)) && ("fixed" === oT(r).position || e(r, n))
                                }(e, a)) ? r = r.filter(function(e) {
                                    return e !== a
                                }) : i = s, a = oS(a)
                            }
                            return t.set(e, r), r
                        }(t, this._c) : [].concat(n)).concat([r]),
                        a = o[0],
                        s = o.reduce(function(e, n) {
                            var r = oH(t, n, i);
                            return e.top = iU(r.top, e.top), e.right = iF(r.right, e.right), e.bottom = iF(r.bottom, e.bottom), e.left = iU(r.left, e.left), e
                        }, oH(t, a, i));
                    return {
                        width: s.right - s.left,
                        height: s.bottom - s.top,
                        x: s.left,
                        y: s.top
                    }
                },
                getOffsetParent: oU,
                getElementRects: function(e) {
                    return tl(function() {
                        var t, n, r, i;
                        return tu(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    return t = this.getOffsetParent || oU, [4, (0, this.getDimensions)(e.floating)];
                                case 1:
                                    return n = o.sent(), r = {}, i = [e.reference], [4, t(e.floating)];
                                case 2:
                                    return [2, (r.reference = oD.apply(void 0, i.concat([o.sent(), e.strategy])), r.floating = {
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
                    var t = oA(e);
                    return {
                        width: t.width,
                        height: t.height
                    }
                },
                getScale: oR,
                isElement: ol,
                isRTL: function(e) {
                    return "rtl" === oT(e).direction
                }
            };

            function oG(e, t) {
                return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
            }

            function oW(e, t, n, r) {
                void 0 === r && (r = {});
                var i, o = r.ancestorScroll,
                    a = void 0 === o || o,
                    s = r.ancestorResize,
                    l = void 0 === s || s,
                    u = r.elementResize,
                    c = void 0 === u ? "function" == typeof ResizeObserver : u,
                    f = r.layoutShift,
                    d = void 0 === f ? "function" == typeof IntersectionObserver : f,
                    h = r.animationFrame,
                    p = void 0 !== h && h,
                    m = oO(e),
                    v = a || l ? K(m ? o_(m) : []).concat(K(o_(t))) : [];
                v.forEach(function(e) {
                    a && e.addEventListener("scroll", n, {
                        passive: !0
                    }), l && e.addEventListener("resize", n)
                });
                var g = m && d ? function(e, t) {
                        var n, r = null,
                            i = oa(e);

                        function o() {
                            var e;
                            clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                        }
                        return ! function a(s, l) {
                            void 0 === s && (s = !1), void 0 === l && (l = 1), o();
                            var u = e.getBoundingClientRect(),
                                c = u.left,
                                f = u.top,
                                d = u.width,
                                h = u.height;
                            if (s || t(), d && h) {
                                var p = {
                                        rootMargin: -iG(f) + "px " + -iG(i.clientWidth - (c + d)) + "px " + -iG(i.clientHeight - (f + h)) + "px " + -iG(c) + "px",
                                        threshold: iU(0, iF(1, l)) || 1
                                    },
                                    m = !0;
                                try {
                                    r = new IntersectionObserver(v, P(O({}, p), {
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
                                1 !== r || oG(u, e.getBoundingClientRect()) || a(), m = !1
                            }
                        }(!0), o
                    }(m, n) : null,
                    y = -1,
                    b = null;
                c && (b = new ResizeObserver(function(e) {
                    var r = L(e, 1)[0];
                    r && r.target === m && b && (b.unobserve(t), cancelAnimationFrame(y), y = requestAnimationFrame(function() {
                        var e;
                        null == (e = b) || e.observe(t)
                    })), n()
                }), m && !p && b.observe(m), b.observe(t));
                var E = p ? ok(e) : null;
                return p && function t() {
                        var r = ok(e);
                        E && !oG(E, r) && n(), E = r, i = requestAnimationFrame(t)
                    }(), n(),
                    function() {
                        var e;
                        v.forEach(function(e) {
                            a && e.removeEventListener("scroll", n), l && e.removeEventListener("resize", n)
                        }), null == g || g(), null == (e = b) || e.disconnect(), b = null, p && cancelAnimationFrame(i)
                    }
            }
            var oz = function(e) {
                    return {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            return tl(function() {
                                var n, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, w, x, T, C, S, _, N, R, B, M, k, L, P, I, H, D, j, F;
                                return tu(this, function(U) {
                                    switch (U.label) {
                                        case 0:
                                            if (n = t.x, r = t.y, i = t.placement, o = t.rects, a = t.platform, s = t.elements, l = t.middlewareData, c = (u = iX(e, t) || {}).element, d = void 0 === (f = u.padding) ? 0 : f, null == c) return [2, {}];
                                            return h = i6(d), p = {
                                                x: n,
                                                y: r
                                            }, v = i$(m = iq(iQ(i))), [4, a.getDimensions(c)];
                                        case 1:
                                            return g = U.sent(), b = (y = "y" === m) ? "top" : "left", E = y ? "bottom" : "right", w = y ? "clientHeight" : "clientWidth", x = o.reference[v] + o.reference[m] - p[m] - o.floating[v], T = p[m] - o.reference[m], [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(c)];
                                        case 2:
                                            if (_ = !(S = (C = U.sent()) ? C[w] : 0)) return [3, 4];
                                            return [4, null == a.isElement ? void 0 : a.isElement(C)];
                                        case 3:
                                            _ = !U.sent(), U.label = 4;
                                        case 4:
                                            return _ && (S = s.floating[w] || o.floating[v]), N = x / 2 - T / 2, R = S / 2 - g[v] / 2 - 1, B = iF(h[b], R), M = iF(h[E], R), k = B, L = S - g[v] - M, I = iU(k, iF(P = S / 2 - g[v] / 2 + N, L)), D = (H = !l.arrow && null != iY(i) && P !== I && o.reference[v] / 2 - (P < k ? B : M) - g[v] / 2 < 0) ? P < k ? P - k : P - L : 0, [2, (A(F = {}, m, p[m] + D), A(F, "data", O((A(j = {}, m, I), A(j, "centerOffset", P - I - D), j), H && {
                                                alignmentOffset: D
                                            })), A(F, "reset", H), F)]
                                    }
                                })
                            })()
                        }
                    }
                },
                oK = function(e, t, n) {
                    var r, i = new Map,
                        o = O({
                            platform: oV
                        }, n),
                        a = P(O({}, o.platform), {
                            _c: i
                        });
                    return r = P(O({}, o), {
                        platform: a
                    }), tl(function() {
                        var n, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, w, x, T, C, S, _, N, R;
                        return tu(this, function(B) {
                            switch (B.label) {
                                case 0:
                                    return i = void 0 === (n = r.placement) ? "bottom" : n, a = void 0 === (o = r.strategy) ? "absolute" : o, l = void 0 === (s = r.middleware) ? [] : s, u = r.platform, c = l.filter(Boolean), [4, null == u.isRTL ? void 0 : u.isRTL(t)];
                                case 1:
                                    return f = B.sent(), [4, u.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 2:
                                    p = (h = i7(d = B.sent(), i, f)).x, m = h.y, v = i, g = {}, y = 0, b = 0, B.label = 3;
                                case 3:
                                    if (!(b < c.length)) return [3, 11];
                                    return w = (E = c[b]).name, [4, (0, E.fn)({
                                        x: p,
                                        y: m,
                                        initialPlacement: i,
                                        placement: v,
                                        strategy: a,
                                        middlewareData: g,
                                        rects: d,
                                        platform: u,
                                        elements: {
                                            reference: e,
                                            floating: t
                                        }
                                    })];
                                case 4:
                                    if (T = (x = B.sent()).x, C = x.y, S = x.data, _ = x.reset, p = null != T ? T : p, m = null != C ? C : m, g = P(O({}, g), A({}, w, O({}, g[w], S))), !(_ && y <= 50)) return [3, 10];
                                    if (y++, (void 0 === _ ? "undefined" : D(_)) !== "object") return [3, 9];
                                    if (_.placement && (v = _.placement), !_.rects) return [3, 8];
                                    if (!0 !== _.rects) return [3, 6];
                                    return [4, u.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 5:
                                    return N = B.sent(), [3, 7];
                                case 6:
                                    N = _.rects, B.label = 7;
                                case 7:
                                    d = N, B.label = 8;
                                case 8:
                                    p = (R = i7(d, v, f)).x, m = R.y, B.label = 9;
                                case 9:
                                    b = -1, B.label = 10;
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
                oX = "u" > typeof document ? C.useLayoutEffect : function() {};

            function oZ(e, t) {
                if (e === t) return !0;
                if ((void 0 === e ? "undefined" : D(e)) !== (void 0 === t ? "undefined" : D(t))) return !1;
                if ("function" == typeof e && e.toString() === t.toString()) return !0;
                if (e && t && (void 0 === e ? "undefined" : D(e)) === "object") {
                    if (Array.isArray(e)) {
                        if ((n = e.length) !== t.length) return !1;
                        for (r = n; 0 != r--;)
                            if (!oZ(e[r], t[r])) return !1;
                        return !0
                    }
                    if ((n = (i = Object.keys(e)).length) !== Object.keys(t).length) return !1;
                    for (r = n; 0 != r--;)
                        if (!({}).hasOwnProperty.call(t, i[r])) return !1;
                    for (r = n; 0 != r--;) {
                        var n, r, i, o = i[r];
                        if (("_owner" !== o || !e.$$typeof) && !oZ(e[o], t[o])) return !1
                    }
                    return !0
                }
                return e != e && t != t
            }

            function oY(e) {
                return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
            }

            function oq(e, t) {
                var n = oY(e);
                return Math.round(t * n) / n
            }

            function o$(e) {
                var t = C.useRef(e);
                return oX(function() {
                    t.current = e
                }), t
            }
            var oJ = function(e, t) {
                    var n;
                    return P(O({}, (void 0 === (n = e) && (n = 0), {
                        name: "offset",
                        options: n,
                        fn: function(e) {
                            return tl(function() {
                                var t, r, i, o, a, s, l;
                                return tu(this, function(u) {
                                    switch (u.label) {
                                        case 0:
                                            var c;
                                            return i = e.x, o = e.y, a = e.placement, s = e.middlewareData, [4, (c = n, tl(function() {
                                                var t, n, r, i, o, a, s, l, u, f, d, h, p, m;
                                                return tu(this, function(v) {
                                                    switch (v.label) {
                                                        case 0:
                                                            return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                        case 1:
                                                            return i = v.sent(), o = iZ(t), a = iY(t), s = "y" === iQ(t), l = on.has(o) ? -1 : 1, u = i && s ? -1 : 1, h = (d = "number" == typeof(f = iX(c, e)) ? {
                                                                mainAxis: f,
                                                                crossAxis: 0,
                                                                alignmentAxis: null
                                                            } : {
                                                                mainAxis: f.mainAxis || 0,
                                                                crossAxis: f.crossAxis || 0,
                                                                alignmentAxis: f.alignmentAxis
                                                            }).mainAxis, p = d.crossAxis, m = d.alignmentAxis, a && "number" == typeof m && (p = "end" === a ? -1 * m : m), [2, s ? {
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
                                                data: P(O({}, l), {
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
                oQ = function(e, t) {
                    var n;
                    return P(O({}, (void 0 === (n = e) && (n = {}), {
                        name: "shift",
                        options: n,
                        fn: function(e) {
                            return tl(function() {
                                var t, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, w, x, T, C, S, _, N, R, B;
                                return tu(this, function(M) {
                                    switch (M.label) {
                                        case 0:
                                            return t = e.x, r = e.y, i = e.placement, s = void 0 === (a = (o = iX(n, e)).mainAxis) || a, u = void 0 !== (l = o.crossAxis) && l, f = void 0 === (c = o.limiter) ? {
                                                fn: function(e) {
                                                    return {
                                                        x: e.x,
                                                        y: e.y
                                                    }
                                                }
                                            } : c, d = es(o, ["mainAxis", "crossAxis", "limiter"]), h = {
                                                x: t,
                                                y: r
                                            }, [4, i9(e, d)];
                                        case 1:
                                            return p = M.sent(), g = h[v = iq(m = iQ(iZ(i)))], y = h[m], s && (b = "y" === v ? "top" : "left", E = "y" === v ? "bottom" : "right", w = g + p[b], x = g - p[E], g = iU(w, iF(g, x))), u && (T = "y" === m ? "top" : "left", C = "y" === m ? "bottom" : "right", S = y + p[T], _ = y - p[C], y = iU(S, iF(y, _))), R = f.fn(P(O({}, e), (A(N = {}, v, g), A(N, m, y), N))), [2, P(O({}, R), {
                                                data: {
                                                    x: R.x - t,
                                                    y: R.y - r,
                                                    enabled: (A(B = {}, v, s), A(B, m, u), B)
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
                o0 = function(e, t) {
                    var n;
                    return P(O({}, (void 0 === (n = e) && (n = {}), {
                        options: n,
                        fn: function(e) {
                            var t, r = e.x,
                                i = e.y,
                                o = e.placement,
                                a = e.rects,
                                s = e.middlewareData,
                                l = iX(n, e),
                                u = l.offset,
                                c = l.mainAxis,
                                f = l.crossAxis,
                                d = {
                                    x: r,
                                    y: i
                                },
                                h = iQ(o),
                                p = iq(h),
                                m = d[p],
                                v = d[h],
                                g = iX(void 0 === u ? 0 : u, e),
                                y = "number" == typeof g ? {
                                    mainAxis: g,
                                    crossAxis: 0
                                } : O({
                                    mainAxis: 0,
                                    crossAxis: 0
                                }, g);
                            if (void 0 === c || c) {
                                var b = "y" === p ? "height" : "width",
                                    E = a.reference[p] - a.floating[b] + y.mainAxis,
                                    w = a.reference[p] + a.reference[b] - y.mainAxis;
                                m < E ? m = E : m > w && (m = w)
                            }
                            if (void 0 === f || f) {
                                var x, T, C = "y" === p ? "width" : "height",
                                    S = on.has(iZ(o)),
                                    _ = a.reference[h] - a.floating[C] + (S && (null == (x = s.offset) ? void 0 : x[h]) || 0) + (S ? 0 : y.crossAxis),
                                    N = a.reference[h] + a.reference[C] + (S ? 0 : (null == (T = s.offset) ? void 0 : T[h]) || 0) - (S ? y.crossAxis : 0);
                                v < _ ? v = _ : v > N && (v = N)
                            }
                            return A(t = {}, p, m), A(t, h, v), t
                        }
                    })), {
                        options: [e, t]
                    })
                },
                o1 = function(e, t) {
                    var n;
                    return P(O({}, (void 0 === (n = e) && (n = {}), {
                        name: "flip",
                        options: n,
                        fn: function(e) {
                            return tl(function() {
                                var t, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, w, x, T, C, S, _, N, A, O, R, B, M, k, L, P, I, H, D, j, F, U;
                                return tu(this, function(V) {
                                    var G, W, z, X, Z, Y, q, $, J, Q, ee, et, en, er, ei;
                                    switch (V.label) {
                                        case 0:
                                            if (i = e.placement, o = e.middlewareData, a = e.rects, s = e.initialPlacement, l = e.platform, u = e.elements, d = void 0 === (f = (c = iX(n, e)).mainAxis) || f, p = void 0 === (h = c.crossAxis) || h, m = c.fallbackPlacements, g = void 0 === (v = c.fallbackStrategy) ? "bestFit" : v, b = void 0 === (y = c.fallbackAxisSideDirection) ? "none" : y, w = void 0 === (E = c.flipAlignment) || E, x = es(c, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = o.arrow) && t.alignmentOffset) return [2, {}];
                                            return T = iZ(i), C = iQ(s), S = iZ(s) === s, [4, null == l.isRTL ? void 0 : l.isRTL(u.floating)];
                                        case 1:
                                            return _ = V.sent(), N = m || (S || !w ? [i4(s)] : (W = i4(G = s), [i0(G), W, i0(W)])), A = "none" !== b, !m && A && (O = N).push.apply(O, K((z = s, X = w, Z = b, Y = _, q = iY(z), $ = function(e, t, n) {
                                                switch (e) {
                                                    case "top":
                                                    case "bottom":
                                                        if (n) return t ? i2 : i1;
                                                        return t ? i1 : i2;
                                                    case "left":
                                                    case "right":
                                                        return t ? i3 : i5;
                                                    default:
                                                        return []
                                                }
                                            }(iZ(z), "start" === Z, Y), q && ($ = $.map(function(e) {
                                                return e + "-" + q
                                            }), X && ($ = $.concat($.map(i0)))), $))), R = [s].concat(K(N)), [4, i9(e, x)];
                                        case 2:
                                            if (B = V.sent(), M = [], k = (null == (r = o.flip) ? void 0 : r.overflows) || [], d && M.push(B[T]), p && (J = i, Q = a, void 0 === (ee = _) && (ee = !1), et = iY(J), er = i$(en = iq(iQ(J))), ei = "x" === en ? et === (ee ? "end" : "start") ? "right" : "left" : "start" === et ? "bottom" : "top", Q.reference[er] > Q.floating[er] && (ei = i4(ei)), L = [ei, i4(ei)], M.push(B[L[0]], B[L[1]])), k = K(k).concat([{
                                                    placement: i,
                                                    overflows: M
                                                }]), !M.every(function(e) {
                                                    return e <= 0
                                                })) {
                                                if ((D = R[H = ((null == (P = o.flip) ? void 0 : P.index) || 0) + 1]) && ("alignment" !== p || C === iQ(D) || k.every(function(e) {
                                                        return iQ(e.placement) !== C || e.overflows[0] > 0
                                                    }))) return [2, {
                                                    data: {
                                                        index: H,
                                                        overflows: k
                                                    },
                                                    reset: {
                                                        placement: D
                                                    }
                                                }];
                                                if (!(j = null == (I = k.filter(function(e) {
                                                        return e.overflows[0] <= 0
                                                    }).sort(function(e, t) {
                                                        return e.overflows[1] - t.overflows[1]
                                                    })[0]) ? void 0 : I.placement)) switch (g) {
                                                    case "bestFit":
                                                        (U = null == (F = k.filter(function(e) {
                                                            if (A) {
                                                                var t = iQ(e.placement);
                                                                return t === C || "y" === t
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
                                                        })[0]) ? void 0 : F[0]) && (j = U);
                                                        break;
                                                    case "initialPlacement":
                                                        j = s
                                                }
                                                if (i !== j) return [2, {
                                                    reset: {
                                                        placement: j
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
                o2 = function(e, t) {
                    var n;
                    return P(O({}, (void 0 === (n = e) && (n = {}), {
                        name: "size",
                        options: n,
                        fn: function(e) {
                            return tl(function() {
                                var t, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, w, x, T, C, S, _, N, A, R, B, M;
                                return tu(this, function(k) {
                                    switch (k.label) {
                                        case 0:
                                            return i = e.placement, o = e.rects, a = e.platform, s = e.elements, c = void 0 === (u = (l = iX(n, e)).apply) ? function() {} : u, [4, i9(e, es(l, ["apply"]))];
                                        case 1:
                                            if (f = k.sent(), d = iZ(i), h = iY(i), p = "y" === iQ(i), v = (m = o.floating).width, g = m.height, "top" !== d && "bottom" !== d) return [3, 3];
                                            return y = d, [4, null == a.isRTL ? void 0 : a.isRTL(s.floating)];
                                        case 2:
                                            return b = h === (k.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                        case 3:
                                            b = d, y = "end" === h ? "top" : "bottom", k.label = 4;
                                        case 4:
                                            return E = g - f.top - f.bottom, w = v - f.left - f.right, x = iF(g - f[y], E), T = iF(v - f[b], w), C = !e.middlewareData.shift, S = x, _ = T, null != (t = e.middlewareData.shift) && t.enabled.x && (_ = w), null != (r = e.middlewareData.shift) && r.enabled.y && (S = E), C && !h && (N = iU(f.left, 0), A = iU(f.right, 0), R = iU(f.top, 0), B = iU(f.bottom, 0), p ? _ = v - 2 * (0 !== N || 0 !== A ? N + A : iU(f.left, f.right)) : S = g - 2 * (0 !== R || 0 !== B ? R + B : iU(f.top, f.bottom))), [4, c(P(O({}, e), {
                                                availableWidth: _,
                                                availableHeight: S
                                            }))];
                                        case 5:
                                            return k.sent(), [4, a.getDimensions(s.floating)];
                                        case 6:
                                            if (M = k.sent(), v !== M.width || g !== M.height) return [2, {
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
                o3 = function(e, t) {
                    var n;
                    return P(O({}, (void 0 === (n = e) && (n = {}), {
                        name: "hide",
                        options: n,
                        fn: function(e) {
                            return tl(function() {
                                var t, r, i, o, a, s, l;
                                return tu(this, function(u) {
                                    switch (u.label) {
                                        case 0:
                                            switch (t = e.rects, o = void 0 === (i = (r = iX(n, e)).strategy) ? "referenceHidden" : i, a = es(r, ["strategy"]), o) {
                                                case "referenceHidden":
                                                    return [3, 1];
                                                case "escaped":
                                                    return [3, 3]
                                            }
                                            return [3, 5];
                                        case 1:
                                            return [4, i9(e, P(O({}, a), {
                                                elementContext: "reference"
                                            }))];
                                        case 2:
                                            return [2, {
                                                data: {
                                                    referenceHiddenOffsets: s = oe(u.sent(), t.reference),
                                                    referenceHidden: ot(s)
                                                }
                                            }];
                                        case 3:
                                            return [4, i9(e, P(O({}, a), {
                                                altBoundary: !0
                                            }))];
                                        case 4:
                                            return [2, {
                                                data: {
                                                    escapedOffsets: l = oe(u.sent(), t.floating),
                                                    escaped: ot(l)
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
                o5 = function(e, t) {
                    return P(O({}, {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            var n = "function" == typeof e ? e(t) : e,
                                r = n.element,
                                i = n.padding;
                            return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? oz({
                                element: r.current,
                                padding: i
                            }).fn(t) : {} : r ? oz({
                                element: r,
                                padding: i
                            }).fn(t) : {}
                        }
                    }), {
                        options: [e, t]
                    })
                },
                o4 = C.forwardRef(function(e, t) {
                    var n = e.children,
                        r = es(e, ["children"]),
                        i = C.Children.toArray(n),
                        o = i.find(o7);
                    if (o) {
                        var a = o.props.children,
                            s = i.map(function(e) {
                                return e !== o ? e : C.Children.count(a) > 1 ? C.Children.only(null) : C.isValidElement(a) ? a.props.children : null
                            });
                        return (0, w.jsx)(o6, P(O({}, r), {
                            ref: t,
                            children: C.isValidElement(a) ? C.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, w.jsx)(o6, P(O({}, r), {
                        ref: t,
                        children: n
                    }))
                });
            o4.displayName = "Slot";
            var o6 = C.forwardRef(function(e, t) {
                var n = e.children,
                    r = es(e, ["children"]);
                if (C.isValidElement(n)) {
                    var i, o, a, s, l, u = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref;
                    return C.cloneElement(n, P(O({}, function(e, t) {
                        var n = O({}, t);
                        for (var r in t) ! function(r) {
                            var i = e[r],
                                o = t[r];
                            /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                o.apply(void 0, K(t)), i.apply(void 0, K(t))
                            } : i && (n[r] = i) : "style" === r ? n[r] = O({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                        }(r);
                        return O({}, e, n)
                    }(r, n.props)), {
                        ref: t ? iM(t, u) : u
                    }))
                }
                return C.Children.count(n) > 1 ? C.Children.only(null) : null
            });
            o6.displayName = "SlotClone";
            var o8 = function(e) {
                var t = e.children;
                return (0, w.jsx)(w.Fragment, {
                    children: t
                })
            };

            function o7(e) {
                return C.isValidElement(e) && e.type === o8
            }
            var o9 = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = C.forwardRef(function(e, n) {
                        var r = e.asChild,
                            i = es(e, ["asChild"]),
                            o = r ? o4 : t;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, w.jsx)(o, P(O({}, i), {
                            ref: n
                        }))
                    });
                    return n.displayName = "Primitive.".concat(t), P(O({}, e), A({}, t, n))
                }, {}),
                ae = C.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e.width,
                        i = e.height,
                        o = es(e, ["children", "width", "height"]);
                    return (0, w.jsx)(o9.svg, P(O({}, o), {
                        ref: t,
                        width: void 0 === r ? 10 : r,
                        height: void 0 === i ? 5 : i,
                        viewBox: "0 0 30 10",
                        preserveAspectRatio: "none",
                        children: e.asChild ? n : (0, w.jsx)("polygon", {
                            points: "0,0 30,0 15,10"
                        })
                    }))
                });

            function at(e) {
                var t = C.useRef(e);
                return C.useEffect(function() {
                    t.current = e
                }), C.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(K(r)))
                    }
                }, [])
            }
            ae.displayName = "Arrow";
            var an = "Popper",
                ar = L(iL(an), 2),
                ai = ar[0],
                ao = ar[1],
                aa = L(ai(an), 2),
                as = aa[0],
                al = aa[1],
                au = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = L(C.useState(null), 2),
                        i = r[0],
                        o = r[1];
                    return (0, w.jsx)(as, {
                        scope: t,
                        anchor: i,
                        onAnchorChange: o,
                        children: n
                    })
                };
            au.displayName = an;
            var ac = "PopperAnchor",
                af = C.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        i = es(e, ["__scopePopper", "virtualRef"]),
                        o = al(ac, n),
                        a = C.useRef(null),
                        s = ik(t, a);
                    return C.useEffect(function() {
                        o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
                    }), r ? null : (0, w.jsx)(o9.div, P(O({}, i), {
                        ref: s
                    }))
                });
            af.displayName = ac;
            var ad = "PopperContent",
                ah = L(ai(ad), 2),
                ap = ah[0],
                am = ah[1],
                av = C.forwardRef(function(e, t) {
                    var n, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, x, T, S, N, R, B, M, k, I, H, D, j, F, U, V, G, W, z, X, Z, Y, q, $, J, Q, ee, et, en, er, ei, eo, ea, el, eu, ec, ef, ed = e.__scopePopper,
                        eh = e.side,
                        ep = e.sideOffset,
                        em = e.align,
                        ev = void 0 === em ? "center" : em,
                        eg = e.alignOffset,
                        ey = e.arrowPadding,
                        eb = e.avoidCollisions,
                        eE = void 0 === eb || eb,
                        ew = e.collisionBoundary,
                        ex = void 0 === ew ? [] : ew,
                        eT = e.collisionPadding,
                        eC = void 0 === eT ? 0 : eT,
                        eS = e.sticky,
                        e_ = e.hideWhenDetached,
                        eN = e.updatePositionStrategy,
                        eA = void 0 === eN ? "optimized" : eN,
                        eO = e.onPlaced,
                        eR = es(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        eB = al(ad, ed),
                        eM = L(C.useState(null), 2),
                        ek = eM[0],
                        eL = eM[1],
                        eP = ik(t, function(e) {
                            return eL(e)
                        }),
                        eI = L(C.useState(null), 2),
                        eH = eI[0],
                        eD = eI[1],
                        ej = (r = (n = L(C.useState(void 0), 2))[0], i = n[1], iI(function() {
                            if (eH) {
                                i({
                                    width: eH.offsetWidth,
                                    height: eH.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var o = r.borderBoxSize,
                                                a = Array.isArray(o) ? o[0] : o;
                                            t = a.inlineSize, n = a.blockSize
                                        } else t = eH.offsetWidth, n = eH.offsetHeight;
                                        i({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(eH, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(eH)
                                    }
                            }
                            i(void 0)
                        }, [eH]), r),
                        eF = null != (er = null == ej ? void 0 : ej.width) ? er : 0,
                        eU = null != (ei = null == ej ? void 0 : ej.height) ? ei : 0,
                        eV = "number" == typeof eC ? eC : O({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, eC),
                        eG = Array.isArray(ex) ? ex : [ex],
                        eW = eG.length > 0,
                        ez = {
                            padding: eV,
                            boundary: eG.filter(aE),
                            altBoundary: eW
                        },
                        eK = (s = void 0 === (a = (o = {
                            strategy: "fixed",
                            placement: (void 0 === eh ? "bottom" : eh) + ("center" !== ev ? "-" + ev : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return oW.apply(void 0, K(t).concat([{
                                    animationFrame: "always" === eA
                                }]))
                            },
                            elements: {
                                reference: eB.anchor
                            },
                            middleware: [oJ({
                                mainAxis: (void 0 === ep ? 0 : ep) + eU,
                                alignmentAxis: void 0 === eg ? 0 : eg
                            }), eE && oQ(O({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === eS ? "partial" : eS) ? o0() : void 0
                            }, ez)), eE && o1(O({}, ez)), o2(P(O({}, ez), {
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
                            })), eH && o5({
                                element: eH,
                                padding: void 0 === ey ? 0 : ey
                            }), aw({
                                arrowWidth: eF,
                                arrowHeight: eU
                            }), void 0 !== e_ && e_ && o3(O({
                                strategy: "referenceHidden"
                            }, ez))]
                        }).placement) ? "bottom" : a, u = void 0 === (l = o.strategy) ? "absolute" : l, f = void 0 === (c = o.middleware) ? [] : c, d = o.platform, m = (p = void 0 === (h = o.elements) ? {} : h).reference, v = p.floating, y = void 0 === (g = o.transform) || g, b = o.whileElementsMounted, E = o.open, T = (x = L(C.useState({
                            x: 0,
                            y: 0,
                            strategy: u,
                            placement: s,
                            middlewareData: {},
                            isPositioned: !1
                        }), 2))[0], S = x[1], R = (N = L(C.useState(f), 2))[0], B = N[1], oZ(R, f) || B(f), k = (M = L(C.useState(null), 2))[0], I = M[1], D = (H = L(C.useState(null), 2))[0], j = H[1], F = C.useCallback(function(e) {
                            e !== W.current && (W.current = e, I(e))
                        }, []), U = C.useCallback(function(e) {
                            e !== z.current && (z.current = e, j(e))
                        }, []), V = m || k, G = v || D, W = C.useRef(null), z = C.useRef(null), X = C.useRef(T), Z = null != b, Y = o$(b), q = o$(d), $ = o$(E), J = C.useCallback(function() {
                            if (W.current && z.current) {
                                var e = {
                                    placement: s,
                                    strategy: u,
                                    middleware: R
                                };
                                q.current && (e.platform = q.current), oK(W.current, z.current, e).then(function(e) {
                                    var t = P(O({}, e), {
                                        isPositioned: !1 !== $.current
                                    });
                                    Q.current && !oZ(X.current, t) && (X.current = t, _.flushSync(function() {
                                        S(t)
                                    }))
                                })
                            }
                        }, [R, s, u, q, $]), oX(function() {
                            !1 === E && X.current.isPositioned && (X.current.isPositioned = !1, S(function(e) {
                                return P(O({}, e), {
                                    isPositioned: !1
                                })
                            }))
                        }, [E]), Q = C.useRef(!1), oX(function() {
                            return Q.current = !0,
                                function() {
                                    Q.current = !1
                                }
                        }, []), oX(function() {
                            if (V && (W.current = V), G && (z.current = G), V && G) {
                                if (Y.current) return Y.current(V, G, J);
                                J()
                            }
                        }, [V, G, J, Y, Z]), ee = C.useMemo(function() {
                            return {
                                reference: W,
                                floating: z,
                                setReference: F,
                                setFloating: U
                            }
                        }, [F, U]), et = C.useMemo(function() {
                            return {
                                reference: V,
                                floating: G
                            }
                        }, [V, G]), en = C.useMemo(function() {
                            var e = {
                                position: u,
                                left: 0,
                                top: 0
                            };
                            if (!et.floating) return e;
                            var t = oq(et.floating, T.x),
                                n = oq(et.floating, T.y);
                            return y ? O(P(O({}, e), {
                                transform: "translate(" + t + "px, " + n + "px)"
                            }), oY(et.floating) >= 1.5 && {
                                willChange: "transform"
                            }) : {
                                position: u,
                                left: t,
                                top: n
                            }
                        }, [u, y, et.floating, T.x, T.y]), C.useMemo(function() {
                            return P(O({}, T), {
                                update: J,
                                refs: ee,
                                elements: et,
                                floatingStyles: en
                            })
                        }, [T, J, ee, et, en])),
                        eX = eK.refs,
                        eZ = eK.floatingStyles,
                        eY = eK.placement,
                        eq = eK.isPositioned,
                        e$ = eK.middlewareData,
                        eJ = L(ax(eY), 2),
                        eQ = eJ[0],
                        e0 = eJ[1],
                        e1 = at(eO);
                    iI(function() {
                        eq && (null == e1 || e1())
                    }, [eq, e1]);
                    var e2 = null == (eo = e$.arrow) ? void 0 : eo.x,
                        e3 = null == (ea = e$.arrow) ? void 0 : ea.y,
                        e5 = (null == (el = e$.arrow) ? void 0 : el.centerOffset) !== 0,
                        e4 = L(C.useState(), 2),
                        e6 = e4[0],
                        e8 = e4[1];
                    return iI(function() {
                        ek && e8(window.getComputedStyle(ek).zIndex)
                    }, [ek]), (0, w.jsx)("div", {
                        ref: eX.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: O(P(O({}, eZ), A({
                            transform: eq ? eZ.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: e6
                        }, "--radix-popper-transform-origin", [null == (eu = e$.transformOrigin) ? void 0 : eu.x, null == (ec = e$.transformOrigin) ? void 0 : ec.y].join(" "))), (null == (ef = e$.hide) ? void 0 : ef.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, w.jsx)(ap, {
                            scope: ed,
                            placedSide: eQ,
                            onArrowChange: eD,
                            arrowX: e2,
                            arrowY: e3,
                            shouldHideArrow: e5,
                            children: (0, w.jsx)(o9.div, P(O({
                                "data-side": eQ,
                                "data-align": e0
                            }, eR), {
                                ref: eP,
                                style: P(O({}, eR.style), {
                                    animation: eq ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            av.displayName = ad;
            var ag = "PopperArrow",
                ay = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                ab = C.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        i = es(e, ["__scopePopper"]),
                        o = am(ag, r),
                        a = ay[o.placedSide];
                    return (0, w.jsx)("span", {
                        ref: o.onArrowChange,
                        style: (A(n = {
                            position: "absolute",
                            left: o.arrowX,
                            top: o.arrowY
                        }, a, 0), A(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [o.placedSide]), A(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [o.placedSide]), A(n, "visibility", o.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, w.jsx)(ae, P(O({}, i), {
                            ref: t,
                            style: P(O({}, i.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function aE(e) {
                return null !== e
            }
            ab.displayName = ag;
            var aw = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, i, o, a, s = t.placement,
                            l = t.rects,
                            u = t.middlewareData,
                            c = (null == (i = u.arrow) ? void 0 : i.centerOffset) !== 0,
                            f = c ? 0 : e.arrowWidth,
                            d = c ? 0 : e.arrowHeight,
                            h = L(ax(s), 2),
                            p = h[0],
                            m = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [h[1]],
                            v = (null != (n = null == (o = u.arrow) ? void 0 : o.x) ? n : 0) + f / 2,
                            g = (null != (r = null == (a = u.arrow) ? void 0 : a.y) ? r : 0) + d / 2,
                            y = "",
                            b = "";
                        return "bottom" === p ? (y = c ? m : "".concat(v, "px"), b = "".concat(-d, "px")) : "top" === p ? (y = c ? m : "".concat(v, "px"), b = "".concat(l.floating.height + d, "px")) : "right" === p ? (y = "".concat(-d, "px"), b = c ? m : "".concat(g, "px")) : "left" === p && (y = "".concat(l.floating.width + d, "px"), b = c ? m : "".concat(g, "px")), {
                            data: {
                                x: y,
                                y: b
                            }
                        }
                    }
                }
            };

            function ax(e) {
                var t = L(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var aT = C.forwardRef(function(e, t) {
                var n, r, i = e.container,
                    o = es(e, ["container"]),
                    a = L(C.useState(!1), 2),
                    s = a[0],
                    l = a[1];
                iI(function() {
                    return l(!0)
                }, []);
                var u = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                return u ? N().createPortal((0, w.jsx)(o9.div, P(O({}, o), {
                    ref: t
                })), u) : null
            });
            aT.displayName = "Portal";
            var aC = function(e) {
                var t, n, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y = e.present,
                    b = e.children,
                    E = (t = y, o = (i = L(C.useState(), 2))[0], a = i[1], s = C.useRef({}), l = C.useRef(t), u = C.useRef("none"), f = (c = L((n = t ? "mounted" : "unmounted", r = {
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
                    }, C.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], d = c[1], C.useEffect(function() {
                        var e = aS(s.current);
                        u.current = "mounted" === f ? e : "none"
                    }, [f]), iI(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = u.current,
                                i = aS(e);
                            t ? d("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? d("UNMOUNT") : n && r !== i ? d("ANIMATION_OUT") : d("UNMOUNT"), l.current = t
                        }
                    }, [t, d]), iI(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = aS(s.current).includes(e.animationName);
                                    if (e.target === o && r && (d("ANIMATION_END"), !l.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (u.current = aS(s.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        d("ANIMATION_END")
                    }, [o, d]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(f),
                        ref: C.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    w = "function" == typeof b ? b({
                        present: E.isPresent
                    }) : C.Children.only(b),
                    x = ik(E.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((h = w).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
                return "function" == typeof b || E.isPresent ? C.cloneElement(w, {
                    ref: x
                }) : null
            };

            function aS(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            aC.displayName = "Presence";
            var a_ = C.forwardRef(function(e, t) {
                return (0, w.jsx)(o9.span, P(O({}, e), {
                    ref: t,
                    style: O({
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
            a_.displayName = "VisuallyHidden";
            var aN = L(iL("Tooltip", [ao]), 2),
                aA = aN[0];
            aN[1];
            var aO = ao(),
                aR = "TooltipProvider",
                aB = "tooltip.open",
                aM = L(aA(aR), 2),
                ak = aM[0],
                aL = aM[1],
                aP = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.delayDuration,
                        r = e.skipDelayDuration,
                        i = void 0 === r ? 300 : r,
                        o = e.disableHoverableContent,
                        a = e.children,
                        s = L(C.useState(!0), 2),
                        l = s[0],
                        u = s[1],
                        c = C.useRef(!1),
                        f = C.useRef(0);
                    return C.useEffect(function() {
                        var e = f.current;
                        return function() {
                            return window.clearTimeout(e)
                        }
                    }, []), (0, w.jsx)(ak, {
                        scope: t,
                        isOpenDelayed: l,
                        delayDuration: void 0 === n ? 700 : n,
                        onOpen: C.useCallback(function() {
                            window.clearTimeout(f.current), u(!1)
                        }, []),
                        onClose: C.useCallback(function() {
                            window.clearTimeout(f.current), f.current = window.setTimeout(function() {
                                return u(!0)
                            }, i)
                        }, [i]),
                        isPointerInTransitRef: c,
                        onPointerInTransitChange: C.useCallback(function(e) {
                            c.current = e
                        }, []),
                        disableHoverableContent: void 0 !== o && o,
                        children: a
                    })
                };
            aP.displayName = aR;
            var aI = "Tooltip",
                aH = L(aA(aI), 2),
                aD = aH[0],
                aj = aH[1],
                aF = function(e) {
                    var t, n, r, i, o, a, s, l, u, c, f, d, h, p, m, v, g, y, b, E, x = e.__scopeTooltip,
                        T = e.children,
                        S = e.open,
                        _ = e.defaultOpen,
                        N = e.onOpenChange,
                        A = e.disableHoverableContent,
                        R = e.delayDuration,
                        B = aL(aI, e.__scopeTooltip),
                        M = aO(x),
                        k = L(C.useState(null), 2),
                        I = k[0],
                        H = k[1],
                        D = (u = (l = L(C.useState(iH()), 2))[0], c = l[1], iI(function() {
                            c(function(e) {
                                return null != e ? e : String(iD++)
                            })
                        }, [void 0]), u ? "radix-".concat(u) : ""),
                        j = C.useRef(0),
                        F = null != A ? A : B.disableHoverableContent,
                        U = null != R ? R : B.delayDuration,
                        V = C.useRef(!1),
                        G = L((d = (f = {
                            prop: S,
                            defaultProp: void 0 !== _ && _,
                            onChange: function(e) {
                                e ? (B.onOpen(), document.dispatchEvent(new CustomEvent(aB))) : B.onClose(), null == N || N(e)
                            }
                        }).prop, v = (m = L((n = (t = {
                            defaultProp: f.defaultProp,
                            onChange: p = void 0 === (h = f.onChange) ? function() {} : h
                        }).defaultProp, r = t.onChange, o = L(i = C.useState(n), 1)[0], a = C.useRef(o), s = at(r), C.useEffect(function() {
                            a.current !== o && (s(o), a.current = o)
                        }, [o, a, s]), i), 2))[0], g = m[1], b = (y = void 0 !== d) ? d : v, E = at(p), [b, C.useCallback(function(e) {
                            if (y) {
                                var t = "function" == typeof e ? e(d) : e;
                                t !== d && E(t)
                            } else g(e)
                        }, [y, d, g, E])]), 2),
                        W = G[0],
                        z = void 0 !== W && W,
                        K = G[1],
                        X = C.useMemo(function() {
                            return z ? V.current ? "delayed-open" : "instant-open" : "closed"
                        }, [z]),
                        Z = C.useCallback(function() {
                            window.clearTimeout(j.current), j.current = 0, V.current = !1, K(!0)
                        }, [K]),
                        Y = C.useCallback(function() {
                            window.clearTimeout(j.current), j.current = 0, K(!1)
                        }, [K]),
                        q = C.useCallback(function() {
                            window.clearTimeout(j.current), j.current = window.setTimeout(function() {
                                V.current = !0, K(!0), j.current = 0
                            }, U)
                        }, [U, K]);
                    return C.useEffect(function() {
                        return function() {
                            j.current && (window.clearTimeout(j.current), j.current = 0)
                        }
                    }, []), (0, w.jsx)(au, P(O({}, M), {
                        children: (0, w.jsx)(aD, {
                            scope: x,
                            contentId: D,
                            open: z,
                            stateAttribute: X,
                            trigger: I,
                            onTriggerChange: H,
                            onTriggerEnter: C.useCallback(function() {
                                B.isOpenDelayed ? q() : Z()
                            }, [B.isOpenDelayed, q, Z]),
                            onTriggerLeave: C.useCallback(function() {
                                F ? Y() : (window.clearTimeout(j.current), j.current = 0)
                            }, [Y, F]),
                            onOpen: Z,
                            onClose: Y,
                            disableHoverableContent: F,
                            children: T
                        })
                    }))
                };
            aF.displayName = aI;
            var aU = "TooltipTrigger",
                aV = C.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = es(e, ["__scopeTooltip"]),
                        i = aj(aU, n),
                        o = aL(aU, n),
                        a = aO(n),
                        s = ik(t, C.useRef(null), i.onTriggerChange),
                        l = C.useRef(!1),
                        u = C.useRef(!1),
                        c = C.useCallback(function() {
                            return l.current = !1
                        }, []);
                    return C.useEffect(function() {
                        return function() {
                            return document.removeEventListener("pointerup", c)
                        }
                    }, [c]), (0, w.jsx)(af, P(O({
                        asChild: !0
                    }, a), {
                        children: (0, w.jsx)(o9.button, P(O({
                            "aria-describedby": i.open ? i.contentId : void 0,
                            "data-state": i.stateAttribute
                        }, r), {
                            ref: s,
                            onPointerMove: iR(e.onPointerMove, function(e) {
                                "touch" !== e.pointerType && (u.current || o.isPointerInTransitRef.current || (i.onTriggerEnter(), u.current = !0))
                            }),
                            onPointerLeave: iR(e.onPointerLeave, function() {
                                i.onTriggerLeave(), u.current = !1
                            }),
                            onPointerDown: iR(e.onPointerDown, function() {
                                l.current = !0, document.addEventListener("pointerup", c, {
                                    once: !0
                                })
                            }),
                            onFocus: iR(e.onFocus, function() {
                                l.current || i.onOpen()
                            }),
                            onBlur: iR(e.onBlur, i.onClose),
                            onClick: iR(e.onClick, i.onClose)
                        }))
                    }))
                });
            aV.displayName = aU;
            var aG = "TooltipPortal",
                aW = L(aA(aG, {
                    forceMount: void 0
                }), 2),
                az = aW[0],
                aK = aW[1],
                aX = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = aj(aG, t);
                    return (0, w.jsx)(az, {
                        scope: t,
                        forceMount: n,
                        children: (0, w.jsx)(aC, {
                            present: n || o.open,
                            children: (0, w.jsx)(aT, {
                                asChild: !0,
                                container: i,
                                children: r
                            })
                        })
                    })
                };
            aX.displayName = aG;
            var aZ = "TooltipContent",
                aY = C.forwardRef(function(e, t) {
                    var n = aK(aZ, e.__scopeTooltip),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = e.side,
                        a = void 0 === o ? "top" : o,
                        s = es(e, ["forceMount", "side"]),
                        l = aj(aZ, e.__scopeTooltip);
                    return (0, w.jsx)(aC, {
                        present: i || l.open,
                        children: l.disableHoverableContent ? (0, w.jsx)(a0, P(O({
                            side: a
                        }, s), {
                            ref: t
                        })) : (0, w.jsx)(aq, P(O({
                            side: a
                        }, s), {
                            ref: t
                        }))
                    })
                }),
                aq = C.forwardRef(function(e, t) {
                    var n = aj(aZ, e.__scopeTooltip),
                        r = aL(aZ, e.__scopeTooltip),
                        i = C.useRef(null),
                        o = ik(t, i),
                        a = L(C.useState(null), 2),
                        s = a[0],
                        l = a[1],
                        u = n.trigger,
                        c = n.onClose,
                        f = i.current,
                        d = r.onPointerInTransitChange,
                        h = C.useCallback(function() {
                            l(null), d(!1)
                        }, [d]),
                        p = C.useCallback(function(e, t) {
                            var n, r, i, o, a, s, u = e.currentTarget,
                                c = {
                                    x: e.clientX,
                                    y: e.clientY
                                },
                                f = function(e, t) {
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
                                }(c, f),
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
                            l(((s = K(h).concat(K(p)).slice()).sort(function(e, t) {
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
                            }(s))), d(!0)
                        }, [d]);
                    return C.useEffect(function() {
                        return function() {
                            return h()
                        }
                    }, [h]), C.useEffect(function() {
                        if (u && f) {
                            var e = function(e) {
                                    return p(e, f)
                                },
                                t = function(e) {
                                    return p(e, u)
                                };
                            return u.addEventListener("pointerleave", e), f.addEventListener("pointerleave", t),
                                function() {
                                    u.removeEventListener("pointerleave", e), f.removeEventListener("pointerleave", t)
                                }
                        }
                    }, [u, f, p, h]), C.useEffect(function() {
                        if (s) {
                            var e = function(e) {
                                var t = e.target,
                                    n = {
                                        x: e.clientX,
                                        y: e.clientY
                                    },
                                    r = (null == u ? void 0 : u.contains(t)) || (null == f ? void 0 : f.contains(t)),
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
                    }, [u, f, s, c, h]), (0, w.jsx)(a0, P(O({}, e), {
                        ref: o
                    }))
                }),
                a$ = L(aA(aI, {
                    isInside: !1
                }), 2),
                aJ = a$[0],
                aQ = a$[1],
                a0 = C.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e.children,
                        i = e["aria-label"],
                        o = e.onEscapeKeyDown,
                        a = e.onPointerDownOutside,
                        s = es(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                        l = aj(aZ, n),
                        u = aO(n),
                        c = l.onClose;
                    return C.useEffect(function() {
                        return document.addEventListener(aB, c),
                            function() {
                                return document.removeEventListener(aB, c)
                            }
                    }, [c]), C.useEffect(function() {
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
                    }, [l.trigger, c]), (0, w.jsx)(tA.DismissableLayer, {
                        asChild: !0,
                        disableOutsidePointerEvents: !1,
                        onEscapeKeyDown: o,
                        onPointerDownOutside: a,
                        onFocusOutside: function(e) {
                            return e.preventDefault()
                        },
                        onDismiss: c,
                        children: (0, w.jsxs)(av, P(O({
                            "data-state": l.stateAttribute
                        }, u, s), {
                            ref: t,
                            style: O({}, s.style, {
                                "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                                "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                                "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                                "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                                "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                            }),
                            children: [(0, w.jsx)(o8, {
                                children: r
                            }), (0, w.jsx)(aJ, {
                                scope: n,
                                isInside: !0,
                                children: (0, w.jsx)(a_, {
                                    id: l.contentId,
                                    role: "tooltip",
                                    children: i || r
                                })
                            })]
                        }))
                    })
                });
            aY.displayName = aZ;
            var a1 = "TooltipArrow",
                a2 = C.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = es(e, ["__scopeTooltip"]),
                        i = aO(n);
                    return aQ(a1, n).isInside ? null : (0, w.jsx)(ab, P(O({}, i, r), {
                        ref: t
                    }))
                });

            function a3(e) {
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
                    f = L(t.split("-"), 2),
                    d = f[0],
                    h = f[1],
                    p = null != o ? o : "string" == typeof r && null == i ? r : void 0;
                return C.createElement(aP, {
                    delayDuration: void 0 === a ? 500 : a
                }, C.createElement(aF, {
                    open: l,
                    onOpenChange: u
                }, s, C.createElement(aX, null, C.createElement(aY, {
                    side: d,
                    align: h,
                    "aria-label": p,
                    className: tc("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", c),
                    sideOffset: 5
                }, (void 0 === n || n) && C.createElement(a2, {
                    asChild: !0
                }, C.createElement(iO, {
                    className: "content-[var(--inverse-surface-0)]"
                })), C.createElement("div", {
                    className: "flex flex-col text-truncate-split"
                }, C.createElement("div", {
                    className: "text-caption-medium content-inverse-default"
                }, r), i && C.createElement("div", {
                    className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
                }, i))))))
            }

            function a5(e) {
                var t = e.children,
                    n = e.asChild,
                    r = e.className;
                return C.createElement(aV, {
                    asChild: n,
                    className: r
                }, t)
            }
            a2.displayName = a1;
            var a4 = function(e) {
                    var t = e.title,
                        n = e.description,
                        r = e.position;
                    return S().createElement(a3, {
                        position: void 0 === r ? "top-center" : r,
                        title: t,
                        description: n
                    }, S().createElement(a5, {
                        asChild: !0
                    }, S().createElement("span", {
                        role: "button",
                        tabIndex: 0,
                        "aria-label": t,
                        className: "flex items-center content-muted",
                        "data-testid": "label-tooltip-trigger"
                    }, S().createElement(tp, {
                        name: "icon-regular-circle-i",
                        size: "Small"
                    }))))
                },
                a6 = {
                    Standard: "bg-none",
                    Contrast: "bg-shift-200",
                    Utility: "bg-none"
                },
                a8 = {
                    Standard: "stroke-standard",
                    Contrast: "stroke-none",
                    Utility: "stroke-none"
                },
                a7 = {
                    XSmall: "padding-x-small",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-medium"
                },
                a9 = {
                    XSmall: "gap-x-xsmall",
                    Small: "gap-x-small",
                    Medium: "gap-x-small",
                    Large: "gap-x-small"
                },
                se = {
                    XSmall: "height-600",
                    Small: "height-800",
                    Medium: "height-1000",
                    Large: "height-1200"
                },
                st = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                sn = {
                    XSmall: "text-title-small",
                    Small: "text-title-small",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                sr = {
                    XSmall: ["text-body-small", "placeholder:text-body-small"],
                    Small: ["text-body-small", "placeholder:text-body-small"],
                    Medium: ["text-body-medium", "placeholder:text-body-medium"],
                    Large: ["text-body-large", "placeholder:text-body-large"]
                },
                si = (0, C.forwardRef)(function(e, t) {
                    var n = eu([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.label,
                        a = r.labelTooltip,
                        s = r.leadingIconName,
                        l = r.trailingIconName,
                        u = r.leadingIconNode,
                        c = r.trailingIconNode,
                        f = r.hasError,
                        d = r.error,
                        h = r.helperText,
                        p = r.size,
                        m = r.variant,
                        v = void 0 === m ? "Standard" : m,
                        g = r.isRequired,
                        y = r.isDisabled,
                        b = r.className,
                        E = r.style,
                        w = r.inputContainerClassName,
                        x = r.inputContainerClassStyle,
                        T = r.id,
                        _ = es(r, ["label", "labelTooltip", "leadingIconName", "trailingIconName", "leadingIconNode", "trailingIconNode", "hasError", "error", "helperText", "size", "variant", "isRequired", "isDisabled", "className", "style", "inputContainerClassName", "inputContainerClassStyle", "id"]),
                        N = L(i, 1)[0],
                        R = iA(),
                        B = T || R,
                        M = "".concat(B, "-description"),
                        k = null != p ? p : "Large",
                        I = f || !!d,
                        H = d || h,
                        D = (0, C.useMemo)(function() {
                            return s ? S().createElement(tp, {
                                name: s,
                                size: k,
                                className: "content-emphasis",
                                "data-testid": "text-input-leading-icon"
                            }) : u
                        }, [s, u, k]),
                        j = (0, C.useMemo)(function() {
                            return l ? S().createElement(tp, {
                                name: l,
                                size: k,
                                className: "content-emphasis",
                                "data-testid": "text-input-trailing-icon"
                            }) : c
                        }, [k, l, c]),
                        F = o ? S().createElement("label", {
                            htmlFor: B,
                            className: tc(sn[k], "content-emphasis")
                        }, o, g && S().createElement(S().Fragment, null, " ", S().createElement("span", {
                            className: "content-default"
                        }, "*"))) : null;
                    return S().createElement("div", {
                        "data-testid": "text-input-wrapper",
                        className: tc("flex width-full flex-col gap-small ".concat(b), A({}, i_, y)),
                        style: E
                    }, F && (a ? S().createElement("div", {
                        className: "flex items-center gap-xsmall"
                    }, F, S().createElement(a4, a)) : F), S().createElement("div", {
                        "data-testid": "text-input-container",
                        className: tc("foundation-web-input flex items-center width-full", a8[v], a6[v], w, se[k], st[k], a7[k], a9[k], I ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                        style: x
                    }, D, S().createElement("input", P(O({
                        type: "text",
                        id: B,
                        ref: N,
                        className: tc("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", sr[k]),
                        style: {
                            appearance: "none"
                        },
                        "aria-invalid": I,
                        "aria-describedby": H ? M : void 0,
                        required: g
                    }, _), {
                        disabled: y
                    })), j), H && S().createElement("span", {
                        id: M,
                        className: tc("text-caption-small", {
                            "content-system-alert": I,
                            "content-default": !I
                        })
                    }, H))
                });
            si.displayName = "TextInput";
            var so = function(e) {
                    var t = e.width,
                        n = e.height;
                    return S().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, S().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                sa = Symbol.for("react.lazy"),
                ss = C[" use ".trim().toString()];

            function sl(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : D(e)) === "object" && "$$typeof" in e && e.$$typeof === sa && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : D(t)) === "object" && null !== t && "then" in t
            }
            var su = ((e = C.forwardRef(function(e, t) {
                    var n = e.children,
                        r = es(e, ["children"]);
                    if (sl(n) && "function" == typeof ss && (n = ss(n._payload)), C.isValidElement(n)) {
                        var i, o, a, s, l, u = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            c = function(e, t) {
                                var n = O({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        o = t[r];
                                    /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = o.apply(void 0, K(t));
                                        return i.apply(void 0, K(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = O({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                }(r);
                                return O({}, e, n)
                            }(r, n.props);
                        return n.type !== C.Fragment && (c.ref = t ? tE(t, u) : u), C.cloneElement(n, c)
                    }
                    return C.Children.count(n) > 1 ? C.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), p = e, (m = C.forwardRef(function(e, t) {
                    var n = e.children,
                        r = es(e, ["children"]);
                    sl(n) && "function" == typeof ss && (n = ss(n._payload));
                    var i = C.Children.toArray(n),
                        o = i.find(sf);
                    if (o) {
                        var a = o.props.children,
                            s = i.map(function(e) {
                                return e !== o ? e : C.Children.count(a) > 1 ? C.Children.only(null) : C.isValidElement(a) ? a.props.children : null
                            });
                        return (0, w.jsx)(p, P(O({}, r), {
                            ref: t,
                            children: C.isValidElement(a) ? C.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, w.jsx)(p, P(O({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), m),
                sc = Symbol("radix.slottable");

            function sf(e) {
                return C.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === sc
            }
            var sd = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                sh = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                sp = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                sm = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                sv = (0, C.forwardRef)(function(e, t) {
                    var n = eu([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.children,
                        a = r.className,
                        s = r.style,
                        l = r.isDisabled,
                        u = void 0 !== l && l,
                        c = r.isLoading,
                        f = void 0 !== c && c,
                        d = r.icon,
                        h = r.size,
                        p = void 0 === h ? "Large" : h,
                        m = r.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        g = r.asChild,
                        y = es(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        b = L(i, 1)[0],
                        E = tc("foundation-web-button", u ? i_ : [tf, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", sh[p], u ? sm[v] : sp[v], a),
                        w = O({
                            textDecoration: "none"
                        }, s),
                        x = function(e) {
                            return S().createElement(S().Fragment, null, S().createElement(td, null), f && S().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, S().createElement(so, {
                                width: sd[p],
                                height: sd[p]
                            })), S().createElement("span", {
                                className: tc("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", f && "invisible")
                            }, d && S().createElement(tp, {
                                name: d,
                                size: p
                            }), S().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        y.as;
                        var T = es(y, ["as"]),
                            C = S().Children.only(o);
                        return S().createElement(su, P(O({
                            ref: b
                        }, T), {
                            className: E,
                            style: w,
                            "aria-disabled": u || void 0
                        }), S().cloneElement(C, {}, x(C.props.children)))
                    }
                    if ("a" === y.as) {
                        y.as;
                        var _ = y.href,
                            N = es(y, ["as", "href"]);
                        return S().createElement("a", P(O({
                            ref: b
                        }, N), {
                            "aria-disabled": u,
                            href: u ? void 0 : _,
                            className: E,
                            style: w
                        }), x(o))
                    }
                    y.as;
                    var A = es(y, ["as"]);
                    return S().createElement("button", P(O({
                        ref: b,
                        type: "button"
                    }, A), {
                        disabled: u,
                        className: E,
                        style: w
                    }), x(o))
                }),
                sg = function(e) {
                    return RegExp("^\\w+([-+.]\\w+)*@\\w+([-.]\\w+)*\\.\\w+([-.]\\w+)*$").test(e)
                },
                sy = window.Roblox["core-scripts"].eventStream,
                sb = function(e) {
                    var t = e.ctx,
                        n = e.field,
                        r = e.origin,
                        i = e.entered,
                        o = e.state,
                        a = {};
                    a.field = n, i && (a.entered = i), o && (a.state = o), r && (a.origin = r), (0, sy.sendEventWithTarget)(rq, t, a)
                },
                sE = function(e) {
                    var t;
                    return (A(t = {}, r5, r3), A(t, r2, r3), A(t, r0, r1), t)[e] || e
                },
                sw = function(e) {
                    var t = e.ctx,
                        n = e.field,
                        r = e.btn,
                        i = e.aType,
                        o = e.errorCode,
                        a = e.origin,
                        s = {};
                    s.field = n, r && (s.btn = r), i && (s.aType = i), o && (s.errorCode = o), a && (s.origin = a), (0, sy.sendEventWithTarget)(sy.eventTypes.formInteraction, t, s)
                },
                sx = function(e) {
                    sw({
                        ctx: r0,
                        field: r8,
                        origin: e
                    }), sb({
                        ctx: r1,
                        field: r8,
                        origin: e
                    })
                },
                sT = function(e) {
                    sw({
                        ctx: r2,
                        field: r9,
                        origin: e
                    }), sb({
                        ctx: r3,
                        field: r7,
                        origin: e
                    })
                },
                sC = function(e, t, n) {
                    sw({
                        ctx: e,
                        field: ie,
                        aType: r4,
                        errorCode: t,
                        origin: n
                    }), (0, sy.sendEventWithTarget)(rJ, sE(e), {
                        field: e === r2 ? it : ie,
                        errorCode: t,
                        origin: n
                    })
                },
                sS = function(e, t, n) {
                    (0, sy.sendEventWithTarget)(sy.eventTypes.buttonClick, e, {
                        btn: t,
                        origin: n
                    }), (0, sy.sendEventWithTarget)(r$, sE(e), {
                        btn: t,
                        origin: n
                    })
                },
                s_ = function(e, t, n, r) {
                    (0, sy.sendEventWithTarget)(sy.eventTypes.buttonClick, e, {
                        btn: t,
                        field: n ? ir : ii,
                        origin: r
                    })
                },
                sN = function(e, t, n) {
                    (0, sy.sendEventWithTarget)(sy.eventTypes.modalAction, e, {
                        aType: t,
                        origin: n
                    })
                },
                sA = function(e, t) {
                    (0, sy.sendEventWithTarget)(rQ, sE(e), {
                        origin: t
                    })
                },
                sO = (0, C.forwardRef)(function(e, t) {
                    var n = eu([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.className,
                        a = r.style,
                        s = r.orientation,
                        l = void 0 === s ? "horizontal" : s,
                        u = r.variant,
                        c = void 0 === u ? "Standard" : u,
                        f = es(r, ["className", "style", "orientation", "variant"]),
                        d = L(i, 1)[0],
                        h = "vertical" === l,
                        p = {};
                    return h || "Inset" !== c ? h || "InsetLeft" !== c ? h || "InsetRight" !== c || (p = {
                        marginRight: "var(--padding-xlarge)"
                    }) : p = {
                        marginLeft: "var(--padding-xlarge)"
                    } : p = {
                        marginLeft: "var(--padding-xlarge)",
                        marginRight: "var(--padding-xlarge)"
                    }, S().createElement("div", P(O({
                        ref: d
                    }, f), {
                        role: "separator",
                        "data-orientation": l,
                        "aria-orientation": l,
                        style: O({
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
                        className: tc("stroke-default self-stretch", o)
                    }))
                });
            sO.displayName = "Divider";
            var sR = function(e) {
                    var t = e.titleText,
                        n = e.onClose,
                        r = e.className,
                        i = e.closeClassName,
                        o = e.titleClassName,
                        a = rY("CommonUI.Controls");
                    return (0, w.jsxs)(S().Fragment, {
                        children: [(0, w.jsxs)("div", {
                            className: "".concat(void 0 === r ? "" : r, " grid [grid-template-columns:minmax(var(--size-600),1fr)_minmax(0,auto)_minmax(var(--size-600),1fr)] items-center gap-small padding-x-large padding-y-small"),
                            children: [(0, w.jsx)("button", {
                                type: "button",
                                className: "".concat(void 0 === i ? "" : i, " justify-self-start flex bg-none stroke-none padding-none"),
                                "aria-label": a("Action.Close"),
                                onClick: n,
                                children: (0, w.jsx)(tp, {
                                    name: "icon-regular-x",
                                    size: "Large"
                                })
                            }), (0, w.jsx)(rn, {
                                className: "".concat(void 0 === o ? "text-title-large medium:text-heading-small" : o, " text-align-x-center"),
                                children: t
                            }), (0, w.jsx)("div", {})]
                        }), (0, w.jsx)(sO, {})]
                    })
                },
                sB = function(e) {
                    var t = e.origin,
                        n = e.titleText,
                        r = e.descriptionText,
                        i = e.onSendCode,
                        o = e.errorMessage,
                        a = e.onClose,
                        s = rY("Authentication.Login"),
                        l = iS(),
                        u = l.state.email,
                        c = l.dispatch,
                        f = L((0, C.useState)(!0), 2),
                        d = f[0],
                        h = f[1],
                        p = L((0, C.useState)(!1), 2),
                        m = p[0],
                        v = p[1],
                        g = r0,
                        y = rr(u, 200),
                        b = function(e) {
                            c({
                                type: iE.SET_EMAIL,
                                email: e
                            })
                        },
                        E = function() {
                            v(!0), sS(g, ia, t), i()
                        };
                    return (0, C.useEffect)(function() {
                        d && u.length > 0 && (h(!1), sx(t)), !sg(y) && y.length > 0 ? c({
                            type: iE.SET_ERROR,
                            errorMessage: s("Response.InvalidEmail")
                        }) : c({
                            type: iE.SET_ERROR,
                            errorMessage: ""
                        })
                    }, [y]), (0, C.useEffect)(function() {
                        o && v(!1)
                    }, [o]), (0, C.useEffect)(function() {
                        sN(g, r4, t), sA(g, t)
                    }, []), (0, w.jsxs)(C.Fragment, {
                        children: [(0, w.jsx)(sR, {
                            className: "email-verify-code-header",
                            closeClassName: "email-verify-code-close",
                            titleText: n,
                            onClose: function() {
                                sS(g, io, t), sN(g, r6, t), a()
                            }
                        }), (0, w.jsxs)(rt, {
                            className: "email-verify-code-body padding-top-medium",
                            children: [(0, w.jsx)("p", {
                                className: "email-verify-code-help-text text-body-small medium:text-body-large",
                                children: r
                            }), (0, w.jsx)(si, {
                                "aria-label": s(iv),
                                placeholder: s(iv),
                                onChange: function(e) {
                                    return b(e.target.value)
                                },
                                type: "email",
                                autoFocus: !0,
                                size: "Medium",
                                autoComplete: "email",
                                maxLength: 320,
                                onKeyPress: function(e) {
                                    "Enter" === e.key && sg(u) && !m && E()
                                },
                                value: u,
                                hasError: "" !== o
                            }), (0, w.jsx)("div", {
                                className: "email-verify-code-error-text text-body-small content-system-alert",
                                children: o
                            }), (0, w.jsx)(sv, {
                                className: "email-verify-code-button width-full !text-label-large",
                                variant: "Standard",
                                size: "Small",
                                isDisabled: m || !sg(u),
                                onClick: E,
                                children: s("Action.SendCode")
                            })]
                        })]
                    })
                },
                sM = new Set(["_self", "_parent", "_top"]),
                sk = {
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                sL = {
                    Standard: "content-emphasis",
                    Emphasis: "content-emphasis",
                    Inverse: "content-inverse-default"
                },
                sP = (0, C.forwardRef)(function(e, t) {
                    var n, r, i, o = eu([e, t]),
                        a = o[0],
                        s = o.slice(1),
                        l = a.children,
                        u = a.className,
                        c = a.size,
                        f = a.color,
                        d = a.variant,
                        h = a.underline,
                        p = void 0 === h ? "hover" : h,
                        m = a.isExternal,
                        v = a.asChild,
                        g = es(a, ["children", "className", "size", "color", "variant", "underline", "isExternal", "asChild"]),
                        y = L(s, 1)[0],
                        b = (n = null != (i = g.as) ? i : "a", r = "button" === g.as ? void 0 : g.target, void 0 !== m ? m : "button" !== n && void 0 !== r && !sM.has(r)),
                        E = tc("foundation-web-link", "button" === g.as && "bg-none stroke-none padding-none appearance-none [text-align:inherit]", ("Standalone" === (void 0 === d ? "Standalone" : d) || b) && "inline-flex items-center gap-xsmall", void 0 !== c && sk[c], sL[void 0 === f ? "Emphasis" : f], "always" === p ? "underline" : "no-underline", "hover" === p && "hover:underline", "motion-safe:transition-opacity", "hover:cursor-pointer hover:[opacity:0.8]", "radius-xsmall focus-visible:[outline-style:solid] focus-visible:[outline-width:var(--stroke-standard)] focus-visible:[outline-color:var(--color-system-emphasis)]", u),
                        w = b ? S().createElement("span", {
                            "aria-hidden": !0,
                            "data-testid": "foundation-web-icon",
                            className: tc("grow-0 shrink-0 basis-auto icon size-[1em]", "icon-regular-arrow-up-right-from-square")
                        }) : null;
                    if (v) {
                        g.as;
                        var x = es(g, ["as"]),
                            T = S().Children.only(l);
                        return S().isValidElement(T) ? S().createElement(su, P(O({
                            ref: y
                        }, x), {
                            className: E
                        }), S().cloneElement(T, {}, S().createElement(S().Fragment, null, T.props.children, w))) : null
                    }
                    if ("button" === g.as) {
                        g.as;
                        var C = g.type,
                            _ = es(g, ["as", "type"]);
                        return S().createElement("button", P(O({
                            ref: y,
                            type: null != C ? C : "button"
                        }, _), {
                            className: E
                        }), l, w)
                    }
                    g.as;
                    var N = es(g, ["as"]);
                    return S().createElement("a", P(O({
                        ref: y
                    }, N), {
                        className: E
                    }), l, w)
                });
            sP.displayName = "Link";
            var sI = function(e) {
                    var t = e.id,
                        n = e.legalText,
                        r = e.isChecked,
                        i = e.disabled,
                        o = e.onCheckBoxChanged;
                    return (0, w.jsx)("div", {
                        className: "legal-text-container",
                        children: (0, w.jsxs)("div", {
                            className: "terms-agreement terms-agreement-checkbox",
                            children: [(0, w.jsx)("input", {
                                id: t,
                                className: "checkbox",
                                type: "checkbox",
                                checked: void 0 !== r && r,
                                onChange: o,
                                disabled: void 0 !== i && i
                            }), (0, w.jsx)("label", {
                                htmlFor: t,
                                dangerouslySetInnerHTML: {
                                    __html: n
                                }
                            })]
                        })
                    })
                },
                sH = function(e) {
                    var t = e.origin,
                        n = e.titleText,
                        r = e.descriptionText,
                        i = e.legalCheckboxLabel,
                        o = e.code,
                        a = e.codeLength,
                        s = e.isCheckboxEnabled,
                        l = e.isContinueButtonEnabled,
                        u = e.onContinueButtonPressed,
                        c = e.onResendCode,
                        f = e.onClose,
                        d = e.isChangeEmailEnabled,
                        h = rY("Authentication.OneTimePasscode"),
                        p = iS(),
                        m = p.state,
                        v = m.email,
                        g = m.isChecked,
                        y = m.isLoading,
                        b = m.errorMessage,
                        E = p.dispatch,
                        x = L((0, C.useState)(!0), 2),
                        T = x[0],
                        S = x[1],
                        _ = L((0, C.useState)(0), 2),
                        N = _[0],
                        A = _[1],
                        O = L((0, C.useState)(!0), 2),
                        R = O[0],
                        B = O[1],
                        M = rr(o, 200),
                        k = r2,
                        P = function() {
                            if (S(!1), 0 === N) var e = setInterval(function() {
                                A(function(t) {
                                    return 1 === t && (clearInterval(e), S(!0)), t - 1
                                })
                            }, 1e3);
                            A(30)
                        },
                        I = function() {
                            sS(k, is, t), c(), P()
                        },
                        H = function(e) {
                            E({
                                type: iE.SET_ERROR,
                                errorMessage: ""
                            });
                            var t = e.replace(/\D/g, "");
                            E({
                                type: iE.SET_OTP_CODE,
                                code: t
                            })
                        },
                        D = function(e) {
                            E({
                                type: iE.SET_LEGAL_CHECK,
                                isChecked: e.target.checked
                            }), s_(k, ih, e.target.checked, t)
                        };
                    (0, C.useEffect)(function() {
                        R && o.length > 0 && (B(!1), sT(t))
                    }, [M]);
                    var j = (0, w.jsx)("div", {
                        className: "email-verify-code-help-text text-body-small medium:text-body-large",
                        dangerouslySetInnerHTML: {
                            __html: "<p className='email-verify-code-help-text'>".concat(h("Description.EnterCodeHelpV3", {
                                email: "<b>".concat(v, "</b>")
                            }), "</p>")
                        }
                    });
                    return (0, C.useEffect)(function() {
                        sN(k, r4, t), sA(k, t), P()
                    }, []), (0, w.jsxs)(C.Fragment, {
                        children: [(0, w.jsx)(sR, {
                            className: "email-verify-code-header",
                            closeClassName: "email-verify-code-close",
                            titleText: n,
                            onClose: function() {
                                sS(k, io, t), sN(k, r6, t), f()
                            }
                        }), (0, w.jsxs)(rt, {
                            className: "email-verify-code-body padding-top-medium",
                            children: [d ? (0, w.jsxs)(C.Fragment, {
                                children: [j, (0, w.jsx)("div", {
                                    className: "email-verify-code-email-display",
                                    children: (0, w.jsx)("button", {
                                        className: "email-verify-code-change-email-link text-link",
                                        type: "button",
                                        onClick: function() {
                                            E({
                                                type: iE.SET_ENTER_EMAIL_PAGE
                                            }), sS(k, id, t)
                                        },
                                        children: h("Action.ChangeEmail")
                                    })
                                })]
                            }) : (0, w.jsx)("p", {
                                className: "email-verify-code-help-text text-body-small medium:text-body-large",
                                children: r
                            }), (0, w.jsx)(si, {
                                "aria-label": h(ig),
                                placeholder: h(ig),
                                onChange: function(e) {
                                    return H(e.target.value)
                                },
                                type: "text",
                                inputMode: "numeric",
                                maxLength: a,
                                autoFocus: !0,
                                size: "Medium",
                                value: o,
                                isDisabled: y,
                                hasError: "" !== b
                            }), (0, w.jsx)("div", {
                                className: "email-verify-code-error-text text-body-small content-system-alert",
                                children: b
                            }), (0, w.jsx)(function() {
                                return i ? (0, w.jsx)("div", {
                                    className: "legal-checkbox-container",
                                    children: (0, w.jsx)(sI, {
                                        id: "parent-consent",
                                        legalText: i,
                                        isChecked: g,
                                        disabled: !s,
                                        onCheckBoxChanged: D
                                    })
                                }) : null
                            }, {}), (0, w.jsx)(function() {
                                return i ? (0, w.jsx)(sv, {
                                    className: "email-verify-code-button width-full !text-label-large",
                                    variant: "Emphasis",
                                    size: "Small",
                                    onClick: u,
                                    isDisabled: !l,
                                    children: h("Action.Continue")
                                }) : null
                            }, {}), (0, w.jsx)(function() {
                                return (0, w.jsx)(sv, {
                                    className: "email-verify-code-button width-full !text-label-large",
                                    variant: "Standard",
                                    size: "Small",
                                    onClick: I,
                                    isDisabled: !T,
                                    isLoading: y,
                                    children: T ? h("Action.Resend") : "".concat(h("Label.CodeSent"), " (").concat(N, ")")
                                })
                            }, {}), (0, w.jsx)(function() {
                                return i ? null : (0, w.jsx)("div", {
                                    className: "email-verify-code-help-link text-align-x-center",
                                    children: (0, w.jsx)(sP, {
                                        size: "Small",
                                        href: "https://en.help.roblox.com/hc/articles/11014749736980",
                                        target: "_blank",
                                        rel: "noreferrer",
                                        children: h("Action.DidntReceiveCode")
                                    })
                                })
                            }, {})]
                        })]
                    })
                },
                sD = window.Roblox["core-scripts"].http.http,
                sj = window.Roblox["core-lib"].http.index,
                sF = window.Roblox["core-lib"].url.index,
                sU = function(e) {
                    return O({
                        includeBodyOnError: !0
                    }, e.withCredentials ? {
                        credentials: "include"
                    } : {})
                },
                sV = function(e) {
                    function t(e, n, r) {
                        var i;
                        return U(this, t), A(i = j(this, t, ["Request failed with status ".concat(e), r]), "status", void 0), A(i, "data", void 0), i.status = e, i.data = n, i
                    }
                    return W(t, e), t
                }(X(Error)),
                sG = function(e) {
                    if (F(e, sj.HttpError)) {
                        var t = e.response,
                            n = t.status,
                            r = t.body,
                            i = r;
                        if ("string" == typeof r) try {
                            i = JSON.parse(r)
                        } catch (e) {
                            i = r
                        }
                        return new sV(n, i, {
                            cause: e
                        })
                    }
                    return F(e, Error) ? e : Error(String(e), {
                        cause: e
                    })
                },
                sW = "true" === n(773).env.NEXT_PUBLIC_IS_NEXTJS ? {
                    get: function(e) {
                        return Promise.resolve().then(function() {
                            return sj.getUntyped(sF.Url.parse(e.url).getOrThrow(), sU(e)).getOrThrow()
                        }).catch(function(e) {
                            throw sG(e)
                        })
                    },
                    post: function(e, t) {
                        var n = null != t ? t : {};
                        return Promise.resolve().then(function() {
                            return sj.postUntyped(sF.Url.parse(e.url).getOrThrow(), n, sU(e)).getOrThrow()
                        }).catch(function(e) {
                            throw sG(e)
                        })
                    }
                } : {
                    get: function(e) {
                        return sD.get(e).then(function(e) {
                            return e.data
                        })
                    },
                    post: function(e, t) {
                        return sD.post(e, t).then(function(e) {
                            return e.data
                        })
                    }
                },
                sz = function(e) {
                    return "".concat(rc.EnvironmentUrls.apiGatewayUrl, "/otp-service/v1/").concat(e)
                },
                sK = function(e) {
                    var t = sz("sendCode");
                    return sW.post({
                        url: t,
                        withCredentials: !0
                    }, e)
                },
                sX = function(e) {
                    var t = sz("resendCode");
                    return sW.post({
                        url: t,
                        withCredentials: !0
                    }, e)
                },
                sZ = function(e) {
                    var t = sz("validateCode");
                    return sW.post({
                        url: t,
                        withCredentials: !0
                    }, e)
                },
                sY = function(e) {
                    return e.preventDefault()
                },
                sq = function(e) {
                    e.containerId;
                    var t = e.codeLength,
                        n = e.onEmailCodeEntered,
                        r = e.onComplete,
                        i = e.onModalAbandoned,
                        o = e.enterEmailTitle,
                        a = e.enterEmailDescription,
                        s = e.enterCodeTitle,
                        l = e.enterCodeDescription,
                        u = e.legalCheckboxLabel,
                        c = e.origin,
                        f = e.isChangeEmailEnabled,
                        d = e.renderInWebview,
                        h = rY("Authentication.Login"),
                        p = iS(),
                        m = p.state,
                        v = m.emailVerifyCodeModalPage,
                        g = m.email,
                        y = m.sessionToken,
                        b = m.code,
                        E = m.isChecked,
                        x = m.isCheckboxEnabled,
                        T = m.isLoading,
                        S = m.isCodeValid,
                        _ = m.errorMessage,
                        N = m.isModalOpen,
                        A = m.isContinueButtonEnabled,
                        R = p.dispatch,
                        B = rr(b, 200);
                    (0, C.useEffect)(function() {
                        n && !u && B.length === t ? (I(), R({
                            type: iE.SET_LOADING,
                            isLoading: !0
                        }), sS(r2, il, c)) : u && R({
                            type: iE.SET_CHECKBOX_AND_CONTINUE_BUTTON_STATE,
                            isContinueButtonEnabled: B.length === t && E,
                            isCheckboxEnabled: B.length === t
                        })
                    }, [B, E]), (0, C.useEffect)(function() {
                        u && r && S ? (R({
                            type: iE.CLOSE_MODAL
                        }), sN(r2, r6, c), sS(r2, iu, c), r({
                            otpSessionToken: y,
                            otpContactType: ib
                        })) : S && n && (R({
                            type: iE.CLOSE_MODAL
                        }), n(y, B))
                    }, [S]), (0, C.useEffect)(function() {
                        var e = function(e) {
                            if (e.detail) {
                                if (e.detail.shouldCloseModal) return void M();
                                R({
                                    type: iE.SET_ERROR,
                                    errorMessage: e.detail.errorMessage
                                })
                            }
                            R({
                                type: iE.SET_OTP_CODE,
                                code: ""
                            }), R({
                                type: iE.SET_LOADING,
                                isLoading: !1
                            })
                        };
                        return window.addEventListener("onEnterEmailVerifyCodeError", e),
                            function() {
                                window.removeEventListener("onEnterEmailVerifyCodeError", e)
                            }
                    }, []), (0, C.useEffect)(function() {
                        window.addEventListener("closeEmailVerifyCodeModal", M)
                    }, []);
                    var M = function() {
                            i(), R({
                                type: iE.CLOSE_MODAL
                            })
                        },
                        k = function(e, t) {
                            var n = e.data,
                                r = e.status;
                            if (R({
                                    type: iE.SET_LOADING,
                                    isLoading: !1
                                }), 6 === n) {
                                R({
                                    type: iE.SET_ERROR,
                                    errorMessage: h(iy)
                                }), sC(t, String(n), c);
                                return
                            }
                            if (8 === n) {
                                R({
                                    type: iE.SET_ERROR,
                                    errorMessage: h("Response.ErrorUseCorporateNetwork")
                                }), sC(t, String(n), c);
                                return
                            }
                            if (2 === n) {
                                R({
                                    type: iE.SET_ERROR,
                                    errorMessage: h("Response.IncorrectOtpCode")
                                }), sC(t, String(n), c);
                                return
                            }
                            if (429 === r) {
                                R({
                                    type: iE.SET_ERROR,
                                    errorMessage: h(iy)
                                }), sC(t, String(r), c);
                                return
                            }
                            if (3 === n) {
                                sC(t, String(n), c), L();
                                return
                            }
                            sC(t, String(n), c), R({
                                type: iE.SET_ERROR,
                                errorMessage: h("Response.UnknownError")
                            })
                        },
                        L = function() {
                            return tl(function() {
                                var e, t;
                                return tu(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            return n.trys.push([0, 2, , 3]), [4, sK({
                                                origin: c,
                                                contactType: ib,
                                                contactValue: g
                                            })];
                                        case 1:
                                            return t = n.sent(), R({
                                                type: iE.SET_SESSION_TOKEN,
                                                sessionToken: null != (e = null == t ? void 0 : t.otpSessionToken) ? e : ""
                                            }), R({
                                                type: iE.SET_ERROR,
                                                errorMessage: ""
                                            }), R({
                                                type: iE.SET_ENTER_CODE_PAGE
                                            }), [3, 3];
                                        case 2:
                                            return k(n.sent(), r0), [3, 3];
                                        case 3:
                                            return [2]
                                    }
                                })
                            })()
                        },
                        I = function() {
                            return tl(function() {
                                return tu(this, function(e) {
                                    switch (e.label) {
                                        case 0:
                                            return e.trys.push([0, 2, , 3]), [4, sZ({
                                                passCode: B,
                                                otpSessionToken: y,
                                                contactType: ib,
                                                origin: c
                                            })];
                                        case 1:
                                            return e.sent(), R({
                                                type: iE.SET_CODE_VALID,
                                                isCodeValid: !0
                                            }), [3, 3];
                                        case 2:
                                            return k(e.sent(), r5), [3, 3];
                                        case 3:
                                            return [2]
                                    }
                                })
                            })()
                        };
                    return (0, w.jsx)(n9, {
                        open: N,
                        onOpenChange: function(e) {
                            e || M()
                        },
                        size: "Large",
                        isModal: !0,
                        hasMarginTop: !1,
                        hasCloseAffordance: !1,
                        experimentalDisablePointerEventsStylingOnBody: !0,
                        children: (0, w.jsxs)(re, P(O({
                            className: "email-verify-code-dialog".concat(d ? " email-verify-code-webview" : ""),
                            overlayClassName: d ? "email-verify-code-webview-overlay" : void 0
                        }, {
                            onPointerDownOutside: sY,
                            onInteractOutside: sY
                        }), {
                            children: [v === ip && (0, w.jsx)(sB, {
                                origin: c,
                                titleText: o,
                                descriptionText: a,
                                onSendCode: L,
                                errorMessage: _,
                                onClose: M
                            }), v === im && y && (0, w.jsx)(sH, {
                                origin: c,
                                titleText: s,
                                descriptionText: l,
                                legalCheckboxLabel: u,
                                code: b,
                                codeLength: t,
                                onContinueButtonPressed: function() {
                                    A && (sS(r2, ic, c), I())
                                },
                                onResendCode: function() {
                                    return tl(function() {
                                        var e, t;
                                        return tu(this, function(n) {
                                            switch (n.label) {
                                                case 0:
                                                    return n.trys.push([0, 2, , 3]), [4, sX({
                                                        contactType: ib,
                                                        origin: c,
                                                        otpSessionToken: y
                                                    })];
                                                case 1:
                                                    return t = n.sent(), R({
                                                        type: iE.SET_SESSION_TOKEN,
                                                        sessionToken: null != (e = null == t ? void 0 : t.otpSessionToken) ? e : ""
                                                    }), R({
                                                        type: iE.SET_ERROR,
                                                        errorMessage: ""
                                                    }), [3, 3];
                                                case 2:
                                                    return k(n.sent(), r2), [3, 3];
                                                case 3:
                                                    return [2]
                                            }
                                        })
                                    })()
                                },
                                isLoading: T,
                                isContinueButtonEnabled: A,
                                isCheckboxEnabled: x,
                                isChecked: E,
                                errorMessage: _,
                                onClose: M,
                                isChangeEmailEnabled: void 0 !== f && f
                            })]
                        }))
                    })
                },
                s$ = ["Authentication.Login", "Authentication.OneTimePasscode", "CommonUI.Controls"];
            Object.assign(T(), {
                EmailVerifyCodeModalService: {
                    renderEmailVerifyCodeModal: function(e) {
                        var t = e.containerId,
                            n = e.codeLength,
                            r = e.onEmailCodeEntered,
                            i = e.onComplete,
                            o = e.onModalAbandoned,
                            a = e.enterEmailTitle,
                            s = e.enterEmailDescription,
                            l = e.enterCodeTitle,
                            u = e.enterCodeDescription,
                            c = e.legalCheckboxLabel,
                            f = e.origin,
                            d = e.translate,
                            h = e.isChangeEmailEnabled,
                            p = e.renderInWebview,
                            m = document.getElementById(t);
                        return null != m && ((0, _.unmountComponentAtNode)(m), (0, _.render)((0, w.jsx)(ta, {
                            namespaces: s$,
                            children: (0, w.jsx)(iC, {
                                children: (0, w.jsx)(sq, {
                                    containerId: t,
                                    codeLength: n,
                                    onEmailCodeEntered: r,
                                    onModalAbandoned: o,
                                    legalCheckboxLabel: c,
                                    onComplete: i,
                                    enterEmailTitle: a,
                                    enterEmailDescription: s,
                                    enterCodeTitle: l,
                                    enterCodeDescription: u,
                                    origin: f,
                                    translate: d,
                                    isChangeEmailEnabled: h,
                                    renderInWebview: p
                                })
                            })
                        }), m), !0)
                    }
                }
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "EmailVerifyCodeModal");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/emailVerifyCodeModal-05929a4431a64e9f.js.map