! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "8f4b8d862d54ef275efb16215e6fb0c897a0b63d"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "6f9a6bc0-548e-4065-ab61-b8760397c029", e._sentryDebugIdIdentifier = "sentry-dbid-6f9a6bc0-548e-4065-ab61-b8760397c029")
    } catch (e) {}
}(),
function() {
    var e = {
            844: function(e, t, n) {
                "use strict";

                function r(e) {
                    return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
                }
                n.r(t), n.d(t, {
                    _: function() {
                        return r
                    }
                })
            },
            611: function(e, t, n) {
                var r = n(844);
                !
                /*!
                	Copyright (c) 2018 Jed Watson.
                	Licensed under the MIT License (MIT), see
                	http://jedwatson.github.io/classnames
                */
                function() {
                    "use strict";
                    var t = {}.hasOwnProperty;

                    function n() {
                        for (var e = "", a = 0; a < arguments.length; a++) {
                            var o = arguments[a];
                            o && (e = i(e, function(e) {
                                if ("string" == typeof e || "number" == typeof e) return e;
                                if ((void 0 === e ? "undefined" : r._(e)) !== "object") return "";
                                if (Array.isArray(e)) return n.apply(null, e);
                                if (e.toString !== Object.prototype.toString && !e.toString.toString().includes("[native code]")) return e.toString();
                                var a = "";
                                for (var o in e) t.call(e, o) && e[o] && (a = i(a, o));
                                return a
                            }(o)))
                        }
                        return e
                    }

                    function i(e, t) {
                        return t ? e ? e + " " + t : e + t : e
                    }
                    e.exports ? (n.default = n, e.exports = n) : "function" == typeof define && "object" === r._(define.amd) && define.amd ? define("classnames", [], function() {
                        return n
                    }) : window.classNames = n
                }()
            },
            773: function(e, t) {
                "use strict";
                Object.defineProperty(t, "__esModule", {
                    value: !0
                });
                var n, r, i, a = {
                        exports: {}
                    },
                    o = a.exports = {};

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
                    h = -1;

                function f() {
                    d && i && (d = !1, i.length ? c = i.concat(c) : h = -1, c.length && m())
                }

                function m() {
                    if (!d) {
                        var e = u(f);
                        d = !0;
                        for (var t = c.length; t;) {
                            for (i = c, c = []; ++h < t;) i && i[h].run();
                            h = -1, t = c.length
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

                function p(e, t) {
                    this.fun = e, this.array = t
                }

                function v() {}

                function g() {}
                o.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    c.push(new p(e, t)), 1 !== c.length || d || u(m)
                }, p.prototype.run = function() {
                    this.fun.apply(null, this.array)
                }, o.title = "browser", o.browser = !0, o.env = {}, o.argv = [], o.version = "", o.versions = {}, o.on = v, o.addListener = v, o.once = v, o.off = v, o.removeListener = v, o.removeAllListeners = v, o.emit = v, o.prependListener = v, o.prependOnceListener = v, o.listeners = function(e) {
                    return []
                }, o.binding = function(e) {
                    throw Error("process.binding is not supported")
                }, o.cwd = function() {
                    return "/"
                }, o.chdir = function(e) {
                    throw Error("process.chdir is not supported")
                }, o.umask = function() {
                    return 0
                };
                var b = a.exports.browser,
                    y = a.exports.binding,
                    w = {},
                    x = "browser",
                    E = "browser",
                    S = "browser",
                    N = [],
                    k = {
                        nextTick: a.exports.nextTick,
                        title: a.exports.title,
                        browser: b,
                        env: a.exports.env,
                        argv: a.exports.argv,
                        version: a.exports.version,
                        versions: a.exports.versions,
                        on: a.exports.on,
                        addListener: a.exports.addListener,
                        once: a.exports.once,
                        off: a.exports.off,
                        removeListener: a.exports.removeListener,
                        removeAllListeners: a.exports.removeAllListeners,
                        emit: a.exports.emit,
                        emitWarning: g,
                        prependListener: a.exports.prependListener,
                        prependOnceListener: a.exports.prependOnceListener,
                        listeners: a.exports.listeners,
                        binding: y,
                        cwd: a.exports.cwd,
                        chdir: a.exports.chdir,
                        umask: a.exports.umask,
                        exit: g,
                        pid: 1,
                        features: w,
                        kill: g,
                        dlopen: g,
                        uptime: g,
                        memoryUsage: g,
                        uvCounters: g,
                        platform: x,
                        arch: E,
                        execPath: S,
                        execArgv: N
                    };
                t.addListener = a.exports.addListener, t.arch = E, t.argv = a.exports.argv, t.binding = y, t.browser = b, t.chdir = a.exports.chdir, t.cwd = a.exports.cwd, t.default = k, t.dlopen = g, t.emit = a.exports.emit, t.emitWarning = g, t.env = a.exports.env, t.execArgv = N, t.execPath = S, t.exit = g, t.features = w, t.kill = g, t.listeners = a.exports.listeners, t.memoryUsage = g, t.nextTick = a.exports.nextTick, t.off = a.exports.off, t.on = a.exports.on, t.once = a.exports.once, t.pid = 1, t.platform = x, t.prependListener = a.exports.prependListener, t.prependOnceListener = a.exports.prependOnceListener, t.removeAllListeners = a.exports.removeAllListeners, t.removeListener = a.exports.removeListener, t.title = a.exports.title, t.umask = a.exports.umask, t.uptime = g, t.uvCounters = g, t.version = a.exports.version, t.versions = a.exports.versions, e.exports = k
            }
        },
        t = {};

    function n(r) {
        var i = t[r];
        if (void 0 !== i) return i.exports;
        var a = t[r] = {
            exports: {}
        };
        return e[r](a, a.exports, n), a.exports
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
        }, n.rv = function() {
            return "1.7.12"
        }, n.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";
            var e, t, r, i, a, o, s, l, u, c, d, h, f, m, p, v, g, b, y, w, x, E, S, N, k, T = window.ReactJSX,
                C = window.Roblox["core-scripts"].util.ready,
                I = n.n(C),
                M = window.Roblox["core-scripts"].react;

            function A(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function B(e) {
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

            function _(e) {
                if (Array.isArray(e)) return e
            }

            function P() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function H(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function L(e, t) {
                if (e) {
                    if ("string" == typeof e) return H(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return H(e, t)
                }
            }

            function R(e, t) {
                return _(e) || function(e, t) {
                    var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var a = [],
                            o = !0,
                            s = !1;
                        try {
                            for (i = i.call(e); !(o = (n = i.next()).done) && (a.push(n.value), !t || a.length !== t); o = !0);
                        } catch (e) {
                            s = !0, r = e
                        } finally {
                            try {
                                o || null == i.return || i.return()
                            } finally {
                                if (s) throw r
                            }
                        }
                        return a
                    }
                }(e, t) || L(e, t) || P()
            }
            var j = window.React,
                O = n.n(j);

            function D(e, t) {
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

            function F(e) {
                return (F = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function U() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (U = function() {
                    return !!e
                })()
            }
            var z = n(844);

            function V(e, t, n) {
                t = F(t);
                var r = U() ? Reflect.construct(t, n || [], F(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, z._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function G(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }

            function K(e, t) {
                if (!G(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function X(e, t) {
                return (X = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function W(e, t, n) {
                return (W = U() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && X(i, n.prototype), i
                }).apply(null, arguments)
            }

            function Z(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && X(e, t)
            }

            function Y(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function q(e) {
                return function(e) {
                    if (Array.isArray(e)) return H(e)
                }(e) || Y(e) || L(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function J(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (J = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return W(e, arguments, F(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), X(n, e)
                })(e)
            }

            function Q(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function $(e, t, n) {
                return t && Q(e.prototype, t), n && Q(e, n), e
            }

            function ee(e, t) {
                var n = t && t.cache ? t.cache : ea,
                    r = t && t.serializer ? t.serializer : er;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? et : en;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function et(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    a = t.get(i);
                return void 0 === a && (a = e.call(this, r), t.set(i, a)), a
            }

            function en(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    a = t.get(i);
                return void 0 === a && (a = e.apply(this, r), t.set(i, a)), a
            }
            var er = function() {
                    return JSON.stringify(arguments)
                },
                ei = function() {
                    function e() {
                        K(this, e), this.cache = Object.create(null)
                    }
                    return $(e, [{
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
                ea = {
                    create: function() {
                        return new ei
                    }
                },
                eo = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, en.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, et.bind(this, e, n, r)
                    }
                },
                es = function(e) {
                    function t(e, n) {
                        K(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = V(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return Z(t, e), t
                }(J(Error)),
                el = ((t = el || {}).MISSING_MESSAGE = "MISSING_MESSAGE", t.MISSING_FORMAT = "MISSING_FORMAT", t.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", t.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", t.INVALID_MESSAGE = "INVALID_MESSAGE", t.INVALID_KEY = "INVALID_KEY", t.FORMATTING_ERROR = "FORMATTING_ERROR", t);

            function eu(e, t) {
                return ee(e, {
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
                    strategy: eo.variadic
                })
            }

            function ec(e, t) {
                return eu(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return W(e, q(n))
                }, t)
            }

            function ed(e, t) {
                if (null == e) return {};
                var n, r, i, a = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (i = 0, n = Reflect.ownKeys(Object(e)); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (a[r] = e[r]);
                    return a
                }
                if (a = function(e, t) {
                        if (null == e) return {};
                        var n, r, i = {},
                            a = Object.getOwnPropertyNames(e);
                        for (r = 0; r < a.length; r++) n = a[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (i[n] = e[n]);
                        return i
                    }(e, t), Object.getOwnPropertySymbols)
                    for (i = 0, n = Object.getOwnPropertySymbols(e); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (a[r] = e[r]);
                return a
            }

            function eh() {
                return (eh = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }

            function ef(e) {
                return _(e) || Y(e) || L(e) || P()
            }
            var em = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                ep = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                ev = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                eg = /^(@+)?(\+|#+)?[rs]?$/g,
                eb = /(\*)(0+)|(#+)(0+)|(0+)/g,
                ey = /^(0+)$/;

            function ew(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(eg, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function ex(e) {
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

            function eE(e) {
                var t = ex(e);
                return t || {}
            }
            var eS = ((r = {})[r.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", r[r.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", r[r.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", r[r.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", r[r.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", r[r.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", r[r.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", r[r.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", r[r.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", r[r.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", r[r.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", r[r.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", r[r.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", r[r.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", r[r.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", r[r.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", r[r.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", r[r.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", r[r.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", r[r.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", r[r.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", r[r.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", r[r.INVALID_TAG = 23] = "INVALID_TAG", r[r.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", r[r.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", r[r.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", r);

            function eN(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, z._)(e)) === "object" && 0 === e.type)
            }

            function ek(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, z._)(e)) === "object" && 1 === e.type)
            }
            var eT = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                eC = {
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
                eI = new RegExp("^".concat(eT.source, "*")),
                eM = new RegExp("".concat(eT.source, "*$"));

            function eA(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var eB = !!Object.fromEntries,
                e_ = !!String.prototype.trimStart,
                eP = !!String.prototype.trimEnd,
                eH = eB ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                            var s = R(a.value, 2),
                                l = s[0],
                                u = s[1];
                            t[l] = u
                        }
                    } catch (e) {
                        r = !0, i = e
                    } finally {
                        try {
                            n || null == o.return || o.return()
                        } finally {
                            if (r) throw i
                        }
                    }
                    return t
                },
                eL = e_ ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(eI, "")
                },
                eR = eP ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(eM, "")
                },
                ej = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                eO = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        K(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return $(e, [{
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
                                                var a = e.charCodeAt(r + 1);
                                                r += a >= 56320 && a <= 57343 ? 2 : 1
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
                                                location: eA(n, this.clonePosition())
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
                                    var a = this.parseArgument(e, n);
                                    if (a.err) return a;
                                    r.push(a.val)
                                } else if (125 === i && e > 0) break;
                                else if (35 === i && ("plural" === t || "selectordinal" === t)) {
                                    var o = this.clonePosition();
                                    this.bump(), r.push({
                                        type: 7,
                                        location: eA(o, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && eD(this.peek() || 0)) {
                                        var s = this.parseTag(e, t);
                                        if (s.err) return s;
                                        r.push(s.val)
                                    } else {
                                        var l = this.parseLiteral(e, t);
                                        if (l.err) return l;
                                        r.push(l.val)
                                    }
                                else if (!n) return this.error(26, eA(this.clonePosition(), this.clonePosition()));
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
                                    location: eA(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, eA(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var a = i.val,
                                o = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, eA(n, this.clonePosition()));
                            if (this.isEOF() || !eD(this.char())) return this.error(23, eA(o, this.clonePosition()));
                            var s = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, eA(s, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: a,
                                    location: eA(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, eA(o, this.clonePosition()))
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
                                var a = this.tryParseUnquoted(e, t);
                                if (a) {
                                    r += a;
                                    continue
                                }
                                var o = this.tryParseLeftAngleBracket();
                                if (o) {
                                    r += o;
                                    continue
                                }
                                break
                            }
                            return {
                                val: {
                                    type: 0,
                                    value: r,
                                    location: eA(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (eD(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                            return (t = String).fromCodePoint.apply(t, q(n))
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
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, eA(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, eA(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, eA(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, eA(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: eA(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, eA(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, eA(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, ej.lastIndex = r, null != (t = ej.exec(e)[1]) ? t : ""),
                                a = r + i.length;
                            return this.bumpTo(a), {
                                value: i,
                                location: eA(n, this.clonePosition())
                            }
                        }
                    }, {
                        key: "parseArgumentOptions",
                        value: function(e, t, n, r) {
                            var i = this.clonePosition(),
                                a = this.parseIdentifierIfPossible().value,
                                o = this.clonePosition();
                            switch (a) {
                                case "":
                                    return this.error(4, eA(i, o));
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
                                        var d = eR(c.val);
                                        if (0 === d.length) return this.error(6, eA(this.clonePosition(), this.clonePosition()));
                                        l = {
                                            style: d,
                                            styleLocation: eA(u, this.clonePosition())
                                        }
                                    }
                                    var h = this.tryParseArgumentClose(r);
                                    if (h.err) return h;
                                    var f = eA(r, this.clonePosition());
                                    if (l && l.style.startsWith("::")) {
                                        var m = eL(l.style.slice(2));
                                        if ("number" === a) {
                                            var p = this.parseNumberSkeletonFromString(m, l.styleLocation);
                                            if (p.err) return p;
                                            return {
                                                val: {
                                                    type: 2,
                                                    value: n,
                                                    location: f,
                                                    style: p.val
                                                },
                                                err: null
                                            }
                                        }
                                        if (0 === m.length) return this.error(10, f);
                                        var v, g = m;
                                        return this.locale && (g = function(e, t) {
                                            for (var n = "", r = 0; r < e.length; r++) {
                                                var i = e.charAt(r);
                                                if ("j" === i) {
                                                    for (var a = 0; r + 1 < e.length && e.charAt(r + 1) === i;) a++, r++;
                                                    var o = 1 + (1 & a),
                                                        s = a < 2 ? 1 : 3 + (a >> 1),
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
                                                            return "root" !== r && (t = e.maximize().region), (eC[t || ""] || eC[r || ""] || eC["".concat(r, "-001")] || eC["001"])[0]
                                                        }(t);
                                                    for (("H" == l || "k" == l) && (s = 0); s-- > 0;) n += "a";
                                                    for (; o-- > 0;) n = l + n
                                                } else "J" === i ? n += "H" : n += i
                                            }
                                            return n
                                        }(m, this.locale)), {
                                            val: {
                                                type: "date" === a ? 3 : 4,
                                                value: n,
                                                location: f,
                                                style: {
                                                    type: 1,
                                                    pattern: g,
                                                    location: l.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (v = {}, g.replace(em, function(e) {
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
                                            type: "number" === a ? 2 : "date" === a ? 3 : 4,
                                            value: n,
                                            location: f,
                                            style: null != (s = null == l ? void 0 : l.style) ? s : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var b = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, eA(b, B({}, b)));
                                    this.bumpSpace();
                                    var y = this.parseIdentifierIfPossible(),
                                        w = 0;
                                    if ("select" !== a && "offset" === y.value) {
                                        if (!this.bumpIf(":")) return this.error(13, eA(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var x = this.tryParseDecimalInteger(13, 14);
                                        if (x.err) return x;
                                        this.bumpSpace(), y = this.parseIdentifierIfPossible(), w = x.val
                                    }
                                    var E = this.tryParsePluralOrSelectOptions(e, a, t, y);
                                    if (E.err) return E;
                                    var S = this.tryParseArgumentClose(r);
                                    if (S.err) return S;
                                    var N = eA(r, this.clonePosition());
                                    if ("select" === a) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: eH(E.val),
                                            location: N
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: eH(E.val),
                                            offset: w,
                                            pluralType: "plural" === a ? "cardinal" : "ordinal",
                                            location: N
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, eA(i, o))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, eA(e, this.clonePosition())) : (this.bump(), {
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
                                    if (!this.bumpUntil("'")) return this.error(11, eA(n, this.clonePosition()));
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
                                    var t = e.split(ep).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        i = !1,
                                        a = void 0;
                                    try {
                                        for (var o, s = t[Symbol.iterator](); !(r = (o = s.next()).done); r = !0) {
                                            var l = o.value.split("/");
                                            if (0 === l.length) throw Error("Invalid number skeleton");
                                            var u = ef(l),
                                                c = u[0],
                                                d = u.slice(1),
                                                h = !0,
                                                f = !1,
                                                m = void 0;
                                            try {
                                                for (var p, v = d[Symbol.iterator](); !(h = (p = v.next()).done); h = !0) {
                                                    var g = p.value;
                                                    if (0 === g.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                f = !0, m = e
                                            } finally {
                                                try {
                                                    h || null == v.return || v.return()
                                                } finally {
                                                    if (f) throw m
                                                }
                                            }
                                            n.push({
                                                stem: c,
                                                options: d
                                            })
                                        }
                                    } catch (e) {
                                        i = !0, a = e
                                    } finally {
                                        try {
                                            r || null == s.return || s.return()
                                        } finally {
                                            if (i) throw a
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
                                            for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                                var s = a.value;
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
                                                        t = B(D(B({}, t), {
                                                            notation: "scientific"
                                                        }), s.options.reduce(function(e, t) {
                                                            return B({}, e, eE(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = B(D(B({}, t), {
                                                            notation: "engineering"
                                                        }), s.options.reduce(function(e, t) {
                                                            return B({}, e, eE(t))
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
                                                        s.options[0].replace(eb, function(e, n, r, i, a, o) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && a) throw Error("We currently do not support maximum integer digits");
                                                            else if (o) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (ey.test(s.stem)) {
                                                    t.minimumIntegerDigits = s.stem.length;
                                                    continue
                                                }
                                                if (ev.test(s.stem)) {
                                                    if (s.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    s.stem.replace(ev, function(e, n, r, i, a, o) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : a && o ? (t.minimumFractionDigits = a.length, t.maximumFractionDigits = a.length + o.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var l = s.options[0];
                                                    "w" === l ? t = D(B({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : l && (t = B({}, t, ew(l)));
                                                    continue
                                                }
                                                if (eg.test(s.stem)) {
                                                    t = B({}, t, ew(s.stem));
                                                    continue
                                                }
                                                var u = ex(s.stem);
                                                u && (t = B({}, t, u));
                                                var c = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !ey.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(s.stem);
                                                c && (t = B({}, t, c))
                                            }
                                        } catch (e) {
                                            r = !0, i = e
                                        } finally {
                                            try {
                                                n || null == o.return || o.return()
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
                            for (var i = !1, a = [], o = new Set, s = r.value, l = r.location;;) {
                                if (0 === s.length) {
                                    var u, c = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var d = this.tryParseDecimalInteger(16, 19);
                                        if (d.err) return d;
                                        l = eA(c, this.clonePosition()), s = this.message.slice(c.offset, this.offset())
                                    } else break
                                }
                                if (o.has(s)) return this.error("select" === t ? 21 : 20, l);
                                "other" === s && (i = !0), this.bumpSpace();
                                var h = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, eA(this.clonePosition(), this.clonePosition()));
                                var f = this.parseMessage(e + 1, t, n);
                                if (f.err) return f;
                                var m = this.tryParseArgumentClose(h);
                                if (m.err) return m;
                                a.push([s, {
                                    value: f.val,
                                    location: eA(h, this.clonePosition())
                                }]), o.add(s), this.bumpSpace(), s = (u = this.parseIdentifierIfPossible()).value, l = u.location
                            }
                            return 0 === a.length ? this.error("select" === t ? 15 : 16, eA(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, eA(this.clonePosition(), this.clonePosition())) : {
                                val: a,
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseDecimalInteger",
                        value: function(e, t) {
                            var n = 1,
                                r = this.clonePosition();
                            this.bumpIf("+") || this.bumpIf("-") && (n = -1);
                            for (var i = !1, a = 0; !this.isEOF();) {
                                var o = this.char();
                                if (o >= 48 && o <= 57) i = !0, a = 10 * a + (o - 48), this.bump();
                                else break
                            }
                            var s = eA(r, this.clonePosition());
                            return i ? Number.isSafeInteger(a *= n) ? {
                                val: a,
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

            function eD(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var eF = function(e) {
                    function t(e, n, r) {
                        var i;
                        return K(this, t), (i = V(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return Z(t, e), $(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(J(Error)),
                eU = function(e) {
                    function t(e, n, r, i) {
                        return K(this, t), V(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return Z(t, e), t
                }(eF),
                ez = function(e) {
                    function t(e, n, r) {
                        return K(this, t), V(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return Z(t, e), t
                }(eF),
                eV = function(e) {
                    function t(e, n) {
                        return K(this, t), V(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return Z(t, e), t
                }(eF);

            function eG(e) {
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
            var eK = ((x = function() {
                function e(t) {
                    var n, r = this,
                        i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        a = arguments.length > 2 ? arguments[2] : void 0,
                        o = arguments.length > 3 ? arguments[3] : void 0;
                    if (K(this, e), this.formatterCache = {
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
                            return function e(t, n, r, i, a, o, s) {
                                if (1 === t.length && 0 === t[0].type) return [{
                                    type: 0,
                                    value: t[0].value
                                }];
                                var l = [],
                                    u = !0,
                                    c = !1,
                                    d = void 0;
                                try {
                                    for (var h, f = t[Symbol.iterator](); !(u = (h = f.next()).done); u = !0) {
                                        var m = h.value;
                                        if (0 === m.type) {
                                            l.push({
                                                type: 0,
                                                value: m.value
                                            });
                                            continue
                                        }
                                        if (7 === m.type) {
                                            "number" == typeof o && l.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(o)
                                            });
                                            continue
                                        }
                                        var p = m.value;
                                        if (!(a && p in a)) throw new eV(p, s);
                                        var v = a[p];
                                        if (1 === m.type) {
                                            v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : (0, z._)(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : (0, z._)(v)) === "bigint" ? String(v) : ""), l.push({
                                                type: +("string" != typeof v),
                                                value: v
                                            });
                                            continue
                                        }
                                        if (3 === m.type) {
                                            var g = "string" == typeof m.style ? i.date[m.style] : ek(m.style) ? m.style.parsedOptions : void 0;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(v)
                                            });
                                            continue
                                        }
                                        if (4 === m.type) {
                                            var b = "string" == typeof m.style ? i.time[m.style] : ek(m.style) ? m.style.parsedOptions : i.time.medium;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, b).format(v)
                                            });
                                            continue
                                        }
                                        if (2 === m.type) {
                                            var y = "string" == typeof m.style ? i.number[m.style] : eN(m.style) ? m.style.parsedOptions : void 0;
                                            if (y && y.scale) {
                                                var w = y.scale || 1;
                                                if ((void 0 === v ? "undefined" : (0, z._)(v)) === "bigint") {
                                                    if (!Number.isInteger(w)) throw TypeError("Cannot apply fractional scale ".concat(w, " to bigint value. Scale must be an integer when formatting bigint."));
                                                    v *= BigInt(w)
                                                } else v *= w
                                            }
                                            l.push({
                                                type: 0,
                                                value: r.getNumberFormat(n, y).format(v)
                                            });
                                            continue
                                        }
                                        if (8 === m.type) {
                                            var x = m.children,
                                                E = m.value,
                                                S = a[E];
                                            if ("function" != typeof S) throw new ez(E, "function", s);
                                            var N = S(e(x, n, r, i, a, o).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(N) || (N = [N]), l.push.apply(l, q(N.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === m.type) {
                                            var k = v,
                                                T = (Object.prototype.hasOwnProperty.call(m.options, k) ? m.options[k] : void 0) || m.options.other;
                                            if (!T) throw new eU(m.value, v, Object.keys(m.options), s);
                                            l.push.apply(l, q(e(T.value, n, r, i, a)));
                                            continue
                                        }
                                        if (6 === m.type) {
                                            var C = "=".concat(v),
                                                I = Object.prototype.hasOwnProperty.call(m.options, C) ? m.options[C] : void 0;
                                            if (!I) {
                                                if (!Intl.PluralRules) throw new eF('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", s);
                                                var M = (void 0 === v ? "undefined" : (0, z._)(v)) === "bigint" ? Number(v) : v,
                                                    A = r.getPluralRules(n, {
                                                        type: m.pluralType
                                                    }).select(M - (m.offset || 0));
                                                I = (Object.prototype.hasOwnProperty.call(m.options, A) ? m.options[A] : void 0) || m.options.other
                                            }
                                            if (!I) throw new eU(m.value, v, Object.keys(m.options), s);
                                            var B = (void 0 === v ? "undefined" : (0, z._)(v)) === "bigint" ? Number(v) : v;
                                            l.push.apply(l, q(e(I.value, n, r, i, a, B - (m.offset || 0))));
                                            continue
                                        }
                                    }
                                } catch (e) {
                                    c = !0, d = e
                                } finally {
                                    try {
                                        u || null == f.return || f.return()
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
                        var s = o || {},
                            l = (function(e) {
                                if (null == e) throw TypeError("Cannot destructure " + e)
                            }(s), eh({}, s));
                        this.ast = e.__parse(t, D(B({}, l), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, a ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = a[t]) ? B({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = B({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, B({}, n)) : n), this.formatters = o && o.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: ee(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return W(Intl.NumberFormat, q(t))
                            }, {
                                cache: eG(e.number),
                                strategy: eo.variadic
                            }),
                            getDateTimeFormat: ee(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return W(Intl.DateTimeFormat, q(t))
                            }, {
                                cache: eG(e.dateTime),
                                strategy: eo.variadic
                            }),
                            getPluralRules: ee(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return W(Intl.PluralRules, q(t))
                            }, {
                                cache: eG(e.pluralRules),
                                strategy: eo.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return $(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, x.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, x.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new eO(e, t = B({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(eS[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && eN(t.style) || (3 === t.type || 4 === t.type) && ek(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, x.formats = {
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
            }, x);

            function eX() {
                for (var e, t, n, r, i, a = arguments.length, o = Array(a), s = 0; s < a; s++) o[s] = arguments[s];
                var l = R(o, 4),
                    u = (l[0], l[1]),
                    c = l[2],
                    d = l[3];
                if (Array.isArray(u)) throw new es(el.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === u ? "undefined" : (0, z._)(u))) throw new es(el.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof u) {
                    var h = c || /'[{}<#|']/.test(u) ? void 0 : u;
                    if (h) return h
                }
                var f = d.cache,
                    m = d.formats,
                    p = d.formatters,
                    v = d.globalFormats,
                    g = d.locale,
                    b = d.timeZone;
                p.getMessageFormat || (p.getMessageFormat = eu(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new eK(t[0], t[1], t[2], B({
                        formatters: p
                    }, t[3]))
                }, f.message));
                try {
                    i = p.getMessageFormat(u, g, (e = eK.formats.date, t = eK.formats.time, n = B({}, null == v ? void 0 : v.dateTime, null == m ? void 0 : m.dateTime), r = {
                        date: B({}, e, n),
                        time: B({}, t, n),
                        number: B({}, null == v ? void 0 : v.number, null == m ? void 0 : m.number)
                    }, b && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            a = void 0;
                        try {
                            for (var o, s = Object.entries(t)[Symbol.iterator](); !(n = (o = s.next()).done); n = !0) {
                                var l = R(o.value, 2),
                                    u = l[0],
                                    c = l[1];
                                t[u] = B({
                                    timeZone: b
                                }, c)
                            }
                        } catch (e) {
                            i = !0, a = e
                        } finally {
                            try {
                                n || null == s.return || s.return()
                            } finally {
                                if (i) throw a
                            }
                        }
                    }), r), {
                        formatters: D(B({}, p), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return p.getDateTimeFormat(e, D(B({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : b
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new es(el.INVALID_MESSAGE, void 0)
                }
                var y = i.format(c);
                return (0, j.isValidElement)(y) || Array.isArray(y) || "string" == typeof y ? y : String(y)
            }

            function eW() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function eZ(e) {
                return eW(e.namespace, e.key)
            }

            function eY(e) {
                console.error(e)
            }

            function eq(e, t, n, r) {
                var i = eW(r, n);
                if (!t) throw Error(i);
                var a = t;
                return n.split(".").forEach(function(t) {
                    var n = a[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    a = n
                }), a
            }
            eX.raw = !0;
            var eJ = (0, j.createContext)(void 0);

            function eQ(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    a = e.messages,
                    o = e.now,
                    s = e.onError,
                    l = e.timeZone,
                    u = (0, j.useContext)(eJ),
                    c = (0, j.useMemo)(function() {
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
                    d = (0, j.useMemo)(function() {
                        return (null == u ? void 0 : u.formatters) || {
                            getDateTimeFormat: ec(Intl.DateTimeFormat, c.dateTime),
                            getNumberFormat: ec(Intl.NumberFormat, c.number),
                            getPluralRules: ec(Intl.PluralRules, c.pluralRules),
                            getRelativeTimeFormat: ec(Intl.RelativeTimeFormat, c.relativeTime),
                            getListFormat: ec(Intl.ListFormat, c.list),
                            getDisplayNames: ec(Intl.DisplayNames, c.displayNames)
                        }
                    }, [c, null == u ? void 0 : u.formatters]),
                    h = (0, j.useMemo)(function() {
                        var e, t, h, f, m;
                        return D(B({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == u ? void 0 : u.formats : n,
                            getMessageFallback: r || (null == u ? void 0 : u.getMessageFallback),
                            messages: void 0 === a ? null == u ? void 0 : u.messages : a,
                            now: o || (null == u ? void 0 : u.now),
                            onError: s || (null == u ? void 0 : u.onError),
                            timeZone: l || (null == u ? void 0 : u.timeZone)
                        }).formats, h = e.getMessageFallback, f = e.messages, m = e.onError, D(B({}, ed(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: f || void 0,
                            onError: m || eY,
                            getMessageFallback: h || eZ
                        }))), {
                            formatters: d,
                            cache: c
                        })
                    }, [c, n, d, r, i, a, o, s, u, l]);
                return (0, T.jsx)(eJ.Provider, {
                    value: h,
                    children: t
                })
            }

            function e$() {
                var e = (0, j.useContext)(eJ);
                if (!e) throw Error(void 0);
                return e
            }
            var e0 = !1,
                e1 = "u" < typeof window,
                e2 = window.Roblox["core-lib"].index;
            q(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(q(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var e3 = q(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(q(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                e5 = q(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(q(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            q(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(q(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var e4 = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                e6 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                e8 = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                e7 = function(e) {
                    return e >= "0" && e <= "9"
                },
                e9 = /^[0-9a-f]{4}$/i,
                te = ["number", "date", "time"],
                tt = ["plural", "selectordinal"],
                tn = function() {
                    function e(t) {
                        K(this, e), A(this, "source", void 0), A(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return $(e, [{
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
                                    r = e9.test(n) ? e6(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return e8(e) ? (this.position += 1, e) : null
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
                                for (; e7(this.peek());) this.position += 1;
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
                                var a = this.pattern();
                                if (this.whitespace(), null == a || !this.consume("}")) return null;
                                e.push({
                                    selector: r,
                                    elements: a
                                })
                            }
                        }
                    }, {
                        key: "format",
                        value: function(e) {
                            var t, n = this,
                                r = te.find(function(e) {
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
                            var a = tt.find(function(e) {
                                    return n.consume(e)
                                }),
                                o = null != a ? a : this.consume("select") ? "select" : null;
                            if (null == o || (this.whitespace(), !this.consume(","))) return null;
                            if (this.whitespace(), "select" !== o && this.consume("offset:")) {
                                this.whitespace();
                                var s = this.number();
                                if (null == s) return null;
                                t = s
                            }
                            var l = this.options();
                            return null == l ? null : {
                                type: "argument",
                                id: e,
                                format: o,
                                offset: t,
                                options: l
                            }
                        }
                    }, {
                        key: "argument",
                        value: function() {
                            if (this.consume("{"), this.whitespace(), e7(this.peek())) t = this.number();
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
                                        a = this.chars();
                                    if ("" === a) {
                                        this.position = r;
                                        break
                                    }
                                    n += i + a + this.whitespace()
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
                tr = function(e, t) {
                    var n = "",
                        r = !1,
                        i = !0,
                        a = !1,
                        o = void 0;
                    try {
                        for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                            var u = s.value;
                            "'" === u ? n += "''" : (("{}<".includes(u) || t && "#" === u) && (r || (n += "'", r = !0)), n += u)
                        }
                    } catch (e) {
                        a = !0, o = e
                    } finally {
                        try {
                            i || null == l.return || l.return()
                        } finally {
                            if (a) throw o
                        }
                    }
                    return r ? "".concat(n, "'") : n
                },
                ti = function(e, t) {
                    return (t ? e.flatMap(function(e) {
                        if ("text" !== e.type) return [e];
                        for (var t = [], n = "", r = -2, i = 0; i < e.value.length; i += 1) {
                            var a = e.value.charAt(i);
                            "#" === a && (0 === i || "\\" !== e.value[i - 1] && r !== i - 1) ? (r = i, "" !== n && t.push({
                                type: "text",
                                value: n
                            }), t.push({
                                type: "pound"
                            }), n = "") : n += a
                        }
                        return "" !== n && t.push({
                            type: "text",
                            value: n
                        }), t
                    }) : e).map(function(e) {
                        if ("text" === e.type) return tr(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = R(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(ti(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                ta = function(e) {
                    var t = new tn(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? tr(e, !1) : ti(t, !1)
                },
                to = function(e) {
                    return e.replaceAll(".", ":")
                },
                ts = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                tl = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = R(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [to(n), ta(r)]
                        ]
                    }))
                },
                tu = function(e) {
                    var t = ts(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [to(e), B({}, tl(null == i ? void 0 : i[e]), tl(null == n ? void 0 : n[e]), tl(null == r ? void 0 : r[e]))]
                    }))
                },
                tc = function(e) {
                    var t, n, r = e.namespaces,
                        i = e.locale,
                        a = e.children,
                        o = r.join(","),
                        s = (0, j.useMemo)(function() {
                            return tu(r)
                        }, [o]);
                    return (0, T.jsx)(eQ, {
                        locale: null != i ? i : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, e2.arrayIncludes)(e5, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if (G(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = e4.get(n)) ? e : n;
                                    if ((0, e2.arrayIncludes)(e3, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: s,
                        children: a
                    })
                },
                td = "__FN_nvfToKPAOuiV__",
                th = "__FN_END_nvfToKPAOuiV__",
                tf = new RegExp("".concat(td, "(\\d+)\\|")),
                tm = new RegExp("".concat(th, "(\\d+)\\|")),
                tp = function(e, t, n) {
                    var r = B({}, n),
                        i = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            a = "".concat(td).concat(n, "|"),
                            o = "".concat(th).concat(n, "|");
                        r[e.opening] = a, r[e.closing] = o, i[n] = {
                            start: a,
                            end: o,
                            render: e.render
                        }
                    });
                    var a = function(e) {
                            var t = [],
                                n = tf.exec(e),
                                r = tm.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var o = null == n[1] ? void 0 : i[n[1]];
                            if (null == o) return null;
                            var s = e.indexOf(o.end);
                            if (s < n.index + n[0].length) return null;
                            var l = a(e.slice(n.index + n[0].length, s));
                            if (null == l) return null;
                            t.push(o.render(l));
                            var u = e.slice(s + o.end.length);
                            if (u.length > 0) {
                                var c = a(u);
                                if (null == c) return null;
                                t.push.apply(t, q(c))
                            }
                            return t
                        },
                        o = a(e(r));
                    return null == o ? null : o.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, T.jsx)(j.Fragment, {
                            children: e
                        }, t)
                    })
                };

            function tv(e, t, n, r, i, a, o) {
                try {
                    var s = e[a](o),
                        l = s.value
                } catch (e) {
                    n(e);
                    return
                }
                s.done ? t(l) : Promise.resolve(l).then(r, i)
            }

            function tg(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var a = e.apply(t, n);

                        function o(e) {
                            tv(a, r, i, o, s, "next", e)
                        }

                        function s(e) {
                            tv(a, r, i, o, s, "throw", e)
                        }
                        o(void 0)
                    })
                }
            }

            function tb(e, t) {
                var n, r, i, a = {
                        label: 0,
                        sent: function() {
                            if (1 & i[0]) throw i[1];
                            return i[1]
                        },
                        trys: [],
                        ops: []
                    },
                    o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    s = Object.defineProperty;
                return s(o, "next", {
                    value: l(0)
                }), s(o, "throw", {
                    value: l(1)
                }), s(o, "return", {
                    value: l(2)
                }), "function" == typeof Symbol && s(o, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), o;

                function l(s) {
                    return function(l) {
                        var u = [s, l];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, u[0] && (a = 0)), a;) try {
                            if (n = 1, r && (i = 2 & u[0] ? r.return : u[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, u[1])).done) return i;
                            switch (r = 0, i && (u = [2 & u[0], i.value]), u[0]) {
                                case 0:
                                case 1:
                                    i = u;
                                    break;
                                case 4:
                                    return a.label++, {
                                        value: u[1],
                                        done: !1
                                    };
                                case 5:
                                    a.label++, r = u[1], u = [0];
                                    continue;
                                case 7:
                                    u = a.ops.pop(), a.trys.pop();
                                    continue;
                                default:
                                    if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === u[0] || 2 === u[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === u[0] && (!i || u[1] > i[0] && u[1] < i[3])) {
                                        a.label = u[1];
                                        break
                                    }
                                    if (6 === u[0] && a.label < i[1]) {
                                        a.label = i[1], i = u;
                                        break
                                    }
                                    if (i && a.label < i[2]) {
                                        a.label = i[2], a.ops.push(u);
                                        break
                                    }
                                    i[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            u = t.call(e, a)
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
            var ty = window.Roblox["core-scripts"].environmentUrls,
                tw = n.n(ty);

            function tx() {
                return null != E || (E = "".concat(tw().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), E
            }
            var tE = function() {};

            function tS(e, t) {
                fetch("".concat(tx()).concat(e), {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-protobuf"
                    },
                    body: t,
                    credentials: "include",
                    keepalive: !0
                }).catch(tE)
            }

            function tN(e, t) {
                tg(function() {
                    var e, n, r, i, a, o, s, l, u, c, d, h, f;
                    return tb(this, function(m) {
                        switch (m.label) {
                            case 0:
                                if ("u" < typeof CompressionStream) return [2, {
                                    body: t.buffer,
                                    compressed: !1
                                }];
                                return (n = (e = new CompressionStream("gzip")).writable.getWriter()).write(t).catch(tE), n.close().catch(tE), r = [], [4, (i = e.readable.getReader()).read()];
                            case 1:
                                a = m.sent(), m.label = 2;
                            case 2:
                                if (a.done) return [3, 4];
                                return r.push(a.value), [4, i.read()];
                            case 3:
                                return a = m.sent(), [3, 2];
                            case 4:
                                o = new Uint8Array(r.reduce(function(e, t) {
                                    return e + t.length
                                }, 0)), s = 0, l = !0, u = !1, c = void 0;
                                try {
                                    for (d = r[Symbol.iterator](); !(l = (h = d.next()).done); l = !0) f = h.value, o.set(f, s), s += f.length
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
                                    body: o.buffer,
                                    compressed: !0
                                }]
                        }
                    })
                })().then(function(t) {
                    var n = t.body,
                        r = t.compressed,
                        i = {
                            "Content-Type": "application/x-protobuf"
                        };
                    return r && (i["Content-Encoding"] = "gzip"), fetch("".concat(tx()).concat(e), {
                        method: "POST",
                        headers: i,
                        body: n,
                        credentials: "include",
                        keepalive: !0
                    })
                }).catch(tE)
            }
            var tk = function(e, t) {
                    return e << 3 | t
                },
                tT = tk(1, 2),
                tC = tk(2, 2),
                tI = tk(5, 2),
                tM = tk(6, 2),
                tA = tk(8, 2),
                tB = tk(1, 2),
                t_ = tk(2, 1),
                tP = tk(3, 0),
                tH = tk(5, 2),
                tL = tk(1, 2),
                tR = tk(2, 1),
                tj = tk(3, 0),
                tO = tk(4, 2),
                tD = tk(5, 2),
                tF = tk(6, 0),
                tU = tk(8, 2),
                tz = tk(4, 0),
                tV = tk(6, 2),
                tG = tk(7, 2),
                tK = tk(1, 0),
                tX = tk(2, 2),
                tW = tk(1, 2),
                tZ = tk(2, 2),
                tY = tk(1, 2),
                tq = tk(1, 2),
                tJ = tk(2, 2),
                tQ = tk(1, 2),
                t$ = "eventstream.enginetelemetry.EngineTelemetryBatchEvent",
                t0 = new TextEncoder,
                t1 = function() {
                    function e() {
                        K(this, e), A(this, "buf", [])
                    }
                    return $(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            var t = (void 0 === e ? "undefined" : (0, z._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                            this.buf.push(Number(t))
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = t0.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var a, o = t[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                    var s = a.value;
                                    this.buf.push(s)
                                }
                            } catch (e) {
                                r = !0, i = e
                            } finally {
                                try {
                                    n || null == o.return || o.return()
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
                                for (var i, a = e[Symbol.iterator](); !(t = (i = a.next()).done); t = !0) {
                                    var o = i.value;
                                    this.buf.push(o)
                                }
                            } catch (e) {
                                n = !0, r = e
                            } finally {
                                try {
                                    t || null == a.return || a.return()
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

            function t2(e, t, n) {
                var r = new t1;
                return r.writeVarint(tk(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function t3(e) {
                var t = new t1,
                    n = !0,
                    r = !1,
                    i = void 0;
                try {
                    for (var a, o = Object.entries(e)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) ! function() {
                        var e = R(a.value, 2),
                            n = e[0],
                            r = e[1];
                        if ("string" == typeof r) {
                            var i = t2(n, tk(2, 2), function(e) {
                                e.writeString(r)
                            });
                            t.writeVarint(tI), t.writeBytes(i)
                        } else if ("boolean" == typeof r) {
                            var o = t2(n, tk(2, 0), function(e) {
                                e.writeVarint(+!!r)
                            });
                            t.writeVarint(tM), t.writeBytes(o)
                        } else if ((void 0 === r ? "undefined" : (0, z._)(r)) === "bigint") {
                            var s = t2(n, tk(2, 0), function(e) {
                                e.writeVarint(r)
                            });
                            t.writeVarint(tC), t.writeBytes(s)
                        } else if ("number" == typeof r)
                            if (Number.isFinite(r))
                                if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                    var l = t2(n, tk(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(tT), t.writeBytes(l)
                                } else if (Number.isInteger(r)) {
                            var u = t2(n, tk(2, 0), function(e) {
                                e.writeVarint(BigInt(r))
                            });
                            t.writeVarint(tC), t.writeBytes(u)
                        } else {
                            var c = t2(n, tk(2, 1), function(e) {
                                e.writeDouble(r)
                            });
                            t.writeVarint(tA), t.writeBytes(c)
                        } else {
                            var d = t2(n, tk(2, 2), function(e) {
                                e.writeString(String(r))
                            });
                            t.writeVarint(tI), t.writeBytes(d)
                        }
                    }()
                } catch (e) {
                    r = !0, i = e
                } finally {
                    try {
                        n || null == o.return || o.return()
                    } finally {
                        if (r) throw i
                    }
                }
                return t.toBytes()
            }

            function t5(e) {
                var t = new t1;
                if (t.writeVarint(tB), t.writeString(e.name), t.writeVarint(t_), t.writeDouble(e.value), t.writeVarint(tP), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = t3(e.attributes);
                    t.writeVarint(tH), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function t4(e) {
                var t = new t1;
                if (t.writeVarint(tL), t.writeString(e.name), t.writeVarint(tR), t.writeDouble(e.sum), t.writeVarint(tj), t.writeVarint(e.count), e.countsInBuckets.length > 0) {
                    var n = new t1,
                        r = !0,
                        i = !1,
                        a = void 0;
                    try {
                        for (var o, s = e.countsInBuckets[Symbol.iterator](); !(r = (o = s.next()).done); r = !0) {
                            var l = o.value;
                            n.writeVarint(l)
                        }
                    } catch (e) {
                        i = !0, a = e
                    } finally {
                        try {
                            r || null == s.return || s.return()
                        } finally {
                            if (i) throw a
                        }
                    }
                    var u = n.toBytes();
                    t.writeVarint(tO), t.writeBytes(u)
                }
                if (e.bucketIndices.length > 0) {
                    var c = new t1,
                        d = !0,
                        h = !1,
                        f = void 0;
                    try {
                        for (var m, p = e.bucketIndices[Symbol.iterator](); !(d = (m = p.next()).done); d = !0) {
                            var v = m.value;
                            c.writeVarint(v)
                        }
                    } catch (e) {
                        h = !0, f = e
                    } finally {
                        try {
                            d || null == p.return || p.return()
                        } finally {
                            if (h) throw f
                        }
                    }
                    var g = c.toBytes();
                    t.writeVarint(tD), t.writeBytes(g)
                }
                if (t.writeVarint(tF), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var b = t3(e.attributes);
                    t.writeVarint(tU), t.writeBytes(b)
                }
                return t.toBytes()
            }

            function t6(e, t, n) {
                var r = new t1;
                r.writeVarint(tz), r.writeVarint(n);
                var i = !0,
                    a = !1,
                    o = void 0;
                try {
                    for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                        var u = s.value;
                        r.writeVarint(tV), r.writeBytes(u)
                    }
                } catch (e) {
                    a = !0, o = e
                } finally {
                    try {
                        i || null == l.return || l.return()
                    } finally {
                        if (a) throw o
                    }
                }
                var c = !0,
                    d = !1,
                    h = void 0;
                try {
                    for (var f, m = t[Symbol.iterator](); !(c = (f = m.next()).done); c = !0) {
                        var p = f.value;
                        r.writeVarint(tG), r.writeBytes(p)
                    }
                } catch (e) {
                    d = !0, h = e
                } finally {
                    try {
                        c || null == m.return || m.return()
                    } finally {
                        if (d) throw h
                    }
                }
                return r.toBytes()
            }

            function t8(e, t, n, r, i) {
                var a = new t1;
                a.writeVarint(tK), a.writeVarint(r), a.writeVarint(tX), a.writeString(i), a.writeVarint(tz), a.writeVarint(n);
                var o = !0,
                    s = !1,
                    l = void 0;
                try {
                    for (var u, c = e[Symbol.iterator](); !(o = (u = c.next()).done); o = !0) {
                        var d = u.value;
                        a.writeVarint(tV), a.writeBytes(d)
                    }
                } catch (e) {
                    s = !0, l = e
                } finally {
                    try {
                        o || null == c.return || c.return()
                    } finally {
                        if (s) throw l
                    }
                }
                var h = !0,
                    f = !1,
                    m = void 0;
                try {
                    for (var p, v = t[Symbol.iterator](); !(h = (p = v.next()).done); h = !0) {
                        var g = p.value;
                        a.writeVarint(tG), a.writeBytes(g)
                    }
                } catch (e) {
                    f = !0, m = e
                } finally {
                    try {
                        h || null == v.return || v.return()
                    } finally {
                        if (f) throw m
                    }
                }
                return a.toBytes()
            }

            function t7(e) {
                var t = new t1;
                t.writeVarint(tW), t.writeString(t$), t.writeVarint(tZ), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new t1;
                return r.writeVarint(tY), r.writeBytes(n), r.toBytes()
            }

            function t9(e) {
                var t = new t1;
                t.writeVarint(tq), t.writeString(t$);
                var n = !0,
                    r = !1,
                    i = void 0;
                try {
                    for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                        var s = a.value;
                        t.writeVarint(tJ), t.writeBytes(s)
                    }
                } catch (e) {
                    r = !0, i = e
                } finally {
                    try {
                        n || null == o.return || o.return()
                    } finally {
                        if (r) throw i
                    }
                }
                var l = t.toBytes(),
                    u = new t1;
                return u.writeVarint(tQ), u.writeBytes(l), u.toBytes()
            }
            var ne = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function nt(e) {
                return ne.test(e)
            }

            function nn() {
                return "function" == typeof BigInt
            }
            var nr = [],
                ni = !1,
                na = !1;

            function no(e, t, n) {
                try {
                    ! function(e, t) {
                        var n = e.map(function(e) {
                                return {
                                    name: e.name,
                                    value: e.value,
                                    timestampMs: e.timestampMs,
                                    attributes: e.attributes
                                }
                            }),
                            r = BigInt(Date.now());
                        !0 === t || na || "u" > typeof document && "hidden" === document.visibilityState ? tS("/v1/events/single", t7(t6(n.map(t5), [], r)).buffer) : tN("/v1/events/single", t7(t6(n.map(t5), [], r)))
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function ns() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, i = nr[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                        var a = r.value,
                            o = a.items,
                            s = a.onFlushError,
                            l = o.splice(0);
                        0 !== l.length && no(l, s, !0)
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

            function nl(e, t) {
                var n, r, i, a = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
                    o = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

                function s(e, n) {
                    if (null == t ? void 0 : t.onError) try {
                        t.onError(e, n)
                    } catch (t) {
                        console.error(e, n, t)
                    } else console.error(e, n)
                }
                if (!nt(e)) return s('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                        name: e
                    }),
                    function() {};
                if (!nn()) return function() {};

                function l(t) {
                    s("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                        name: e
                    })
                }
                var u = [];
                return nr.push({
                        items: u,
                        onFlushError: l
                    }), ni || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                        "hidden" === document.visibilityState && ns()
                    }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                        na = !0, ns()
                    }), ni = !0),
                    function(t, n, r) {
                        var c = "".concat(e, "_").concat(t);
                        if (! function(e, t) {
                                if (!nt(e)) return !1;
                                if (t) {
                                    var n = !0,
                                        r = !1,
                                        i = void 0;
                                    try {
                                        for (var a, o = Object.keys(t)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                            var s = a.value;
                                            if (!nt(s)) return !1
                                        }
                                    } catch (e) {
                                        r = !0, i = e
                                    } finally {
                                        try {
                                            n || null == o.return || o.return()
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
                        var h = n && Object.keys(n).length > 0 ? n : void 0;
                        u.push({
                            name: c,
                            attributes: h,
                            value: d,
                            timestampMs: BigInt(Date.now())
                        }), u.length >= a ? (void 0 !== i && (clearTimeout(i), i = void 0), no(u.splice(0, a), l)) : void 0 === i && (i = setTimeout(function() {
                            for (i = void 0; u.length > 0;) no(u.splice(0, a), l)
                        }, o))
                    }
            }
            var nu = "WwwCommon",
                nc = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var a = G(i, Error) ? i.name || "Error" : "UnknownError",
                                o = r ? "".concat(r, "_").concat(e) : e;
                            return null == n || n(i, {
                                error_counter: o
                            }), D(B({}, t), {
                                errorType: a
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = R(n, 2);
                            t(i[0], i[1])
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = R(n, 3),
                                o = a[0],
                                s = a[1],
                                l = a[2],
                                u = i(o, D(B({}, null != s ? s : {}), {
                                    severity: "error"
                                }), l);
                            t(o, u)
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = R(n, 3),
                                o = a[0],
                                s = a[1],
                                l = a[2],
                                u = i(o, D(B({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), l);
                            t(o, u)
                        }
                    }
                }({
                    publish: nl(nu)
                });
            nc.trackCounter;
            var nd = nc.trackError;
            nc.trackCriticalError;
            var nh = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                nf = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                nm = function(e, t, n) {
                    var r;
                    "u" > typeof window && nd(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = nh()) ? r : "unknown"
                    })
                },
                np = function(e) {
                    var t, n, r, i, a, o, s, l, u, c, d, h, f, m = (t = to(e), n = {
                        "!": e$().messages
                    }, r = t ? "!.".concat(t) : "!", a = (i = e$()).cache, o = i.formats, s = i.formatters, l = i.getMessageFallback, u = i.locale, c = i.onError, d = i.timeZone, h = n["!"], f = "!" === r ? void 0 : r.slice(2), d || e0 || !e1 || (e0 = !0, c(new es(el.ENVIRONMENT_FALLBACK, void 0))), (0, j.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? eq(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new es(el.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: a,
                                formatters: s,
                                getMessageFallback: l,
                                messages: h,
                                namespace: f,
                                onError: c,
                                formats: o,
                                locale: u,
                                timeZone: d
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    a = void 0 === i ? eZ : i,
                                    o = e.locale,
                                    s = e.messagesOrError,
                                    l = e.namespace,
                                    u = e.onError,
                                    c = e.timeZone,
                                    d = G(s, es);

                                function h(e, t, n, r) {
                                    var i = new es(t, n);
                                    return u(i), null != r ? r : a({
                                        error: i,
                                        key: e,
                                        namespace: l
                                    })
                                }

                                function f(e, i, f, m) {
                                    var p, v, g;
                                    if (d) {
                                        if (!m) return u(s), a({
                                            error: s,
                                            key: e,
                                            namespace: l
                                        });
                                        p = m
                                    } else try {
                                        p = eq(o, s, e, l)
                                    } catch (t) {
                                        if (!m) return h(e, el.MISSING_MESSAGE, t.message, m);
                                        p = m
                                    }
                                    try {
                                        var b, y = eW(l, e);
                                        return eX(y, p, i ? (b = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, j.isValidElement)(i) ? (0, j.cloneElement)(i, {
                                                    key: e + n++
                                                }) : i
                                            } : r, b[e] = t
                                        }), b) : i, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: f,
                                            locale: o,
                                            timeZone: c
                                        })
                                    } catch (t) {
                                        return G(t, es) ? (v = t.code, g = t.originalMessage) : (v = el.FORMATTING_ERROR, g = t.message), h(e, v, g, m)
                                    }
                                }

                                function m(e, t, n, r) {
                                    var i = f(e, t, n, r);
                                    return "string" != typeof i ? h(e, el.INVALID_MESSAGE, void 0) : i
                                }
                                return m.rich = f, m.markup = function(e, t, n, r) {
                                    return f(e, t, n, r)
                                }, m.raw = function(e) {
                                    if (d) return u(s), a({
                                        error: s,
                                        key: e,
                                        namespace: l
                                    });
                                    try {
                                        return eq(o, s, e, l)
                                    } catch (t) {
                                        return h(e, el.MISSING_MESSAGE, t.message)
                                    }
                                }, m.has = function(e) {
                                    if (d) return !1;
                                    try {
                                        return eq(o, s, e, l), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, m
                            }(D(B({}, e), {
                                messagesOrError: t
                            }))
                    }, [a, s, l, h, f, c, o, u, d]));
                    return (0, j.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = to(t);
                            return void 0 === r || m.has(i) ? m(i, n) : (nm("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return m.rich(to(e), t)
                            },
                            has: function(e) {
                                return nf(e) && m.has(to(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!nf(t)) return nm("TranslationKeyNotFound", e, String(t)), r;
                                var i = to(t),
                                    a = m.has(i);
                                return a || nm("TranslationKeyNotFound", e, i), a ? m(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!nf(t)) return nm("TranslationKeyNotFound", e, String(t)), null;
                                var i = to(t);
                                if (!m.has(i)) return nm("TranslationKeyNotFound", e, i), null;
                                var a = tp(function(e) {
                                    return m(i, e)
                                }, n, r);
                                return null == a && nm("TranslationMalformed", e, i), a
                            }
                        })
                    }, [m, e])
                },
                nv = window.RobloxThumbnails;

            function ng() {
                for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                    var n, r, i = "";
                    if ("string" == typeof t || "number" == typeof t) i += t;
                    else if ("object" == (void 0 === t ? "undefined" : (0, z._)(t)))
                        if (Array.isArray(t)) {
                            var a = t.length;
                            for (n = 0; n < a; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                        } else
                            for (r in t) t[r] && (i && (i += " "), i += r);
                    return i
                }(e)) && (r && (r += " "), r += t);
                return r
            }
            var nb = {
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
                ny = O().forwardRef(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.className,
                        o = r.size,
                        s = void 0 === o ? "Large" : o,
                        l = r.variant,
                        u = r.value,
                        c = r.showValue,
                        d = void 0 !== c && c,
                        h = r.ariaLabel,
                        f = ed(r, ["className", "size", "variant", "value", "showValue", "ariaLabel"]),
                        m = R(i, 1)[0],
                        p = nb[s],
                        v = p.dimension,
                        g = p.strokeWidth,
                        b = p.textClass,
                        y = p.valueContainerSize,
                        w = (v - g) / 2,
                        x = 2 * Math.PI * w,
                        E = v / 2,
                        S = Math.min(100, Math.max(0, void 0 === u ? 0 : u)),
                        N = d && void 0 !== y ? y : v,
                        k = "Determinate" === (void 0 === l ? "Determinate" : l);
                    return O().createElement("div", B({
                        ref: m,
                        className: ng("foundation-web-progress-circle inline-flex items-center justify-center", a),
                        role: "progressbar",
                        "aria-label": h,
                        "aria-valuemin": k ? 0 : void 0,
                        "aria-valuemax": k ? 100 : void 0,
                        "aria-valuenow": k ? S : void 0,
                        style: {
                            width: N,
                            height: N
                        }
                    }, f), O().createElement("svg", {
                        width: v,
                        height: v,
                        viewBox: "0 0 ".concat(v, " ").concat(v),
                        className: "relative"
                    }, O().createElement("circle", {
                        cx: E,
                        cy: E,
                        r: w,
                        fill: "none",
                        strokeWidth: g,
                        style: {
                            stroke: "var(--color-shift-200)"
                        }
                    }), O().createElement("circle", {
                        cx: E,
                        cy: E,
                        r: w,
                        fill: "none",
                        strokeWidth: g,
                        strokeDasharray: k ? x : "".concat(.75 * x, " ").concat(.25 * x),
                        strokeDashoffset: k ? x * (1 - S / 100) : 0,
                        strokeLinecap: "round",
                        className: ng(!k && "foundation-web-progress-circle-indeterminate"),
                        style: k ? {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transform: "rotate(-90deg)",
                            transformOrigin: "50% 50%",
                            transition: "stroke-dashoffset 0.3s ease-out"
                        } : {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transformOrigin: "50% 50%"
                        }
                    })), k && d && "Large" === s && O().createElement("div", {
                        className: ng("absolute content-emphasis flex items-center justify-center", b),
                        "aria-hidden": "true"
                    }, O().createElement("span", null, Math.round(S)), O().createElement("span", null, "%")))
                });
            ny.displayName = "ProgressCircle";
            var nw = window.Roblox["core-scripts"].meta.device,
                nx = "inbox",
                nE = "sent",
                nS = "notifications",
                nN = "archive",
                nk = "list",
                nT = "detail",
                nC = "Roblox",
                nI = "Roblox.Messages.CountChanged",
                nM = window.Roblox["core-scripts"].eventStream,
                nA = window.Roblox["core-scripts"].intl.intl,
                nB = n.n(nA),
                n_ = window.Roblox["core-scripts"].endpoints,
                nP = window.Roblox["core-scripts"].format.string,
                nH = /(https?:\/\/)/,
                nL = /(https?:\/\/)?(?:www\.)?([a-z0-9-]{2,}\.)*(((m|de|www|web|api|blog|wiki|corp|events|polls|bloxcon|developer|devforum|forum|status|create)\.roblox\.com|robloxlabs\.com)|(www\.shoproblox\.com)|(roblox\.status\.io)|(rblx\.co)|help\.roblox\.com(?![A-Za-z0-9/.]*\/attachments\/))(?!\/[A-Za-z0-9-+&@#/=~_|!:,.;]*%)((\/[A-Za-z0-9-+&@#/%?=~_|!:,.;]*)|(?=\s|\b))/gm,
                nR = [".roblox.com", ".robloxlabs.com"],
                nj = function(e) {
                    var t, n = null == (t = /^https?:\/\/([^/?#]*)/.exec(e)) ? void 0 : t[1];
                    return null == n || nR.some(function(e) {
                        return n.endsWith(e)
                    })
                },
                nO = function(e, t, n) {
                    var r = e.replace(/&amp;/g, "&"),
                        i = r.replace(/\.+$/g, "");
                    return nH.test(i) || (i = "https://".concat(i)), i = i.replace("http://", "https://"), {
                        offset: t,
                        length: e.length,
                        text: r,
                        href: i,
                        target: n ? void 0 : "_blank",
                        rel: nj(i) ? "noopener" : "noopener noreferrer"
                    }
                },
                nD = function(e, t) {
                    var n = "",
                        r = 0,
                        i = !0,
                        a = !1,
                        o = void 0;
                    try {
                        for (var s, l = Array.from(e.matchAll(nL), function(e) {
                                return nO(e[0], e.index, t)
                            })[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                            var u = s.value,
                                c = null == u.target ? "" : ' target="'.concat(u.target, '"');
                            n += "".concat(e.slice(r, u.offset), '<a class="').concat("text-link", '" href="').concat(u.href.replace(/&/g, "&amp;").replace(/"/g, "&quot;").replace(/\u00a0/g, "&nbsp;"), '"').concat(c, ' rel="').concat(u.rel, '">').concat(u.text.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/\u00a0/g, "&nbsp;"), "</a>"), r = u.offset + u.length
                        }
                    } catch (e) {
                        a = !0, o = e
                    } finally {
                        try {
                            i || null == l.return || l.return()
                        } finally {
                            if (a) throw o
                        }
                    }
                    return n + e.slice(r)
                },
                nF = new(nB())().getDateTimeFormatter(),
                nU = function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return t.find(function(e) {
                        return null != e
                    })
                },
                nz = function(e) {
                    var t, n, r, i = null != (t = nU(null == e ? void 0 : e.id, null == e ? void 0 : e.UserId, 1)) ? t : 1,
                        a = null != (n = nU(null == e ? void 0 : e.name, null == e ? void 0 : e.UserName, nC)) ? n : nC,
                        o = null != (r = nU(null == e ? void 0 : e.displayName, null == e ? void 0 : e.DisplayName, a)) ? r : a;
                    return {
                        id: i,
                        name: (0, nP.escapeHtml)(a),
                        displayName: o,
                        hasVerifiedBadge: !!nU(null == e ? void 0 : e.hasVerifiedBadge, null == e ? void 0 : e.HasVerifiedBadge, !1),
                        profileLink: (0, n_.getAbsoluteUrl)("/users/".concat(i, "/profile"))
                    }
                },
                nV = function(e) {
                    var t = (0, n_.getAbsoluteUrl)("/my/messages/");
                    return (0, n_.getAbsoluteUrl)("/AbuseReport/message?ID=".concat(e, "&RedirectUrl=").concat(t))
                },
                nG = function(e) {
                    var t, n, r, i, a = null != (t = nU(e.id, e.Id, 0)) ? t : 0;
                    return {
                        id: a,
                        sender: nz(nU(e.sender, e.Sender)),
                        recipient: nz(nU(e.recipient, e.Recipient)),
                        subject: null != (n = nU(e.subject, e.Subject, "")) ? n : "",
                        body: null != (r = nU(e.body, e.Body, "")) ? r : "",
                        created: null != (i = nU(e.created, e.Created, "")) ? i : "",
                        updated: nU(e.updated, e.Updated),
                        isRead: !!nU(e.isRead, e.IsRead, !1),
                        isSystemMessage: !!nU(e.isSystemMessage, e.IsSystemMessage, !1),
                        isReportAbuseDisplayed: !!nU(e.isReportAbuseDisplayed, e.IsReportAbuseDisplayed, !1),
                        abuseReportUrl: nV(a)
                    }
                },
                nK = function(e) {
                    var t, n;
                    return {
                        pageNumber: null != (t = nU(e.pageNumber, e.PageNumber, 0)) ? t : 0,
                        pageToken: null != (n = nU(e.pageToken, e.PageToken, "")) ? n : ""
                    }
                },
                nX = function(e) {
                    var t, n, r = nU(e.pageWindow, e.PageWindow);
                    return Array.isArray(r) && 0 !== r.length ? {
                        pageNumber: null != (n = nU(e.pageNumber, e.PageNumber, 1)) ? n : 1,
                        pageWindow: r.map(nK).filter(function(e) {
                            return e.pageNumber > 0 && e.pageToken.length > 0
                        }),
                        firstPageToken: null != (t = nU(e.firstPageToken, e.FirstPageToken)) && t.length > 0 ? t : null,
                        hasMore: !!nU(e.hasMore, e.HasMore, !1)
                    } : null
                },
                nW = function(e) {
                    var t, n, r, i, a = null != (t = nU(e.collection, e.Collection, [])) ? t : [];
                    return {
                        pageNumber: null != (n = nU(e.pageNumber, e.PageNumber, 0)) ? n : 0,
                        totalPages: null != (r = nU(e.totalPages, e.TotalPages, 1)) ? r : 1,
                        totalCollectionSize: null != (i = nU(e.totalCollectionSize, e.TotalCollectionSize, a.length)) ? i : a.length,
                        collection: a.map(nG),
                        cursorPagination: nX(e)
                    }
                },
                nZ = function(e) {
                    var t = document.createElement("div");
                    return t.innerHTML = e, t.textContent || t.innerText || ""
                },
                nY = function(e) {
                    var t, n, r, i;
                    return (r = e, i = null != (t = null == (n = (0, nw.getDeviceMeta)()) ? void 0 : n.isPhone) && t, nD(r.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;"), i)).replace(/\n/g, "<br />")
                },
                nq = function(e) {
                    var t = new Date(e);
                    if (Number.isNaN(t.getTime())) return "";
                    var n = t.getFullYear() === new Date().getFullYear() ? nF.getCustomDateTime(t, {
                        month: "short",
                        day: "numeric"
                    }) : nF.getShortDate(t);
                    return "".concat(n, " | ").concat(nF.getCustomDateTime(t, {
                        hour: "numeric",
                        minute: "numeric"
                    }))
                },
                nJ = function(e) {
                    var t = new Date(e);
                    return Number.isNaN(t.getTime()) ? "" : nF.getFullDate(t)
                },
                nQ = function(e) {
                    document.dispatchEvent(new Event(e))
                },
                n$ = window.Roblox["core-scripts"].meta.user,
                n0 = window.Roblox["core-lib"].http.index,
                n1 = function(e) {
                    return G(e, n0.HttpError) ? e.response.status : null != e && (void 0 === e ? "undefined" : (0, z._)(e)) === "object" && "status" in e && "number" == typeof e.status ? e.status : void 0
                },
                n2 = function(e) {
                    if (null == e) return "network";
                    var t, n = G(e, Error) ? e.cause : void 0,
                        r = null != (t = n1(e)) ? t : n1(n);
                    return null != r ? String(r) : G(e, n0.AbortError) || G(n, n0.AbortError) ? "aborted" : G(e, n0.UnknownFetchError) || G(n, n0.UnknownFetchError) ? "network" : "unknown"
                },
                n3 = window.Roblox["core-scripts"].http.http,
                n5 = window.Roblox["core-scripts"].guac,
                n4 = window.Roblox["core-lib"].url.index,
                n6 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                    return e.getOrThrow().then(function(e) {
                        return t && null == e ? {} : e
                    }, function(e) {
                        throw G(e, n0.HttpError) ? Error("Request failed with status code ".concat(e.response.status), {
                            cause: e
                        }) : G(e, Error) ? e : Error(String(e), {
                            cause: e
                        })
                    })
                },
                n8 = function(e) {
                    return B({}, e.withCredentials ? {
                        credentials: "include"
                    } : {}, e.retryable ? {
                        retry: n0.defaultBrowserRetryDelay
                    } : {}, e.noCache ? {
                        headers: {
                            "Cache-Control": "no-cache, no-store, must-revalidate",
                            Pragma: "no-cache"
                        }
                    } : {})
                },
                n7 = function(e, t) {
                    var n = n4.Url.parse(e).getOrThrow();
                    if (!t) return n;
                    var r = Object.fromEntries(Object.entries(t).filter(function(e) {
                        return null != R(e, 2)[1]
                    }).map(function(e) {
                        var t = R(e, 2);
                        return [t[0], String(t[1])]
                    }));
                    return n.withSearchParams(r)
                },
                n9 = "true" === n(773).env.NEXT_PUBLIC_IS_NEXTJS ? {
                    get: function(e, t) {
                        return n6(n0.getUntyped(n7(e.url, t), n8(e)))
                    },
                    post: function(e, t) {
                        return n6(n0.postUntyped(n7(e.url), null != t ? t : {}, n8(e)), !0)
                    },
                    getGuacBundle: function(e) {
                        var t = n4.Url.parse(tw().apiGatewayUrl).getOrThrow().withPath("/guac-v2/v1/bundles/".concat(e)).withSearchParams({
                            version: "1"
                        });
                        return n6(n0.getUntyped(t, {
                            credentials: "include"
                        }))
                    }
                } : {
                    get: function(e, t) {
                        return n3.get(e, t).then(function(e) {
                            return e.data
                        })
                    },
                    post: function(e, t) {
                        return n3.post(e, t).then(function(e) {
                            return e.data
                        })
                    },
                    getGuacBundle: function(e) {
                        var t = new URLSearchParams;
                        return t.append("version", "1"), (0, n5.callBehaviour)(e, t)
                    }
                },
                re = function(e) {
                    return "".concat(tw().privateMessagesApi).concat(e)
                },
                rt = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                    return {
                        url: e,
                        noCache: t,
                        retryable: t,
                        withCredentials: !0
                    }
                },
                rn = function() {
                    return n9.getGuacBundle("private-messages-ui")
                },
                rr = new Map,
                ri = function(e) {
                    var t = JSON.stringify(e),
                        n = rr.get(t);
                    if (n) return n;
                    var r = n9.get(rt(re("/v1/messages"), !0), e).then(nW).finally(function() {
                        rr.get(t) === r && rr.delete(t)
                    });
                    return rr.set(t, r), r
                },
                ra = function() {
                    rr.clear()
                },
                ro = function(e, t) {
                    return n9.post(rt(re(t ? "/v1/messages/mark-read" : "/v1/messages/mark-unread")), {
                        messageIds: e
                    }).finally(ra)
                },
                rs = function(e) {
                    if (e.message) return Error(e.message);
                    var t, n, r = null == (n = e.errors) || null == (t = n[0]) ? void 0 : t.message;
                    return Error(null != r ? r : "Unknown error")
                },
                rl = function(e) {
                    var t = e.subject,
                        n = e.body,
                        r = e.recipientId,
                        i = e.replyMessageId,
                        a = e.includePreviousMessage;
                    return tg(function() {
                        var e, o;
                        return tb(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    return [4, n9.post(rt(re("/v1/messages/send")), {
                                        userId: null != (e = (0, n$.userId)()) ? e : 0,
                                        subject: t,
                                        body: n,
                                        recipientId: r,
                                        replyMessageId: i,
                                        includePreviousMessage: a
                                    })];
                                case 1:
                                    if (!1 === (o = s.sent()).success) throw rs(o);
                                    return [2, o]
                            }
                        })
                    })()
                },
                ru = [nx, nE, nS, nN],
                rc = function(e) {
                    var t = Array.isArray(e) ? e[0] : e;
                    if (null == t || "" === t || "string" != typeof t && "number" != typeof t) return null;
                    var n = Number.parseInt(String(t), 10);
                    return Number.isNaN(n) ? null : n
                },
                rd = function() {
                    var e, t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "u" < typeof window ? "" : window.location.hash,
                        n = R((t.startsWith("#!") ? t.slice(2) : t.replace(/^#/, "")).split("?"), 2),
                        r = n[0],
                        i = n[1],
                        a = (void 0 === r ? "/inbox" : r).replace(/^\//, ""),
                        o = n4.UrlSearchParams.parse(void 0 === i ? "" : i),
                        s = null != (e = rc(o.get("page"))) ? e : 1,
                        l = o.get("pageToken"),
                        u = "string" == typeof l && l.length > 0 ? l : null;
                    return {
                        tab: ru.includes(a) ? a : nx,
                        page: s > 0 ? s : 1,
                        pageToken: u,
                        messageIdx: rc(o.get("messageIdx")),
                        conversationId: rc(o.get("conversationId"))
                    }
                },
                rh = function(e) {
                    var t = n4.UrlSearchParams.new(B({}, e.page > 1 ? {
                        page: String(e.page)
                    } : {}, null != e.pageToken && e.pageToken.length > 0 ? {
                        pageToken: e.pageToken
                    } : {}, null != e.messageIdx ? {
                        messageIdx: String(e.messageIdx)
                    } : {}, null != e.conversationId ? {
                        conversationId: String(e.conversationId)
                    } : {})).toString();
                    return "#!/".concat(e.tab).concat(t ? "?".concat(t) : "")
                },
                rf = function() {
                    var e = R((0, j.useState)(function() {
                            return rd()
                        }), 2),
                        t = e[0],
                        n = e[1];
                    return (0, j.useEffect)(function() {
                        var e = function() {
                            n(rd())
                        };
                        return window.addEventListener("hashchange", e),
                            function() {
                                window.removeEventListener("hashchange", e)
                            }
                    }, []), {
                        route: t,
                        setRoute: (0, j.useCallback)(function(e) {
                            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                                r = t.replace,
                                i = rh(e);
                            if (window.location.hash === i) return void n(e);
                            if (void 0 !== r && r) {
                                window.history.replaceState(window.history.state, "", i), n(e);
                                return
                            }
                            window.location.hash = i
                        }, [])
                    }
                },
                rm = {
                    rules: function() {
                        return rn().catch(function(e) {
                            var t = n2(e);
                            if ("429" !== t && "network" !== t) throw e;
                            return new Promise(function(e) {
                                setTimeout(e, 2e3)
                            }).then(rn)
                        })
                    },
                    announcementsMetadata: function() {
                        return n9.get(rt(re("/v1/announcements/metadata"), !0))
                    }
                },
                rp = function(e) {
                    var t;
                    return "".concat(e.tab, "|").concat(null != (t = e.pageToken) ? t : "")
                },
                rv = {},
                rg = function() {
                    return performance.now() - 0 <= 1e4
                },
                rb = function(e) {
                    var t = rg() ? rv[e] : void 0;
                    return rv = D(B({}, rv), A({}, e, void 0)), null != t ? t : rm[e]()
                },
                ry = function(e) {
                    var t, n = void 0 !== S && S.key === rp(e) && rg() ? S.request : void 0;
                    return S = void 0, n ? {
                        page: n,
                        prefetched: !0
                    } : {
                        page: ri(B({
                            pageSize: 20,
                            messageTab: e.tab,
                            useCursor: !0
                        }, (t = e.pageToken) ? {
                            pageToken: t
                        } : {})),
                        prefetched: !1
                    }
                },
                rw = function() {
                    S = void 0
                },
                rx = globalThis.window,
                rE = void 0 === rx ? void 0 : rx,
                rS = [],
                rN = !1,
                rk = !1;

            function rT() {
                var e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0],
                    t = !0,
                    n = !1,
                    r = void 0;
                try {
                    for (var i, a = rS[Symbol.iterator](); !(t = (i = a.next()).done); t = !0)(0, i.value)(e)
                } catch (e) {
                    n = !0, r = e
                } finally {
                    try {
                        t || null == a.return || a.return()
                    } finally {
                        if (n) throw r
                    }
                }
            }
            var rC = n(773),
                rI = "PrivateMessage",
                rM = "true" === rC.env.NEXT_PUBLIC_IS_NEXTJS ? "nextjs" : "dotnet",
                rA = nl(rI),
                rB = function() {
                    var e, t = null == (e = (0, nw.getDeviceMeta)()) ? void 0 : e.appType.trim();
                    return null == t || "" === t ? "unknown" : t
                },
                r_ = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var a = G(i, Error) ? i.name || "Error" : "UnknownError",
                                o = r ? "".concat(r, "_").concat(e) : e;
                            return null == n || n(i, {
                                error_counter: o
                            }), D(B({}, t), {
                                errorType: a
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = R(n, 2);
                            t(i[0], i[1])
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = R(n, 3),
                                o = a[0],
                                s = a[1],
                                l = a[2],
                                u = i(o, D(B({}, null != s ? s : {}), {
                                    severity: "error"
                                }), l);
                            t(o, u)
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = R(n, 3),
                                o = a[0],
                                s = a[1],
                                l = a[2],
                                u = i(o, D(B({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), l);
                            t(o, u)
                        }
                    }
                }({
                    publish: function(e, t) {
                        rA(e, D(B({}, t), {
                            host: rM,
                            appType: rB()
                        }))
                    },
                    featureName: rI
                }),
                rP = r_.trackCounter,
                rH = r_.trackError,
                rL = r_.trackCriticalError,
                rR = function(e, t) {
                    var n, r, i = null != (n = t.flushIntervalMs) ? n : 5e3;

                    function a(e, n) {
                        if (t.onError) try {
                            t.onError(e, n)
                        } catch (t) {
                            console.error(e, n, t)
                        } else console.error(e, n)
                    }
                    if (!nt(e)) return a('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                            name: e
                        }),
                        function() {};
                    if (!nn()) return function() {};
                    var o = new Map;

                    function s() {
                        var t = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                        if (0 !== o.size) try {
                            ! function(e) {
                                var t = o;
                                o = new Map;
                                var n = BigInt(Date.now()),
                                    r = Array.from(t.values(), function(e) {
                                        var t = function(e) {
                                                var t = [],
                                                    n = [],
                                                    r = !0,
                                                    i = !1,
                                                    a = void 0;
                                                try {
                                                    for (var o, s = e[Symbol.iterator](); !(r = (o = s.next()).done); r = !0) {
                                                        var l = R(o.value, 2),
                                                            u = l[0],
                                                            c = l[1];
                                                        c > 0 && (t.push(u), n.push(BigInt(c)))
                                                    }
                                                } catch (e) {
                                                    i = !0, a = e
                                                } finally {
                                                    try {
                                                        r || null == s.return || s.return()
                                                    } finally {
                                                        if (i) throw a
                                                    }
                                                }
                                                return {
                                                    bucketIndices: t,
                                                    countsInBuckets: n
                                                }
                                            }(e.bucketCounts),
                                            r = t.bucketIndices,
                                            i = t.countsInBuckets;
                                        return {
                                            name: e.name,
                                            sum: e.sum,
                                            count: BigInt(e.count),
                                            bucketIndices: r,
                                            countsInBuckets: i,
                                            timestampMs: n,
                                            attributes: e.attributes
                                        }
                                    }),
                                    i = BigInt(1),
                                    a = "u" > typeof crypto && "function" == typeof crypto.randomUUID ? crypto.randomUUID() : "web-telemetry-".concat(Date.now(), "-").concat(Math.random().toString(16).slice(2));
                                e || rk || "u" > typeof document && "hidden" === document.visibilityState ? tS("/v1/events/optimized", t9([t8([], r.map(t4), n, i, a)]).buffer) : tN("/v1/events/optimized", t9([t8([], r.map(t4), n, i, a)]))
                            }(t)
                        } catch (t) {
                            a("@rbx/web-telemetry: failed to send histograms: ".concat(String(t)), {
                                name: e
                            })
                        }
                    }
                    return rS.push(s), rN || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                            "hidden" === document.visibilityState && rT()
                        }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                            rk = !0, rT()
                        }), rN = !0),
                        function(t, n, l) {
                            var u, c = "".concat(e, "_").concat(t);
                            if (! function(e, t) {
                                    if (!nt(e)) return !1;
                                    if (t) {
                                        var n = !0,
                                            r = !1,
                                            i = void 0;
                                        try {
                                            for (var a, o = Object.keys(t)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                                var s = a.value;
                                                if (!nt(s)) return !1
                                            }
                                        } catch (e) {
                                            r = !0, i = e
                                        } finally {
                                            try {
                                                n || null == o.return || o.return()
                                            } finally {
                                                if (r) throw i
                                            }
                                        }
                                    }
                                    return !0
                                }(c, n)) return void a("@rbx/web-telemetry: invalid event name or attribute key", {
                                name: t
                            });
                            var d = null != l ? l : 0;
                            if (!Number.isFinite(d)) return void a("@rbx/web-telemetry: value must be a finite number", {
                                name: t
                            });
                            var h = n && Object.keys(n).length > 0 ? n : void 0,
                                f = function(e, t) {
                                    if (!t || 0 === Object.keys(t).length) return e;
                                    var n = Object.keys(t).sort().map(function(e) {
                                        return "".concat(e, "=").concat(t[e])
                                    }).join("&");
                                    return "".concat(e, "|").concat(n)
                                }(c, h),
                                m = o.get(f);
                            m || (m = {
                                name: c,
                                attributes: h,
                                sum: 0,
                                count: 0,
                                bucketCounts: new Map
                            }, o.set(f, m)), m.sum += d, m.count += 1;
                            var p = function(e) {
                                if (e <= 0) return -1;
                                if (e < 1e-4) return 1;
                                if (e > 1e11) return 272;
                                var t = Math.log10(e),
                                    n = Math.floor((t - -4) * 18);
                                return 1e-9 > Math.abs((t - -4) * 18 - n) && n > 0 && (n -= 1), n + 2
                            }(d);
                            m.bucketCounts.set(p, (null != (u = m.bucketCounts.get(p)) ? u : 0) + 1),
                                function e() {
                                    void 0 === r && (r = setTimeout(function() {
                                        r = void 0, s(), o.size > 0 && e()
                                    }, i))
                                }()
                        }
                }(rI, {}),
                rj = function() {
                    var e = R(performance.getEntriesByType("navigation"), 1)[0];
                    return void 0 !== e && new URL(e.name).pathname === (null == rE ? void 0 : rE.location.pathname)
                },
                rO = !1,
                rD = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2];
                    !rO && rj() && (rO = !0, t && rR("ListLoadedMs", {
                        host: rM,
                        tab: e,
                        appType: rB(),
                        prefetched: String(n)
                    }, performance.now()))
                },
                rF = {
                    replyContent: "",
                    includePreviousMessage: !0,
                    isSending: !1
                },
                rU = function(e) {
                    return e && !e.isSystemMessage ? D(B({}, e), {
                        body: nY(e.body)
                    }) : e
                },
                rz = function(e, t) {
                    if (e && (void 0 === e ? "undefined" : (0, z._)(e)) === "object") {
                        if ("string" == typeof e.message) return e.message;
                        if (Array.isArray(e.errors)) {
                            var n = e.errors[0];
                            if (n && (void 0 === n ? "undefined" : (0, z._)(n)) === "object" && "message" in n) return String(n.message)
                        }
                    }
                    return t
                },
                rV = function(e, t) {
                    var n;
                    return (null == e ? void 0 : e.cursorPagination) ? B({
                        kind: "cursor"
                    }, e.cursorPagination) : {
                        kind: "offset",
                        currentPage: e ? e.pageNumber + 1 : t,
                        totalPages: null != (n = null == e ? void 0 : e.totalPages) ? n : 1
                    }
                },
                rG = function(e) {
                    return function(t) {
                        throw rH(e, {
                            statusCode: n2(t)
                        }, t), t
                    }
                },
                rK = function(e) {
                    var t = e.translate,
                        n = rf(),
                        r = n.route,
                        i = n.setRoute,
                        a = R((0, j.useState)(function() {
                            return rb("rules").catch(function(e) {
                                return rH("RulesLoadFailed", {
                                    statusCode: n2(e)
                                }, e), {}
                            })
                        }), 1)[0],
                        o = R((0, j.useState)({}), 2),
                        s = o[0],
                        l = o[1],
                        u = R((0, j.useState)(null), 2),
                        c = u[0],
                        d = u[1],
                        h = R((0, j.useState)(null), 2),
                        f = h[0],
                        m = h[1],
                        p = R((0, j.useState)(function() {
                            return new Set
                        }), 2),
                        v = p[0],
                        g = p[1],
                        b = R((0, j.useState)(nk), 2),
                        y = b[0],
                        w = b[1],
                        x = R((0, j.useState)(!0), 2),
                        E = x[0],
                        S = x[1],
                        N = R((0, j.useState)(null), 2),
                        k = N[0],
                        T = N[1],
                        C = R((0, j.useState)(null), 2),
                        I = C[0],
                        M = C[1],
                        A = R((0, j.useState)(rF), 2),
                        _ = A[0],
                        P = A[1],
                        H = R((0, j.useState)(0), 2),
                        L = H[0],
                        O = H[1],
                        F = (0, j.useRef)(!1),
                        U = (0, j.useRef)(r.tab),
                        z = (0, j.useRef)(0),
                        V = (0, j.useRef)(!1),
                        G = (0, j.useRef)(!1),
                        K = (0, j.useMemo)(function() {
                            var e = [{
                                name: nx,
                                label: t("Label.Inbox")
                            }, {
                                name: nE,
                                label: t("Label.Sent")
                            }, {
                                name: nS,
                                label: t("Label.News"),
                                count: L
                            }, {
                                name: nN,
                                label: t("Label.Archive")
                            }];
                            return s.displayNewsTab ? e : e.filter(function(e) {
                                return e.name !== nS
                            })
                        }, [L, s.displayNewsTab, t]),
                        X = (0, j.useCallback)(function() {
                            return tg(function() {
                                var e, n, a, o, s, l, u, c, h, f;
                                return tb(this, function(p) {
                                    var v, b, y, x;
                                    switch (p.label) {
                                        case 0:
                                            z.current += 1, e = z.current, n = function() {
                                                return e !== z.current
                                            }, S(!0), T(null), g(new Set), (a = null == r.conversationId && (v = r).tab !== nS && (null != v.pageToken || v.page <= 1)) || rw(), p.label = 1;
                                        case 1:
                                            if (p.trys.push([1, 8, 9, 10]), null == r.conversationId) return [3, 5];
                                            return [4, (b = r.conversationId, tg(function() {
                                                return tb(this, function(e) {
                                                    switch (e.label) {
                                                        case 0:
                                                            return [4, n9.get(rt(re("/v1/messages/".concat(b)), !0))];
                                                        case 1:
                                                            return [2, nG(e.sent())]
                                                    }
                                                })
                                            })())];
                                        case 2:
                                            if (o = p.sent(), n()) return [2];
                                            if (d(null), m(rU(o)), P(rF), w(nT), o.isRead) return [3, 4];
                                            return [4, ro([o.id], !0).then(function() {
                                                nQ(nI)
                                            }, function(e) {
                                                rH("MarkReadFailed", {
                                                    statusCode: n2(e)
                                                }, e)
                                            })];
                                        case 3:
                                            p.sent(), p.label = 4;
                                        case 4:
                                            return [3, 7];
                                        case 5:
                                            return u = (l = a ? ry(r) : {
                                                page: (y = r.tab, x = r.page - 1, y === nS ? tg(function() {
                                                    return tb(this, function(e) {
                                                        switch (e.label) {
                                                            case 0:
                                                                return [4, n9.get(rt(re("/v1/announcements"), !0))];
                                                            case 1:
                                                                return [2, nW(e.sent())]
                                                        }
                                                    })
                                                })() : ri({
                                                    pageNumber: x,
                                                    pageSize: 20,
                                                    messageTab: y
                                                })),
                                                prefetched: !1
                                            }).page, c = l.prefetched, [4, u];
                                        case 6:
                                            if (h = p.sent(), n()) return [2];
                                            G.current = c, d(h), w(null == r.messageIdx ? nk : nT), m(null == r.messageIdx ? null : rU(null != (s = h.collection[r.messageIdx]) ? s : null)), null != r.messageIdx && P(rF), nQ(nI), p.label = 7;
                                        case 7:
                                            return [3, 10];
                                        case 8:
                                            if (f = p.sent(), n()) return [2];
                                            if (null == r.conversationId && null != r.pageToken && "400" === n2(f)) return i(D(B({}, r), {
                                                page: 1,
                                                pageToken: null,
                                                messageIdx: null
                                            }), {
                                                replace: !0
                                            }), [2];
                                            return rL("LoadFailed", {
                                                host: rM,
                                                tab: r.tab,
                                                statusCode: n2(f)
                                            }, f), d(null), m(null), w(nk), T(rz(f, t("Message.UnknownError"))), [3, 10];
                                        case 9:
                                            return n() || S(!1), [7];
                                        case 10:
                                            return [2]
                                    }
                                })
                            })()
                        }, [r, i, t]),
                        W = (0, j.useRef)(X);
                    (0, j.useEffect)(function() {
                        W.current = X
                    }, [X]);
                    var Z = (0, j.useRef)(r);
                    (0, j.useEffect)(function() {
                        Z.current = r
                    }, [r]), (0, j.useEffect)(function() {
                        rP("PageView", {
                            host: rM,
                            tab: U.current
                        }), a.then(l), rb("announcementsMetadata").then(function(e) {
                            var t;
                            O(null != (t = e.numOfAnnouncements) ? t : 0)
                        }).catch(function(e) {
                            rH("NewsCountLoadFailed", {
                                statusCode: n2(e)
                            }, e), O(0)
                        })
                    }, [a]), (0, j.useEffect)(function() {
                        E || V.current || (V.current = !0, rD(r.tab, null != c && y === nk, G.current))
                    }, [E, y, c, r.tab]), (0, j.useEffect)(function() {
                        if (F.current) {
                            F.current = !1;
                            return
                        }
                        X()
                    }, [X]);
                    var Y = (0, j.useMemo)(function() {
                        return rV(c, r.page)
                    }, [c, r.page]);
                    return {
                        route: r,
                        rules: s,
                        tabs: K,
                        page: c,
                        pagination: Y,
                        selectedMessage: f,
                        selectedMessageIds: v,
                        moduleState: y,
                        loading: E,
                        error: k,
                        feedback: I,
                        sendReplyState: _,
                        openTab: function(e) {
                            rP("OpenTab", {
                                tab: e
                            }), e === nS && (0, nM.sendEventWithTarget)("newsOpenContent", "click", {
                                property: L
                            }, nM.targetTypes.WWW), m(null), g(new Set), P(rF), i({
                                tab: e,
                                page: 1,
                                pageToken: null,
                                messageIdx: null,
                                conversationId: null
                            })
                        },
                        openMessage: function(e, t) {
                            return tg(function() {
                                return tb(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            if (rP("OpenMessage"), m(rU(e)), g(new Set([e.id])), P(rF), w(nT), F.current = !0, i(D(B({}, r), {
                                                    messageIdx: t,
                                                    conversationId: null
                                                })), e.isRead) return [3, 2];
                                            return d(function(t) {
                                                return null == t ? t : D(B({}, t), {
                                                    collection: t.collection.map(function(t) {
                                                        return t.id === e.id ? D(B({}, t), {
                                                            isRead: !0
                                                        }) : t
                                                    })
                                                })
                                            }), [4, ro([e.id], !0).catch(rG("MarkReadFailed"))];
                                        case 1:
                                            n.sent(), nQ(nI), n.label = 2;
                                        case 2:
                                            return [2]
                                    }
                                })
                            })()
                        },
                        backToList: function() {
                            m(null), g(new Set), P(rF), w(nk), F.current = !0, i(D(B({}, r), {
                                messageIdx: null,
                                conversationId: null
                            }))
                        },
                        toggleMessageSelection: function(e) {
                            g(function(t) {
                                var n = new Set(t);
                                return n.has(e) ? n.delete(e) : n.add(e), n
                            })
                        },
                        toggleSelectAll: function() {
                            g(function(e) {
                                return c && e.size !== c.collection.length ? new Set(c.collection.map(function(e) {
                                    return e.id
                                })) : new Set
                            })
                        },
                        markRead: function(e) {
                            return tg(function() {
                                var t;
                                return tb(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            if (0 === (t = q(v)).length) return [2];
                                            return d(function(n) {
                                                return null == n ? n : D(B({}, n), {
                                                    collection: n.collection.map(function(n) {
                                                        return t.includes(n.id) ? D(B({}, n), {
                                                            isRead: e
                                                        }) : n
                                                    })
                                                })
                                            }), g(new Set), [4, ro(t, e).catch(rG("MarkReadFailed"))];
                                        case 1:
                                            return n.sent(), nQ(nI), [2]
                                    }
                                })
                            })()
                        },
                        markArchive: function(e) {
                            return tg(function() {
                                var t, n;
                                return tb(this, function(a) {
                                    switch (a.label) {
                                        case 0:
                                            if (0 === (t = v.size > 0 ? q(v) : f ? [f.id] : []).length) return [2];
                                            return n = y === nT, [4, n9.post(rt(re(e ? "/v1/messages/archive" : "/v1/messages/unarchive")), {
                                                messageIds: t
                                            }).finally(ra).catch(rG("ArchiveFailed"))];
                                        case 1:
                                            if (a.sent(), g(new Set), m(null), P(rF), w(nk), !n) return [3, 2];
                                            return i(D(B({}, r), {
                                                messageIdx: null,
                                                conversationId: null
                                            })), [3, 5];
                                        case 2:
                                            if (null == Z.current.messageIdx) return [3, 3];
                                            return i(D(B({}, Z.current), {
                                                messageIdx: null
                                            }), {
                                                replace: !0
                                            }), [3, 5];
                                        case 3:
                                            return [4, W.current()];
                                        case 4:
                                            a.sent(), a.label = 5;
                                        case 5:
                                            return nQ(nI), [2]
                                    }
                                })
                            })()
                        },
                        changePage: function(e) {
                            var t = e.pageNumber,
                                n = e.pageToken;
                            P(rF), i({
                                tab: r.tab,
                                page: t,
                                pageToken: n,
                                messageIdx: null,
                                conversationId: null
                            })
                        },
                        updateReplyContent: function(e) {
                            P(function(t) {
                                return D(B({}, t), {
                                    replyContent: e
                                })
                            })
                        },
                        updateIncludePreviousMessage: function(e) {
                            P(function(t) {
                                return D(B({}, t), {
                                    includePreviousMessage: e
                                })
                            })
                        },
                        sendReply: function() {
                            return tg(function() {
                                return tb(this, function(e) {
                                    switch (e.label) {
                                        case 0:
                                            if (!f || 0 === _.replyContent.length) return [2];
                                            P(function(e) {
                                                return D(B({}, e), {
                                                    isSending: !0
                                                })
                                            }), e.label = 1;
                                        case 1:
                                            return e.trys.push([1, 3, 4, 5]), [4, rl({
                                                subject: f.subject,
                                                body: _.replyContent,
                                                recipientId: f.sender.id,
                                                replyMessageId: f.id,
                                                includePreviousMessage: _.includePreviousMessage
                                            })];
                                        case 2:
                                            return e.sent(), M({
                                                type: "success",
                                                message: t("Message.SendSuccessfully")
                                            }), P(rF), nQ("Roblox.Messages.MessageSent"), [3, 5];
                                        case 3:
                                            return M({
                                                type: "warning",
                                                message: rz(e.sent(), t("Message.UnknownError"))
                                            }), [3, 5];
                                        case 4:
                                            return P(function(e) {
                                                return D(B({}, e), {
                                                    isSending: !1
                                                })
                                            }), [7];
                                        case 5:
                                            return [2]
                                    }
                                })
                            })()
                        },
                        dismissFeedback: function() {
                            M(null)
                        },
                        shouldShowSystemUser: function(e) {
                            return "sent" !== r.tab && 1 === e.sender.id
                        }
                    }
                },
                rX = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                rW = O().forwardRef(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.name,
                        o = r.size,
                        s = r.className,
                        l = (r.children, ed(r, ["name", "size", "className", "children"])),
                        u = R(i, 1)[0];
                    return O().createElement("span", B({
                        ref: u,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: ng("grow-0 shrink-0 basis-auto icon", a, rX[void 0 === o ? "Medium" : o], s)
                    }, l))
                });
            rW.displayName = "Icon";
            var rZ = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                rY = function(e) {
                    var t = e.className;
                    return O().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: ng("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                rq = "opacity-[0.5]",
                rJ = function(e) {
                    var t = e.width,
                        n = e.height;
                    return O().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, O().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                };

            function rQ(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function r$() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = rQ(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : rQ(t[e], null)
                        }
                    }
                }
            }

            function r0() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return j.useCallback(r$.apply(void 0, q(t)), t)
            }
            var r1 = Symbol.for("react.lazy"),
                r2 = j[" use ".trim().toString()];

            function r3(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, z._)(e)) === "object" && "$$typeof" in e && e.$$typeof === r1 && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, z._)(t)) === "object" && null !== t && "then" in t
            }
            var r5 = ((e = j.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ed(e, ["children"]);
                    if (r3(n) && "function" == typeof r2 && (n = r2(n._payload)), j.isValidElement(n)) {
                        var i, a, o, s, l, u = (l = (s = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            c = function(e, t) {
                                var n = B({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        a = t[r];
                                    /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = a.apply(void 0, q(t));
                                        return i.apply(void 0, q(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = B({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                }(r);
                                return B({}, e, n)
                            }(r, n.props);
                        return n.type !== j.Fragment && (c.ref = t ? r$(t, u) : u), j.cloneElement(n, c)
                    }
                    return j.Children.count(n) > 1 ? j.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), i = e, (a = j.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ed(e, ["children"]);
                    r3(n) && "function" == typeof r2 && (n = r2(n._payload));
                    var a = j.Children.toArray(n),
                        o = a.find(r6);
                    if (o) {
                        var s = o.props.children,
                            l = a.map(function(e) {
                                return e !== o ? e : j.Children.count(s) > 1 ? j.Children.only(null) : j.isValidElement(s) ? s.props.children : null
                            });
                        return (0, T.jsx)(i, D(B({}, r), {
                            ref: t,
                            children: j.isValidElement(s) ? j.cloneElement(s, void 0, l) : null
                        }))
                    }
                    return (0, T.jsx)(i, D(B({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), a),
                r4 = Symbol("radix.slottable");

            function r6(e) {
                return j.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === r4
            }
            var r8 = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                r7 = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                r9 = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                ie = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                it = (0, j.forwardRef)(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        s = r.style,
                        l = r.isDisabled,
                        u = void 0 !== l && l,
                        c = r.isLoading,
                        d = void 0 !== c && c,
                        h = r.icon,
                        f = r.size,
                        m = void 0 === f ? "Large" : f,
                        p = r.variant,
                        v = void 0 === p ? "Emphasis" : p,
                        g = r.asChild,
                        b = ed(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        y = R(i, 1)[0],
                        w = ng("foundation-web-button", u ? rq : [rZ, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", r7[m], u ? ie[v] : r9[v], o),
                        x = B({
                            textDecoration: "none"
                        }, s),
                        E = function(e) {
                            return O().createElement(O().Fragment, null, O().createElement(rY, null), d && O().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, O().createElement(rJ, {
                                width: r8[m],
                                height: r8[m]
                            })), O().createElement("span", {
                                className: ng("flex items-center min-width-0", "Large" === m || "Medium" === m ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, h && O().createElement(rW, {
                                name: h,
                                size: m
                            }), O().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        b.as;
                        var S = ed(b, ["as"]),
                            N = O().Children.only(a);
                        return O().createElement(r5, D(B({
                            ref: y
                        }, S), {
                            className: w,
                            style: x,
                            "aria-disabled": u || void 0
                        }), O().cloneElement(N, {}, E(N.props.children)))
                    }
                    if ("a" === b.as) {
                        b.as;
                        var k = b.href,
                            T = ed(b, ["as", "href"]);
                        return O().createElement("a", D(B({
                            ref: y
                        }, T), {
                            "aria-disabled": u,
                            href: u ? void 0 : k,
                            className: w,
                            style: x
                        }), E(a))
                    }
                    b.as;
                    var C = ed(b, ["as"]);
                    return O().createElement("button", D(B({
                        ref: y,
                        type: "button"
                    }, C), {
                        disabled: u,
                        className: w,
                        style: x
                    }), E(a))
                }),
                ir = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                ii = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                ia = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        a = ed(e, ["variant", "size", "isCircular", "className"]);
                    return O().createElement("button", B({
                        type: "button",
                        className: ng("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", rZ, ii[t], ir[n], r && "radius-circle", i)
                    }, a), O().createElement(rY, null), O().createElement(rW, {
                        name: "icon-regular-x",
                        size: n
                    }))
                },
                io = (0, j.forwardRef)(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.title,
                        o = r.icon,
                        s = r.actionLabel,
                        l = r.onAction,
                        u = r.actions,
                        c = r.onClose,
                        d = r.closeIconAriaLabel,
                        h = r.shouldAutoDismiss,
                        f = r.autoDismissDurationMs,
                        m = r.className,
                        p = ed(r, ["title", "icon", "actionLabel", "onAction", "actions", "onClose", "closeIconAriaLabel", "shouldAutoDismiss", "autoDismissDurationMs", "className"]),
                        v = R(i, 1)[0],
                        g = R((0, j.useState)("enter"), 2),
                        b = g[0],
                        y = g[1],
                        w = (0, j.useRef)(void 0),
                        x = (0, j.useRef)(void 0),
                        E = (0, j.useRef)(void 0),
                        S = (0, j.useRef)(null),
                        N = null != u ? u : s && l && O().createElement(it, {
                            size: "Small",
                            variant: "Utility",
                            className: "content-inverse-emphasis",
                            onClick: l,
                            ref: S
                        }, s),
                        k = !!N,
                        T = a.length > 80,
                        C = null == h || h,
                        I = 4e3;
                    k && (I = T ? 1e4 : 7e3);
                    var M = null != f ? f : I,
                        A = (0, j.useCallback)(function() {
                            "exit" !== b && (y("exit"), void 0 !== x.current && (window.clearTimeout(x.current), x.current = void 0), E.current = window.setTimeout(function() {
                                null == c || c()
                            }, 150))
                        }, [c, b]);
                    (0, j.useEffect)(function() {
                        return w.current = window.requestAnimationFrame(function() {
                                y("idle")
                            }),
                            function() {
                                void 0 !== w.current && window.cancelAnimationFrame(w.current)
                            }
                    }, []), (0, j.useEffect)(function() {
                        void 0 !== x.current && (window.clearTimeout(x.current), x.current = void 0), C && "exit" !== b && (x.current = window.setTimeout(function() {
                            A()
                        }, M))
                    }, [M, C, b, A]), (0, j.useEffect)(function() {
                        var e;
                        k && (null == (e = S.current) || e.focus())
                    }, [k]), (0, j.useEffect)(function() {
                        return function() {
                            void 0 !== x.current && window.clearTimeout(x.current), void 0 !== E.current && window.clearTimeout(E.current), void 0 !== w.current && window.cancelAnimationFrame(w.current)
                        }
                    }, []);
                    var _ = {
                            position: "fixed",
                            left: "50%",
                            bottom: "max(var(--padding-xxlarge, 32px), env(safe-area-inset-bottom))",
                            transform: "translate(-50%, ".concat("idle" === b ? "0" : "120%", ")"),
                            zIndex: "var(--foundation-portal-zindex, 9999)"
                        },
                        P = p.style ? B({}, _, p.style) : _;
                    return O().createElement("div", B({
                        ref: v,
                        role: "status",
                        "aria-live": "polite",
                        className: ng("flex items-center gap-xxlarge radius-medium shadow-transient-low bg-inverse-surface-0 padding-x-medium padding-y-medium stroke-standard shrink-0", "max-width-[480px] min-height-[48px]", "min-width-[min(100%-max(2_*_var(--margin-small),env(safe-area-inset-left)+env(safe-area-inset-right)),393px)]", "foundation-web-portal-zindex pointer-events-auto", "exit" === b ? "ease-standard-in" : "ease-standard-out", m),
                        style: D(B({}, P), {
                            transitionDuration: "".concat("exit" === b ? 150 : 200, "ms"),
                            transitionProperty: "transform"
                        })
                    }, p), O().createElement("div", {
                        className: "flex items-center gap-medium grow-1 basis-0 min-h-[40px]"
                    }, o && O().createElement(rW, {
                        name: o,
                        size: "Small",
                        className: "shrink-0 content-inverse-emphasis"
                    }), O().createElement("div", {
                        className: "grow-1 basis-0 text-caption-large content-inverse-emphasis text-truncate-end"
                    }, a)), O().createElement("div", {
                        className: "flex items-center justify-end gap-small shrink-0"
                    }, N, c && O().createElement(ia, {
                        variant: "Utility",
                        size: "Small",
                        isCircular: !0,
                        className: "content-inverse-emphasis",
                        "aria-label": void 0 === d ? "Dismiss snackbar" : d,
                        onClick: A
                    })))
                }),
                is = function(e) {
                    var t = e.feedback,
                        n = e.onClose;
                    return t ? (0, T.jsx)(io, {
                        title: t.message,
                        onClose: n,
                        shouldAutoDismiss: !0
                    }) : null
                },
                il = 0,
                iu = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                        t = (0, j.useRef)();
                    return t.current || (il += 1, t.current = "".concat(e).concat(il)), t.current
                },
                ic = (0, j.createContext)(null);

            function id(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return j.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return j.useMemo(function() {
                                return A({}, "__scope".concat(e), D(B({}, n), A({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var i = j.createContext(r),
                        a = n.length;
                    n = q(n).concat([r]);
                    var o = function(t) {
                        var n, r = t.scope,
                            o = t.children,
                            s = ed(t, ["scope", "children"]),
                            l = (null == r || null == (n = r[e]) ? void 0 : n[a]) || i,
                            u = j.useMemo(function() {
                                return s
                            }, Object.values(s));
                        return (0, T.jsx)(l.Provider, {
                            value: u,
                            children: o
                        })
                    };
                    return o.displayName = t + "Provider", [o, function(n, o) {
                        var s, l = (null == o || null == (s = o[e]) ? void 0 : s[a]) || i,
                            u = j.useContext(l);
                        if (u) return u;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, ih.apply(void 0, [r].concat(q(t)))]
            }

            function ih() {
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
                            return B({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return j.useMemo(function() {
                            return A({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }

            function im(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }(0, j.createContext)(null), (0, j.createContext)(null), "u" > typeof window && window.document && window.document.createElement;
            var ip = (null == (N = globalThis) ? void 0 : N.document) ? j.useLayoutEffect : function() {},
                iv = j[" useInsertionEffect ".trim().toString()] || ip;

            function ig(e) {
                var t, n, r, i, a, o, s, l, u = e.prop,
                    c = e.defaultProp,
                    d = e.onChange,
                    h = e.caller,
                    f = R((n = (t = {
                        defaultProp: c,
                        onChange: void 0 === d ? function() {} : d
                    }).defaultProp, r = t.onChange, a = (i = R(j.useState(n), 2))[0], o = i[1], s = j.useRef(a), l = j.useRef(r), iv(function() {
                        l.current = r
                    }, [r]), j.useEffect(function() {
                        if (s.current !== a) {
                            var e;
                            null == (e = l.current) || e.call(l, a), s.current = a
                        }
                    }, [a, s]), [a, o, l]), 3),
                    m = f[0],
                    p = f[1],
                    v = f[2],
                    g = void 0 !== u,
                    b = g ? u : m,
                    y = j.useRef(void 0 !== u);
                return j.useEffect(function() {
                    var e = y.current;
                    if (e !== g) {
                        var t = g ? "controlled" : "uncontrolled";
                        console.warn("".concat(h, " is changing from ").concat(e ? "controlled" : "uncontrolled", " to ").concat(t, ". Components should not switch from controlled to uncontrolled (or vice versa). Decide between using a controlled or uncontrolled value for the lifetime of the component."))
                    }
                    y.current = g
                }, [g, h]), [b, j.useCallback(function(e) {
                    if (g) {
                        var t, n = "function" == typeof e ? e(u) : e;
                        n !== u && (null == (t = v.current) || t.call(v, n))
                    } else p(e)
                }, [g, u, p, v])]
            }
            Symbol("RADIX:SYNC_STATE");
            var ib = function(e) {
                var t, n, r, i, a, o, s, l, u, c, d, h, f, m, p, v, g, b = e.present,
                    y = e.children,
                    w = (t = b, a = (i = R(j.useState(), 2))[0], o = i[1], s = j.useRef(null), l = j.useRef(t), u = j.useRef("none"), d = (c = R((n = t ? "mounted" : "unmounted", r = {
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
                    }, j.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], h = c[1], j.useEffect(function() {
                        var e = iy(s.current);
                        u.current = "mounted" === d ? e : "none"
                    }, [d]), ip(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = u.current,
                                i = iy(e);
                            t ? h("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? h("UNMOUNT") : n && r !== i ? h("ANIMATION_OUT") : h("UNMOUNT"), l.current = t
                        }
                    }, [t, h]), ip(function() {
                        if (a) {
                            var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = iy(s.current).includes(CSS.escape(e.animationName));
                                    if (e.target === a && r && (h("ANIMATION_END"), !l.current)) {
                                        var i = a.style.animationFillMode;
                                        a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === a.style.animationFillMode && (a.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === a && (u.current = iy(s.current))
                                };
                            return a.addEventListener("animationstart", i), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), a.removeEventListener("animationstart", i), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                                }
                        }
                        h("ANIMATION_END")
                    }, [a, h]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: j.useCallback(function(e) {
                            s.current = e ? getComputedStyle(e) : null, o(e)
                        }, [])
                    }),
                    x = "function" == typeof y ? y({
                        present: w.isPresent
                    }) : j.Children.only(y),
                    E = r0(w.ref, (g = (v = null == (m = Object.getOwnPropertyDescriptor((f = x).props, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? f.ref : (g = (v = null == (p = Object.getOwnPropertyDescriptor(f, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? f.props.ref : f.props.ref || f.ref);
                return "function" == typeof y || w.isPresent ? j.cloneElement(x, {
                    ref: E
                }) : null
            };

            function iy(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }

            function iw(e) {
                var t, n, r = (t = e, (n = j.forwardRef(function(e, t) {
                        var n = e.children,
                            r = ed(e, ["children"]);
                        if (j.isValidElement(n)) {
                            var i, a, o, s, l, u = (l = (s = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                c = function(e, t) {
                                    var n = B({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            a = t[r];
                                        /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            var r = a.apply(void 0, q(t));
                                            return i.apply(void 0, q(t)), r
                                        } : i && (n[r] = i) : "style" === r ? n[r] = B({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                    }(r);
                                    return B({}, e, n)
                                }(r, n.props);
                            return n.type !== j.Fragment && (c.ref = t ? r$(t, u) : u), j.cloneElement(n, c)
                        }
                        return j.Children.count(n) > 1 ? j.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = j.forwardRef(function(e, t) {
                        var n = e.children,
                            i = ed(e, ["children"]),
                            a = j.Children.toArray(n),
                            o = a.find(iE);
                        if (o) {
                            var s = o.props.children,
                                l = a.map(function(e) {
                                    return e !== o ? e : j.Children.count(s) > 1 ? j.Children.only(null) : j.isValidElement(s) ? s.props.children : null
                                });
                            return (0, T.jsx)(r, D(B({}, i), {
                                ref: t,
                                children: j.isValidElement(s) ? j.cloneElement(s, void 0, l) : null
                            }))
                        }
                        return (0, T.jsx)(r, D(B({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            ib.displayName = "Presence", window.ReactDOM;
            var ix = Symbol("radix.slottable");

            function iE(e) {
                return j.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === ix
            }
            var iS = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = iw("Primitive.".concat(t)),
                        r = j.forwardRef(function(e, r) {
                            var i = e.asChild,
                                a = ed(e, ["asChild"]),
                                o = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, T.jsx)(o, D(B({}, a), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), D(B({}, e), A({}, t, r))
                }, {}),
                iN = "Checkbox",
                ik = R(id(iN), 2),
                iT = ik[0];
            ik[1];
            var iC = R(iT(iN), 2),
                iI = iC[0],
                iM = iC[1];

            function iA(e) {
                var t = e.__scopeCheckbox,
                    n = e.checked,
                    r = e.children,
                    i = e.defaultChecked,
                    a = e.disabled,
                    o = e.form,
                    s = e.name,
                    l = e.onCheckedChange,
                    u = e.required,
                    c = e.value,
                    d = e.internal_do_not_use_render,
                    h = R(ig({
                        prop: n,
                        defaultProp: null != i && i,
                        onChange: l,
                        caller: iN
                    }), 2),
                    f = h[0],
                    m = h[1],
                    p = R(j.useState(null), 2),
                    v = p[0],
                    g = p[1],
                    b = R(j.useState(null), 2),
                    y = b[0],
                    w = b[1],
                    x = j.useRef(!1),
                    E = !v || !!o || !!v.closest("form"),
                    S = {
                        checked: f,
                        disabled: a,
                        setChecked: m,
                        control: v,
                        setControl: g,
                        name: s,
                        form: o,
                        value: void 0 === c ? "on" : c,
                        hasConsumerStoppedPropagationRef: x,
                        required: u,
                        defaultChecked: !iO(i) && i,
                        isFormControl: E,
                        bubbleInput: y,
                        setBubbleInput: w
                    };
                return (0, T.jsx)(iI, D(B({
                    scope: t
                }, S), {
                    children: "function" == typeof d ? d(S) : r
                }))
            }
            var iB = "CheckboxTrigger",
                i_ = j.forwardRef(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.__scopeCheckbox,
                        o = r.onKeyDown,
                        s = r.onClick,
                        l = ed(r, ["__scopeCheckbox", "onKeyDown", "onClick"]),
                        u = R(i, 1)[0],
                        c = iM(iB, a),
                        d = c.control,
                        h = c.value,
                        f = c.disabled,
                        m = c.checked,
                        p = c.required,
                        v = c.setControl,
                        g = c.setChecked,
                        b = c.hasConsumerStoppedPropagationRef,
                        y = c.isFormControl,
                        w = c.bubbleInput,
                        x = r0(u, v),
                        E = j.useRef(m);
                    return j.useEffect(function() {
                        var e = null == d ? void 0 : d.form;
                        if (e) {
                            var t = function() {
                                return g(E.current)
                            };
                            return e.addEventListener("reset", t),
                                function() {
                                    return e.removeEventListener("reset", t)
                                }
                        }
                    }, [d, g]), (0, T.jsx)(iS.button, D(B({
                        type: "button",
                        role: "checkbox",
                        "aria-checked": iO(m) ? "mixed" : m,
                        "aria-required": p,
                        "data-state": iD(m),
                        "data-disabled": f ? "" : void 0,
                        disabled: f,
                        value: h
                    }, l), {
                        ref: x,
                        onKeyDown: im(o, function(e) {
                            "Enter" === e.key && e.preventDefault()
                        }),
                        onClick: im(s, function(e) {
                            g(function(e) {
                                return !!iO(e) || !e
                            }), w && y && (b.current = e.isPropagationStopped(), b.current || e.stopPropagation())
                        })
                    }))
                });
            i_.displayName = iB;
            var iP = j.forwardRef(function(e, t) {
                var n = e.__scopeCheckbox,
                    r = e.name,
                    i = e.checked,
                    a = e.defaultChecked,
                    o = e.required,
                    s = e.disabled,
                    l = e.value,
                    u = e.onCheckedChange,
                    c = e.form,
                    d = ed(e, ["__scopeCheckbox", "name", "checked", "defaultChecked", "required", "disabled", "value", "onCheckedChange", "form"]);
                return (0, T.jsx)(iA, {
                    __scopeCheckbox: n,
                    checked: i,
                    defaultChecked: a,
                    disabled: s,
                    required: o,
                    onCheckedChange: u,
                    name: r,
                    form: c,
                    value: l,
                    internal_do_not_use_render: function(e) {
                        var r = e.isFormControl;
                        return (0, T.jsxs)(T.Fragment, {
                            children: [(0, T.jsx)(i_, D(B({}, d), {
                                ref: t,
                                __scopeCheckbox: n
                            })), r && (0, T.jsx)(ij, {
                                __scopeCheckbox: n
                            })]
                        })
                    }
                })
            });
            iP.displayName = iN;
            var iH = "CheckboxIndicator",
                iL = j.forwardRef(function(e, t) {
                    var n = e.__scopeCheckbox,
                        r = e.forceMount,
                        i = ed(e, ["__scopeCheckbox", "forceMount"]),
                        a = iM(iH, n);
                    return (0, T.jsx)(ib, {
                        present: r || iO(a.checked) || !0 === a.checked,
                        children: (0, T.jsx)(iS.span, D(B({
                            "data-state": iD(a.checked),
                            "data-disabled": a.disabled ? "" : void 0
                        }, i), {
                            ref: t,
                            style: B({
                                pointerEvents: "none"
                            }, e.style)
                        }))
                    })
                });
            iL.displayName = iH;
            var iR = "CheckboxBubbleInput",
                ij = j.forwardRef(function(e, t) {
                    var n, r, i, a, o = ef([e, t]),
                        s = o[0],
                        l = o.slice(1),
                        u = s.__scopeCheckbox,
                        c = ed(s, ["__scopeCheckbox"]),
                        d = R(l, 1)[0],
                        h = iM(iR, u),
                        f = h.control,
                        m = h.hasConsumerStoppedPropagationRef,
                        p = h.checked,
                        v = h.defaultChecked,
                        g = h.required,
                        b = h.disabled,
                        y = h.name,
                        w = h.value,
                        x = h.form,
                        E = h.bubbleInput,
                        S = r0(d, h.setBubbleInput),
                        N = (n = j.useRef({
                            value: p,
                            previous: p
                        }), j.useMemo(function() {
                            return n.current.value !== p && (n.current.previous = n.current.value, n.current.value = p), n.current.previous
                        }, [p])),
                        k = (i = (r = R(j.useState(void 0), 2))[0], a = r[1], ip(function() {
                            if (f) {
                                a({
                                    width: f.offsetWidth,
                                    height: f.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var i = r.borderBoxSize,
                                                o = Array.isArray(i) ? i[0] : i;
                                            t = o.inlineSize, n = o.blockSize
                                        } else t = f.offsetWidth, n = f.offsetHeight;
                                        a({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(f, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(f)
                                    }
                            }
                            a(void 0)
                        }, [f]), i);
                    j.useEffect(function() {
                        if (E) {
                            var e = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set,
                                t = !m.current;
                            if (N !== p && e) {
                                var n = new Event("click", {
                                    bubbles: t
                                });
                                E.indeterminate = iO(p), e.call(E, !iO(p) && p), E.dispatchEvent(n)
                            }
                        }
                    }, [E, N, p, m]);
                    var C = j.useRef(!iO(p) && p);
                    return (0, T.jsx)(iS.input, D(B({
                        type: "checkbox",
                        "aria-hidden": !0,
                        defaultChecked: null != v ? v : C.current,
                        required: g,
                        disabled: b,
                        name: y,
                        value: w,
                        form: x
                    }, c), {
                        tabIndex: -1,
                        ref: S,
                        style: D(B({}, c.style, k), {
                            position: "absolute",
                            pointerEvents: "none",
                            opacity: 0,
                            margin: 0,
                            transform: "translateX(-100%)"
                        })
                    }))
                });

            function iO(e) {
                return "indeterminate" === e
            }

            function iD(e) {
                return iO(e) ? "indeterminate" : e ? "checked" : "unchecked"
            }
            ij.displayName = iR;
            var iF = {
                    XSmall: "size-400",
                    Small: "size-500",
                    Medium: "size-600",
                    Large: "size-600"
                },
                iU = {
                    XSmall: "",
                    Small: "",
                    Medium: "",
                    Large: "padding-y-xxsmall"
                },
                iz = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                iV = {
                    XSmall: "",
                    Small: "padding-top-xxsmall",
                    Medium: "padding-top-xxsmall",
                    Large: "padding-top-xxsmall"
                },
                iG = function(e) {
                    var t, n, r, i, a = e.label,
                        o = e.className,
                        s = e.isChecked,
                        l = e.isDisabled,
                        u = e.size,
                        c = e.hint,
                        d = e.placement,
                        h = e.onCheckedChange,
                        f = e.id,
                        m = e["aria-describedby"],
                        p = ed(e, ["label", "className", "isChecked", "isDisabled", "size", "hint", "placement", "onCheckedChange", "id", "aria-describedby"]),
                        v = (0, j.useContext)(ic),
                        g = null != (t = null != (n = null == v ? void 0 : v.size) ? n : u) ? t : "Medium",
                        b = null != (r = null != (i = null == v ? void 0 : v.placement) ? i : d) ? r : "Start",
                        y = l || (null == v ? void 0 : v.isDisabled),
                        w = iu(),
                        x = f || w,
                        E = v && a && c ? "".concat(x, "Hint") : void 0,
                        S = a && O().createElement("label", {
                            htmlFor: x,
                            className: ng("flex flex-col grow-1 gap-xsmall", !y && "cursor-pointer")
                        }, O().createElement("span", {
                            className: ng(iz[g], iV[g], "content-emphasis")
                        }, a), c && O().createElement("span", {
                            id: E,
                            className: ng(v ? iz[g] : "text-body-medium", "content-default")
                        }, c));
                    return O().createElement("div", {
                        className: ng("foundation-web-checkbox flex gap-medium", y && "opacity-[0.5]", !y && "cursor-pointer", o)
                    }, "End" === b && S, O().createElement("div", {
                        className: ng(iU[g])
                    }, O().createElement(iP, B({
                        "data-slot": "checkbox",
                        className: ng(iF[g], rZ, !y && "cursor-pointer", "flex items-center justify-center radius-small padding-none content-default", "data-[state=unchecked]:bg-none data-[state=unchecked]:stroke-standard data-[state=unchecked]:stroke-contrast-alpha", "data-[state=indeterminate]:bg-system-contrast data-[state=indeterminate]:stroke-none", "data-[state=checked]:bg-system-contrast data-[state=checked]:stroke-none"),
                        id: x,
                        checked: s,
                        disabled: y,
                        onCheckedChange: h,
                        "aria-label": a,
                        "aria-describedby": [m, E].filter(Boolean).join(" ") || void 0
                    }, p), O().createElement(rY, null), O().createElement(iL, {
                        "data-slot": "checkbox-indicator",
                        className: ng(iF[g], "content-[var(--inverse-content-emphasis)] icon", "data-[state=indeterminate]:icon-filled-minus", "data-[state=checked]:icon-filled-check")
                    }))), "Start" === b && S)
                },
                iK = function(e) {
                    var t = e.className,
                        n = e.children;
                    return (0, T.jsx)("div", {
                        className: t,
                        onClick: function(e) {
                            e.stopPropagation()
                        },
                        children: n
                    })
                },
                iX = {
                    Large: "size-1200",
                    Medium: "size-1000",
                    Small: "size-800",
                    XSmall: "size-600"
                },
                iW = {
                    XSmall: "size-400",
                    Small: "size-500",
                    Medium: "size-600",
                    Large: "size-700"
                },
                iZ = {
                    Large: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    Medium: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    Small: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    XSmall: {
                        circular: "radius-circle",
                        square: "radius-small"
                    }
                },
                iY = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-alert",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                iq = {
                    Emphasis: "bg-action-standard",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                iJ = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-shift-300",
                    OverMedia: "bg-over-media-0"
                },
                iQ = {
                    Default: {
                        Emphasis: "content-action-emphasis",
                        Standard: "content-action-standard",
                        Alert: "content-action-alert",
                        Utility: "content-emphasis",
                        OverMedia: "content-emphasis"
                    },
                    Inverse: {
                        Emphasis: "content-inverse-action-emphasis",
                        Standard: "content-inverse-action-standard",
                        Alert: "content-inverse-action-alert",
                        Utility: "content-inverse-emphasis",
                        OverMedia: "content-inverse-emphasis"
                    }
                },
                i$ = {
                    Default: {
                        Emphasis: "content-action-standard",
                        Standard: "content-action-standard",
                        Alert: "content-action-standard",
                        Utility: "content-emphasis",
                        OverMedia: "content-emphasis"
                    },
                    Inverse: {
                        Emphasis: "content-inverse-action-standard",
                        Standard: "content-inverse-action-standard",
                        Alert: "content-inverse-action-standard",
                        Utility: "content-inverse-emphasis",
                        OverMedia: "content-inverse-emphasis"
                    }
                },
                i0 = (0, j.forwardRef)(function(e, t) {
                    var n, r = ef([e, t]),
                        i = r[0],
                        a = r.slice(1),
                        o = i.className,
                        s = i.icon,
                        l = i.ariaLabel,
                        u = i.isDisabled,
                        c = void 0 !== u && u,
                        d = i.isCircular,
                        h = i.isSelected,
                        f = i.size,
                        m = void 0 === f ? "Large" : f,
                        p = i.variant,
                        v = void 0 === p ? "Emphasis" : p,
                        g = i.iconColor,
                        b = void 0 === g ? "Default" : g,
                        y = i.asChild,
                        w = i.children,
                        x = ed(i, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                        E = R(a, 1)[0];
                    n = c ? iq[v] : void 0 !== h && h ? iJ[v] : iY[v];
                    var S = ng("foundation-web-icon-button", c ? rq : [rZ, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", iX[m], iZ[m][void 0 !== d && d ? "circular" : "square"], n, o),
                        N = O().createElement(O().Fragment, null, O().createElement(rY, null), O().createElement("span", {
                            className: ng("icon", s, iW[m], c ? i$[b][v] : iQ[b][v])
                        }));
                    if (y) {
                        x.as;
                        var k = ed(x, ["as"]),
                            T = O().Children.only(w);
                        return O().createElement(r5, D(B({
                            ref: E
                        }, k), {
                            className: S,
                            "aria-label": l,
                            "aria-disabled": c || void 0
                        }), O().cloneElement(T, {}, N))
                    }
                    if ("a" === x.as) {
                        x.as;
                        var C = x.href,
                            I = ed(x, ["as", "href"]);
                        return O().createElement("a", D(B({
                            ref: E
                        }, I), {
                            "aria-label": l,
                            "aria-disabled": c,
                            href: c ? void 0 : C,
                            className: S
                        }), N)
                    }
                    x.as;
                    var M = ed(x, ["as"]);
                    return O().createElement("button", D(B({
                        ref: E,
                        type: "button"
                    }, M), {
                        "aria-label": l,
                        disabled: c,
                        className: S
                    }), N)
                }),
                i1 = function(e) {
                    var t = e.icon,
                        n = e.ariaLabel,
                        r = e.target,
                        i = e.onChangePage;
                    return (0, T.jsx)(i0, {
                        icon: t,
                        variant: "Utility",
                        size: "Medium",
                        isDisabled: null == r,
                        ariaLabel: n,
                        onClick: function() {
                            null != r && i(r)
                        }
                    })
                },
                i2 = function(e) {
                    var t = e.translate,
                        n = e.currentPage,
                        r = e.totalPages,
                        i = e.onChangePage;
                    if (r <= 1) return null;
                    var a = function(e) {
                            return {
                                pageNumber: e,
                                pageToken: null
                            }
                        },
                        o = n > 1,
                        s = n < r;
                    return (0, T.jsxs)("div", {
                        className: "flex items-center gap-xsmall justify-end",
                        children: [(0, T.jsx)(i1, {
                            icon: "icon-filled-chevron-large-left-to-line",
                            ariaLabel: t("Action.FirstPage"),
                            target: o ? a(1) : null,
                            onChangePage: i
                        }), (0, T.jsx)(i1, {
                            icon: "icon-filled-chevron-large-left",
                            ariaLabel: t("Action.Previous"),
                            target: o ? a(n - 1) : null,
                            onChangePage: i
                        }), (0, T.jsxs)("span", {
                            className: "text-body-large content-muted padding-x-small",
                            children: [n, " / ", r]
                        }), (0, T.jsx)(i1, {
                            icon: "icon-filled-chevron-large-right",
                            ariaLabel: t("Action.Next"),
                            target: s ? a(n + 1) : null,
                            onChangePage: i
                        }), (0, T.jsx)(i1, {
                            icon: "icon-filled-chevron-large-right-to-line",
                            ariaLabel: t("Action.LastPage"),
                            target: s ? a(r) : null,
                            onChangePage: i
                        })]
                    })
                },
                i3 = function(e) {
                    var t = e.translate,
                        n = e.pageNumber,
                        r = e.pageWindow,
                        i = e.firstPageToken,
                        a = e.hasMore,
                        o = e.onChangePage,
                        s = function(e) {
                            var t = r.find(function(t) {
                                return t.pageNumber === e
                            });
                            return t ? {
                                pageNumber: t.pageNumber,
                                pageToken: t.pageToken
                            } : null
                        },
                        l = n > 1 ? s(n - 1) : null,
                        u = a ? s(n + 1) : null;
                    return n <= 1 && null == u ? null : (0, T.jsxs)("div", {
                        className: "flex items-center gap-xsmall justify-end",
                        children: [(0, T.jsx)(i1, {
                            icon: "icon-filled-chevron-large-left-to-line",
                            ariaLabel: t("Action.FirstPage"),
                            target: n > 1 ? {
                                pageNumber: 1,
                                pageToken: i
                            } : null,
                            onChangePage: o
                        }), (0, T.jsx)(i1, {
                            icon: "icon-filled-chevron-large-left",
                            ariaLabel: t("Action.Previous"),
                            target: l,
                            onChangePage: o
                        }), r.map(function(e) {
                            var t = e.pageNumber === n;
                            return (0, T.jsx)(it, {
                                variant: t ? "SoftEmphasis" : "Utility",
                                size: "Medium",
                                "aria-current": t ? "page" : void 0,
                                onClick: function() {
                                    t || o({
                                        pageNumber: e.pageNumber,
                                        pageToken: e.pageToken
                                    })
                                },
                                children: e.pageNumber
                            }, e.pageNumber)
                        }), (0, T.jsx)(i1, {
                            icon: "icon-filled-chevron-large-right",
                            ariaLabel: t("Action.Next"),
                            target: u,
                            onChangePage: o
                        })]
                    })
                },
                i5 = function(e) {
                    var t = e.translate,
                        n = e.pagination,
                        r = e.onChangePage;
                    return "cursor" === n.kind ? (0, T.jsx)(i3, {
                        translate: t,
                        pageNumber: n.pageNumber,
                        pageWindow: n.pageWindow,
                        firstPageToken: n.firstPageToken,
                        hasMore: n.hasMore,
                        onChangePage: r
                    }) : (0, T.jsx)(i2, {
                        translate: t,
                        currentPage: n.currentPage,
                        totalPages: n.totalPages,
                        onChangePage: r
                    })
                },
                i4 = function(e) {
                    var t = e.translate,
                        n = e.activeTab,
                        r = e.moduleState,
                        i = e.selectedCount,
                        a = e.totalCount,
                        o = e.pagination,
                        s = e.onToggleSelectAll,
                        l = e.onMarkArchive,
                        u = e.onMarkRead,
                        c = e.onBack,
                        d = e.onChangePage,
                        h = n === nx,
                        f = n === nN;
                    return n === nE || n === nS ? r === nk ? (0, T.jsx)("div", {
                        className: "flex justify-end margin-y-medium",
                        children: (0, T.jsx)(i5, {
                            translate: t,
                            pagination: o,
                            onChangePage: d
                        })
                    }) : (0, T.jsx)("div", {
                        className: "margin-y-medium",
                        children: (0, T.jsx)(it, {
                            variant: "Standard",
                            size: "Medium",
                            onClick: c,
                            children: t("Action.Back")
                        })
                    }) : r === nT ? (0, T.jsxs)("div", {
                        className: "flex items-center gap-small margin-y-medium",
                        children: [(0, T.jsx)(it, {
                            variant: "Standard",
                            size: "Medium",
                            onClick: c,
                            children: t("Action.Back")
                        }), h ? (0, T.jsx)(it, {
                            variant: "Standard",
                            size: "Medium",
                            onClick: function() {
                                l(!0)
                            },
                            children: t("Action.Archive")
                        }) : null, f ? (0, T.jsx)(it, {
                            variant: "Standard",
                            size: "Medium",
                            onClick: function() {
                                l(!1)
                            },
                            children: t("Action.MoveToInbox")
                        }) : null]
                    }) : (0, T.jsxs)("div", {
                        className: "flex items-center justify-between gap-medium margin-y-medium wrap",
                        children: [(0, T.jsxs)("div", {
                            className: "flex items-center gap-small wrap",
                            children: [(0, T.jsx)(iK, {
                                className: "padding-left-large",
                                children: (0, T.jsx)(iG, {
                                    label: t("Label.All"),
                                    size: "Medium",
                                    placement: "Start",
                                    isChecked: a > 0 && i === a,
                                    onCheckedChange: s
                                })
                            }), (0, T.jsxs)("div", {
                                className: "private-message-action-buttons flex items-center gap-small wrap",
                                children: [h ? (0, T.jsx)(it, {
                                    variant: "Standard",
                                    size: "Medium",
                                    onClick: function() {
                                        l(!0)
                                    },
                                    children: t("Action.Archive")
                                }) : null, f ? (0, T.jsx)(it, {
                                    variant: "Standard",
                                    size: "Medium",
                                    onClick: function() {
                                        l(!1)
                                    },
                                    children: t("Action.MoveToInbox")
                                }) : null, (0, T.jsx)(it, {
                                    variant: "Standard",
                                    size: "Medium",
                                    onClick: function() {
                                        u(!0)
                                    },
                                    children: t("Action.MarkAsRead")
                                }), (0, T.jsx)(it, {
                                    variant: "Standard",
                                    size: "Medium",
                                    onClick: function() {
                                        u(!1)
                                    },
                                    children: t("Action.MarkAsUnread")
                                })]
                            })]
                        }), (0, T.jsx)(i5, {
                            translate: t,
                            pagination: o,
                            onChangePage: d
                        })]
                    })
                },
                i6 = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                i8 = O().forwardRef(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.name,
                        o = r.size,
                        s = r.className,
                        l = (r.children, ed(r, ["name", "size", "className", "children"])),
                        u = R(i, 1)[0];
                    return O().createElement("span", B({
                        ref: u,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: ng("grow-0 shrink-0 basis-auto icon", a, i6[void 0 === o ? "Medium" : o], s)
                    }, l))
                });
            i8.displayName = "Icon";
            var i7 = function(e) {
                    var t = e.titleText,
                        n = e.size,
                        r = void 0 === n ? "XSmall" : n,
                        i = e.className;
                    return (0, T.jsxs)("span", {
                        className: ng("relative inline-flex items-center justify-center", i),
                        role: "img",
                        "aria-label": t,
                        title: t,
                        children: [(0, T.jsx)(i8, {
                            name: "icon-filled-verified-backplate",
                            className: "content-system-emphasis",
                            size: r
                        }), (0, T.jsx)(i8, {
                            name: "icon-filled-verified-check",
                            className: "absolute content-[white]",
                            size: r
                        })]
                    })
                },
                i9 = n(611),
                ae = n.n(i9),
                at = function(e) {
                    return "string" == typeof e ? e : e.src
                },
                an = function(e) {
                    var t = e.className;
                    return (0, T.jsxs)("span", {
                        "aria-hidden": "true",
                        className: ae()("flex items-center justify-center", t),
                        children: [(0, T.jsx)("img", {
                            alt: "",
                            src: at("data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI1NiIgaGVpZ2h0PSI1NiIgZmlsbD0ibm9uZSIgdmlld0JveD0iMCAwIDU2IDU2Ij48cGF0aCBmaWxsPSIjMzkzYjNkIiBkPSJNMTEuNjc2IDAgMCA0NC4xNjYgNDMuNTc3IDU2bDExLjY3Ni00NC4xNjZ6bTIwLjQwOSAzNS44MjctMTIuMTc3LTMuMzA4IDMuMjY0LTEyLjM0MiAxMi4xODIgMy4zMDh6Ii8+PC9zdmc+"),
                            className: "dark:hidden",
                            style: {
                                width: "100%",
                                height: "100%"
                            }
                        }), (0, T.jsx)("img", {
                            alt: "",
                            src: at("data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI1NiIgaGVpZ2h0PSI1NiIgZmlsbD0ibm9uZSIgdmlld0JveD0iMCAwIDU2IDU2Ij48cGF0aCBmaWxsPSIjZmZmIiBkPSJNMTEuNjc2IDAgMCA0NC4xNjYgNDMuNTc3IDU2bDExLjY3Ni00NC4xNjZ6bTIwLjQwOSAzNS44MjctMTIuMTc3LTMuMzA4IDMuMjY0LTEyLjM0MiAxMi4xODIgMy4zMDh6Ii8+PC9zdmc+"),
                            className: "hidden dark:block",
                            style: {
                                width: "100%",
                                height: "100%"
                            }
                        })]
                    })
                },
                ar = function(e) {
                    var t = e.message,
                        n = e.activeTab,
                        r = e.renderThumbnail,
                        i = n === nE ? t.recipient : t.sender,
                        a = n !== nE && 1 === t.sender.id;
                    return (0, T.jsx)("a", {
                        href: i.profileLink,
                        className: "size-800 shrink-0 flex items-center justify-center",
                        "aria-label": i.displayName,
                        children: a ? (0, T.jsx)(an, {
                            className: "size-800"
                        }) : (0, T.jsx)("span", {
                            className: "radius-circle clip size-800",
                            children: r({
                                userId: i.id,
                                altName: i.displayName
                            })
                        })
                    })
                },
                ai = function(e) {
                    var t = e.translate,
                        n = e.renderThumbnail,
                        r = e.formatDetailDate,
                        i = e.message,
                        a = e.activeTab;
                    if (!i) return null;
                    var o = a === nE ? i.recipient : i.sender;
                    return (0, T.jsxs)("div", {
                        className: "bg-surface-100 stroke-standard stroke-muted radius-medium padding-large",
                        children: [(0, T.jsxs)("div", {
                            className: "flex justify-between gap-medium",
                            children: [(0, T.jsxs)("div", {
                                className: "min-width-0",
                                children: [(0, T.jsx)("h2", {
                                    className: "text-heading-medium content-emphasis margin-none text-wrap",
                                    children: i.subject
                                }), (0, T.jsxs)("div", {
                                    className: "flex gap-small margin-top-medium",
                                    children: [(0, T.jsx)(ar, {
                                        message: i,
                                        activeTab: a,
                                        renderThumbnail: n
                                    }), (0, T.jsxs)("div", {
                                        className: "min-width-0 flex flex-col gap-y-small",
                                        children: [(0, T.jsxs)("a", {
                                            href: o.profileLink,
                                            className: "text-title-medium content-emphasis flex items-center gap-xsmall",
                                            children: [(0, T.jsx)("span", {
                                                children: o.displayName
                                            }), o.hasVerifiedBadge ? (0, T.jsx)(i7, {
                                                size: "Medium",
                                                titleText: t("Creator.VerifiedBadgeIconAccessibilityText")
                                            }) : null]
                                        }), (0, T.jsxs)("div", {
                                            className: "text-body-medium content-muted",
                                            children: ["@", o.name]
                                        }), (0, T.jsx)("div", {
                                            className: "text-caption-medium content-muted",
                                            children: r(i.created)
                                        })]
                                    })]
                                })]
                            }), i.isReportAbuseDisplayed ? (0, T.jsx)("a", {
                                href: i.abuseReportUrl,
                                className: "text-body-medium content-muted text-no-wrap abuse-report-modal",
                                children: t("Action.ReportAbuse")
                            }) : null]
                        }), (0, T.jsx)("div", {
                            className: "private-message-body text-body-large content-default margin-top-large",
                            dangerouslySetInnerHTML: {
                                __html: i.body
                            }
                        })]
                    })
                },
                aa = function(e) {
                    var t = e.translate,
                        n = e.message,
                        r = e.activeTab,
                        i = e.isUnread,
                        a = r === nE ? n.recipient : n.sender;
                    return (0, T.jsxs)("span", {
                        className: "flex items-center gap-xsmall text-truncate-end",
                        children: [(0, T.jsx)("span", {
                            className: ae()("text-truncate-end text-title-large", i ? "content-emphasis" : "content-muted"),
                            children: a.displayName
                        }), a.hasVerifiedBadge ? (0, T.jsx)(i7, {
                            size: "Medium",
                            titleText: t("Creator.VerifiedBadgeIconAccessibilityText")
                        }) : null, (0, T.jsxs)("span", {
                            className: "text-truncate-end text-body-medium content-muted",
                            children: ["@", a.name]
                        })]
                    })
                },
                ao = function(e) {
                    var t = e.message,
                        n = e.activeTab,
                        r = e.renderThumbnail,
                        i = e.onOpen,
                        a = n === nE ? t.recipient : t.sender,
                        o = n !== nE && 1 === t.sender.id;
                    return (0, T.jsx)("button", {
                        type: "button",
                        className: "private-message-row-avatar bg-none stroke-none padding-none width-full size-800 flex items-center justify-center",
                        onClick: i,
                        "aria-label": a.displayName,
                        children: o ? (0, T.jsx)(an, {
                            className: "size-700"
                        }) : (0, T.jsx)("span", {
                            className: "radius-circle clip size-700",
                            children: r({
                                userId: a.id,
                                altName: a.displayName
                            })
                        })
                    })
                },
                as = function(e) {
                    var t = e.translate,
                        n = e.renderThumbnail,
                        r = e.formatListDate,
                        i = e.message,
                        a = e.index,
                        o = e.activeTab,
                        s = e.isSelected,
                        l = e.isSelectable,
                        u = e.onToggleSelection,
                        c = e.onOpen,
                        d = function() {
                            c(i, a)
                        },
                        h = !i.isRead && o !== nE;
                    return (0, T.jsxs)("div", {
                        className: ae()("private-message-row grid items-center gap-medium padding-large stroke-bottom stroke-muted transition-colors", h ? "bg-surface-200 hover:bg-surface-300" : "bg-surface-100 hover:bg-surface-300"),
                        children: [(0, T.jsx)(iK, {
                            className: ae()(!l && "invisible"),
                            children: (0, T.jsx)(iG, {
                                "aria-label": i.subject,
                                size: "Medium",
                                placement: "Start",
                                isChecked: s,
                                onCheckedChange: function() {
                                    u(i.id)
                                }
                            })
                        }), (0, T.jsx)(ao, {
                            message: i,
                            activeTab: o,
                            renderThumbnail: n,
                            onOpen: d
                        }), (0, T.jsxs)("button", {
                            type: "button",
                            className: "bg-none stroke-none padding-none flex flex-col gap-y-small",
                            onClick: d,
                            "aria-label": i.subject,
                            children: [(0, T.jsxs)("div", {
                                className: "flex items-center justify-between gap-small text-no-wrap",
                                children: [(0, T.jsx)(aa, {
                                    translate: t,
                                    message: i,
                                    activeTab: o,
                                    isUnread: h
                                }), (0, T.jsx)("span", {
                                    className: "text-caption-medium content-muted",
                                    children: r(i.created)
                                })]
                            }), (0, T.jsx)("div", {
                                className: "flex text-no-wrap",
                                children: (0, T.jsxs)("span", {
                                    className: "text-truncate-end text-body-large content-muted",
                                    children: [(0, T.jsx)("span", {
                                        className: h ? "content-emphasis" : "content-muted",
                                        children: i.subject
                                    }), " - ", nZ(i.body)]
                                })
                            })]
                        })]
                    })
                },
                al = (A(k = {}, nx, "Label.NoMessagesInInbox"), A(k, nE, "Label.NoSentMessages"), A(k, nS, "Message.NoNews"), A(k, nN, "Label.NoMessagesInArchive"), k),
                au = function(e) {
                    var t, n = e.translate,
                        r = e.renderThumbnail,
                        i = e.formatListDate,
                        a = e.page,
                        o = e.activeTab,
                        s = e.selectedMessageIds,
                        l = e.onToggleSelection,
                        u = e.onOpenMessage,
                        c = null != (t = null == a ? void 0 : a.collection) ? t : [];
                    return 0 === c.length ? (0, T.jsx)("div", {
                        className: "bg-surface-100 stroke-standard stroke-muted radius-medium padding-large text-body-medium content-muted text-center",
                        children: n(al[o])
                    }) : (0, T.jsx)("div", {
                        className: "overflow-hidden radius-medium stroke-standard stroke-muted",
                        children: c.map(function(e, t) {
                            return (0, T.jsx)(as, {
                                translate: n,
                                renderThumbnail: r,
                                formatListDate: i,
                                message: e,
                                index: t,
                                activeTab: o,
                                isSelected: s.has(e.id),
                                isSelectable: o !== nE && o !== nS,
                                onToggleSelection: l,
                                onOpen: u
                            }, e.id)
                        })
                    })
                },
                ac = function(e) {
                    var t = e.translate,
                        n = e.renderThumbnail,
                        r = e.formatListDate,
                        i = e.notification,
                        a = R((0, j.useState)(!1), 2),
                        o = a[0],
                        s = a[1],
                        l = 1 === i.sender.id;
                    return (0, T.jsx)("button", {
                        type: "button",
                        className: ae()("width-full stroke-none stroke-bottom stroke-muted padding-medium text-left transition-colors", o ? "bg-surface-200 hover:bg-surface-300" : "bg-surface-100 hover:bg-surface-300"),
                        onClick: function() {
                            s(function(e) {
                                return !e
                            })
                        },
                        "aria-expanded": o,
                        "aria-label": i.subject,
                        children: (0, T.jsxs)("div", {
                            className: "flex gap-small",
                            children: [(0, T.jsx)("span", {
                                className: "size-700 shrink-0 flex items-center justify-center",
                                children: l ? (0, T.jsx)(an, {
                                    className: "size-700"
                                }) : (0, T.jsx)("span", {
                                    className: "radius-circle clip size-700",
                                    children: n({
                                        userId: i.sender.id,
                                        altName: i.sender.displayName
                                    })
                                })
                            }), (0, T.jsxs)("span", {
                                className: "min-width-0 fill flex flex-col gap-y-small",
                                children: [(0, T.jsxs)("span", {
                                    className: "flex justify-between gap-small",
                                    children: [(0, T.jsxs)("span", {
                                        className: "text-title-medium content-emphasis flex items-center gap-xsmall min-width-0",
                                        children: [(0, T.jsx)("span", {
                                            className: "text-truncate-end",
                                            children: i.sender.displayName
                                        }), i.sender.hasVerifiedBadge ? (0, T.jsx)(i7, {
                                            size: "Medium",
                                            titleText: t("Creator.VerifiedBadgeIconAccessibilityText")
                                        }) : null, (0, T.jsxs)("span", {
                                            className: "text-body-medium content-muted",
                                            children: ["@", i.sender.name]
                                        })]
                                    }), (0, T.jsx)("span", {
                                        className: "text-caption-medium content-muted text-no-wrap",
                                        children: r(i.created)
                                    })]
                                }), (0, T.jsx)("span", {
                                    className: "private-message-row-preview text-body-large content-default",
                                    children: i.subject
                                }), o ? (0, T.jsx)("span", {
                                    className: "private-message-body block text-body-medium content-default margin-top-medium",
                                    dangerouslySetInnerHTML: {
                                        __html: i.body
                                    }
                                }) : null]
                            })]
                        })
                    })
                },
                ad = function(e) {
                    var t, n = e.translate,
                        r = e.renderThumbnail,
                        i = e.formatListDate,
                        a = e.page,
                        o = null != (t = null == a ? void 0 : a.collection) ? t : [];
                    return 0 === o.length ? (0, T.jsx)("div", {
                        className: "bg-surface-100 stroke-standard stroke-muted radius-medium padding-large text-body-medium content-muted text-center",
                        children: n("Message.NoNews")
                    }) : (0, T.jsx)("div", {
                        className: "overflow-hidden radius-medium stroke-standard stroke-muted",
                        children: o.map(function(e) {
                            return (0, T.jsx)(ac, {
                                translate: n,
                                renderThumbnail: r,
                                formatListDate: i,
                                notification: e
                            }, e.id)
                        })
                    })
                };
            J(Map);
            var ah = j[" useId ".trim().toString()] || function() {},
                af = 0;

            function am(e) {
                var t = R(j.useState(ah()), 2),
                    n = t[0],
                    r = t[1];
                return ip(function() {
                    e || r(function(e) {
                        return null != e ? e : String(af++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }
            var ap = j.createContext(void 0);

            function av(e) {
                var t = j.useContext(ap);
                return e || t || "ltr"
            }
            var ag = "rovingFocusGroup.onEntryFocus",
                ab = {
                    bubbles: !1,
                    cancelable: !0
                },
                ay = "RovingFocusGroup",
                aw = R((l = (s = R(id(o = ay + "CollectionProvider"), 2))[0], u = s[1], d = (c = R(l(o, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }), 2))[0], h = c[1], (f = function(e) {
                    var t = e.scope,
                        n = e.children,
                        r = O().useRef(null),
                        i = O().useRef(new Map).current;
                    return (0, T.jsx)(d, {
                        scope: t,
                        itemMap: i,
                        collectionRef: r,
                        children: n
                    })
                }).displayName = o, p = iw(m = ay + "CollectionSlot"), (v = O().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        i = r0(t, h(m, n).collectionRef);
                    return (0, T.jsx)(p, {
                        ref: i,
                        children: r
                    })
                })).displayName = m, b = "data-radix-collection-item", y = iw(g = ay + "CollectionItemSlot"), (w = O().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        i = ed(e, ["scope", "children"]),
                        a = O().useRef(null),
                        o = r0(t, a),
                        s = h(g, n);
                    return O().useEffect(function() {
                        return s.itemMap.set(a, B({
                                ref: a
                            }, i)),
                            function() {
                                s.itemMap.delete(a)
                            }
                    }), (0, T.jsx)(y, D(B({}, A({}, b, "")), {
                        ref: o,
                        children: r
                    }))
                })).displayName = g, [{
                    Provider: f,
                    Slot: v,
                    ItemSlot: w
                }, function(e) {
                    var t = h(ay + "CollectionConsumer", e);
                    return O().useCallback(function() {
                        var e = t.collectionRef.current;
                        if (!e) return [];
                        var n = Array.from(e.querySelectorAll("[".concat(b, "]")));
                        return Array.from(t.itemMap.values()).sort(function(e, t) {
                            return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                        })
                    }, [t.collectionRef, t.itemMap])
                }, u]), 3),
                ax = aw[0],
                aE = aw[1],
                aS = R(id(ay, [aw[2]]), 2),
                aN = aS[0],
                ak = aS[1],
                aT = R(aN(ay), 2),
                aC = aT[0],
                aI = aT[1],
                aM = j.forwardRef(function(e, t) {
                    return (0, T.jsx)(ax.Provider, {
                        scope: e.__scopeRovingFocusGroup,
                        children: (0, T.jsx)(ax.Slot, {
                            scope: e.__scopeRovingFocusGroup,
                            children: (0, T.jsx)(aA, D(B({}, e), {
                                ref: t
                            }))
                        })
                    })
                });
            aM.displayName = ay;
            var aA = j.forwardRef(function(e, t) {
                    var n, r = e.__scopeRovingFocusGroup,
                        i = e.orientation,
                        a = e.loop,
                        o = e.dir,
                        s = e.currentTabStopId,
                        l = e.defaultCurrentTabStopId,
                        u = e.onCurrentTabStopIdChange,
                        c = e.onEntryFocus,
                        d = e.preventScrollOnEntryFocus,
                        h = void 0 !== d && d,
                        f = ed(e, ["__scopeRovingFocusGroup", "orientation", "loop", "dir", "currentTabStopId", "defaultCurrentTabStopId", "onCurrentTabStopIdChange", "onEntryFocus", "preventScrollOnEntryFocus"]),
                        m = j.useRef(null),
                        p = r0(t, m),
                        v = av(o),
                        g = R(ig({
                            prop: s,
                            defaultProp: null != l ? l : null,
                            onChange: u,
                            caller: ay
                        }), 2),
                        b = g[0],
                        y = g[1],
                        w = R(j.useState(!1), 2),
                        x = w[0],
                        E = w[1],
                        S = (n = j.useRef(c), j.useEffect(function() {
                            n.current = c
                        }), j.useMemo(function() {
                            return function() {
                                for (var e, t = arguments.length, r = Array(t), i = 0; i < t; i++) r[i] = arguments[i];
                                return null == (e = n.current) ? void 0 : e.call.apply(e, [n].concat(q(r)))
                            }
                        }, [])),
                        N = aE(r),
                        k = j.useRef(!1),
                        C = R(j.useState(0), 2),
                        I = C[0],
                        M = C[1];
                    return j.useEffect(function() {
                        var e = m.current;
                        if (e) return e.addEventListener(ag, S),
                            function() {
                                return e.removeEventListener(ag, S)
                            }
                    }, [S]), (0, T.jsx)(aC, {
                        scope: r,
                        orientation: i,
                        dir: v,
                        loop: void 0 !== a && a,
                        currentTabStopId: b,
                        onItemFocus: j.useCallback(function(e) {
                            return y(e)
                        }, [y]),
                        onItemShiftTab: j.useCallback(function() {
                            return E(!0)
                        }, []),
                        onFocusableItemAdd: j.useCallback(function() {
                            return M(function(e) {
                                return e + 1
                            })
                        }, []),
                        onFocusableItemRemove: j.useCallback(function() {
                            return M(function(e) {
                                return e - 1
                            })
                        }, []),
                        children: (0, T.jsx)(iS.div, D(B({
                            tabIndex: x || 0 === I ? -1 : 0,
                            "data-orientation": i
                        }, f), {
                            ref: p,
                            style: B({
                                outline: "none"
                            }, e.style),
                            onMouseDown: im(e.onMouseDown, function() {
                                k.current = !0
                            }),
                            onFocus: im(e.onFocus, function(e) {
                                var t = !k.current;
                                if (e.target === e.currentTarget && t && !x) {
                                    var n = new CustomEvent(ag, ab);
                                    if (e.currentTarget.dispatchEvent(n), !n.defaultPrevented) {
                                        var r = N().filter(function(e) {
                                            return e.focusable
                                        });
                                        aH([r.find(function(e) {
                                            return e.active
                                        }), r.find(function(e) {
                                            return e.id === b
                                        })].concat(q(r)).filter(Boolean).map(function(e) {
                                            return e.ref.current
                                        }), h)
                                    }
                                }
                                k.current = !1
                            }),
                            onBlur: im(e.onBlur, function() {
                                return E(!1)
                            })
                        }))
                    })
                }),
                aB = "RovingFocusGroupItem",
                a_ = j.forwardRef(function(e, t) {
                    var n = e.__scopeRovingFocusGroup,
                        r = e.focusable,
                        i = void 0 === r || r,
                        a = e.active,
                        o = e.tabStopId,
                        s = e.children,
                        l = ed(e, ["__scopeRovingFocusGroup", "focusable", "active", "tabStopId", "children"]),
                        u = am(),
                        c = o || u,
                        d = aI(aB, n),
                        h = d.currentTabStopId === c,
                        f = aE(n),
                        m = d.onFocusableItemAdd,
                        p = d.onFocusableItemRemove,
                        v = d.currentTabStopId;
                    return j.useEffect(function() {
                        if (i) return m(),
                            function() {
                                return p()
                            }
                    }, [i, m, p]), (0, T.jsx)(ax.ItemSlot, {
                        scope: n,
                        id: c,
                        focusable: i,
                        active: void 0 !== a && a,
                        children: (0, T.jsx)(iS.span, D(B({
                            tabIndex: h ? 0 : -1,
                            "data-orientation": d.orientation
                        }, l), {
                            ref: t,
                            onMouseDown: im(e.onMouseDown, function(e) {
                                i ? d.onItemFocus(c) : e.preventDefault()
                            }),
                            onFocus: im(e.onFocus, function() {
                                return d.onItemFocus(c)
                            }),
                            onKeyDown: im(e.onKeyDown, function(e) {
                                if ("Tab" === e.key && e.shiftKey) return void d.onItemShiftTab();
                                if (e.target === e.currentTarget) {
                                    var t = function(e, t, n) {
                                        var r, i = (r = e.key, "rtl" !== n ? r : "ArrowLeft" === r ? "ArrowRight" : "ArrowRight" === r ? "ArrowLeft" : r);
                                        if (!("vertical" === t && ["ArrowLeft", "ArrowRight"].includes(i)) && !("horizontal" === t && ["ArrowUp", "ArrowDown"].includes(i))) return aP[i]
                                    }(e, d.orientation, d.dir);
                                    if (void 0 !== t) {
                                        if (e.metaKey || e.ctrlKey || e.altKey || e.shiftKey) return;
                                        e.preventDefault();
                                        var n = f().filter(function(e) {
                                            return e.focusable
                                        }).map(function(e) {
                                            return e.ref.current
                                        });
                                        if ("last" === t) n.reverse();
                                        else if ("prev" === t || "next" === t) {
                                            "prev" === t && n.reverse();
                                            var r, i, a = n.indexOf(e.currentTarget);
                                            n = d.loop ? (r = n, i = a + 1, r.map(function(e, t) {
                                                return r[(i + t) % r.length]
                                            })) : n.slice(a + 1)
                                        }
                                        setTimeout(function() {
                                            return aH(n)
                                        })
                                    }
                                }
                            }),
                            children: "function" == typeof s ? s({
                                isCurrentTabStop: h,
                                hasTabStop: null != v
                            }) : s
                        }))
                    })
                });
            a_.displayName = aB;
            var aP = {
                ArrowLeft: "prev",
                ArrowUp: "prev",
                ArrowRight: "next",
                ArrowDown: "next",
                PageUp: "first",
                Home: "first",
                PageDown: "last",
                End: "last"
            };

            function aH(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    n = document.activeElement,
                    r = !0,
                    i = !1,
                    a = void 0;
                try {
                    for (var o, s = e[Symbol.iterator](); !(r = (o = s.next()).done); r = !0) {
                        var l = o.value;
                        if (l === n || (l.focus({
                                preventScroll: t
                            }), document.activeElement !== n)) return
                    }
                } catch (e) {
                    i = !0, a = e
                } finally {
                    try {
                        r || null == s.return || s.return()
                    } finally {
                        if (i) throw a
                    }
                }
            }
            var aL = "Tabs",
                aR = R(id(aL, [ak]), 2),
                aj = aR[0];
            aR[1];
            var aO = ak(),
                aD = R(aj(aL), 2),
                aF = aD[0],
                aU = aD[1],
                az = j.forwardRef(function(e, t) {
                    var n = e.__scopeTabs,
                        r = e.value,
                        i = e.onValueChange,
                        a = e.defaultValue,
                        o = e.orientation,
                        s = void 0 === o ? "horizontal" : o,
                        l = e.dir,
                        u = e.activationMode,
                        c = ed(e, ["__scopeTabs", "value", "onValueChange", "defaultValue", "orientation", "dir", "activationMode"]),
                        d = av(l),
                        h = R(ig({
                            prop: r,
                            onChange: i,
                            defaultProp: null != a ? a : "",
                            caller: aL
                        }), 2),
                        f = h[0],
                        m = h[1];
                    return (0, T.jsx)(aF, {
                        scope: n,
                        baseId: am(),
                        value: f,
                        onValueChange: m,
                        orientation: s,
                        dir: d,
                        activationMode: void 0 === u ? "automatic" : u,
                        children: (0, T.jsx)(iS.div, D(B({
                            dir: d,
                            "data-orientation": s
                        }, c), {
                            ref: t
                        }))
                    })
                });
            az.displayName = aL;
            var aV = "TabsList",
                aG = j.forwardRef(function(e, t) {
                    var n = e.__scopeTabs,
                        r = e.loop,
                        i = ed(e, ["__scopeTabs", "loop"]),
                        a = aU(aV, n),
                        o = aO(n);
                    return (0, T.jsx)(aM, D(B({
                        asChild: !0
                    }, o), {
                        orientation: a.orientation,
                        dir: a.dir,
                        loop: void 0 === r || r,
                        children: (0, T.jsx)(iS.div, D(B({
                            role: "tablist",
                            "aria-orientation": a.orientation
                        }, i), {
                            ref: t
                        }))
                    }))
                });
            aG.displayName = aV;
            var aK = "TabsTrigger",
                aX = j.forwardRef(function(e, t) {
                    var n = e.__scopeTabs,
                        r = e.value,
                        i = e.disabled,
                        a = void 0 !== i && i,
                        o = ed(e, ["__scopeTabs", "value", "disabled"]),
                        s = aU(aK, n),
                        l = aO(n),
                        u = aY(s.baseId, r),
                        c = aq(s.baseId, r),
                        d = r === s.value;
                    return (0, T.jsx)(a_, D(B({
                        asChild: !0
                    }, l), {
                        focusable: !a,
                        active: d,
                        children: (0, T.jsx)(iS.button, D(B({
                            type: "button",
                            role: "tab",
                            "aria-selected": d,
                            "aria-controls": c,
                            "data-state": d ? "active" : "inactive",
                            "data-disabled": a ? "" : void 0,
                            disabled: a,
                            id: u
                        }, o), {
                            ref: t,
                            onMouseDown: im(e.onMouseDown, function(e) {
                                a || 0 !== e.button || !1 !== e.ctrlKey ? e.preventDefault() : s.onValueChange(r)
                            }),
                            onKeyDown: im(e.onKeyDown, function(e) {
                                [" ", "Enter"].includes(e.key) && s.onValueChange(r)
                            }),
                            onFocus: im(e.onFocus, function() {
                                var e = "manual" !== s.activationMode;
                                d || a || !e || s.onValueChange(r)
                            })
                        }))
                    }))
                });
            aX.displayName = aK;
            var aW = "TabsContent",
                aZ = j.forwardRef(function(e, t) {
                    var n = e.__scopeTabs,
                        r = e.value,
                        i = e.forceMount,
                        a = e.children,
                        o = ed(e, ["__scopeTabs", "value", "forceMount", "children"]),
                        s = aU(aW, n),
                        l = aY(s.baseId, r),
                        u = aq(s.baseId, r),
                        c = r === s.value,
                        d = j.useRef(c);
                    return j.useEffect(function() {
                        var e = requestAnimationFrame(function() {
                            return d.current = !1
                        });
                        return function() {
                            return cancelAnimationFrame(e)
                        }
                    }, []), (0, T.jsx)(ib, {
                        present: i || c,
                        children: function(n) {
                            var r = n.present;
                            return (0, T.jsx)(iS.div, D(B({
                                "data-state": c ? "active" : "inactive",
                                "data-orientation": s.orientation,
                                role: "tabpanel",
                                "aria-labelledby": l,
                                hidden: !r,
                                id: u,
                                tabIndex: 0
                            }, o), {
                                ref: t,
                                style: D(B({}, e.style), {
                                    animationDuration: d.current ? "0s" : void 0
                                }),
                                children: r && a
                            }))
                        }
                    })
                });

            function aY(e, t) {
                return "".concat(e, "-trigger-").concat(t)
            }

            function aq(e, t) {
                return "".concat(e, "-content-").concat(t)
            }
            aZ.displayName = aW;
            var aJ = (0, j.createContext)({
                    size: "Medium",
                    variant: "Contained",
                    fitBehavior: "Fill"
                }),
                aQ = {
                    XSmall: ["text-label-small", "height-700"],
                    Small: ["text-label-small", "height-800"],
                    Medium: ["text-label-medium", "height-1000"],
                    Large: ["text-label-medium", "height-1200"]
                },
                a$ = {
                    XSmall: "padding-x-small",
                    Small: "padding-x-small",
                    Medium: "padding-x-medium",
                    Large: "padding-x-large"
                },
                a0 = {
                    XSmall: {
                        Inlined: "",
                        Contained: "padding-top-small"
                    },
                    Small: {
                        Inlined: "",
                        Contained: "padding-top-small"
                    },
                    Medium: {
                        Inlined: "padding-top-xsmall",
                        Contained: "padding-top-medium"
                    },
                    Large: {
                        Inlined: "padding-top-xsmall",
                        Contained: "padding-top-xlarge"
                    }
                },
                a1 = {
                    XSmall: "padding-bottom-small",
                    Small: "padding-bottom-small",
                    Medium: "padding-bottom-medium",
                    Large: "padding-bottom-xlarge"
                },
                a2 = (0, j.forwardRef)(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        s = r.size,
                        l = r.variant,
                        u = r.fitBehavior,
                        c = ed(r, ["children", "className", "size", "variant", "fitBehavior"]),
                        d = R(i, 1)[0],
                        h = (0, j.useMemo)(function() {
                            return {
                                size: s || "Large",
                                variant: l || "Contained",
                                fitBehavior: u || "Fill"
                            }
                        }, [s, l, u]);
                    return O().createElement(aJ.Provider, {
                        value: h
                    }, O().createElement(az, D(B({
                        ref: d
                    }, c), {
                        className: ng("foundation-web-tabs", "flex flex-col", o)
                    }), a))
                }),
                a3 = (0, j.forwardRef)(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        s = ed(r, ["children", "className"]),
                        l = R(i, 1)[0],
                        u = (0, j.useContext)(aJ).fitBehavior,
                        c = (0, j.useRef)(null),
                        d = R((0, j.useState)({
                            width: 0,
                            left: 0,
                            opacity: 0
                        }), 2),
                        h = d[0],
                        f = d[1],
                        m = O().useCallback(function(e) {
                            c.current = e, "function" == typeof l ? l(e) : l && "current" in l && (l.current = e)
                        }, [l]);
                    return (0, j.useEffect)(function() {
                        var e, t = function() {
                            var e = c.current;
                            if (e) {
                                var t = e.querySelector('[data-state="active"]');
                                if (t) {
                                    var n = e.getBoundingClientRect(),
                                        r = t.getBoundingClientRect();
                                    f({
                                        width: r.width,
                                        left: r.left - n.left,
                                        opacity: 1
                                    })
                                }
                            }
                        };
                        t();
                        var n = new MutationObserver(function() {
                                cancelAnimationFrame(e), e = requestAnimationFrame(t)
                            }),
                            r = "u" > typeof ResizeObserver ? new ResizeObserver(t) : null,
                            i = c.current;
                        return i && (n.observe(i, {
                                subtree: !0,
                                attributes: !0,
                                attributeFilter: ["data-state"]
                            }), null == r || r.observe(i)), window.addEventListener("resize", t),
                            function() {
                                cancelAnimationFrame(e), n.disconnect(), null == r || r.disconnect(), window.removeEventListener("resize", t)
                            }
                    }, [a]), O().createElement("div", {
                        className: ng("relative scroll-x", o),
                        style: {
                            scrollbarWidth: "none",
                            msOverflowStyle: "none"
                        }
                    }, O().createElement(aG, D(B({
                        ref: m
                    }, s), {
                        className: ng("flex items-stretch bg-none border-0 stroke-none")
                    }), a), "Fit" === u && O().createElement("div", {
                        "aria-hidden": "true",
                        className: "absolute bottom-[0px] left-[0px] right-[0px] height-[var(--stroke-thick)] bg-[var(--color-stroke-muted)] [z-index:0]"
                    }), O().createElement("div", {
                        className: "absolute bottom-[0px] bg-system-contrast transition-all duration-200 ease-standard-out",
                        style: {
                            height: "var(--stroke-thick)",
                            zIndex: 1,
                            width: "".concat(h.width, "px"),
                            left: "".concat(h.left, "px"),
                            opacity: h.opacity
                        }
                    }))
                }),
                a5 = (0, j.forwardRef)(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        s = r.isDisabled,
                        l = void 0 !== s && s,
                        u = ed(r, ["children", "className", "isDisabled"]),
                        c = R(i, 1)[0],
                        d = (0, j.useContext)(aJ),
                        h = d.size,
                        f = d.variant,
                        m = d.fitBehavior;
                    return O().createElement(aX, D(B({
                        ref: c
                    }, u), {
                        disabled: l,
                        style: {
                            borderBottom: "var(--stroke-thick) solid var(--color-stroke-muted)",
                            borderTop: "none",
                            borderLeft: "none",
                            borderRight: "none"
                        },
                        className: ng("relative flex items-center justify-center cursor-pointer bg-none shrink-0", rZ, aQ[h], "Fill" === m ? "grow-1 ".concat(a$[h]) : "", a0[h][f], a1[h], l && "opacity-[0.5]", o)
                    }), O().createElement(rY, null), O().createElement("div", {
                        className: "flex items-center justify-center height-600 relative"
                    }, a))
                }),
                a4 = (0, j.forwardRef)(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        s = ed(r, ["children", "className"]),
                        l = R(i, 1)[0];
                    return O().createElement(aZ, D(B({
                        ref: l
                    }, s), {
                        className: ng("padding-top-large", "outline-none", o)
                    }), a)
                }),
                a6 = {
                    Neutral: "bg-shift-200",
                    Standard: "bg-shift-200",
                    Contrast: "bg-system-contrast",
                    Emphasis: "bg-system-emphasis",
                    Success: "bg-[rgb(from_var(--color-system-success)_r_g_b_/_0.2)]",
                    Warning: "bg-[rgb(from_var(--color-system-warning)_r_g_b_/_0.2)]",
                    Alert: "bg-[rgb(from_var(--color-system-alert)_r_g_b_/_0.2)]",
                    OverMediaLight: "bg-[var(--light-mode-over-media-0)]",
                    OverMedia: "bg-over-media-0"
                },
                a8 = {
                    Neutral: "content-emphasis",
                    Standard: "content-emphasis",
                    Contrast: "content-inverse-emphasis",
                    Emphasis: "content-[var(--dark-mode-content-emphasis)]",
                    Success: "content-emphasis",
                    Warning: "content-emphasis",
                    Alert: "content-emphasis",
                    OverMediaLight: "content-[var(--light-mode-content-emphasis)]",
                    OverMedia: "content-emphasis"
                },
                a7 = {
                    Neutral: "content-emphasis",
                    Standard: "content-emphasis",
                    Contrast: "content-inverse-emphasis",
                    Emphasis: "content-[var(--dark-mode-content-emphasis)]",
                    Success: "content-system-success",
                    Warning: "content-system-warning",
                    Alert: "content-system-alert",
                    OverMediaLight: "content-[var(--light-mode-content-emphasis)]",
                    OverMedia: "content-emphasis"
                },
                a9 = {
                    Neutral: "stroke-none",
                    Standard: "stroke-none",
                    Contrast: "stroke-none",
                    Emphasis: "stroke-none",
                    Success: "stroke-none",
                    Warning: "stroke-none",
                    Alert: "stroke-none",
                    OverMediaLight: "stroke-none",
                    OverMedia: "stroke-none"
                },
                oe = {
                    Small: "height-600",
                    XSmall: "height-400"
                },
                ot = {
                    Small: "padding-x-small",
                    XSmall: "padding-x-xsmall"
                },
                on = {
                    Small: "width-600",
                    XSmall: "width-400"
                },
                or = {
                    Small: "text-label-small",
                    XSmall: "text-caption-small"
                },
                oi = {
                    Small: "padding-y-xsmall",
                    XSmall: "padding-y-none"
                },
                oa = {
                    Small: "XSmall",
                    XSmall: "XSmall"
                },
                oo = {
                    Pill: "radius-circle",
                    Box: "radius-small"
                },
                os = O().forwardRef(function(e, t) {
                    var n = ef([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.className,
                        o = r.label,
                        s = r.variant,
                        l = void 0 === s ? "Standard" : s,
                        u = r.icon,
                        c = r.iconPosition,
                        d = void 0 === c ? "Leading" : c,
                        h = r.size,
                        f = void 0 === h ? "Small" : h,
                        m = r.shape,
                        p = ed(r, ["className", "label", "variant", "icon", "iconPosition", "size", "shape"]),
                        v = R(i, 1)[0],
                        g = u && !o,
                        b = "padding-x-xxsmall";
                    u && (b = "Leading" === d ? "padding-right-xxsmall" : "padding-left-xxsmall");
                    var y = u && O().createElement(rW, {
                        name: u,
                        size: oa[f],
                        className: a7[l]
                    });
                    return O().createElement("div", D(B({
                        ref: v
                    }, p), {
                        className: ng("foundation-web-badge flex items-center select-none gap-[var(--size-150)]", oo[void 0 === m ? "Pill" : m], oe[f], g ? [on[f], "justify-center"] : ["width-[fit-content]", ot[f]], a6[l], a8[l], a9[l], a)
                    }), "Leading" === d && y, o && O().createElement("span", {
                        className: ng("text-no-wrap text-truncate-split", or[f], oi[f], b, a8[l])
                    }, o), "Trailing" === d && y)
                });
            os.displayName = "Badge";
            var ol = function(e) {
                    var t = e.activeTab,
                        n = e.tabs,
                        r = e.onSelectTab,
                        i = e.children;
                    return (0, T.jsxs)(a2, {
                        value: t,
                        variant: "Contained",
                        size: "Large",
                        fitBehavior: "Fill",
                        onValueChange: function(e) {
                            var t = n.find(function(t) {
                                return t.name === e
                            });
                            t && r(t.name)
                        },
                        children: [(0, T.jsx)(a3, {
                            className: "radius-none overflow-hidden",
                            children: n.map(function(e) {
                                return (0, T.jsx)(a5, {
                                    value: e.name,
                                    children: (0, T.jsxs)("span", {
                                        className: "flex items-center justify-center gap-small",
                                        children: [(0, T.jsx)("span", {
                                            children: e.label
                                        }), e.count ? (0, T.jsx)(os, {
                                            label: String(e.count),
                                            variant: "Contrast"
                                        }) : null]
                                    })
                                }, e.name)
                            })
                        }), (0, T.jsx)(a4, {
                            value: t,
                            style: {
                                paddingTop: 0
                            },
                            children: i
                        })]
                    })
                },
                ou = function(e) {
                    var t, n, r, i = e.translate,
                        a = e.renderThumbnail,
                        o = e.formatListDate,
                        s = e.formatDetailDate,
                        l = rK({
                            translate: i
                        }),
                        u = (null == (n = (0, nw.getDeviceMeta)()) ? void 0 : n.isInApp) === !0,
                        c = null != (t = null == (r = l.page) ? void 0 : r.collection.length) ? t : 0;
                    return (0, T.jsxs)("div", {
                        className: "private-message-page margin-x-auto padding-medium",
                        children: [u ? null : (0, T.jsx)("h1", {
                            className: "text-heading-large content-emphasis margin-top-none margin-bottom-medium",
                            children: i("Heading.Message")
                        }), (0, T.jsxs)(ol, {
                            activeTab: l.route.tab,
                            tabs: l.tabs,
                            onSelectTab: l.openTab,
                            children: [(0, T.jsx)(i4, {
                                translate: i,
                                activeTab: l.route.tab,
                                moduleState: l.moduleState,
                                selectedCount: l.selectedMessageIds.size,
                                totalCount: c,
                                pagination: l.pagination,
                                onToggleSelectAll: l.toggleSelectAll,
                                onMarkArchive: function(e) {
                                    l.markArchive(e)
                                },
                                onMarkRead: function(e) {
                                    l.markRead(e)
                                },
                                onBack: l.backToList,
                                onChangePage: l.changePage
                            }), l.loading ? (0, T.jsx)("div", {
                                className: "flex justify-center padding-xxlarge",
                                children: (0, T.jsx)(ny, {
                                    ariaLabel: i("Label.Loading"),
                                    variant: "Indeterminate",
                                    size: "Medium"
                                })
                            }) : null, !l.loading && l.error ? (0, T.jsx)("div", {
                                className: "bg-surface-100 stroke-standard stroke-muted radius-medium padding-large text-body-large content-system-alert",
                                children: l.error
                            }) : null, l.loading || l.error || l.moduleState !== nk ? null : l.route.tab === nS ? (0, T.jsx)(ad, {
                                translate: i,
                                renderThumbnail: a,
                                formatListDate: o,
                                page: l.page
                            }) : (0, T.jsx)(au, {
                                translate: i,
                                renderThumbnail: a,
                                formatListDate: o,
                                page: l.page,
                                activeTab: l.route.tab,
                                selectedMessageIds: l.selectedMessageIds,
                                onToggleSelection: l.toggleMessageSelection,
                                onOpenMessage: function(e, t) {
                                    l.openMessage(e, t)
                                }
                            }), l.loading || l.error || l.moduleState !== nT ? null : (0, T.jsx)(ai, {
                                translate: i,
                                renderThumbnail: a,
                                formatDetailDate: s,
                                message: l.selectedMessage,
                                activeTab: l.route.tab
                            })]
                        }), (0, T.jsx)(is, {
                            feedback: l.feedback,
                            onClose: l.dismissFeedback
                        })]
                    })
                },
                oc = JSON.parse('{"P":["Feature.Messages","Feature.ProfileBadges"]}').P,
                od = function(e) {
                    var t = e.userId,
                        n = e.altName;
                    return (0, T.jsx)(nv.Thumbnail2d, {
                        targetId: t,
                        type: nv.ThumbnailTypes.avatarHeadshot,
                        altName: n
                    })
                },
                oh = function() {
                    var e = np("Feature.Messages"),
                        t = np("Feature.ProfileBadges");
                    return (0, T.jsx)(ou, {
                        translate: function(n, r) {
                            return e.has(n) ? e(n, r) : t(n, r)
                        },
                        renderThumbnail: od,
                        formatListDate: nq,
                        formatDetailDate: nJ
                    })
                },
                of = function() {
                    var e;
                    return null != (e = document.getElementById("private-message")) ? e : document.getElementById("private-message-web-app")
                };
            I()(function() {
                var e = of();
                e && ("private-message-web-app" === e.id && e.classList.add("messages-container"), (0, M.renderWithErrorBoundary)((0, T.jsx)(tc, {
                    namespaces: oc,
                    children: (0, T.jsx)(oh, {})
                }), e))
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "PrivateMessage");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/privateMessage-861c824e881bc048.js.map