! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "3d702414866676d96cf449ded9208e279b8ed64d"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "b022d190-c96e-4e88-98a5-59427786afe4", e._sentryDebugIdIdentifier = "sentry-dbid-b022d190-c96e-4e88-98a5-59427786afe4")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e, t, n, r, i, o, u, a, l, s, c, f, d, v, p, y = {},
        h = {};

    function b(e) {
        var t = h[e];
        if (void 0 !== t) return t.exports;
        var n = h[e] = {
            exports: {}
        };
        return y[e](n, n.exports, b), n.exports
    }
    b.n = function(e) {
        var t = e && e.__esModule ? function() {
            return e.default
        } : function() {
            return e
        };
        return b.d(t, {
            a: t
        }), t
    }, b.d = function(e, t) {
        for (var n in t) b.o(t, n) && !b.o(e, n) && Object.defineProperty(e, n, {
            enumerable: !0,
            get: t[n]
        })
    }, b.o = function(e, t) {
        return Object.prototype.hasOwnProperty.call(e, t)
    }, b.rv = function() {
        return "1.7.12"
    }, b.ruid = "bundler=rspack@1.7.12";
    var m = function(e) {
        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
            n = Number.parseInt(e, t);
        return Number.isNaN(n) ? null : n
    };

    function w(e, t, n, r, i, o, u) {
        try {
            var a = e[o](u),
                l = a.value
        } catch (e) {
            n(e);
            return
        }
        a.done ? t(l) : Promise.resolve(l).then(r, i)
    }

    function g(e) {
        return function() {
            var t = this,
                n = arguments;
            return new Promise(function(r, i) {
                var o = e.apply(t, n);

                function u(e) {
                    w(o, r, i, u, a, "next", e)
                }

                function a(e) {
                    w(o, r, i, u, a, "throw", e)
                }
                u(void 0)
            })
        }
    }

    function _(e, t) {
        var n, r, i, o = {
                label: 0,
                sent: function() {
                    if (1 & i[0]) throw i[1];
                    return i[1]
                },
                trys: [],
                ops: []
            },
            u = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
            a = Object.defineProperty;
        return a(u, "next", {
            value: l(0)
        }), a(u, "throw", {
            value: l(1)
        }), a(u, "return", {
            value: l(2)
        }), "function" == typeof Symbol && a(u, Symbol.iterator, {
            value: function() {
                return this
            }
        }), u;

        function l(a) {
            return function(l) {
                var s = [a, l];
                if (n) throw TypeError("Generator is already executing.");
                for (; u && (u = 0, s[0] && (o = 0)), o;) try {
                    if (n = 1, r && (i = 2 & s[0] ? r.return : s[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, s[1])).done) return i;
                    switch (r = 0, i && (s = [2 & s[0], i.value]), s[0]) {
                        case 0:
                        case 1:
                            i = s;
                            break;
                        case 4:
                            return o.label++, {
                                value: s[1],
                                done: !1
                            };
                        case 5:
                            o.label++, r = s[1], s = [0];
                            continue;
                        case 7:
                            s = o.ops.pop(), o.trys.pop();
                            continue;
                        default:
                            if (!(i = (i = o.trys).length > 0 && i[i.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                o = 0;
                                continue
                            }
                            if (3 === s[0] && (!i || s[1] > i[0] && s[1] < i[3])) {
                                o.label = s[1];
                                break
                            }
                            if (6 === s[0] && o.label < i[1]) {
                                o.label = i[1], i = s;
                                break
                            }
                            if (i && o.label < i[2]) {
                                o.label = i[2], o.ops.push(s);
                                break
                            }
                            i[2] && o.ops.pop(), o.trys.pop();
                            continue
                    }
                    s = t.call(e, o)
                } catch (e) {
                    s = [6, e], r = 0
                } finally {
                    n = i = 0
                }
                if (5 & s[0]) throw s[1];
                return {
                    value: s[0] ? s[1] : void 0,
                    done: !0
                }
            }
        }
    }

    function O(e) {
        return (O = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
            return e.__proto__ || Object.getPrototypeOf(e)
        })(e)
    }

    function S() {
        try {
            var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
        } catch (e) {}
        return (S = function() {
            return !!e
        })()
    }

    function z(e) {
        return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
    }

    function P(e, t, n) {
        t = O(t);
        var r = S() ? Reflect.construct(t, n || [], O(e).constructor) : t.apply(e, n);
        if (r && ("object" === z(r) || "function" == typeof r)) return r;
        if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
        return e
    }

    function j(e, t) {
        return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
    }

    function x(e, t) {
        if (!j(e, t)) throw TypeError("Cannot call a class as a function")
    }

    function k(e, t) {
        return (k = Object.setPrototypeOf || function(e, t) {
            return e.__proto__ = t, e
        })(e, t)
    }

    function E(e, t) {
        if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
        e.prototype = Object.create(t && t.prototype, {
            constructor: {
                value: e,
                writable: !0,
                configurable: !0
            }
        }), t && k(e, t)
    }

    function T(e, t, n) {
        return (T = S() ? Reflect.construct : function(e, t, n) {
            var r = [null];
            r.push.apply(r, t);
            var i = new(Function.bind.apply(e, r));
            return n && k(i, n.prototype), i
        }).apply(null, arguments)
    }

    function I(e) {
        var t = "function" == typeof Map ? new Map : void 0;
        return (I = function(e) {
            if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
            if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
            if (void 0 !== t) {
                if (t.has(e)) return t.get(e);
                t.set(e, n)
            }

            function n() {
                return T(e, arguments, O(this).constructor)
            }
            return n.prototype = Object.create(e.prototype, {
                constructor: {
                    value: n,
                    enumerable: !1,
                    writable: !0,
                    configurable: !0
                }
            }), k(n, e)
        })(e)
    }

    function B(e, t, n) {
        function r(n, r) {
            var i, o;
            for (var a in Object.defineProperty(n, "_zod", {
                    value: null != (i = n._zod) ? i : {},
                    enumerable: !1
                }), null != (o = n._zod).traits || (o.traits = new Set), n._zod.traits.add(e), t(n, r), u.prototype) a in n || Object.defineProperty(n, a, {
                value: u.prototype[a].bind(n)
            });
            n._zod.constr = u, n._zod.def = r
        }
        var i, o = function(e) {
            function t() {
                return x(this, t), P(this, t, arguments)
            }
            return E(t, e), t
        }(null != (i = null == n ? void 0 : n.Parent) ? i : Object);

        function u(e) {
            var t = (null == n ? void 0 : n.Parent) ? new o : this;
            r(t, e), null != (s = t._zod).deferred || (s.deferred = []);
            var i = !0,
                u = !1,
                a = void 0;
            try {
                for (var l, s, c, f = t._zod.deferred[Symbol.iterator](); !(i = (c = f.next()).done); i = !0)(0, c.value)()
            } catch (e) {
                u = !0, a = e
            } finally {
                try {
                    i || null == f.return || f.return()
                } finally {
                    if (u) throw a
                }
            }
            return t
        }
        return Object.defineProperty(o, "name", {
            value: e
        }), Object.defineProperty(u, "init", {
            value: r
        }), Object.defineProperty(u, Symbol.hasInstance, {
            value: function(t) {
                var r, i;
                return !!((null == n ? void 0 : n.Parent) && j(t, n.Parent)) || (null == t || null == (i = t._zod) || null == (r = i.traits) ? void 0 : r.has(e))
            }
        }), Object.defineProperty(u, "name", {
            value: e
        }), u
    }
    Object.freeze({
        status: "aborted"
    }), Symbol("zod_brand");
    var N = function(e) {
        function t() {
            return x(this, t), P(this, t, ["Encountered Promise during synchronous parse. Use .parseAsync() instead."])
        }
        return E(t, e), t
    }(I(Error));
    I(Error);
    var A = {};

    function V(e) {
        return e && Object.assign(A, e), A
    }

    function M(e, t, n) {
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
                M(e, t, n[t])
            })
        }
        return e
    }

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

    function R(e, t) {
        (null == t || t > e.length) && (t = e.length);
        for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
        return r
    }

    function C(e, t) {
        if (e) {
            if ("string" == typeof e) return R(e, t);
            var n = Object.prototype.toString.call(e).slice(8, -1);
            if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
            if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return R(e, t)
        }
    }

    function $(e) {
        return function(e) {
            if (Array.isArray(e)) return R(e)
        }(e) || function(e) {
            if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
        }(e) || C(e) || function() {
            throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }

    function U(e, t) {
        return (void 0 === t ? "undefined" : z(t)) === "bigint" ? t.toString() : t
    }

    function F(e) {
        return {
            get value() {
                var t = e();
                return Object.defineProperty(this, "value", {
                    value: t
                }), t
            }
        }
    }
    var L = Symbol("evaluating");

    function G(e, t, n) {
        var r = void 0;
        Object.defineProperty(e, t, {
            get: function() {
                if (r !== L) return void 0 === r && (r = L, r = n()), r
            },
            set: function(n) {
                Object.defineProperty(e, t, {
                    value: n
                })
            },
            configurable: !0
        })
    }
    var W = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n]
    };

    function q(e) {
        if (!e) return {};
        if ("string" == typeof e) return {
            error: function() {
                return e
            }
        };
        if ((null == e ? void 0 : e.message) !== void 0) {
            if ((null == e ? void 0 : e.error) !== void 0) throw Error("Cannot specify both `message` and `error` params");
            e.error = e.message
        }
        return (delete e.message, "string" == typeof e.error) ? D(Z({}, e), {
            error: function() {
                return e.error
            }
        }) : e
    }

    function H(e) {
        var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
        if (!0 === e.aborted) return !0;
        for (var r = n; r < e.issues.length; r++)
            if ((null == (t = e.issues[r]) ? void 0 : t.continue) !== !0) return !0;
        return !1
    }

    function K(e) {
        return "string" == typeof e ? e : null == e ? void 0 : e.message
    }

    function J(e, t, n) {
        var r, i, o, u, a, l, s, c, f, d, v, p = D(Z({}, e), {
            path: null != (r = e.path) ? r : []
        });
        return e.message || (p.message = null != (i = null != (o = null != (u = null != (a = K(null == (c = e.inst) || null == (s = c._zod.def) || null == (l = s.error) ? void 0 : l.call(s, e))) ? a : K(null == t || null == (f = t.error) ? void 0 : f.call(t, e))) ? u : K(null == (d = n.customError) ? void 0 : d.call(n, e))) ? o : K(null == (v = n.localeError) ? void 0 : v.call(n, e))) ? i : "Invalid input"), delete p.inst, delete p.continue, (null == t ? void 0 : t.reportInput) || delete p.input, p
    }
    F(function() {
        var e, t;
        if ("u" > typeof navigator && (null == (t = navigator) || null == (e = t.userAgent) ? void 0 : e.includes("Cloudflare"))) return !1;
        try {
            return Function(""), !0
        } catch (e) {
            return !1
        }
    });
    var X = function(e, t) {
            e.name = "$ZodError", Object.defineProperty(e, "_zod", {
                value: e._zod,
                enumerable: !1
            }), Object.defineProperty(e, "issues", {
                value: t,
                enumerable: !1
            }), e.message = JSON.stringify(t, U, 2), Object.defineProperty(e, "toString", {
                value: function() {
                    return e.message
                },
                enumerable: !1
            })
        },
        Y = B("$ZodError", X),
        Q = B("$ZodError", X, {
            Parent: Error
        }),
        ee = (e = Q, function(t, n, r, i) {
            var o = r ? Object.assign(r, {
                    async: !1
                }) : {
                    async: !1
                },
                u = t._zod.run({
                    value: n,
                    issues: []
                }, o);
            if (j(u, Promise)) throw new N;
            if (u.issues.length) {
                var a, l = new(null != (a = null == i ? void 0 : i.Err) ? a : e)(u.issues.map(function(e) {
                    return J(e, o, V())
                }));
                throw W(l, null == i ? void 0 : i.callee), l
            }
            return u.value
        }),
        et = (t = Q, function(e, n, r, i) {
            return g(function() {
                var o, u, a, l;
                return _(this, function(s) {
                    switch (s.label) {
                        case 0:
                            if (o = r ? Object.assign(r, {
                                    async: !0
                                }) : {
                                    async: !0
                                }, !j(u = e._zod.run({
                                    value: n,
                                    issues: []
                                }, o), Promise)) return [3, 2];
                            return [4, u];
                        case 1:
                            u = s.sent(), s.label = 2;
                        case 2:
                            if (u.issues.length) throw W(l = new(null != (a = null == i ? void 0 : i.Err) ? a : t)(u.issues.map(function(e) {
                                return J(e, o, V())
                            })), null == i ? void 0 : i.callee), l;
                            return [2, u.value]
                    }
                })
            })()
        }),
        en = (n = Q, function(e, t, r) {
            var i = r ? D(Z({}, r), {
                    async: !1
                }) : {
                    async: !1
                },
                o = e._zod.run({
                    value: t,
                    issues: []
                }, i);
            if (j(o, Promise)) throw new N;
            return o.issues.length ? {
                success: !1,
                error: new(null != n ? n : Y)(o.issues.map(function(e) {
                    return J(e, i, V())
                }))
            } : {
                success: !0,
                data: o.value
            }
        }),
        er = (r = Q, function(e, t, n) {
            return g(function() {
                var i, o;
                return _(this, function(u) {
                    switch (u.label) {
                        case 0:
                            if (i = n ? Object.assign(n, {
                                    async: !0
                                }) : {
                                    async: !0
                                }, !j(o = e._zod.run({
                                    value: t,
                                    issues: []
                                }, i), Promise)) return [3, 2];
                            return [4, o];
                        case 1:
                            o = u.sent(), u.label = 2;
                        case 2:
                            return [2, o.issues.length ? {
                                success: !1,
                                error: new r(o.issues.map(function(e) {
                                    return J(e, i, V())
                                }))
                            } : {
                                success: !0,
                                data: o.value
                            }]
                    }
                })
            })()
        });
    RegExp('^[^\\s@"]{1,64}@[^\\s@]{1,255}$', "u");
    var ei = /^-?\d+(?:\.\d+)?/,
        eo = /^(?:true|false)$/i,
        eu = {
            major: 4,
            minor: 1,
            patch: 11
        },
        ea = B("$ZodType", function(e, t) {
            null != e || (e = {}), e._zod.def = t, e._zod.bag = e._zod.bag || {}, e._zod.version = eu;
            var n, r = $(null != (a = e._zod.def.checks) ? a : []);
            e._zod.traits.has("$ZodCheck") && r.unshift(e);
            var i = !0,
                o = !1,
                u = void 0;
            try {
                for (var a, l, s, c = r[Symbol.iterator](); !(i = (s = c.next()).done); i = !0) {
                    var f = s.value,
                        d = !0,
                        v = !1,
                        p = void 0;
                    try {
                        for (var y, h = f._zod.onattach[Symbol.iterator](); !(d = (y = h.next()).done); d = !0)(0, y.value)(e)
                    } catch (e) {
                        v = !0, p = e
                    } finally {
                        try {
                            d || null == h.return || h.return()
                        } finally {
                            if (v) throw p
                        }
                    }
                }
            } catch (e) {
                o = !0, u = e
            } finally {
                try {
                    i || null == c.return || c.return()
                } finally {
                    if (o) throw u
                }
            }
            if (0 === r.length) null != (l = e._zod).deferred || (l.deferred = []), null == (n = e._zod.deferred) || n.push(function() {
                e._zod.run = e._zod.parse
            });
            else {
                var b = function(e, t, n) {
                        var r = H(e),
                            i = !0,
                            o = !1,
                            u = void 0;
                        try {
                            for (var a, l, s = t[Symbol.iterator](); !(i = (l = s.next()).done); i = !0) ! function() {
                                var t = l.value;
                                if (t._zod.def.when) {
                                    if (!t._zod.def.when(e)) return
                                } else if (r) return;
                                var i = e.issues.length,
                                    o = t._zod.check(e);
                                if (j(o, Promise) && (null == n ? void 0 : n.async) === !1) throw new N;
                                if (a || j(o, Promise)) a = (null != a ? a : Promise.resolve()).then(function() {
                                    return g(function() {
                                        return _(this, function(t) {
                                            switch (t.label) {
                                                case 0:
                                                    return [4, o];
                                                case 1:
                                                    if (t.sent(), e.issues.length === i) return [2];
                                                    return r || (r = H(e, i)), [2]
                                            }
                                        })
                                    })()
                                });
                                else {
                                    if (e.issues.length === i) return;
                                    r || (r = H(e, i))
                                }
                            }()
                        } catch (e) {
                            o = !0, u = e
                        } finally {
                            try {
                                i || null == s.return || s.return()
                            } finally {
                                if (o) throw u
                            }
                        }
                        return a ? a.then(function() {
                            return e
                        }) : e
                    },
                    m = function(t, n, i) {
                        if (H(t)) return t.aborted = !0, t;
                        var o = b(n, r, i);
                        if (j(o, Promise)) {
                            if (!1 === i.async) throw new N;
                            return o.then(function(t) {
                                return e._zod.parse(t, i)
                            })
                        }
                        return e._zod.parse(o, i)
                    };
                e._zod.run = function(t, n) {
                    if (n.skipChecks) return e._zod.parse(t, n);
                    if ("backward" === n.direction) {
                        var i = e._zod.parse({
                            value: t.value,
                            issues: []
                        }, D(Z({}, n), {
                            skipChecks: !0
                        }));
                        return j(i, Promise) ? i.then(function(e) {
                            return m(e, t, n)
                        }) : m(i, t, n)
                    }
                    var o = e._zod.parse(t, n);
                    if (j(o, Promise)) {
                        if (!1 === n.async) throw new N;
                        return o.then(function(e) {
                            return b(e, r, n)
                        })
                    }
                    return b(o, r, n)
                }
            }
            e["~standard"] = {
                validate: function(t) {
                    try {
                        var n, r = en(e, t);
                        return r.success ? {
                            value: r.data
                        } : {
                            issues: null == (n = r.error) ? void 0 : n.issues
                        }
                    } catch (n) {
                        return er(e, t).then(function(e) {
                            var t;
                            return e.success ? {
                                value: e.data
                            } : {
                                issues: null == (t = e.error) ? void 0 : t.issues
                            }
                        })
                    }
                },
                vendor: "zod",
                version: 1
            }
        }),
        el = B("$ZodNumber", function(e, t) {
            var n;
            ea.init(e, t), e._zod.pattern = null != (n = e._zod.bag.pattern) ? n : ei, e._zod.parse = function(n, r) {
                if (t.coerce) try {
                    n.value = Number(n.value)
                } catch (e) {}
                var i = n.value;
                if ("number" == typeof i && !Number.isNaN(i) && Number.isFinite(i)) return n;
                var o = "number" == typeof i ? Number.isNaN(i) ? "NaN" : Number.isFinite(i) ? void 0 : "Infinity" : void 0;
                return n.issues.push(Z({
                    expected: "number",
                    code: "invalid_type",
                    input: i,
                    inst: e
                }, o ? {
                    received: o
                } : {})), n
            }
        }),
        es = B("$ZodBoolean", function(e, t) {
            ea.init(e, t), e._zod.pattern = eo, e._zod.parse = function(n, r) {
                if (t.coerce) try {
                    n.value = !!n.value
                } catch (e) {}
                var i = n.value;
                return "boolean" == typeof i || n.issues.push({
                    expected: "boolean",
                    code: "invalid_type",
                    input: i,
                    inst: e
                }), n
            }
        });

    function ec(e, t, n, r) {
        if (e.issues.length) {
            var i;
            (i = t.issues).push.apply(i, $(e.issues.map(function(e) {
                return null != e.path || (e.path = []), e.path.unshift(n), e
            })))
        }
        void 0 === e.value ? n in r && (t.value[n] = void 0) : t.value[n] = e.value
    }
    var ef = B("$ZodObject", function(e, t) {
        ea.init(e, t);
        var n, r = Object.getOwnPropertyDescriptor(t, "shape");
        if (!(null == r ? void 0 : r.get)) {
            var i = t.shape;
            Object.defineProperty(t, "shape", {
                get: function() {
                    var e = Z({}, i);
                    return Object.defineProperty(t, "shape", {
                        value: e
                    }), e
                }
            })
        }
        var o = F(function() {
            return function(e) {
                var t, n = Object.keys(e.shape),
                    r = !0,
                    i = !1,
                    o = void 0;
                try {
                    for (var u, a = n[Symbol.iterator](); !(r = (u = a.next()).done); r = !0) {
                        var l, s, c, f, d = u.value;
                        if (!(null == (f = e.shape) || null == (c = f[d]) || null == (s = c._zod) || null == (l = s.traits) ? void 0 : l.has("$ZodType"))) throw Error('Invalid element at key "'.concat(d, '": expected a Zod schema'))
                    }
                } catch (e) {
                    i = !0, o = e
                } finally {
                    try {
                        r || null == a.return || a.return()
                    } finally {
                        if (i) throw o
                    }
                }
                var v = Object.keys(t = e.shape).filter(function(e) {
                    return "optional" === t[e]._zod.optin && "optional" === t[e]._zod.optout
                });
                return D(Z({}, e), {
                    keys: n,
                    keySet: new Set(n),
                    numKeys: n.length,
                    optionalKeys: new Set(v)
                })
            }(t)
        });
        G(e._zod, "propValues", function() {
            var e = t.shape,
                n = {};
            for (var r in e) {
                var i = e[r]._zod;
                if (i.values) {
                    null != n[r] || (n[r] = new Set);
                    var o = !0,
                        u = !1,
                        a = void 0;
                    try {
                        for (var l, s, c = i.values[Symbol.iterator](); !(o = (s = c.next()).done); o = !0) {
                            var f = s.value;
                            n[r].add(f)
                        }
                    } catch (e) {
                        u = !0, a = e
                    } finally {
                        try {
                            o || null == c.return || c.return()
                        } finally {
                            if (u) throw a
                        }
                    }
                }
            }
            return n
        });
        var u = t.catchall;
        e._zod.parse = function(t, r) {
            null != n || (n = o.value);
            var i = t.value;
            if (!((void 0 === (d = i) ? "undefined" : z(d)) === "object" && null !== d && !Array.isArray(d))) return t.issues.push({
                expected: "object",
                code: "invalid_type",
                input: i,
                inst: e
            }), t;
            t.value = {};
            var a = [],
                l = n.shape,
                s = !0,
                c = !1,
                f = void 0;
            try {
                for (var d, v, p = n.keys[Symbol.iterator](); !(s = (v = p.next()).done); s = !0) ! function() {
                    var e = v.value,
                        n = l[e]._zod.run({
                            value: i[e],
                            issues: []
                        }, r);
                    j(n, Promise) ? a.push(n.then(function(n) {
                        return ec(n, t, e, i)
                    })) : ec(n, t, e, i)
                }()
            } catch (e) {
                c = !0, f = e
            } finally {
                try {
                    s || null == p.return || p.return()
                } finally {
                    if (c) throw f
                }
            }
            return u ? function(e, t, n, r, i, o) {
                var u = [],
                    a = i.keySet,
                    l = i.catchall._zod,
                    s = l.def.type,
                    c = !0,
                    f = !1,
                    d = void 0;
                try {
                    for (var v, p = Object.keys(t)[Symbol.iterator](); !(c = (v = p.next()).done); c = !0) ! function() {
                        var i = v.value;
                        if (!a.has(i)) {
                            if ("never" === s) return u.push(i);
                            var o = l.run({
                                value: t[i],
                                issues: []
                            }, r);
                            j(o, Promise) ? e.push(o.then(function(e) {
                                return ec(e, n, i, t)
                            })) : ec(o, n, i, t)
                        }
                    }()
                } catch (e) {
                    f = !0, d = e
                } finally {
                    try {
                        c || null == p.return || p.return()
                    } finally {
                        if (f) throw d
                    }
                }
                return (u.length && n.issues.push({
                    code: "unrecognized_keys",
                    keys: u,
                    input: t,
                    inst: o
                }), e.length) ? Promise.all(e).then(function() {
                    return n
                }) : n
            }(a, i, t, r, o.value, e) : a.length ? Promise.all(a).then(function() {
                return t
            }) : t
        }
    });

    function ed(e, t) {
        return e.issues.length && void 0 === t ? {
            issues: [],
            value: void 0
        } : e
    }
    var ev = B("$ZodOptional", function(e, t) {
        ea.init(e, t), e._zod.optin = "optional", e._zod.optout = "optional", G(e._zod, "values", function() {
            return t.innerType._zod.values ? new Set($(t.innerType._zod.values).concat([void 0])) : void 0
        }), G(e._zod, "pattern", function() {
            var e, n, r, i = t.innerType._zod.pattern;
            return i ? new RegExp("^(".concat((n = +!!(e = i.source).startsWith("^"), r = e.endsWith("$") ? e.length - 1 : e.length, e.slice(n, r)), ")?$")) : void 0
        }), e._zod.parse = function(e, n) {
            if ("optional" === t.innerType._zod.optin) {
                var r = t.innerType._zod.run(e, n);
                return j(r, Promise) ? r.then(function(t) {
                    return ed(t, e.value)
                }) : ed(r, e.value)
            }
            return void 0 === e.value ? e : t.innerType._zod.run(e, n)
        }
    });
    Symbol("ZodOutput"), Symbol("ZodInput");
    var ep = B("ZodMiniType", function(e, t) {
            if (!e._zod) throw Error("Uninitialized schema in ZodMiniType.");
            ea.init(e, t), e.def = t, e.type = t.type, e.parse = function(t, n) {
                return ee(e, t, n, {
                    callee: e.parse
                })
            }, e.safeParse = function(t, n) {
                return en(e, t, n)
            }, e.parseAsync = function(t, n) {
                return g(function() {
                    return _(this, function(r) {
                        return [2, et(e, t, n, {
                            callee: e.parseAsync
                        })]
                    })
                })()
            }, e.safeParseAsync = function(t, n) {
                return g(function() {
                    return _(this, function(r) {
                        return [2, er(e, t, n)]
                    })
                })()
            }, e.check = function() {
                for (var n, r = arguments.length, i = Array(r), o = 0; o < r; o++) i[o] = arguments[o];
                return e.clone(D(Z({}, t), {
                    checks: $(null != (n = t.checks) ? n : []).concat($(i.map(function(e) {
                        return "function" == typeof e ? {
                            _zod: {
                                check: e,
                                def: {
                                    check: "custom"
                                },
                                onattach: []
                            }
                        } : e
                    })))
                }))
            }, e.clone = function(t, n) {
                var r;
                return r = new e._zod.constr(null != t ? t : e._zod.def), (!t || (null == n ? void 0 : n.parent)) && (r._zod.parent = e), r
            }, e.brand = function() {
                return e
            }, e.register = function(t, n) {
                return t.add(e, n), e
            }
        }),
        ey = B("ZodMiniNumber", function(e, t) {
            el.init(e, t), ep.init(e, t)
        });

    function eh(e) {
        return new ey(Z({
            type: "number",
            checks: []
        }, q(e)))
    }
    var eb = B("ZodMiniBoolean", function(e, t) {
            es.init(e, t), ep.init(e, t)
        }),
        em = B("ZodMiniObject", function(e, t) {
            ef.init(e, t), ep.init(e, t), G(e, "shape", function() {
                return t.shape
            })
        }),
        ew = B("ZodMiniOptional", function(e, t) {
            ev.init(e, t), ep.init(e, t)
        });

    function eg(e) {
        return new ew({
            type: "optional",
            innerType: e
        })
    }
    var e_ = window.Roblox["core-scripts"].environmentUrls,
        eO = b.n(e_),
        eS = globalThis.window,
        ez = globalThis.document,
        eP = void 0 === eS ? void 0 : eS,
        ej = void 0 === ez ? void 0 : ez,
        ex = window.Roblox["core-lib"].http.index,
        ek = window.Roblox["core-lib"].url.index,
        eE = ["click", "dblclick", "focus", "hover", "keypress", "mousedown", "mouseenter", "mouseover", "scroll", "touchmove", "touchstart"],
        eT = ["blur"],
        eI = (i = {
            isEnabled: eg(new eb(Z({
                type: "boolean"
            }, q(void 0)))),
            rolloutPercentage: eg(eh()),
            intervalTimeMs: eg(eh())
        }, new em(Z({
            type: "object",
            shape: null != i ? i : {}
        }, q(void 0)))),
        eB = function() {
            return ek.Url.parse(eO().apiGatewayUrl).getOrThrow()
        },
        eN = function() {
            var e, t, n;
            return null != (e = null == (n = /sessionid=([a-f0-9-]{36})/.exec(null != (t = null == ej ? void 0 : ej.cookie) ? t : "")) ? void 0 : n[1]) ? e : "unknown"
        },
        eA = function(e) {
            return e
        },
        eV = function(e) {
            if (!e.trim()) return null;
            try {
                return BigInt(e)
            } catch (e) {
                return null
            }
        },
        eM = function(e) {
            return e > 0 && e <= Number.MAX_SAFE_INTEGER ? eA(e.toString()) : null
        },
        eZ = function(e) {
            if ("function" != typeof BigInt) {
                var t = e.trim(),
                    n = /^\d+$/.test(t) ? m(t) : null;
                return null == n ? null : Number.isSafeInteger(n) && n > 0 ? eA(n.toString()) : null
            }
            var r = eV(e);
            return null == r ? null : eM(r)
        },
        eD = "blackbird",
        eR = function(e) {
            var t = e.userid,
                n = null == t ? null : eZ(t);
            return null == n ? null : {
                id: n,
                userName: e.name,
                displayName: e.displayname,
                isVerified: "true" === e.hasverifiedbadge,
                membership: e.membership === eD ? eD : void 0,
                isPremiumUser: "true" === e.ispremiumuser,
                isUnder13: "true" === e.isunder13,
                isAuthenticated: !0
            }
        };

    function eC() {
        return null != v || (v = "".concat(eO().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), v
    }
    var e$ = function() {},
        eU = function(e, t) {
            return e << 3 | t
        },
        eF = eU(1, 2),
        eL = eU(2, 2),
        eG = eU(5, 2),
        eW = eU(6, 2),
        eq = eU(8, 2),
        eH = eU(1, 2),
        eK = eU(2, 1),
        eJ = eU(3, 0),
        eX = eU(5, 2);
    eU(1, 2), eU(2, 1), eU(3, 0), eU(4, 2), eU(5, 2), eU(6, 0), eU(8, 2);
    var eY = eU(4, 0),
        eQ = eU(6, 2),
        e0 = eU(7, 2);
    eU(1, 0), eU(2, 2);
    var e1 = eU(1, 2),
        e2 = eU(2, 2),
        e4 = eU(1, 2);
    eU(1, 2), eU(2, 2), eU(1, 2);
    var e8 = new TextEncoder,
        e3 = function() {
            var e;

            function t() {
                x(this, t), M(this, "buf", [])
            }
            return e = [{
                    key: "writeVarint",
                    value: function(e) {
                        if ("number" == typeof e && Number.isInteger(t = Math.trunc(e)) && t >= -0x8000000000000000 && t < 0xffffffffffffffff) return void this.writeNumberVarint(Math.trunc(e));
                        var t, n = (void 0 === e ? "undefined" : z(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                        for (n < BigInt(0) && (n += BigInt(1) << BigInt(64)); n > BigInt(127);) this.buf.push(128 | Number(n & BigInt(127))), n >>= BigInt(7);
                        this.buf.push(Number(n))
                    }
                }, {
                    key: "writeNumberVarint",
                    value: function(e) {
                        for (var t = (e % 0x100000000 + 0x100000000) % 0x100000000, n = (Math.floor(e / 0x100000000) + 0x100000000) % 0x100000000; n > 0 || t > 127;) this.buf.push(127 & t | 128), t = (t >>> 7 | n << 25) >>> 0, n >>>= 7;
                        this.buf.push(t)
                    }
                }, {
                    key: "writeString",
                    value: function(e) {
                        var t = e8.encode(e);
                        this.writeVarint(t.length);
                        var n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var o, u = t[Symbol.iterator](); !(n = (o = u.next()).done); n = !0) {
                                var a = o.value;
                                this.buf.push(a)
                            }
                        } catch (e) {
                            r = !0, i = e
                        } finally {
                            try {
                                n || null == u.return || u.return()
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
                                var u = i.value;
                                this.buf.push(u)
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
                }],
                function(e, t) {
                    for (var n = 0; n < t.length; n++) {
                        var r = t[n];
                        r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                    }
                }(t.prototype, e), t
        }();

    function e6(e, t, n) {
        var r = new e3;
        return r.writeVarint(eU(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
    }

    function e7(e) {
        var t = new e3;
        if (t.writeVarint(eH), t.writeString(e.name), t.writeVarint(eK), t.writeDouble(e.value), t.writeVarint(eJ), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
            var n = function(e) {
                var t = new e3,
                    n = !0,
                    r = !1,
                    i = void 0;
                try {
                    for (var o, u = Object.entries(e)[Symbol.iterator](); !(n = (o = u.next()).done); n = !0) ! function() {
                        var e, n = (e = o.value, function(e) {
                                if (Array.isArray(e)) return e
                            }(e) || function(e) {
                                var t, n, r = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                                if (null != r) {
                                    var i = [],
                                        o = !0,
                                        u = !1;
                                    try {
                                        for (r = r.call(e); !(o = (t = r.next()).done) && (i.push(t.value), 2 !== i.length); o = !0);
                                    } catch (e) {
                                        u = !0, n = e
                                    } finally {
                                        try {
                                            o || null == r.return || r.return()
                                        } finally {
                                            if (u) throw n
                                        }
                                    }
                                    return i
                                }
                            }(e) || C(e, 2) || function() {
                                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                            }()),
                            r = n[0],
                            i = n[1];
                        if ("string" == typeof i) {
                            var u = e6(r, eU(2, 2), function(e) {
                                e.writeString(i)
                            });
                            t.writeVarint(eG), t.writeBytes(u)
                        } else if ("boolean" == typeof i) {
                            var a = e6(r, eU(2, 0), function(e) {
                                e.writeVarint(+!!i)
                            });
                            t.writeVarint(eW), t.writeBytes(a)
                        } else if ((void 0 === i ? "undefined" : z(i)) === "bigint") {
                            var l = e6(r, eU(2, 0), function(e) {
                                e.writeVarint(i)
                            });
                            t.writeVarint(eL), t.writeBytes(l)
                        } else if ("number" == typeof i)
                            if (Number.isFinite(i))
                                if (Number.isInteger(i) && i >= -0x80000000 && i <= 0x7fffffff) {
                                    var s = e6(r, eU(2, 0), function(e) {
                                        e.writeVarint(i)
                                    });
                                    t.writeVarint(eF), t.writeBytes(s)
                                } else if (Number.isInteger(i) && i >= -0x8000000000000000 && i < 0x8000000000000000) {
                            var c = e6(r, eU(2, 0), function(e) {
                                e.writeVarint(i)
                            });
                            t.writeVarint(eL), t.writeBytes(c)
                        } else {
                            var f = e6(r, eU(2, 1), function(e) {
                                e.writeDouble(i)
                            });
                            t.writeVarint(eq), t.writeBytes(f)
                        } else {
                            var d = e6(r, eU(2, 2), function(e) {
                                e.writeString(String(i))
                            });
                            t.writeVarint(eG), t.writeBytes(d)
                        }
                    }()
                } catch (e) {
                    r = !0, i = e
                } finally {
                    try {
                        n || null == u.return || u.return()
                    } finally {
                        if (r) throw i
                    }
                }
                return t.toBytes()
            }(e.attributes);
            t.writeVarint(eX), t.writeBytes(n)
        }
        return t.toBytes()
    }

    function e9(e, t, n) {
        var r = new e3;
        r.writeVarint(eY), r.writeVarint(n);
        var i = !0,
            o = !1,
            u = void 0;
        try {
            for (var a, l = e[Symbol.iterator](); !(i = (a = l.next()).done); i = !0) {
                var s = a.value;
                r.writeVarint(eQ), r.writeBytes(s)
            }
        } catch (e) {
            o = !0, u = e
        } finally {
            try {
                i || null == l.return || l.return()
            } finally {
                if (o) throw u
            }
        }
        var c = !0,
            f = !1,
            d = void 0;
        try {
            for (var v, p = t[Symbol.iterator](); !(c = (v = p.next()).done); c = !0) {
                var y = v.value;
                r.writeVarint(e0), r.writeBytes(y)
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

    function e5(e) {
        var t = new e3;
        t.writeVarint(e1), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(e2), t.writeBytes(e);
        var n = t.toBytes(),
            r = new e3;
        return r.writeVarint(e4), r.writeBytes(n), r.toBytes()
    }
    var te = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

    function tt(e) {
        return te.test(e)
    }
    var tn = [],
        tr = !1,
        ti = !1;

    function to(e, t, n) {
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
                    o = Date.now();
                !0 === t || ti || "u" > typeof document && "hidden" === document.visibilityState ? (n = e5(e9(i.map(e7), [], o)).buffer, fetch("".concat(eC()).concat("/v1/events/single"), {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-protobuf"
                    },
                    body: n,
                    credentials: "include",
                    keepalive: !0
                }).catch(e$)) : (r = e5(e9(i.map(e7), [], o)), g(function() {
                    var e, t, n, i, o, u, a, l, s, c, f, d, v;
                    return _(this, function(p) {
                        switch (p.label) {
                            case 0:
                                if ("u" < typeof CompressionStream) return [2, {
                                    body: r.buffer,
                                    compressed: !1
                                }];
                                return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(e$), t.close().catch(e$), n = [], [4, (i = e.readable.getReader()).read()];
                            case 1:
                                o = p.sent(), p.label = 2;
                            case 2:
                                if (o.done) return [3, 4];
                                return n.push(o.value), [4, i.read()];
                            case 3:
                                return o = p.sent(), [3, 2];
                            case 4:
                                u = new Uint8Array(n.reduce(function(e, t) {
                                    return e + t.length
                                }, 0)), a = 0, l = !0, s = !1, c = void 0;
                                try {
                                    for (f = n[Symbol.iterator](); !(l = (d = f.next()).done); l = !0) v = d.value, u.set(v, a), a += v.length
                                } catch (e) {
                                    s = !0, c = e
                                } finally {
                                    try {
                                        l || null == f.return || f.return()
                                    } finally {
                                        if (s) throw c
                                    }
                                }
                                return [2, {
                                    body: u.buffer,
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
                    return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(eC()).concat("/v1/events/single"), {
                        method: "POST",
                        headers: r,
                        body: t,
                        credentials: "include",
                        keepalive: !0
                    })
                }).catch(e$)
            }(e, n)
        } catch (e) {
            t(e)
        }
    }

    function tu() {
        var e = !0,
            t = !1,
            n = void 0;
        try {
            for (var r, i = tn[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                var o = r.value,
                    u = o.items,
                    a = o.onFlushError,
                    l = u.splice(0);
                0 !== l.length && to(l, a, !0)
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
    var ta = new Map(["android", "ios", "xbox", "uwp", "amazon", "win32", "universalApp", "unknown"].map(function(e) {
            return [e.toLowerCase(), e]
        })),
        tl = function(e) {
            var t, n;
            return null != (t = ta.get(null != (n = null == e ? void 0 : e.trim().toLowerCase()) ? n : "")) ? t : "unknown"
        },
        ts = function() {
            if ("u" > typeof document) {
                var e = document.querySelector('meta[name="page-meta"]');
                return null == e ? void 0 : e.dataset.internalPageName
            }
        },
        tc = ["Messages", "Avatar"],
        tf = function(e) {
            var t;
            return null != (t = tc.find(function(t) {
                return t === e
            })) ? t : "other"
        },
        td = function() {
            var e;
            return tl(null == ej || null == (e = ej.querySelector('meta[name="device-meta"]')) ? void 0 : e.dataset.appType)
        },
        tv = {
            featureName: "AppShell",
            team: "User > Consumer Apps > Platforms - Web & Backend",
            features: {
                page: {
                    counters: [{
                        name: "ShellStart",
                        dimensions: ["host", "page", "appType", "auth_state"]
                    }, {
                        name: "PageHeartbeat",
                        dimensions: ["host", "page", "appType", "beat"]
                    }]
                },
                presence: {
                    counters: [{
                        name: "PresenceHeartbeat",
                        dimensions: ["host", "page", "appType", "outcome"]
                    }]
                },
                navigation: {
                    counters: [{
                        name: "NavLoad",
                        dimensions: ["host", "page", "appType", "outcome"]
                    }]
                },
                realtime: {
                    counters: [{
                        name: "RealtimeStart",
                        dimensions: ["host", "page", "appType", "outcome"]
                    }]
                },
                chat: {
                    counters: [{
                        name: "ChatLoad",
                        dimensions: ["host", "page", "appType", "outcome"]
                    }]
                },
                gameLaunch: {
                    counters: [{
                        name: "GameLaunch",
                        dimensions: ["host", "page", "appType", "outcome"]
                    }]
                },
                installStatus: {
                    counters: [{
                        name: "InstallPrediction",
                        title: "Prediction state",
                        dimensions: ["host", "state"]
                    }, {
                        name: "InstallObservation",
                        title: "Observation outcome",
                        dimensions: ["host", "outcome", "reason"]
                    }, {
                        name: "InstallWrite",
                        title: "Cookie writes",
                        dimensions: ["host", "to"]
                    }, {
                        name: "AppRunningCheck",
                        title: "App-running checks",
                        dimensions: ["host", "result"]
                    }]
                }
            }
        },
        tp = function(e, t, n) {
            var r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {},
                i = r.appType,
                o = void 0 !== i && i;
            return function(r, i) {
                var u = Object.values(e.features).some(function(e) {
                    var t;
                    return null == (t = e.counters) ? void 0 : t.some(function(e) {
                        var t;
                        return "string" != typeof e && e.name === r && (null == (t = e.dimensions) ? void 0 : t.includes("page")) === !0
                    })
                });
                t(r, Z(D(Z({}, u && null == i.page ? {
                    page: tf(ts())
                } : {}, i), {
                    host: n
                }), o ? {
                    appType: td()
                } : {}))
            }
        }(tv, function(e) {
            var t, n = Math.max(1, 10),
                r = 250;

            function i(e, t) {
                console.error(e, t)
            }
            if (!tt(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                    name: e
                }),
                function() {};

            function o(t) {
                i("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                    name: e
                })
            }
            var u = [];
            return tn.push({
                    items: u,
                    onFlushError: o
                }), tr || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                    "hidden" === document.visibilityState && tu()
                }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                    ti = !0, tu()
                }), tr = !0),
                function(a, l, s) {
                    var c = "".concat(e, "_").concat(a);
                    if (! function(e, t) {
                            if (!tt(e)) return !1;
                            if (t) {
                                var n = !0,
                                    r = !1,
                                    i = void 0;
                                try {
                                    for (var o, u = Object.keys(t)[Symbol.iterator](); !(n = (o = u.next()).done); n = !0) {
                                        var a = o.value;
                                        if (!tt(a)) return !1
                                    }
                                } catch (e) {
                                    r = !0, i = e
                                } finally {
                                    try {
                                        n || null == u.return || u.return()
                                    } finally {
                                        if (r) throw i
                                    }
                                }
                            }
                            return !0
                        }(c, l)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                        name: a,
                        attributes: l
                    });
                    var f = null != s ? s : 1;
                    if (!Number.isFinite(f)) return void i("@rbx/web-telemetry: value must be a finite number", {
                        name: a,
                        attributes: l
                    });
                    var d = l && Object.keys(l).length > 0 ? l : void 0;
                    u.push({
                        name: c,
                        attributes: d,
                        value: f,
                        timestampMs: Date.now()
                    }), u.length >= n ? (void 0 !== t && (clearTimeout(t), t = void 0), to(u.splice(0, n), o)) : void 0 === t && (t = setTimeout(function() {
                        for (t = void 0; u.length > 0;) to(u.splice(0, n), o)
                    }, r))
                }
        }(tv.featureName), "dotnet", {
            appType: !0
        }),
        ty = null == (p = function() {
            if (void 0 === d) {
                var e, t = null == ej || null == (e = ej.querySelector('meta[name="user-data"]')) ? void 0 : e.dataset;
                null != t && (d = eR(t))
            }
            return null != d ? d : void 0
        }()) ? void 0 : p.id,
        th = null == ty ? null : m(ty);
    null != th && (o = function(e) {
        tp("PresenceHeartbeat", {
            outcome: e
        })
    }, u = !1, a = !1, l = 3e4, s = function() {
        u = !0, a = !1, g(function() {
            var e;
            return _(this, function(t) {
                switch (t.label) {
                    case 0:
                        return [4, ex.postUntyped(eB().withPath("/user-heartbeats-api/pulse"), {
                            clientSideTimestampEpochMs: Date.now(),
                            sessionInfo: {
                                sessionId: eN()
                            },
                            locationInfo: {
                                websiteLocationInfo: {
                                    url: null != (e = null == eP ? void 0 : eP.location.href) ? e : ""
                                }
                            }
                        }, {
                            credentials: "include"
                        })];
                    case 1:
                        return [2, t.sent().isOk()]
                }
            })
        })().then(function(e) {
            null == o || o(e ? "sent" : "failed")
        }), setTimeout(function() {
            a ? s() : u = !1
        }, l)
    }, c = function() {
        u ? a = !0 : s()
    }, f = function() {
        a = !1
    }, g(function() {
        var e, t, n, r;
        return _(this, function(i) {
            switch (i.label) {
                case 0:
                    return [4, ex.get(eB().withPath("/guac-v2/v1/bundles/user-heartbeats"), eI, {
                        credentials: "include"
                    })];
                case 1:
                    if ((n = i.sent()).isErr()) return [2, "configFailed"];
                    if (!0 !== (r = n.value).isEnabled || th % 100 >= (null != (e = r.rolloutPercentage) ? e : 0)) return [2, "gatedOff"];
                    return [2, null != (t = r.intervalTimeMs) ? t : 3e4]
            }
        })
    })().then(function(e) {
        1;
        if ("string" == typeof e) {
            null == o || o(e);
            return
        }
        l = e, null == o || o("started"), eE.forEach(function(e) {
            null == eP || eP.addEventListener(e, c, {
                passive: !0
            })
        }), eT.forEach(function(e) {
            null == eP || eP.addEventListener(e, f)
        }), s()
    }))
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "PresenceRegistration");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/presenceRegistration-37ef72aaeb926af9.js.map