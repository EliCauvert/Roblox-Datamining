;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "356c563a-5d2e-59b4-ab19-1a3de3f471c2")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 366157, 145724, 422281, 313227, a => {
    "use strict";
    var b, c, d;
    let e, f, g, h, i, j, k, l, m, n, o;

    function p(a) {
        try {
            return a(window.localStorage)
        } catch (a) {
            return null
        }
    }
    let q = "flags-override",
        r = "flags";

    function s(a, b) {
        return [r, a, b].join(":")
    }
    let t = 0;

    function u() {
        t += 1, window.dispatchEvent(new CustomEvent(q))
    }

    function v(a) {
        var b;
        (null == (b = a.key) ? void 0 : b.startsWith("".concat(r, ":"))) && u()
    }
    let w = new Set;

    function x(a, b) {
        let c = p(c => c.getItem(s(a, b)));
        if (null !== c) try {
            return JSON.parse(c)
        } catch (a) {
            return
        }
    }

    function y(a) {
        window.rbxFlags = {
            set(a, b, c) {
                p(d => {
                    let e = s(a, b),
                        f = JSON.stringify(c);
                    return d.getItem(e) !== f && (d.setItem(e, f), !0)
                }) && u()
            },
            clear() {
                var a;
                let b = null != (a = p(a => Array.from({
                        length: a.length
                    }, (b, c) => a.key(c)).filter(a => null != a && a.startsWith("".concat(r, ":"))))) ? a : [],
                    c = !1;
                b.forEach(a => {
                    null !== p(b => b.removeItem(a)) && (c = !0)
                }), c && u()
            },
            delete(a, b) {
                p(c => {
                    let d = s(a, b);
                    return null !== c.getItem(d) && (c.removeItem(d), !0)
                }) && u()
            }
        }, null == a || a.forEach(a => {
            let {
                namespace: b,
                flags: c
            } = a;
            Object.entries(c).forEach(a => {
                let [c, d] = a;
                p(a => a.setItem(s(b, c), JSON.stringify(d)))
            })
        }), u()
    }

    function z(a) {
        let b = Object.values(a).filter(a => "number" == typeof a);
        return Object.entries(a).filter(a => {
            let [c, d] = a;
            return -1 === b.indexOf(+c)
        }).map(a => {
            let [b, c] = a;
            return c
        })
    }

    function A(a) {
        let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "|";
        return a.map(a => U(a)).join(b)
    }

    function B(a, b) {
        return "bigint" == typeof b ? b.toString() : b
    }
    a.s(["I", 0, 0, "a", 0, x, "g", 0, function() {
        return t
    }, "r", 0, y, "s", 0, function(a) {
        let b = {};
        return 0 === w.size && window.addEventListener("storage", v), w.add(b), window.addEventListener(q, a), () => {
            window.removeEventListener(q, a), w.delete(b) && 0 === w.size && window.removeEventListener("storage", v)
        }
    }], 145724);
    class C {
        get value() {
            let a = this._getter;
            return void 0 !== a && (this._value = a(), this._getter = void 0), this._value
        }
        constructor(a) {
            this._getter = a, this._value = void 0
        }
    }

    function D(a) {
        let b = +!!a.startsWith("^"),
            c = a.endsWith("$") ? a.length - 1 : a.length;
        return a.slice(b, c)
    }

    function E(a, b, c) {
        Object.defineProperty(a, b, {
            value: c,
            writable: !0,
            enumerable: !0,
            configurable: !0
        })
    }

    function F(a) {
        let b = Object.getOwnPropertyDescriptor(a, "shape");
        return (null == b ? void 0 : b.get) ? b.get.raw : null == b ? void 0 : b.value
    }

    function G(a) {
        var b;
        return null != (b = F(a._zod.def)) ? b : a._zod.def.shape
    }

    function H(a, b, c) {
        Object.defineProperty(a, b, {
            get() {
                let a = c();
                return E(this, b, a), a
            },
            enumerable: !0,
            configurable: !0
        })
    }

    function I(a, b, c) {
        b in a ? E(a, b, c) : a[b] = c
    }

    function J(a, b, c, d) {
        let e = G(b);
        for (let f of c) {
            let c = Object.getOwnPropertyDescriptor(e, f);
            c.enumerable && (c.get ? H(a, f, () => {
                let a = b._zod.def.shape[f];
                return d ? d(a, f) : a
            }) : I(a, f, d ? d(c.value, f) : c.value))
        }
    }

    function K() {
        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
        let d = {};
        for (let a of b) Object.assign(d, Object.getOwnPropertyDescriptors(a));
        return Object.defineProperties({}, d)
    }
    let L = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c]
    };

    function M(a) {
        return "object" == typeof a && null !== a && !Array.isArray(a)
    }
    let N = new C(() => {
        var a, b;
        if (ar.jitless || "u" > typeof navigator && (null == (b = navigator) || null == (a = b.userAgent) ? void 0 : a.includes("Cloudflare"))) return !1;
        try {
            return Function(""), !0
        } catch (a) {
            return !1
        }
    });

    function O(a) {
        if (!1 === M(a)) return !1;
        let b = a.constructor;
        if (void 0 === b || "function" != typeof b) return !0;
        let c = b.prototype;
        return !1 !== M(c) && !1 !== Object.prototype.hasOwnProperty.call(c, "isPrototypeOf")
    }

    function P(a) {
        return O(a) ? {
            ...a
        } : Array.isArray(a) ? [...a] : a instanceof Map ? new Map(a) : a instanceof Set ? new Set(a) : a
    }
    let Q = new Set(["string", "number", "symbol"]);

    function R(a) {
        return a.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")
    }

    function S(a, b, c) {
        let d = new a._zod.constr(null != b ? b : a._zod.def);
        return (!b || (null == c ? void 0 : c.parent)) && (d._zod.parent = a), d
    }

    function T(a) {
        if (!a) return {};
        if ("string" == typeof a) return {
            error: () => a
        };
        if ((null == a ? void 0 : a.message) !== void 0) {
            if ((null == a ? void 0 : a.error) !== void 0) throw Error("Cannot specify both `message` and `error` params");
            a.error = a.message
        }
        return (delete a.message, "string" == typeof a.error) ? {
            ...a,
            error: () => a.error
        } : a
    }

    function U(a) {
        return "bigint" == typeof a ? a.toString() + "n" : "string" == typeof a ? '"'.concat(a, '"') : "".concat(a)
    }
    let V = {
            safeint: [Number.MIN_SAFE_INTEGER, Number.MAX_SAFE_INTEGER],
            int32: [-0x80000000, 0x7fffffff],
            uint32: [0, 0xffffffff],
            float32: [-34028234663852886e22, 34028234663852886e22],
            float64: [-Number.MAX_VALUE, Number.MAX_VALUE]
        },
        W = {
            int64: [BigInt("-9223372036854775808"), BigInt("9223372036854775807")],
            uint64: [BigInt(0), BigInt("18446744073709551615")]
        };

    function X(a, b) {
        let c = G(a),
            d = [];
        for (let a of Reflect.ownKeys(b)) {
            var e;
            if (!(null == (e = Object.getOwnPropertyDescriptor(c, a)) ? void 0 : e.enumerable)) throw Error('Unrecognized key: "'.concat(String(a), '"'));
            b[a] && d.push(a)
        }
        return d
    }

    function Y(a, b) {
        let c = {};
        for (let d of (J(c, a, Reflect.ownKeys(G(a))), Reflect.ownKeys(b))) {
            let a = Object.getOwnPropertyDescriptor(b, d);
            a.enumerable && (a.get ? H(c, d, () => b[d]) : I(c, d, a.value))
        }
        return c
    }

    function Z(a, b, c) {
        let d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : "partial",
            e = b._zod.def.checks;
        if (e && e.length > 0) throw Error(".".concat(d, "() cannot be used on object schemas containing refinements"));
        let f = c ? new Set(X(b, c)) : void 0,
            g = {};
        return J(g, b, Reflect.ownKeys(G(b)), a && ((b, c) => f && !f.has(c) ? b : new a({
            type: "optional",
            innerType: b
        }))), S(b, K(b._zod.def, {
            shape: g,
            checks: []
        }))
    }

    function $(a) {
        var b;
        let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
        if (!0 === a.aborted) return !0;
        for (let d = c; d < a.issues.length; d++)
            if ((null == (b = a.issues[d]) ? void 0 : b.continue) !== !0) return !0;
        return !1
    }

    function _(a, b) {
        return b.map(b => (null != b.path || (b.path = []), b.path.unshift(a), b))
    }

    function aa(a) {
        return "string" == typeof a ? a : null == a ? void 0 : a.message
    }

    function ab(a, b, c) {
        var d;
        for (let e = b; e < a.length; e++) null != (d = a[e]).schema || (d.schema = c)
    }

    function ac(a, b, c) {
        var d, e, f, g, h, i, j, k, l, m, n, o, p, q, r;
        let s = null == (j = a.inst) || null == (i = j._zod) ? void 0 : i.traits;
        (null == s ? void 0 : s.has("$ZodType")) && (s.has("$ZodCheck") && null != a.schema || (a.schema = a.inst));
        let t = a.schema !== a.inst ? null == (l = a.schema) || null == (k = l._zod.def) ? void 0 : k.error : void 0,
            u = a.message ? a.message : null != (d = null != (e = null != (f = null != (g = null != (h = aa(null == (o = a.inst) || null == (n = o._zod.def) || null == (m = n.error) ? void 0 : m.call(n, a))) ? h : aa(null == t ? void 0 : t(a))) ? g : aa(null == b || null == (p = b.error) ? void 0 : p.call(b, a))) ? f : aa(null == (q = c.customError) ? void 0 : q.call(c, a))) ? e : aa(null == (r = c.localeError) ? void 0 : r.call(c, a))) ? d : "Invalid input",
            v = {};
        for (let b of Object.keys(a)) "inst" !== b && "schema" !== b && "continue" !== b && "input" !== b && "__proto__" !== b && (v[b] = a[b]);
        return null != v.path || (v.path = []), v.message = u, (null == b ? void 0 : b.reportInput) && (v.input = a.input), v
    }
    let ad = /[\uD800-\uDBFF]/;

    function ae(a) {
        let b = a.length;
        if (!ad.test(a)) return b;
        let c = b;
        for (let d = 0; d < b - 1; d++)(64512 & a.charCodeAt(d)) == 55296 && (64512 & a.charCodeAt(d + 1)) == 56320 && (c--, d++);
        return c
    }

    function af(a) {
        return Array.isArray(a) ? "array" : "string" == typeof a ? "string" : "unknown"
    }

    function ag() {
        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
        let [d, e, f] = b;
        return "string" == typeof d ? {
            message: d,
            code: "custom",
            input: e,
            inst: f
        } : {
            ...d
        }
    }

    function ah(a, b, c) {
        let d = !(arguments.length > 3) || void 0 === arguments[3] || arguments[3];
        return Object.defineProperty(a, b, {
            configurable: !0,
            writable: !0,
            enumerable: d,
            value: c
        }), c
    }

    function ai(a, b) {
        for (let c in a) {
            let d = a[c];
            Object.defineProperty(b, c, {
                configurable: !0,
                enumerable: !0,
                get() {
                    return ah(this, c, d(this))
                },
                set(a) {
                    ah(this, c, a)
                }
            })
        }
        return b
    }
    let aj = !1,
        ak = {
            configurable: !0,
            get() {
                aj = !0
            }
        };

    function al(a, b, c) {
        let d = Object.getPrototypeOf(a._zod);
        if (b in d && e !== a._zod) {
            e = void 0;
            return
        }
        e = a._zod, Object.defineProperty(d, b, {
            configurable: !0,
            get() {
                Object.defineProperty(this, b, ak);
                let a = aj;
                aj = !1;
                try {
                    let d = c(this);
                    return aj ? delete this[b] : Object.defineProperty(this, b, {
                        configurable: !0,
                        writable: !0,
                        value: d
                    }), aj = aj || a, d
                } catch (c) {
                    throw delete this[b], aj = aj || a, c
                }
            },
            set(a) {
                Object.defineProperty(this, b, {
                    configurable: !0,
                    writable: !0,
                    value: a
                })
            }
        })
    }
    let am = {
            value: void 0,
            enumerable: !1
        },
        an = "captureStackTrace" in Error ? Error : null;

    function ao(a, b, c, d) {
        var e;

        function f(a) {
            this.def = a, this.constr = k, this.traits = new Set
        }
        f.prototype = {};
        let g = c && new WeakSet;

        function h(d, e) {
            if (d._zod) {
                if (d._zod.traits.has(a)) return
            } else {
                am.value = new f(e);
                try {
                    Object.defineProperty(d, "_zod", am)
                } finally {
                    am.value = void 0
                }
            }
            if (d._zod.traits.add(a), b(d, e), g) {
                let a = Object.getPrototypeOf(d),
                    b = d._zod.constr.prototype,
                    e = a;
                for (; e && e !== b;) e = Object.getPrototypeOf(e);
                let f = null != e ? e : a;
                if (!g.has(f))
                    for (let a in g.add(f), c) {
                        let b = Object.getOwnPropertyDescriptor(c, a);
                        b.get ? Object.defineProperty(f, a, {
                            ...b,
                            enumerable: !1
                        }) : function(a, b, c) {
                            Object.defineProperty(a, b, {
                                configurable: !0,
                                get() {
                                    return this == null ? c : ah(this, b, c.bind(this))
                                },
                                set(a) {
                                    ah(this, b, a)
                                }
                            })
                        }(f, a, b.value)
                    }
            }
            let h = k.prototype;
            for (let a in h) Object.prototype.hasOwnProperty.call(h, a) && (a in d || (d[a] = h[a].bind(d)))
        }
        let i = null != (e = null == d ? void 0 : d.Parent) ? e : Object;
        class j extends i {}

        function k(a) {
            var b;
            let c = (null == d ? void 0 : d.Parent) ? function(a) {
                let b = an;
                if (b) {
                    let c = b.stackTraceLimit;
                    if ("number" == typeof c) {
                        try {
                            b.stackTraceLimit = 0
                        } catch (b) {
                            return an = null, new a
                        }
                        try {
                            return new a
                        } finally {
                            b.stackTraceLimit = c
                        }
                    }
                }
                return new a
            }(j) : this;
            h(c, a);
            let e = c._zod.deferred;
            if (e) {
                for (let a of e) a();
                c._zod.deferred = void 0
            }
            let f = null == (b = globalThis.__zod_globalConfig) ? void 0 : b.postProcessor;
            return f && f(c), c
        }
        return Object.defineProperty(j, "name", {
            value: a
        }), Object.defineProperty(k, "init", {
            value: h
        }), Object.defineProperty(k, Symbol.hasInstance, {
            value: b => {
                var c, e;
                return !!(null == d ? void 0 : d.Parent) && b instanceof d.Parent || (null == b || null == (e = b._zod) || null == (c = e.traits) ? void 0 : c.has(a))
            }
        }), Object.defineProperty(k, "name", {
            value: a
        }), k
    }
    class ap extends Error {
        constructor() {
            super("Encountered Promise during synchronous parse. Use .parseAsync() instead.")
        }
    }
    class aq extends Error {
        constructor(a) {
            super("Encountered unidirectional transform during encode: ".concat(a)), this.name = "ZodEncodeError"
        }
    }
    null != (b = globalThis).__zod_globalConfig || (b.__zod_globalConfig = {});
    let ar = globalThis.__zod_globalConfig;

    function as(a) {
        return a && Object.assign(ar, a), ar
    }
    let at = {
            get: function() {
                let a = this._zod;
                return null != a.message || (a.message = JSON.stringify(a.def, B, 2)), a.message
            },
            set: function(a) {
                this._zod.message = a
            },
            enumerable: !0,
            configurable: !0
        },
        au = {
            value: void 0,
            enumerable: !1
        },
        av = new WeakSet([Object.prototype, Error.prototype]),
        aw = ao("$ZodError", (a, b) => {
            a.name = "$ZodError", au.value = b, Object.defineProperty(a, "issues", au), au.value = void 0, Object.defineProperty(a, "message", at);
            let c = Object.getPrototypeOf(a);
            av.has(c) || (av.add(c), Object.defineProperty(c, "toString", {
                configurable: !0,
                enumerable: !1,
                get() {
                    let a = () => this.message;
                    return Object.defineProperty(this, "toString", {
                        value: a,
                        configurable: !0,
                        writable: !0
                    }), a
                },
                set(a) {
                    Object.defineProperty(this, "toString", {
                        value: a,
                        configurable: !0,
                        writable: !0
                    })
                }
            }))
        });

    function ax(a, b) {
        var c;
        return {
            callee: null != (c = null == b ? void 0 : b.callee) ? c : a,
            Err: null == b ? void 0 : b.Err
        }
    }
    let ay = a => {
            let b = (c, d, e, f) => {
                let g = e ? {
                        ...e,
                        async: !1
                    } : {
                        async: !1
                    },
                    h = c._zod.run({
                        value: d,
                        issues: []
                    }, g);
                if (h instanceof Promise) throw new ap;
                if (h.issues.length) {
                    var i, j;
                    let c = new(null != (i = null == f ? void 0 : f.Err) ? i : a)(h.issues.map(a => ac(a, g, as())));
                    throw L(c, null != (j = null == f ? void 0 : f.callee) ? j : b), c
                }
                return h.value
            };
            return b
        },
        az = a => {
            let b = async (c, d, e, f) => {
                let g = e ? {
                        ...e,
                        async: !0
                    } : {
                        async: !0
                    },
                    h = c._zod.run({
                        value: d,
                        issues: []
                    }, g);
                if (h instanceof Promise && (h = await h), h.issues.length) {
                    var i, j;
                    let c = new(null != (i = null == f ? void 0 : f.Err) ? i : a)(h.issues.map(a => ac(a, g, as())));
                    throw L(c, null != (j = null == f ? void 0 : f.callee) ? j : b), c
                }
                return h.value
            };
            return b
        },
        aA = a => (b, c, d) => {
            let e = d ? {
                    ...d,
                    async: !1
                } : {
                    async: !1
                },
                f = b._zod.run({
                    value: c,
                    issues: []
                }, e);
            if (f instanceof Promise) throw new ap;
            return f.issues.length ? aB(a, f.issues, e) : {
                success: !0,
                data: f.value
            }
        };

    function aB(a, b, c) {
        let d;
        return {
            success: !1,
            get error() {
                return d || (d = new a(b.map(a => ac(a, c, as()))), b = void 0, c = void 0), d
            },
            set error(a) {
                d = a, b = void 0, c = void 0
            }
        }
    }
    let aC = a => async (b, c, d) => {
        let e = d ? {
                ...d,
                async: !0
            } : {
                async: !0
            },
            f = b._zod.run({
                value: c,
                issues: []
            }, e);
        return f instanceof Promise && (f = await f), f.issues.length ? aB(a, f.issues, e) : {
            success: !0,
            data: f.value
        }
    }, aD = Symbol.for("zod.compile.invalid"), aE = Symbol.for("zod.compile.fallback"), aF = /^[cC][0-9a-z]{6,}$/, aG = /^[0-9a-z]+$/, aH = /^[0-7][0-9A-HJKMNP-TV-Za-hjkmnp-tv-z]{25}$/, aI = /^[0-9a-vA-V]{20}$/, aJ = /^[A-Za-z0-9]{27}$/, aK = /^[a-zA-Z0-9_-]{21}$/, aL = /^P(?:(\d+W)|(?!.*W)(?=\d|T\d)(\d+Y)?(\d+M)?(\d+D)?(T(?=\d)(\d+H)?(\d+M)?(\d+([.,]\d+)?S)?)?)$/, aM = /^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})$/, aN = a => a ? RegExp("^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-".concat(a, "[0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12})$")) : /^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-8][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}|00000000-0000-0000-0000-000000000000|ffffffff-ffff-ffff-ffff-ffffffffffff)$/, aO = /^(?:[A-Za-z0-9_'+\-]+\.)*[A-Za-z0-9_'+\-]*[A-Za-z0-9_+-]@(?:[A-Za-z0-9][A-Za-z0-9\-]*\.)+[A-Za-z]{2,}$/, aP = /^(?:(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])$/, aQ = /^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,5}(:[0-9a-fA-F]{1,4}){1,2}|([0-9a-fA-F]{1,4}:){1,4}(:[0-9a-fA-F]{1,4}){1,3}|([0-9a-fA-F]{1,4}:){1,3}(:[0-9a-fA-F]{1,4}){1,4}|([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|:((:[0-9a-fA-F]{1,4}){1,7}|:))$/, aR = /^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\/([0-9]|[1-2][0-9]|3[0-2])$/, aS = /^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,5}(:[0-9a-fA-F]{1,4}){1,2}|([0-9a-fA-F]{1,4}:){1,4}(:[0-9a-fA-F]{1,4}){1,3}|([0-9a-fA-F]{1,4}:){1,3}(:[0-9a-fA-F]{1,4}){1,4}|([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|:((:[0-9a-fA-F]{1,4}){1,7}|:))\/(12[0-8]|1[01][0-9]|[1-9]?[0-9])$/, aT = /^https?$/, aU = /^\+[1-9]\d{6,14}$/, aV = "(?:(?:\\d\\d[2468][048]|\\d\\d[13579][26]|\\d\\d0[48]|[02468][048]00|[13579][26]00)-02-29|\\d{4}-(?:(?:0[13578]|1[02])-(?:0[1-9]|[12]\\d|3[01])|(?:0[469]|11)-(?:0[1-9]|[12]\\d|30)|(?:02)-(?:0[1-9]|1\\d|2[0-8])))", aW = RegExp("^".concat(aV, "$"));

    function aX(a) {
        let b = "(?:[01]\\d|2[0-3]):[0-5]\\d";
        return "number" == typeof a.precision ? -1 === a.precision ? "".concat(b) : 0 === a.precision ? "".concat(b, ":[0-5]\\d") : "".concat(b, ":[0-5]\\d\\.\\d{").concat(a.precision, "}") : a.seconds ? "".concat(b, ":[0-5]\\d(?:\\.\\d+)?") : "".concat(b, "(?::[0-5]\\d(?:\\.\\d+)?)?")
    }
    let aY = /^[\s\S]{0,}$/,
        aZ = /^-?\d+$/,
        a$ = /^-?\d+(?:\.\d+)?$/,
        a_ = /^(?:true|false)$/i,
        a0 = /^[^A-Z]*$/,
        a1 = /^[^a-z]*$/,
        a2 = ao("$ZodCheck", (a, b) => {
            var c;
            null != a._zod || (a._zod = {}), a._zod.def = b, null != (c = a._zod).onattach || (c.onattach = [])
        }),
        a3 = a => {
            let b = a.value;
            return null != b && void 0 !== b.length
        },
        a4 = {
            number: "number",
            bigint: "bigint",
            object: "date"
        },
        a5 = ao("$ZodCheckLessThan", (a, b) => {
            a2.init(a, b);
            let c = a4[typeof b.value];
            a._zod.check = d => {
                var e;
                (b.inclusive ? d.value <= b.value : d.value < b.value) || d.issues.push({
                    origin: null != (e = a4[typeof d.value]) ? e : c,
                    code: "too_big",
                    maximum: "object" == typeof b.value ? b.value.getTime() : b.value,
                    input: d.value,
                    inclusive: b.inclusive,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        a6 = ao("$ZodCheckGreaterThan", (a, b) => {
            a2.init(a, b);
            let c = a4[typeof b.value];
            a._zod.check = d => {
                var e;
                (b.inclusive ? d.value >= b.value : d.value > b.value) || d.issues.push({
                    origin: null != (e = a4[typeof d.value]) ? e : c,
                    code: "too_small",
                    minimum: "object" == typeof b.value ? b.value.getTime() : b.value,
                    input: d.value,
                    inclusive: b.inclusive,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        a7 = ao("$ZodCheckMultipleOf", (a, b) => {
            a2.init(a, b), a._zod.check = c => {
                let d, e, f;
                if (typeof c.value != typeof b.value) throw Error("Cannot mix number and bigint in multiple_of check.");
                ("bigint" == typeof c.value ? b.value !== BigInt(0) && c.value % b.value === BigInt(0) : 0 == (e = Math.round(d = c.value / b.value), f = 4 * Number.EPSILON * Math.max(Math.abs(d), 1), Math.abs(d - e) < f ? 0 : d - e)) || c.issues.push({
                    origin: typeof c.value,
                    code: "not_multiple_of",
                    divisor: b.value,
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        a8 = ao("$ZodCheckNumberFormat", (a, b) => {
            var c;
            a2.init(a, b), b.format = b.format || "float64";
            let d = null == (c = b.format) ? void 0 : c.includes("int"),
                e = d ? "int" : "number",
                [f, g] = V[b.format];
            a._zod.check = c => {
                let h = c.value;
                if (d) {
                    if (!Number.isInteger(h)) return void c.issues.push({
                        expected: e,
                        format: b.format,
                        code: "invalid_type",
                        continue: !1,
                        input: h,
                        inst: a
                    });
                    if (!Number.isSafeInteger(h)) return void(h > 0 ? c.issues.push({
                        input: h,
                        code: "too_big",
                        maximum: Number.MAX_SAFE_INTEGER,
                        note: "Integers must be within the safe integer range.",
                        inst: a,
                        origin: e,
                        inclusive: !0,
                        continue: !b.abort
                    }) : c.issues.push({
                        input: h,
                        code: "too_small",
                        minimum: Number.MIN_SAFE_INTEGER,
                        note: "Integers must be within the safe integer range.",
                        inst: a,
                        origin: e,
                        inclusive: !0,
                        continue: !b.abort
                    }))
                }
                h < f && c.issues.push({
                    origin: "number",
                    input: h,
                    code: "too_small",
                    minimum: f,
                    inclusive: !0,
                    inst: a,
                    continue: !b.abort
                }), h > g && c.issues.push({
                    origin: "number",
                    input: h,
                    code: "too_big",
                    maximum: g,
                    inclusive: !0,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        a9 = ao("$ZodCheckMaxLength", (a, b) => {
            var c;
            a2.init(a, b), null != (c = a._zod.def).when || (c.when = a3), a._zod.check = c => {
                let d = c.value,
                    e = d.length;
                if (("string" == typeof d && e > b.maximum ? ae(d) : e) <= b.maximum) return;
                let f = af(d);
                c.issues.push({
                    origin: f,
                    code: "too_big",
                    maximum: b.maximum,
                    inclusive: !0,
                    input: d,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        ba = ao("$ZodCheckMinLength", (a, b) => {
            var c;
            a2.init(a, b), null != (c = a._zod.def).when || (c.when = a3), a._zod.check = c => {
                let d = c.value,
                    e = d.length;
                if (("string" == typeof d && e >= b.minimum && e < 2 * b.minimum ? ae(d) : e) >= b.minimum) return;
                let f = af(d);
                c.issues.push({
                    origin: f,
                    code: "too_small",
                    minimum: b.minimum,
                    inclusive: !0,
                    input: d,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bb = ao("$ZodCheckLengthEquals", (a, b) => {
            var c;
            a2.init(a, b), null != (c = a._zod.def).when || (c.when = a3), a._zod.check = c => {
                let d = c.value,
                    e = d.length,
                    f = "string" == typeof d && e >= b.length && e <= 2 * b.length ? ae(d) : e;
                if (f === b.length) return;
                let g = af(d),
                    h = f > b.length;
                c.issues.push({
                    origin: g,
                    ...h ? {
                        code: "too_big",
                        maximum: b.length
                    } : {
                        code: "too_small",
                        minimum: b.length
                    },
                    inclusive: !0,
                    exact: !0,
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bc = ao("$ZodCheckStringFormat", (a, b) => {
            var c, d;
            a2.init(a, b), b.pattern ? null != (c = a._zod).check || (c.check = c => {
                b.pattern.lastIndex = 0, b.pattern.test(c.value) || c.issues.push({
                    origin: "string",
                    code: "invalid_format",
                    format: b.format,
                    input: c.value,
                    ...b.pattern ? {
                        pattern: b.pattern.toString()
                    } : {},
                    inst: a,
                    continue: !b.abort
                })
            }) : null != (d = a._zod).check || (d.check = () => {})
        }),
        bd = ao("$ZodCheckRegex", (a, b) => {
            bc.init(a, b), a._zod.check = c => {
                b.pattern.lastIndex = 0, b.pattern.test(c.value) || c.issues.push({
                    origin: "string",
                    code: "invalid_format",
                    format: "regex",
                    input: c.value,
                    pattern: b.pattern.toString(),
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        be = ao("$ZodCheckLowerCase", (a, b) => {
            null != b.pattern || (b.pattern = a0), bc.init(a, b)
        }),
        bf = ao("$ZodCheckUpperCase", (a, b) => {
            null != b.pattern || (b.pattern = a1), bc.init(a, b)
        }),
        bg = ao("$ZodCheckIncludes", (a, b) => {
            a2.init(a, b);
            let c = R(b.includes),
                d = new RegExp("number" == typeof b.position ? "^.{".concat(b.position, ",}").concat(c) : c);
            b.pattern = d, a._zod.check = c => {
                c.value.includes(b.includes, b.position) || c.issues.push({
                    origin: "string",
                    code: "invalid_format",
                    format: "includes",
                    includes: b.includes,
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bh = ao("$ZodCheckStartsWith", (a, b) => {
            a2.init(a, b);
            let c = RegExp("^".concat(R(b.prefix), ".*"));
            null != b.pattern || (b.pattern = c), a._zod.check = c => {
                c.value.startsWith(b.prefix) || c.issues.push({
                    origin: "string",
                    code: "invalid_format",
                    format: "starts_with",
                    prefix: b.prefix,
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bi = ao("$ZodCheckEndsWith", (a, b) => {
            a2.init(a, b);
            let c = RegExp(".*".concat(R(b.suffix), "$"));
            null != b.pattern || (b.pattern = c), a._zod.check = c => {
                c.value.endsWith(b.suffix) || c.issues.push({
                    origin: "string",
                    code: "invalid_format",
                    format: "ends_with",
                    suffix: b.suffix,
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bj = ao("$ZodCheckOverwrite", (a, b) => {
            a2.init(a, b), a._zod.check = a => {
                a.value = b.tx(a.value)
            }
        });
    class bk {
        indented(a) {
            this.indent += 1;
            try {
                a(this)
            } finally {
                this.indent -= 1
            }
        }
        write(a) {
            if ("function" == typeof a) {
                a(this, {
                    execution: "sync"
                }), a(this, {
                    execution: "async"
                });
                return
            }
            let b = a.split("\n").filter(a => a),
                c = Math.min(...b.map(a => a.length - a.trimStart().length));
            for (let a of b.map(a => a.slice(c)).map(a => " ".repeat(2 * this.indent) + a)) this.content.push(a)
        }
        compile() {
            var a;
            let b = Function,
                c = null != (a = null === this || void 0 === this ? void 0 : this.content) ? a : [""];
            return new b(...Object.keys(this.closed), "return function (".concat(this.args.join(", "), ") {\n").concat(c.join("\n"), "\n};"))(...Object.values(this.closed))
        }
        constructor(a = [], b = {}) {
            this.content = [], this.indent = 0, this.args = a, this.closed = b
        }
    }
    let bl = {
            major: 4,
            minor: 6,
            patch: 5
        },
        bm = ao("$ZodType", (a, b) => {
            var c, d;
            null != a || (a = {}), a._zod.def = b, a._zod.bag = a._zod.bag || {}, a._zod.version = bl;
            let e = a._zod.def.checks,
                f = a._zod.traits.has("$ZodCheck") ? [a, ...null != e ? e : []] : (null == e ? void 0 : e.length) ? [...e] : [];
            for (let b of f)
                for (let c of b._zod.onattach) c(a);
            if (0 === f.length) null != (d = a._zod).deferred || (d.deferred = []), null == (c = a._zod.deferred) || c.push(() => {
                a._zod.run = a._zod.parse
            });
            else {
                let b = (b, c, d) => {
                        let e;
                        if (b.memo) return b;
                        let f = $(b);
                        for (let g of c) {
                            if (g._zod.def.when) {
                                if (function(a) {
                                        var b;
                                        let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                                        if (!0 === a.aborted) return !0;
                                        for (let d = c; d < a.issues.length; d++)
                                            if ((null == (b = a.issues[d]) ? void 0 : b.continue) === !1) return !0;
                                        return !1
                                    }(b) || !g._zod.def.when(b)) continue
                            } else if (f) continue;
                            let c = b.issues.length,
                                h = g._zod.check(b);
                            if (h instanceof Promise && (null == d ? void 0 : d.async) === !1) throw new ap;
                            if (e || h instanceof Promise) e = (null != e ? e : Promise.resolve()).then(async () => {
                                await h, b.issues.length !== c && (ab(b.issues, c, a), f || (f = $(b, c)))
                            });
                            else {
                                if (b.issues.length === c) continue;
                                ab(b.issues, c, a), f || (f = $(b, c))
                            }
                        }
                        return e ? e.then(() => b) : b
                    },
                    c = (c, d, e) => {
                        if ($(c)) return c.aborted = !0, c;
                        let g = b(d, f, e);
                        if (g instanceof Promise) {
                            if (!1 === e.async) throw new ap;
                            return g.then(b => a._zod.parse(b, e))
                        }
                        return a._zod.parse(g, e)
                    };
                a._zod.run = (d, e) => {
                    if (e.skipChecks) return a._zod.parse(d, e);
                    if ("backward" === e.direction) {
                        let b = a._zod.parse({
                            value: d.value,
                            issues: []
                        }, {
                            ...e,
                            skipChecks: !0
                        });
                        return b instanceof Promise ? b.then(a => c(a, d, e)) : c(b, d, e)
                    }
                    let g = a._zod.parse(d, e);
                    if (g instanceof Promise) {
                        if (!1 === e.async) throw new ap;
                        return g.then(a => b(a, f, e))
                    }
                    return b(g, f, e)
                }
            }
        }, {
            get "~standard"() {
                return ah(this, "~standard", bo(this), !1)
            },
            set "~standard"(a) {
                ah(this, "~standard", a)
            }
        }),
        bn = (a, b) => a.issues.length ? {
            issues: a.issues.map(a => ac(a, b, as()))
        } : {
            value: a.value
        };

    function bo(a) {
        return {
            validate: b => {
                let c = {
                    async: !1
                };
                try {
                    let d = a._zod.run({
                        value: b,
                        issues: []
                    }, c);
                    if (!(d instanceof Promise)) return bn(d, c)
                } catch (a) {}
                return async function(a, b) {
                    let c = {
                        async: !0
                    };
                    return bn(await a._zod.run({
                        value: b,
                        issues: []
                    }, c), c)
                }(a, b)
            },
            vendor: "zod",
            version: 1
        }
    }
    let bp = ao("$ZodString", (a, b) => {
            var c;
            bm.init(a, b), a._zod.pattern = null != (c = b.pattern) ? c : aY, a._zod.parse = (c, d) => {
                if (b.coerce) try {
                    c.value = String(c.value)
                } catch (a) {}
                return "string" == typeof c.value || c.issues.push({
                    expected: "string",
                    code: "invalid_type",
                    input: c.value,
                    inst: a
                }), c
            }
        }),
        bq = ao("$ZodStringFormat", (a, b) => {
            bc.init(a, b), bp.init(a, b)
        }),
        br = ao("$ZodGUID", (a, b) => {
            null != b.pattern || (b.pattern = aM), bq.init(a, b)
        }),
        bs = ao("$ZodUUID", (a, b) => {
            if (b.version) {
                let a = {
                    v1: 1,
                    v2: 2,
                    v3: 3,
                    v4: 4,
                    v5: 5,
                    v6: 6,
                    v7: 7,
                    v8: 8
                } [b.version];
                if (void 0 === a) throw Error('Invalid UUID version: "'.concat(b.version, '"'));
                null != b.pattern || (b.pattern = aN(a))
            } else null != b.pattern || (b.pattern = aN());
            bq.init(a, b)
        }),
        bt = ao("$ZodEmail", (a, b) => {
            null != b.pattern || (b.pattern = aO), bq.init(a, b)
        });

    function bu(a) {
        try {
            if ("u" > typeof URL && "function" == typeof URL.canParse) return URL.canParse(a);
            return new URL(a), !0
        } catch (a) {
            return !1
        }
    }
    let bv = /[\t\n\r]/g;

    function bw(a) {
        return a.replace(bv, "")
    }
    let bx = ao("$ZodURL", (a, b) => {
            bq.init(a, b), a._zod.check = c => {
                try {
                    var d, e;
                    let f = c.value.trim(),
                        g = "normalize" in b || "hostname" in b || "protocol" in b ? function(a, b) {
                            var c, d;
                            if (!b.normalize && (null == (c = b.protocol) ? void 0 : c.source) === aT.source && !/^https?:\/\//i.test(a)) return 1;
                            try {
                                if ("u" > typeof URL) {
                                    let b = URL;
                                    if ("function" == typeof b.parse) return null != (d = b.parse(a)) ? d : 2
                                }
                                return new URL(a)
                            } catch (a) {
                                return 2
                            }
                        }(f, b) : bu(f) || 2;
                    if (1 === g) return void c.issues.push({
                        code: "invalid_format",
                        format: "url",
                        note: "Invalid URL format",
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    });
                    if (2 === g) return void c.issues.push({
                        code: "invalid_format",
                        format: "url",
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    });
                    if (!0 === g) {
                        c.value = bw(f);
                        return
                    }
                    b.hostname && ((d = b.hostname).lastIndex = 0, !d.test(g.hostname)) && c.issues.push({
                        code: "invalid_format",
                        format: "url",
                        note: "Invalid hostname",
                        pattern: b.hostname.source,
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    }), b.protocol && ((e = b.protocol).lastIndex = 0, !e.test(g.protocol.endsWith(":") ? g.protocol.slice(0, -1) : g.protocol)) && c.issues.push({
                        code: "invalid_format",
                        format: "url",
                        note: "Invalid protocol",
                        pattern: b.protocol.source,
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    }), c.value = b.normalize ? g.href : bw(f);
                    return
                } catch (d) {
                    c.issues.push({
                        code: "invalid_format",
                        format: "url",
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }
        }),
        by = ao("$ZodEmoji", (a, b) => {
            null != b.pattern || (b.pattern = RegExp("^(?=[\\s\\S]*[\\u00A9\\u00AE\\u203C\\u2049\\u2122\\u2139\\u2194-\\u2199\\u21A9-\\u21AA\\u231A-\\u231B\\u2328\\u23CF\\u23E9-\\u23F3\\u23F8-\\u23FA\\u24C2\\u25AA-\\u25AB\\u25B6\\u25C0\\u25FB-\\u25FE\\u2600-\\u2604\\u260E\\u2611\\u2614-\\u2615\\u2618\\u261D\\u2620\\u2622-\\u2623\\u2626\\u262A\\u262E-\\u262F\\u2638-\\u263A\\u2640\\u2642\\u2648-\\u2653\\u265F-\\u2660\\u2663\\u2665-\\u2666\\u2668\\u267B\\u267E-\\u267F\\u2692-\\u2697\\u2699\\u269B-\\u269C\\u26A0-\\u26A1\\u26A7\\u26AA-\\u26AB\\u26B0-\\u26B1\\u26BD-\\u26BE\\u26C4-\\u26C5\\u26C8\\u26CE-\\u26CF\\u26D1\\u26D3-\\u26D4\\u26E9-\\u26EA\\u26F0-\\u26F5\\u26F7-\\u26FA\\u26FD\\u2702\\u2705\\u2708-\\u270D\\u270F\\u2712\\u2714\\u2716\\u271D\\u2721\\u2728\\u2733-\\u2734\\u2744\\u2747\\u274C\\u274E\\u2753-\\u2755\\u2757\\u2763-\\u2764\\u2795-\\u2797\\u27A1\\u27B0\\u27BF\\u2934-\\u2935\\u2B05-\\u2B07\\u2B1B-\\u2B1C\\u2B50\\u2B55\\u3030\\u303D\\u3297\\u3299\\u{1F004}\\u{1F02C}-\\u{1F02F}\\u{1F094}-\\u{1F09F}\\u{1F0AF}-\\u{1F0B0}\\u{1F0C0}\\u{1F0CF}-\\u{1F0D0}\\u{1F0F6}-\\u{1F0FF}\\u{1F170}-\\u{1F171}\\u{1F17E}-\\u{1F17F}\\u{1F18E}\\u{1F191}-\\u{1F19A}\\u{1F1AE}-\\u{1F1E5}\\u{1F201}-\\u{1F20F}\\u{1F21A}\\u{1F22F}\\u{1F232}-\\u{1F23A}\\u{1F23C}-\\u{1F23F}\\u{1F249}-\\u{1F25F}\\u{1F266}-\\u{1F321}\\u{1F324}-\\u{1F393}\\u{1F396}-\\u{1F397}\\u{1F399}-\\u{1F39B}\\u{1F39E}-\\u{1F3F0}\\u{1F3F3}-\\u{1F3F5}\\u{1F3F7}-\\u{1F3FA}\\u{1F400}-\\u{1F4FD}\\u{1F4FF}-\\u{1F53D}\\u{1F549}-\\u{1F54E}\\u{1F550}-\\u{1F567}\\u{1F56F}-\\u{1F570}\\u{1F573}-\\u{1F57A}\\u{1F587}\\u{1F58A}-\\u{1F58D}\\u{1F590}\\u{1F595}-\\u{1F596}\\u{1F5A4}-\\u{1F5A5}\\u{1F5A8}\\u{1F5B1}-\\u{1F5B2}\\u{1F5BC}\\u{1F5C2}-\\u{1F5C4}\\u{1F5D1}-\\u{1F5D3}\\u{1F5DC}-\\u{1F5DE}\\u{1F5E1}\\u{1F5E3}\\u{1F5E8}\\u{1F5EF}\\u{1F5F3}\\u{1F5FA}-\\u{1F64F}\\u{1F680}-\\u{1F6C5}\\u{1F6CB}-\\u{1F6D2}\\u{1F6D5}-\\u{1F6E5}\\u{1F6E9}\\u{1F6EB}-\\u{1F6F0}\\u{1F6F3}-\\u{1F6FF}\\u{1F7DA}-\\u{1F7FF}\\u{1F80C}-\\u{1F80F}\\u{1F848}-\\u{1F84F}\\u{1F85A}-\\u{1F85F}\\u{1F888}-\\u{1F88F}\\u{1F8AE}-\\u{1F8AF}\\u{1F8BC}-\\u{1F8BF}\\u{1F8C2}-\\u{1F8CF}\\u{1F8D9}-\\u{1F8FF}\\u{1F90C}-\\u{1F93A}\\u{1F93C}-\\u{1F945}\\u{1F947}-\\u{1F9FF}\\u{1FA58}-\\u{1FA5F}\\u{1FA6E}-\\u{1FAFF}\\u{1FC00}-\\u{1FFFD}\\u{1F1E6}-\\u{1F1FF}\\u20E3])[\\u00A9\\u00AE\\u203C\\u2049\\u2122\\u2139\\u2194-\\u2199\\u21A9-\\u21AA\\u231A-\\u231B\\u2328\\u23CF\\u23E9-\\u23F3\\u23F8-\\u23FA\\u24C2\\u25AA-\\u25AB\\u25B6\\u25C0\\u25FB-\\u25FE\\u2600-\\u2604\\u260E\\u2611\\u2614-\\u2615\\u2618\\u261D\\u2620\\u2622-\\u2623\\u2626\\u262A\\u262E-\\u262F\\u2638-\\u263A\\u2640\\u2642\\u2648-\\u2653\\u265F-\\u2660\\u2663\\u2665-\\u2666\\u2668\\u267B\\u267E-\\u267F\\u2692-\\u2697\\u2699\\u269B-\\u269C\\u26A0-\\u26A1\\u26A7\\u26AA-\\u26AB\\u26B0-\\u26B1\\u26BD-\\u26BE\\u26C4-\\u26C5\\u26C8\\u26CE-\\u26CF\\u26D1\\u26D3-\\u26D4\\u26E9-\\u26EA\\u26F0-\\u26F5\\u26F7-\\u26FA\\u26FD\\u2702\\u2705\\u2708-\\u270D\\u270F\\u2712\\u2714\\u2716\\u271D\\u2721\\u2728\\u2733-\\u2734\\u2744\\u2747\\u274C\\u274E\\u2753-\\u2755\\u2757\\u2763-\\u2764\\u2795-\\u2797\\u27A1\\u27B0\\u27BF\\u2934-\\u2935\\u2B05-\\u2B07\\u2B1B-\\u2B1C\\u2B50\\u2B55\\u3030\\u303D\\u3297\\u3299\\u{1F004}\\u{1F02C}-\\u{1F02F}\\u{1F094}-\\u{1F09F}\\u{1F0AF}-\\u{1F0B0}\\u{1F0C0}\\u{1F0CF}-\\u{1F0D0}\\u{1F0F6}-\\u{1F0FF}\\u{1F170}-\\u{1F171}\\u{1F17E}-\\u{1F17F}\\u{1F18E}\\u{1F191}-\\u{1F19A}\\u{1F1AE}-\\u{1F1E5}\\u{1F201}-\\u{1F20F}\\u{1F21A}\\u{1F22F}\\u{1F232}-\\u{1F23A}\\u{1F23C}-\\u{1F23F}\\u{1F249}-\\u{1F25F}\\u{1F266}-\\u{1F321}\\u{1F324}-\\u{1F393}\\u{1F396}-\\u{1F397}\\u{1F399}-\\u{1F39B}\\u{1F39E}-\\u{1F3F0}\\u{1F3F3}-\\u{1F3F5}\\u{1F3F7}-\\u{1F3FA}\\u{1F400}-\\u{1F4FD}\\u{1F4FF}-\\u{1F53D}\\u{1F549}-\\u{1F54E}\\u{1F550}-\\u{1F567}\\u{1F56F}-\\u{1F570}\\u{1F573}-\\u{1F57A}\\u{1F587}\\u{1F58A}-\\u{1F58D}\\u{1F590}\\u{1F595}-\\u{1F596}\\u{1F5A4}-\\u{1F5A5}\\u{1F5A8}\\u{1F5B1}-\\u{1F5B2}\\u{1F5BC}\\u{1F5C2}-\\u{1F5C4}\\u{1F5D1}-\\u{1F5D3}\\u{1F5DC}-\\u{1F5DE}\\u{1F5E1}\\u{1F5E3}\\u{1F5E8}\\u{1F5EF}\\u{1F5F3}\\u{1F5FA}-\\u{1F64F}\\u{1F680}-\\u{1F6C5}\\u{1F6CB}-\\u{1F6D2}\\u{1F6D5}-\\u{1F6E5}\\u{1F6E9}\\u{1F6EB}-\\u{1F6F0}\\u{1F6F3}-\\u{1F6FF}\\u{1F7DA}-\\u{1F7FF}\\u{1F80C}-\\u{1F80F}\\u{1F848}-\\u{1F84F}\\u{1F85A}-\\u{1F85F}\\u{1F888}-\\u{1F88F}\\u{1F8AE}-\\u{1F8AF}\\u{1F8BC}-\\u{1F8BF}\\u{1F8C2}-\\u{1F8CF}\\u{1F8D9}-\\u{1F8FF}\\u{1F90C}-\\u{1F93A}\\u{1F93C}-\\u{1F945}\\u{1F947}-\\u{1F9FF}\\u{1FA58}-\\u{1FA5F}\\u{1FA6E}-\\u{1FAFF}\\u{1FC00}-\\u{1FFFD}\\u0023\\u002A\\u0030-\\u0039\\u200D\\u20E3\\uFE0F\\u{1F1E6}-\\u{1F1FF}\\u{1F3FB}-\\u{1F3FF}\\u{1F9B0}-\\u{1F9B3}\\u{E0020}-\\u{E007F}]+$", "u")), bq.init(a, b)
        }),
        bz = ao("$ZodNanoID", (a, b) => {
            var c;
            if (void 0 !== b.length && (!Number.isInteger(b.length) || b.length < 1)) throw Error("Invalid nanoid length: ".concat(b.length));
            null != b.pattern || (b.pattern = void 0 === b.length ? aK : (c = b.length, RegExp("^[a-zA-Z0-9_-]{".concat(c, "}$")))), bq.init(a, b)
        }),
        bA = ao("$ZodCUID", (a, b) => {
            null != b.pattern || (b.pattern = aF), bq.init(a, b)
        }),
        bB = ao("$ZodCUID2", (a, b) => {
            null != b.pattern || (b.pattern = aG), bq.init(a, b)
        }),
        bC = ao("$ZodULID", (a, b) => {
            null != b.pattern || (b.pattern = aH), bq.init(a, b)
        }),
        bD = ao("$ZodXID", (a, b) => {
            null != b.pattern || (b.pattern = aI), bq.init(a, b)
        }),
        bE = ao("$ZodKSUID", (a, b) => {
            null != b.pattern || (b.pattern = aJ), bq.init(a, b)
        }),
        bF = ao("$ZodISODateTime", (a, b) => {
            let c, d, e;
            null != b.pattern || (c = ["Z"], b.offset && c.push("([+-](?:[01]\\d|2[0-3]):[0-5]\\d)"), d = "".concat(aX({
                precision: b.precision,
                seconds: !0
            }), "(?:").concat(c.join("|"), ")"), e = b.local ? "".concat(d, "|").concat(aX({
                precision: b.precision
            })) : d, b.pattern = RegExp("^".concat(aV, "T(?:").concat(e, ")$"))), bq.init(a, b)
        }),
        bG = ao("$ZodISODate", (a, b) => {
            null != b.pattern || (b.pattern = aW), bq.init(a, b)
        }),
        bH = ao("$ZodISOTime", (a, b) => {
            null != b.pattern || (b.pattern = RegExp("^".concat(aX(b), "$"))), bq.init(a, b)
        }),
        bI = ao("$ZodISODuration", (a, b) => {
            null != b.pattern || (b.pattern = aL), bq.init(a, b)
        }),
        bJ = ao("$ZodIPv4", (a, b) => {
            null != b.pattern || (b.pattern = aP), bq.init(a, b)
        }),
        bK = /^[0-9a-fA-F:.]+$/;

    function bL(a) {
        return !!bK.test(a) && bu("http://[".concat(a, "]"))
    }
    let bM = ao("$ZodIPv6", (a, b) => {
            null != b.pattern || (b.pattern = aQ), bq.init(a, b), a._zod.check = c => {
                bL(c.value) || c.issues.push({
                    code: "invalid_format",
                    format: "ipv6",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bN = ao("$ZodCIDRv4", (a, b) => {
            null != b.pattern || (b.pattern = aR), bq.init(a, b)
        }),
        bO = ao("$ZodCIDRv6", (a, b) => {
            null != b.pattern || (b.pattern = aS), bq.init(a, b), a._zod.check = c => {
                ! function(a) {
                    let b = a.split("/");
                    if (2 !== b.length) return !1;
                    let [c, d] = b;
                    if (!d) return !1;
                    let e = Number(d);
                    return "".concat(e) === d && !(e < 0) && !(e > 128) && bL(c)
                }(c.value) && c.issues.push({
                    code: "invalid_format",
                    format: "cidrv6",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        });

    function bP(a) {
        if ("" === a) return !0;
        if (/\s/.test(a) || a.length % 4 != 0) return !1;
        try {
            return atob(a), !0
        } catch (a) {
            return !1
        }
    }
    let bQ = /^[0-9a-zA-Z+/]*={0,2}$/,
        bR = ao("$ZodBase64", (a, b) => {
            null != b.pattern || (b.pattern = bQ), bq.init(a, b), a._zod.check = c => {
                bP(c.value) || c.issues.push({
                    code: "invalid_format",
                    format: "base64",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bS = /^[A-Za-z0-9_-]*$/,
        bT = ao("$ZodBase64URL", (a, b) => {
            null != b.pattern || (b.pattern = bS), bq.init(a, b), a._zod.check = c => {
                ! function(a) {
                    if (!bS.test(a)) return !1;
                    let b = a.replace(/[-_]/g, a => "-" === a ? "+" : "/");
                    return bP(b.padEnd(4 * Math.ceil(b.length / 4), "="))
                }(c.value) && c.issues.push({
                    code: "invalid_format",
                    format: "base64url",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bU = ao("$ZodE164", (a, b) => {
            null != b.pattern || (b.pattern = aU), bq.init(a, b)
        }),
        bV = ao("$ZodJWT", (a, b) => {
            bq.init(a, b), a._zod.check = c => {
                ! function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null;
                    try {
                        let c = a.split(".");
                        if (3 !== c.length) return !1;
                        let [d] = c;
                        if (!d) return !1;
                        let e = JSON.parse(atob(d));
                        if ("typ" in e && (null == e ? void 0 : e.typ) !== "JWT" || !e.alg || b && (!("alg" in e) || e.alg !== b)) return !1;
                        return !0
                    } catch (a) {
                        return !1
                    }
                }(c.value, b.alg) && c.issues.push({
                    code: "invalid_format",
                    format: "jwt",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bW = ao("$ZodNumber", (a, b) => {
            bm.init(a, b), a._zod.pattern = a$, a._zod.parse = (c, d) => {
                if (b.coerce) try {
                    c.value = Number(c.value)
                } catch (a) {}
                let e = c.value;
                if ("number" == typeof e && !Number.isNaN(e) && Number.isFinite(e)) return c;
                let f = "number" == typeof e ? Number.isNaN(e) ? "NaN" : Number.isFinite(e) ? void 0 : String(e) : void 0;
                return c.issues.push({
                    expected: "number",
                    code: "invalid_type",
                    input: e,
                    inst: a,
                    ...f ? {
                        received: f
                    } : {}
                }), c
            }
        }),
        bX = ao("$ZodNumberFormat", (a, b) => {
            a8.init(a, b), bW.init(a, b)
        }),
        bY = ao("$ZodBoolean", (a, b) => {
            bm.init(a, b), a._zod.pattern = a_, a._zod.parse = (c, d) => {
                if (b.coerce) try {
                    c.value = !!c.value
                } catch (a) {}
                let e = c.value;
                return "boolean" == typeof e || c.issues.push({
                    expected: "boolean",
                    code: "invalid_type",
                    input: e,
                    inst: a
                }), c
            }
        }),
        bZ = ao("$ZodUnknown", (a, b) => {
            bm.init(a, b), a._zod.parse = a => a
        }),
        b$ = ao("$ZodNever", (a, b) => {
            bm.init(a, b), a._zod.parse = (b, c) => (b.issues.push({
                expected: "never",
                code: "invalid_type",
                input: b.value,
                inst: a
            }), b)
        });

    function b_(a, b, c) {
        a.issues.length && b.issues.push(..._(c, a.issues)), b.value[c] = a.value
    }
    let b0 = ao("$ZodArray", (a, b) => {
        bm.init(a, b);
        let c = ar.memoizer;
        null == c || c.attach(a), a._zod.parse = (d, e) => {
            let f = d.value;
            if (!Array.isArray(f)) return d.issues.push({
                expected: "array",
                code: "invalid_type",
                input: f,
                inst: a
            }), d;
            d.value = c ? c.alloc(a, d, Array(f.length), e) : Array(f.length);
            let g = [],
                h = null == e ? void 0 : e.abortEarly;
            for (let a = 0; a < f.length; a++) {
                let c = f[a],
                    i = b.element._zod.run({
                        value: c,
                        issues: []
                    }, e);
                if (i instanceof Promise) g.push(i.then(b => b_(b, d, a)));
                else if (b_(i, d, a), h && 0 !== i.issues.length && $(i)) break
            }
            return g.length ? Promise.all(g).then(() => d) : d
        }
    });

    function b1(a, b, c, d, e, f) {
        let g = c in d,
            h = "optional" === f;
        if (g || !h || "optional" !== e) {
            if (a.issues.length) {
                if (void 0 !== e && h && !g) return;
                b.issues.push(..._(c, a.issues))
            }
            if (!g && void 0 === e) {
                a.issues.length || b.issues.push({
                    code: "invalid_type",
                    expected: "nonoptional",
                    input: void 0,
                    path: [c]
                });
                return
            }
            void 0 === a.value ? (g || "defaulted" === e && !h) && (b.value[c] = void 0) : b.value[c] = a.value
        }
    }
    let b2 = [];

    function b3(a) {
        var b, c, d, e, f;
        let g = Object.keys(a.shape),
            h = Object.getOwnPropertySymbols(a.shape),
            i = h.length ? h : b2,
            j = i.length ? [...g, ...i] : g;
        for (let f of j)
            if (!(null == (e = a.shape) || null == (d = e[f]) || null == (c = d._zod) || null == (b = c.traits) ? void 0 : b.has("$ZodType"))) throw Error('Invalid element at key "'.concat(String(f), '": expected a Zod schema'));
        let k = Object.keys(f = a.shape).filter(a => void 0 !== f[a]._zod.optin && "optional" === f[a]._zod.optout);
        return {
            ...a,
            allKeys: j,
            symbolKeys: i,
            keySet: new Set(g),
            numKeys: g.length,
            optionalKeys: new Set(k)
        }
    }

    function b4(a, b, c, d, e, f, g) {
        let h = [],
            i = e.keySet,
            j = e.catchall._zod,
            k = j.def.type,
            l = j.optin,
            m = j.optout,
            n = 0;
        for (let e in b) {
            if (g && c.issues.length !== n) {
                if ($(c, n)) break;
                n = c.issues.length
            }
            if (i.has(e)) continue;
            if ("__proto__" === e) {
                "never" === k && h.push(e);
                continue
            }
            if ("never" === k) {
                h.push(e);
                continue
            }
            let f = j.run({
                value: b[e],
                issues: []
            }, d);
            f instanceof Promise ? a.push(f.then(a => b1(a, c, e, b, l, m))) : b1(f, c, e, b, l, m)
        }
        return (h.length && c.issues.push({
            code: "unrecognized_keys",
            keys: h,
            input: b,
            inst: f,
            continue: !0
        }), a.length) ? Promise.all(a).then(() => c) : c
    }
    let b5 = ao("$ZodObject", (a, b) => {
            var c;
            let d;
            bm.init(a, b);
            let e = Object.getOwnPropertyDescriptor(b, "shape"),
                f = (null == e ? void 0 : e.get) ? e.get.raw : null != (c = b.shape) ? c : {};
            if (f) {
                let a = () => {
                    let c = {
                        ...f
                    };
                    return Object.defineProperty(b, "shape", {
                        value: c
                    }), a.raw = c, c
                };
                a.raw = f, Object.defineProperty(b, "shape", {
                    get: a
                })
            }
            let g = new C(() => b3(b));
            al(a, "propValues", a => {
                let b = a.def.shape,
                    c = {};
                for (let a in b) {
                    let d = b[a]._zod;
                    if (d.values) {
                        for (let b of (Object.prototype.hasOwnProperty.call(c, a) || E(c, a, new Set), d.values)) c[a].add(b);
                        void 0 !== d.optin && c[a].add(void 0)
                    }
                }
                return c
            });
            let h = b.catchall,
                i = ar.memoizer;
            null == i || i.attach(a), a._zod.parse = (b, c) => {
                null != d || (d = g.value);
                let e = b.value;
                if (!M(e)) return b.issues.push({
                    expected: "object",
                    code: "invalid_type",
                    input: e,
                    inst: a
                }), b;
                b.value = i ? i.alloc(a, b, {}, c) : {};
                let f = [],
                    j = d.shape,
                    k = null == c ? void 0 : c.abortEarly,
                    l = b.issues.length;
                for (let a of d.allKeys) {
                    if (k && b.issues.length !== l) {
                        if ($(b, l)) break;
                        l = b.issues.length
                    }
                    if ("__proto__" === a) continue;
                    let d = j[a],
                        g = d._zod.optin,
                        h = d._zod.optout,
                        i = d._zod.run({
                            value: e[a],
                            issues: []
                        }, c);
                    i instanceof Promise ? f.push(i.then(c => b1(c, b, a, e, g, h))) : b1(i, b, a, e, g, h)
                }
                return h ? b4(f, e, b, c, g.value, a, !0 === k) : f.length ? Promise.all(f).then(() => b) : b
            }
        }),
        b6 = ao("$ZodObjectJIT", (a, b) => {
            let c, d;
            b5.init(a, b);
            let e = a._zod.parse,
                f = new C(() => b3(b)),
                g = ar.memoizer,
                h = !ar.jitless,
                i = h && N.value,
                j = b.catchall;
            a._zod.parse = (k, l) => {
                null != d || (d = f.value);
                let m = k.value;
                return M(m) ? h && i && (null == l ? void 0 : l.async) === !1 && !0 !== l.jitless ? (c || (c = (b => {
                    let c = f.value,
                        d = c.symbolKeys,
                        e = new bk(["payload", "ctx"], {
                            shape: b,
                            inst: a,
                            memo: g,
                            syms: d
                        }),
                        h = a => "shape[".concat(a, "]._zod.run({ value: input[").concat(a, "], issues: [] }, ctx)"),
                        i = (a, b) => "\n          let ".concat(a, "_ab = false;\n          for (let i = 0; i < ").concat(a, ".issues.length; i++) {\n            const iss = ").concat(a, ".issues[i];\n            iss.path = iss.path ? [").concat(b, ", ...iss.path] : [").concat(b, "];\n            payload.issues.push(iss);\n            if (iss.continue !== true) ").concat(a, "_ab = true;\n          }\n          if (").concat(a, "_ab && ctx && ctx.abortEarly) {\n            payload.value = newResult;\n            return payload;\n          }");
                    e.write("const input = payload.value;");
                    let j = Object.create(null),
                        k = 0;
                    for (let a of c.allKeys) j[a] = "key_".concat(k++);
                    for (let a of (e.write(g ? "const newResult = memo.alloc(inst, payload, {}, ctx);" : "const newResult = {};"), c.allKeys)) {
                        var l, m;
                        if ("__proto__" === a) continue;
                        let c = j[a],
                            f = "symbol" == typeof a ? "syms[".concat(d.indexOf(a), "]") : JSON.stringify(a),
                            g = "".concat(f, " in input"),
                            k = b[a],
                            n = null == k || null == (l = k._zod) ? void 0 : l.optin,
                            o = void 0 !== n,
                            p = (null == k || null == (m = k._zod) ? void 0 : m.optout) === "optional";
                        if (e.write("const ".concat(c, " = ").concat(h(f), ";")), o && p) {
                            let a = "optional" === n ? "".concat(c, "_present") : "".concat(c, ".value !== undefined || ").concat(c, "_present");
                            e.write("\n        const ".concat(c, "_present = ").concat(g, ";\n        if (!").concat(c, ".issues.length || ").concat(c, "_present) {\n          if (").concat(c, ".issues.length) {").concat(i(c, f), "\n          }\n\n          if (").concat(a, ") {\n            newResult[").concat(f, "] = ").concat(c, ".value;\n          }\n        }\n\n      "))
                        } else o ? (e.write("\n        if (".concat(c, ".issues.length) {").concat(i(c, f), "\n        }\n      ")), "defaulted" === n ? e.write("newResult[".concat(f, "] = ").concat(c, ".value;")) : e.write("\n        if (".concat(c, ".value !== undefined || ").concat(g, ") {\n          newResult[").concat(f, "] = ").concat(c, ".value;\n        }\n      "))) : e.write("\n        const ".concat(c, "_present = ").concat(g, ";\n        if (").concat(c, ".issues.length) {").concat(i(c, f), "\n        }\n        if (!").concat(c, "_present && !").concat(c, '.issues.length) {\n          payload.issues.push({\n            code: "invalid_type",\n            expected: "nonoptional",\n            input: undefined,\n            path: [').concat(f, "]\n          });\n          if (ctx && ctx.abortEarly) {\n            payload.value = newResult;\n            return payload;\n          }\n        }\n\n        if (").concat(c, "_present) {\n          newResult[").concat(f, "] = ").concat(c, ".value;\n        }\n\n      "))
                    }
                    return e.write("payload.value = newResult;"), e.write("return payload;"), e.compile()
                })(b.shape)), k = c(k, l), j) ? b4([], m, k, l, d, a, (null == l ? void 0 : l.abortEarly) === !0) : k : e(k, l) : (k.issues.push({
                    expected: "object",
                    code: "invalid_type",
                    input: m,
                    inst: a
                }), k)
            }
        });

    function b7(a, b, c, d) {
        for (let c of a)
            if (0 === c.issues.length) return b.value = c.value, b;
        let e = a.filter(a => !$(a));
        return 1 === e.length ? (b.value = e[0].value, e[0]) : (b.issues.push({
            code: "invalid_union",
            input: b.value,
            inst: c,
            errors: a.map(a => a.issues.map(a => ac(a, d, as())))
        }), b)
    }
    let b8 = ao("$ZodUnion", (a, b) => {
            bm.init(a, b), al(a, "optin", a => a.def.options.some(a => "defaulted" === a._zod.optin) ? "defaulted" : a.def.options.some(a => void 0 !== a._zod.optin) ? "optional" : void 0), al(a, "optout", a => a.def.options.some(a => "optional" === a._zod.optout) ? "optional" : void 0), al(a, "values", a => {
                if (a.def.options.every(a => a._zod.values)) return new Set(a.def.options.flatMap(a => Array.from(a._zod.values)))
            }), al(a, "pattern", a => {
                if (a.def.options.every(a => a._zod.pattern)) {
                    let b = a.def.options.map(a => a._zod.pattern);
                    return RegExp("^(".concat(b.map(a => D(a.source)).join("|"), ")$"))
                }
            });
            let c = 1 === b.options.length ? b.options[0]._zod.run : null;
            a._zod.parse = (d, e) => {
                if (c) return c(d, e);
                let f = !1,
                    g = [];
                for (let a of b.options) {
                    let b = a._zod.run({
                        value: d.value,
                        issues: []
                    }, e);
                    if (b instanceof Promise) g.push(b), f = !0;
                    else {
                        if (0 === b.issues.length) return b;
                        g.push(b)
                    }
                }
                return f ? Promise.all(g).then(b => b7(b, d, a, e)) : b7(g, d, a, e)
            }
        }),
        b9 = ao("$ZodIntersection", (a, b) => {
            bm.init(a, b), a._zod.parse = (a, c) => {
                let d = a.value,
                    e = b.left._zod.run({
                        value: d,
                        issues: []
                    }, c),
                    f = b.right._zod.run({
                        value: d,
                        issues: []
                    }, c);
                return e instanceof Promise || f instanceof Promise ? Promise.all([e, f]).then(b => {
                    let [c, d] = b;
                    return ca(a, c, d)
                }) : ca(a, e, f)
            }
        });

    function ca(a, b, c) {
        let d, e = new Map,
            f = new Map,
            g = (a, b) => {
                var c, g;
                let h;
                if ("unrecognized_keys" !== a.code || (null == (c = a.path) ? void 0 : c.length))
                    if ("invalid_key" !== a.code || "record" !== a.origin || (null == (g = a.path) ? void 0 : g.length) !== 1) return !1;
                    else {
                        let b = String(a.path[0]);
                        f.has(b) || f.set(b, a), h = [b]
                    }
                else null != d || (d = a), h = a.keys;
                for (let a of h) e.has(a) || e.set(a, {}), e.get(a)[b] = !0;
                return !0
            };
        for (let c of b.issues) g(c, "l") || a.issues.push(c);
        for (let b of c.issues) g(b, "r") || a.issues.push(b);
        let h = [...e].filter(a => {
            let [, b] = a;
            return b.l && b.r
        }).map(a => {
            let [b] = a;
            return b
        });
        if (h.length) {
            let b = d ? h.filter(a => d.keys.includes(a)) : [];
            for (let c of (b.length && a.issues.push({
                    ...d,
                    keys: b
                }), h)) !b.includes(c) && f.has(c) && a.issues.push(f.get(c))
        }
        let i = function a(b, c) {
            if (b === c || b instanceof Date && c instanceof Date && +b == +c) return {
                valid: !0,
                data: b
            };
            if (O(b) && O(c)) {
                let d = Object.keys(c),
                    e = Object.keys(b).filter(a => -1 !== d.indexOf(a)),
                    f = {
                        ...b,
                        ...c
                    };
                for (let d of (Object.prototype.hasOwnProperty.call(f, "__proto__") && delete f.__proto__, e)) {
                    if ("__proto__" === d) continue;
                    let e = a(b[d], c[d]);
                    if (!e.valid) return {
                        valid: !1,
                        mergeErrorPath: [d, ...e.mergeErrorPath]
                    };
                    f[d] = e.data
                }
                return {
                    valid: !0,
                    data: f
                }
            }
            if (Array.isArray(b) && Array.isArray(c)) {
                if (b.length !== c.length) return {
                    valid: !1,
                    mergeErrorPath: []
                };
                let d = [];
                for (let e = 0; e < b.length; e++) {
                    let f = a(b[e], c[e]);
                    if (!f.valid) return {
                        valid: !1,
                        mergeErrorPath: [e, ...f.mergeErrorPath]
                    };
                    d.push(f.data)
                }
                return {
                    valid: !0,
                    data: d
                }
            }
            return {
                valid: !1,
                mergeErrorPath: []
            }
        }(b.value, c.value);
        if (!i.valid) {
            if ($(a)) return a;
            throw Error("Unmergable intersection. Error path: ".concat(JSON.stringify(i.mergeErrorPath)))
        }
        return a.value = i.data, a
    }
    let cb = ao("$ZodRecord", (a, b) => {
            bm.init(a, b);
            let c = ar.memoizer;
            null == c || c.attach(a), a._zod.parse = (d, e) => {
                let f = d.value;
                if (!O(f)) return d.issues.push({
                    expected: "record",
                    code: "invalid_type",
                    input: f,
                    inst: a
                }), d;
                let g = [],
                    h = b.keyType._zod.values;
                if (h && !b.partial) {
                    let i;
                    d.value = c ? c.alloc(a, d, {}, e) : {};
                    let j = new Set;
                    for (let c of h)
                        if ("string" == typeof c || "number" == typeof c || "symbol" == typeof c) {
                            if (j.add("number" == typeof c ? c.toString() : c), "__proto__" === c) continue;
                            let h = b.keyType._zod.run({
                                value: c,
                                issues: []
                            }, e);
                            if (h instanceof Promise) throw Error("Async schemas not supported in object keys currently");
                            if (h.issues.length) {
                                d.issues.push({
                                    code: "invalid_key",
                                    origin: "record",
                                    issues: h.issues.map(a => ac(a, e, as())),
                                    input: c,
                                    path: [c],
                                    inst: a
                                });
                                continue
                            }
                            let i = h.value;
                            if ("__proto__" === i) continue;
                            let k = b.valueType._zod.run({
                                value: f[c],
                                issues: []
                            }, e);
                            k instanceof Promise ? g.push(k.then(a => {
                                a.issues.length && d.issues.push(..._(c, a.issues)), d.value[i] = a.value
                            })) : (k.issues.length && d.issues.push(..._(c, k.issues)), d.value[i] = k.value)
                        } for (let a in f)
                        if (!j.has(a))
                            if ("loose" === b.mode) {
                                if ("__proto__" === a) continue;
                                d.value[a] = f[a]
                            } else(i = null != i ? i : []).push(a);
                    i && i.length > 0 && d.issues.push({
                        code: "unrecognized_keys",
                        input: f,
                        inst: a,
                        keys: i,
                        continue: !0
                    })
                } else {
                    let i;
                    for (let j of (d.value = c ? c.alloc(a, d, {}, e) : {}, Reflect.ownKeys(f))) {
                        if ("__proto__" === j || !Object.prototype.propertyIsEnumerable.call(f, j)) continue;
                        let c = b.keyType._zod.run({
                            value: j,
                            issues: []
                        }, e);
                        if (c instanceof Promise) throw Error("Async schemas not supported in object keys currently");
                        if ("string" == typeof j && a$.test(j) && c.issues.length) {
                            let a = b.keyType._zod.run({
                                value: Number(j),
                                issues: []
                            }, e);
                            if (a instanceof Promise) throw Error("Async schemas not supported in object keys currently");
                            0 === a.issues.length && (c = a)
                        }
                        if (c.issues.length) {
                            "loose" === b.mode ? d.value[j] = f[j] : h ? (i = null != i ? i : []).push(j) : d.issues.push({
                                code: "invalid_key",
                                origin: "record",
                                issues: c.issues.map(a => ac(a, e, as())),
                                input: j,
                                path: [j],
                                inst: a
                            });
                            continue
                        }
                        let k = c.value;
                        if ("__proto__" === k) continue;
                        let l = b.valueType._zod.run({
                            value: f[j],
                            issues: []
                        }, e);
                        l instanceof Promise ? g.push(l.then(a => {
                            a.issues.length && d.issues.push(..._(j, a.issues)), d.value[k] = a.value
                        })) : (l.issues.length && d.issues.push(..._(j, l.issues)), d.value[k] = l.value)
                    }
                    i && i.length > 0 && d.issues.push({
                        code: "unrecognized_keys",
                        input: f,
                        inst: a,
                        keys: i,
                        continue: !0
                    })
                }
                return g.length ? Promise.all(g).then(() => d) : d
            }
        }),
        cc = ao("$ZodEnum", (a, b) => {
            bm.init(a, b);
            let c = z(b.entries),
                d = new Set(c);
            a._zod.values = d, al(a, "pattern", a => {
                let b = z(a.def.entries).filter(a => Q.has(typeof a));
                return new RegExp(b.length ? "^(".concat(b.map(a => R(a.toString())).join("|"), ")$") : "^[^\\s\\S]$")
            }), a._zod.parse = (b, e) => {
                let f = b.value;
                return d.has(f) || b.issues.push({
                    code: "invalid_value",
                    values: c,
                    input: f,
                    inst: a
                }), b
            }
        }),
        cd = ao("$ZodLiteral", (a, b) => {
            bm.init(a, b);
            let c = new Set(b.values);
            a._zod.values = c, al(a, "pattern", a => {
                let b = a.def.values;
                return new RegExp(b.length ? "^(".concat(b.map(a => "string" == typeof a ? R(a) : a ? R(a.toString()) : String(a)).join("|"), ")$") : "^[^\\s\\S]$")
            }), a._zod.parse = (d, e) => {
                let f = d.value;
                return c.has(f) || d.issues.push({
                    code: "invalid_value",
                    values: b.values,
                    input: f,
                    inst: a
                }), d
            }
        }),
        ce = ao("$ZodTransform", (a, b) => {
            var c;
            bm.init(a, b), a._zod.optin = "optional", null == (c = ar.memoizer) || c.guard(a), a._zod.parse = (c, d) => {
                if ("backward" === d.direction) throw new aq(a.constructor.name);
                let e = b.transform(c.value, c);
                if (d.async) return (e instanceof Promise ? e : Promise.resolve(e)).then(a => (c.value = a, c));
                if (e instanceof Promise) throw new ap;
                return c.value = e, c
            }
        });

    function cf(a, b) {
        return a.value = b.issues.length ? void 0 : b.value, a
    }
    let cg = ao("$ZodOptional", (a, b) => {
            bm.init(a, b), al(a, "optin", a => "defaulted" === a.def.innerType._zod.optin ? "defaulted" : "optional"), a._zod.optout = "optional", al(a, "values", a => {
                let b = a.def.innerType._zod.values;
                return b ? new Set([...b, void 0]) : void 0
            }), al(a, "pattern", a => {
                let b = a.def.innerType._zod.pattern;
                return b ? RegExp("^(".concat(D(b.source), ")?$")) : void 0
            }), a._zod.parse = (a, c) => {
                if (void 0 === a.value) {
                    if ("defaulted" !== b.innerType._zod.optin) return a;
                    let d = b.innerType._zod.run({
                        value: a.value,
                        issues: []
                    }, c);
                    return d instanceof Promise ? d.then(b => cf(a, b)) : cf(a, d)
                }
                return b.innerType._zod.run(a, c)
            }
        }),
        ch = ao("$ZodExactOptional", (a, b) => {
            cg.init(a, b), al(a, "values", a => a.def.innerType._zod.values), al(a, "pattern", a => a.def.innerType._zod.pattern), a._zod.parse = (a, c) => b.innerType._zod.run(a, c)
        }),
        ci = ao("$ZodNullable", (a, b) => {
            bm.init(a, b), al(a, "optin", a => a.def.innerType._zod.optin), al(a, "optout", a => a.def.innerType._zod.optout), al(a, "pattern", a => {
                let b = a.def.innerType._zod.pattern;
                return b ? RegExp("^(".concat(D(b.source), "|null)$")) : void 0
            }), al(a, "values", a => a.def.innerType._zod.values ? new Set([...a.def.innerType._zod.values, null]) : void 0), a._zod.parse = (a, c) => null === a.value ? a : b.innerType._zod.run(a, c)
        }),
        cj = ao("$ZodDefault", (a, b) => {
            bm.init(a, b), a._zod.optin = "defaulted", al(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => {
                if ("backward" === c.direction) return b.innerType._zod.run(a, c);
                if (void 0 === a.value) return a.value = b.defaultValue, a;
                let d = b.innerType._zod.run(a, c);
                return d instanceof Promise ? d.then(a => ck(a, b)) : ck(d, b)
            }
        });

    function ck(a, b) {
        return void 0 === a.value && (a.value = b.defaultValue), a
    }
    let cl = ao("$ZodPrefault", (a, b) => {
            bm.init(a, b), a._zod.optin = "defaulted", al(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => ("backward" === c.direction || void 0 === a.value && (a.value = b.defaultValue), b.innerType._zod.run(a, c))
        }),
        cm = ao("$ZodNonOptional", (a, b) => {
            bm.init(a, b), al(a, "values", a => {
                let b = a.def.innerType._zod.values;
                return b ? new Set([...b].filter(a => void 0 !== a)) : void 0
            }), a._zod.parse = (c, d) => {
                let e = b.innerType._zod.run(c, d);
                return e instanceof Promise ? e.then(b => cn(b, a)) : cn(e, a)
            }
        });

    function cn(a, b) {
        return a.issues.length || void 0 !== a.value || a.issues.push({
            code: "invalid_type",
            expected: "nonoptional",
            input: a.value,
            inst: b
        }), a
    }

    function co(a, b, c, d) {
        return b.issues.length ? a.value = c.catchValue({
            ...b,
            value: a.value,
            error: {
                issues: b.issues.map(a => ac(a, d, as()))
            },
            input: a.value
        }) : (a.value = b.value, b.memo && (a.memo = !0)), a
    }
    let cp = ao("$ZodCatch", (a, b) => {
            bm.init(a, b), al(a, "optin", a => "defaulted" === a.def.innerType._zod.optin ? "defaulted" : "optional"), al(a, "optout", a => a.def.innerType._zod.optout), al(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => {
                if ("backward" === c.direction) return b.innerType._zod.run(a, c);
                let d = b.innerType._zod.run({
                    value: a.value,
                    issues: []
                }, c);
                return d instanceof Promise ? d.then(d => co(a, d, b, c)) : co(a, d, b, c)
            }
        }),
        cq = ao("$ZodPipe", (a, b) => {
            bm.init(a, b), al(a, "values", a => a.def.in._zod.values), al(a, "optin", a => a.def.in._zod.optin), al(a, "optout", a => a.def.out._zod.optout), al(a, "propValues", a => a.def.in._zod.propValues), a._zod.parse = (a, c) => {
                if ("backward" === c.direction) {
                    let d = b.out._zod.run(a, c);
                    return d instanceof Promise ? d.then(a => cr(a, b.in, c)) : cr(d, b.in, c)
                }
                let d = b.in._zod.run(a, c);
                return d instanceof Promise ? d.then(a => cr(a, b.out, c)) : cr(d, b.out, c)
            }
        });

    function cr(a, b, c) {
        return a.issues.some(a => "unrecognized_keys" !== a.code) ? (a.aborted = !0, a) : b._zod.run({
            value: a.value,
            issues: a.issues
        }, c)
    }
    let cs = ao("$ZodReadonly", (a, b) => {
        bm.init(a, b), al(a, "propValues", a => a.def.innerType._zod.propValues), al(a, "values", a => a.def.innerType._zod.values), al(a, "optin", a => {
            var b, c;
            return null == (c = a.def.innerType) || null == (b = c._zod) ? void 0 : b.optin
        }), al(a, "optout", a => {
            var b, c;
            return null == (c = a.def.innerType) || null == (b = c._zod) ? void 0 : b.optout
        }), a._zod.parse = (a, c) => {
            if ("backward" === c.direction) return b.innerType._zod.run(a, c);
            let d = b.innerType._zod.run(a, c);
            return d instanceof Promise ? d.then(ct) : ct(d)
        }
    });

    function ct(a) {
        return a.memo || (a.value = Object.freeze(a.value)), a
    }
    let cu = ao("$ZodCustom", (a, b) => {
        a2.init(a, b), bm.init(a, b), a._zod.parse = (a, b) => a, a._zod.check = c => {
            let d = c.value,
                e = b.fn(d);
            if (e instanceof Promise) return e.then(b => cv(b, c, d, a));
            cv(e, c, d, a)
        }
    });

    function cv(a, b, c, d) {
        if (!a) {
            var e;
            let a = {
                code: "custom",
                input: c,
                inst: d,
                path: [...null != (e = d._zod.def.path) ? e : []],
                continue: !d._zod.def.abort
            };
            d._zod.def.params && (a.params = d._zod.def.params), b.issues.push(ag(a))
        }
    }
    class cw extends Error {
        constructor() {
            super("Cannot parse a reference cycle that closes through a transform"), this.name = "ZodCyclicError"
        }
    }
    let cx = "~memo",
        cy = [];

    function cz(a) {
        return null !== a && "object" == typeof a
    }

    function cA(a) {
        return a.map(a => a.path ? {
            ...a,
            path: a.path.slice()
        } : {
            ...a
        })
    }
    let cB = new WeakMap,
        cC = [],
        cD = {
            alloc(a, b, c) {
                let d = f;
                if (!d) return c;
                f = void 0;
                let e = {
                    value: c,
                    issues: null
                };
                return d.set(b.value, e), cC.push(e), c
            },
            guard(a) {
                var b;
                null != (b = a._zod).deferred || (b.deferred = []), a._zod.deferred.push(() => {
                    let b = a._zod.parse,
                        c = (a, c) => {
                            var d, e;
                            let f;
                            if ("backward" !== c.direction && (e = a.value, void 0 !== (f = null == (d = c[cx]) ? void 0 : d.backEdges) && cz(e) && f.has(e))) throw new cw;
                            return b(a, c)
                        };
                    a._zod.parse = c, a._zod.run === b && (a._zod.run = c)
                })
            },
            attach(a) {
                var b;
                let c, d, e, g = !1;
                null != (b = a._zod).deferred || (b.deferred = []), a._zod.deferred.push(() => {
                    let b = a._zod.parse,
                        h = (i, j) => {
                            var k;
                            let l;
                            if (void 0 === c) {
                                let d = function a(b, c, d) {
                                    var e, f;
                                    let g = cB.get(b);
                                    if (void 0 !== g) return 2 * !!g;
                                    if (c.has(b)) return 2;
                                    c.add(b);
                                    let h = 0,
                                        i = b => {
                                            if (2 !== h && (null == b ? void 0 : b._zod)) {
                                                let d = a(b, c);
                                                d > h && (h = d)
                                            }
                                        },
                                        j = a => {
                                            a > h && (h = a)
                                        },
                                        k = b._zod.def;
                                    switch (k.type) {
                                        case "object": {
                                            let b = F(k);
                                            j(b ? (b => {
                                                let d = 0;
                                                for (let f of Reflect.ownKeys(b)) {
                                                    var e;
                                                    let g = Object.getOwnPropertyDescriptor(b, f);
                                                    if (!g.enumerable) continue;
                                                    let h = g.get ? 1 : (null == (e = g.value) ? void 0 : e._zod) ? a(g.value, c) : 0;
                                                    h > d && (d = h)
                                                }
                                                return d
                                            })(b) : 1), i(k.catchall);
                                            break
                                        }
                                        case "array":
                                            i(k.element);
                                            break;
                                        case "tuple":
                                            for (let a of k.items) i(a);
                                            i(k.rest);
                                            break;
                                        case "record":
                                        case "map":
                                            i(k.keyType), i(k.valueType);
                                            break;
                                        case "set":
                                            i(k.valueType);
                                            break;
                                        case "union":
                                            for (let a of k.options) i(a);
                                            break;
                                        case "intersection":
                                            i(k.left), i(k.right);
                                            break;
                                        case "optional":
                                        case "nullable":
                                        case "default":
                                        case "prefault":
                                        case "catch":
                                        case "readonly":
                                        case "nonoptional":
                                        case "promise":
                                        case "success":
                                            i(k.innerType);
                                            break;
                                        case "pipe":
                                            i(k.in), i(k.out);
                                            break;
                                        case "function":
                                            i(k.input), i(k.output);
                                            break;
                                        case "lazy": {
                                            let b = null != (f = k._cachedInner) ? f : void 0;
                                            j(b ? a(b, c) : 1);
                                            break
                                        }
                                        case "template_literal":
                                        case "string":
                                        case "number":
                                        case "int":
                                        case "boolean":
                                        case "bigint":
                                        case "symbol":
                                        case "undefined":
                                        case "null":
                                        case "void":
                                        case "never":
                                        case "any":
                                        case "unknown":
                                        case "date":
                                        case "nan":
                                        case "enum":
                                        case "literal":
                                        case "file":
                                        case "transform":
                                        case "custom":
                                            break;
                                        default:
                                            for (let a in k) {
                                                let b = Object.getOwnPropertyDescriptor(k, a);
                                                if (!b || b.get) continue;
                                                let c = b.value;
                                                if (c && "object" == typeof c) {
                                                    if (c._zod) i(c);
                                                    else if (Array.isArray(c))
                                                        for (let a of c) i(a)
                                                }
                                            }
                                    }
                                    return c.delete(b), 1 !== (e = h) && cB.set(b, 2 === e), e
                                }(a, new Set);
                                if (0 === d) return a._zod.parse = b, a._zod.run === h && (a._zod.run = b), b(i, j);
                                2 === d || g ? c = !0 : g = !0
                            }
                            let m = i.value;
                            if (!cz(m)) return b(i, j);
                            let n = j[cx];
                            if (n || (n = {
                                    buckets: new WeakMap,
                                    backEdges: void 0
                                }, j[cx] = n), d === j) l = e;
                            else {
                                let b;
                                (b = (k = n).buckets.get(a)) || (b = new WeakMap, k.buckets.set(a, b)), l = b, d = j, e = l
                            }
                            let o = l.get(m);
                            if (o) return i.value = o.value, o.issues ? o.issues.length && i.issues.push(...cA(o.issues)) : (i.memo = !0, null != n.backEdges || (n.backEdges = new WeakSet), n.backEdges.add(o.value)), i;
                            f = l;
                            let p = cC.length,
                                q = b(i, j);
                            f = void 0;
                            let r = cC.length > p ? cC.pop() : void 0;
                            return q instanceof Promise ? q.then(a => (r && (r.issues = a.issues.length ? cA(a.issues) : cy), a)) : (r && (r.issues = q.issues.length ? cA(q.issues) : cy), q)
                        };
                    a._zod.parse = h, a._zod.run === b && (a._zod.run = h)
                })
            }
        };
    null != (c = globalThis).__zod_globalRegistry || (c.__zod_globalRegistry = new class {
        add(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            let e = c[0];
            return this._map.set(a, e), e && "object" == typeof e && "id" in e && this._idmap.set(e.id, a), this
        }
        clear() {
            return this._map = new WeakMap, this._idmap = new Map, this
        }
        remove(a) {
            let b = this._map.get(a);
            return b && "object" == typeof b && "id" in b && this._idmap.delete(b.id), this._map.delete(a), this
        }
        get(a) {
            let b = a._zod.parent;
            if (b) {
                var c;
                let d = {
                    ...null != (c = this.get(b)) ? c : {}
                };
                delete d.id;
                let e = {
                    ...d,
                    ...this._map.get(a)
                };
                return Object.keys(e).length ? e : void 0
            }
            return this._map.get(a)
        }
        has(a) {
            return this._map.has(a)
        }
        constructor() {
            this._map = new WeakMap, this._idmap = new Map
        }
    });
    let cE = globalThis.__zod_globalRegistry;

    function cF(a) {
        return a.checks && (a.checks = [...a.checks]), a
    }

    function cG(a, b) {
        return new a({
            type: "string",
            format: "date",
            check: "string_format",
            ...T(b)
        })
    }

    function cH(a, b) {
        return new a5({
            check: "less_than",
            ...T(b),
            value: a,
            inclusive: !1
        })
    }

    function cI(a, b) {
        return new a5({
            check: "less_than",
            ...T(b),
            value: a,
            inclusive: !0
        })
    }

    function cJ(a, b) {
        return new a6({
            check: "greater_than",
            ...T(b),
            value: a,
            inclusive: !1
        })
    }

    function cK(a, b) {
        return new a6({
            check: "greater_than",
            ...T(b),
            value: a,
            inclusive: !0
        })
    }

    function cL(a, b) {
        return new a7({
            check: "multiple_of",
            ...T(b),
            value: a
        })
    }

    function cM(a, b) {
        return new a9({
            check: "max_length",
            ...T(b),
            maximum: a
        })
    }

    function cN(a, b) {
        return new ba({
            check: "min_length",
            ...T(b),
            minimum: a
        })
    }

    function cO(a, b) {
        return new bb({
            check: "length_equals",
            ...T(b),
            length: a
        })
    }

    function cP(a) {
        return new bj({
            check: "overwrite",
            tx: a
        })
    }

    function cQ(a) {
        for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
        for (let b of c)
            for (let c of Reflect.ownKeys(b)) Object.prototype.propertyIsEnumerable.call(b, c) && E(a, c, b[c]);
        return a
    }

    function cR(a) {
        var b, c, d, e, f, g, h, i, j;
        let k = null != (b = null == a ? void 0 : a.target) ? b : "draft-2020-12";
        return "draft-4" === k && (k = "draft-04"), "draft-7" === k && (k = "draft-07"), {
            processors: null != (c = a.processors) ? c : {},
            metadataRegistry: null != (d = null == a ? void 0 : a.metadata) ? d : cE,
            target: k,
            unrepresentable: null != (e = null == a ? void 0 : a.unrepresentable) ? e : "throw",
            override: null != (f = null == a ? void 0 : a.override) ? f : () => {},
            io: null != (g = null == a ? void 0 : a.io) ? g : "output",
            counter: 0,
            seen: new Map,
            sharedDefsExtractedFor: void 0,
            sharedEmitDoneFor: void 0,
            cycles: null != (h = null == a ? void 0 : a.cycles) ? h : "ref",
            reused: null != (i = null == a ? void 0 : a.reused) ? i : "inline",
            intersections: [],
            deferred: [],
            external: null != (j = null == a ? void 0 : a.external) ? j : void 0
        }
    }

    function cS(a, b, c, d, e) {
        let f = "function" == typeof b.unrepresentable ? b.unrepresentable({
            zodSchema: a,
            path: d.path,
            message: e
        }) : b.unrepresentable;
        if ("any" === f) return !1;
        if (void 0 === f || "throw" === f) throw Error(e);
        return Object.assign(c, f), !0
    }

    function cT(a, b) {
        var c, d, e;
        let f = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {
                path: [],
                schemaPath: []
            },
            g = a._zod.def,
            h = b.seen.get(a);
        if (h) return h.count++, f.schemaPath.includes(a) && (h.cycle = f.path), h.schema;
        let i = {
            schema: {},
            count: 1,
            cycle: void 0,
            path: f.path
        };
        b.seen.set(a, i), b.sharedDefsExtractedFor = void 0, b.sharedEmitDoneFor = void 0;
        let j = null == (c = (d = a._zod).toJSONSchema) ? void 0 : c.call(d);
        if (j) i.schema = j;
        else {
            let c = {
                ...f,
                schemaPath: [...f.schemaPath, a],
                path: f.path
            };
            if (a._zod.processJSONSchema) a._zod.processJSONSchema(b, i.schema, c);
            else {
                let d = i.schema,
                    e = b.processors[g.type];
                if (!e) throw Error("[toJSONSchema]: Non-representable type encountered: ".concat(g.type));
                e(a, b, d, c)
            }
            let d = a._zod.parent;
            d && (i.ref || (i.ref = d), cT(d, b, c), b.seen.get(d).isParent = !0)
        }
        let k = b.metadataRegistry.get(a);
        return k && cQ(i.schema, k), "input" === b.io && function a(b, c) {
            let d = null != c ? c : {
                seen: new Set
            };
            if (d.seen.has(b)) return !1;
            d.seen.add(b);
            let e = b._zod.def;
            if ("transform" === e.type) return !0;
            if ("array" === e.type) return a(e.element, d);
            if ("set" === e.type) return a(e.valueType, d);
            if ("lazy" === e.type) return a(e.getter(), d);
            if ("promise" === e.type || "optional" === e.type || "nonoptional" === e.type || "nullable" === e.type || "readonly" === e.type || "default" === e.type || "prefault" === e.type || "catch" === e.type) return a(e.innerType, d);
            if ("intersection" === e.type) return a(e.left, d) || a(e.right, d);
            if ("record" === e.type || "map" === e.type) return a(e.keyType, d) || a(e.valueType, d);
            if ("pipe" === e.type) return !!b._zod.traits.has("$ZodCodec") || a(e.in, d) || a(e.out, d);
            if ("object" === e.type) {
                for (let b in e.shape)
                    if (a(e.shape[b], d)) return !0;
                return !1
            }
            if ("union" === e.type) {
                for (let b of e.options)
                    if (a(b, d)) return !0;
                return !1
            }
            if ("tuple" === e.type) {
                for (let b of e.items)
                    if (a(b, d)) return !0;
                if (e.rest && a(e.rest, d)) return !0
            }
            return !1
        }(a) && (delete i.schema.examples, delete i.schema.default), "input" === b.io && "_prefault" in i.schema && (null != (e = i.schema).default || (e.default = i.schema._prefault)), delete i.schema._prefault, b.seen.get(a).schema
    }

    function cU(a) {
        return a.replace(/~/g, "~0").replace(/\//g, "~1")
    }

    function cV(a, b) {
        var c, d, e, f;
        let g = a.seen.get(b);
        if (!g) throw Error("Unprocessed schema. This is a bug in Zod.");
        if (a.external && a.sharedDefsExtractedFor === a.external) return;
        let h = new Map;
        for (let b of a.seen.entries()) {
            let d = null == (c = a.metadataRegistry.get(b[0])) ? void 0 : c.id;
            if (d) {
                let a = h.get(d);
                if (a && a !== b[0]) throw Error('Duplicate schema id "'.concat(d, '" detected during JSON Schema conversion. Two different schemas cannot share the same id when converted together.'));
                h.set(d, b[0])
            }
        }
        let i = b => {
            if (b[1].schema.$ref) return;
            let c = b[1],
                {
                    ref: d,
                    defId: e
                } = (b => {
                    var c, d, e, f, h;
                    let i = "draft-2020-12" === a.target ? "$defs" : "definitions";
                    if (a.external) {
                        let c = null == (h = a.external.registry.get(b[0])) ? void 0 : h.id,
                            g = null != (d = a.external.uri) ? d : a => a;
                        if (c) return {
                            ref: g(c)
                        };
                        let j = null != (e = null != (f = b[1].defId) ? f : b[1].schema.id) ? e : "schema".concat(a.counter++);
                        return b[1].defId = j, {
                            defId: j,
                            ref: "".concat(g("__shared"), "#/").concat(i, "/").concat(cU(j))
                        }
                    }
                    let j = "#/".concat(i, "/");
                    if (b[1] === g && !b[1].schema.id) return {
                        ref: "#"
                    };
                    let k = null != (c = b[1].schema.id) ? c : "__schema".concat(a.counter++);
                    return {
                        defId: k,
                        ref: j + cU(k)
                    }
                })(b);
            c.def = {
                ...c.schema
            }, e && (c.defId = e);
            let f = c.schema;
            for (let a in f) delete f[a];
            f.$ref = d
        };
        if ("throw" === a.cycles)
            for (let b of a.seen.entries()) {
                let a = b[1];
                if (a.cycle) throw Error("Cycle detected: #/".concat(null == (d = a.cycle) ? void 0 : d.join("/"), '/<root>\n\nSet the `cycles` parameter to `"ref"` to resolve cyclical schemas with defs.'))
            }
        for (let c of a.seen.entries()) {
            let d = c[1];
            if (b === c[0]) {
                i(c);
                continue
            }
            if (a.external) {
                let d = null == (f = a.external.registry.get(c[0])) ? void 0 : f.id;
                if (b !== c[0] && d) {
                    i(c);
                    continue
                }
            }
            if ((null == (e = a.metadataRegistry.get(c[0])) ? void 0 : e.id) || d.cycle) {
                i(c);
                continue
            }
            d.count > 1 && "ref" === a.reused && i(c)
        }
        a.external && (a.sharedDefsExtractedFor = a.external)
    }
    let cW = new Set(["type", "properties", "required", "additionalProperties"]),
        cX = ["oneOf", "anyOf"];

    function cY(a) {
        let b = a.additionalProperties;
        return void 0 === b || !1 === b || "object" != typeof b || null === b ? null : Object.keys(b).length ? b : null
    }

    function cZ(a) {
        let b = [];
        for (let c of a) {
            if ("object" != typeof c || "object" !== c.type) return null;
            for (let a in c)
                if (!cW.has(a)) return null;
            b.push(c)
        }
        let c = {},
            d = new Set;
        for (let a of b) {
            var e, f, g, h;
            for (let d in a.properties) {
                if (Object.prototype.hasOwnProperty.call(c, d)) continue;
                let a = [];
                for (let c of b) {
                    let b = null != (g = null == (h = c.properties) ? void 0 : h[d]) ? g : cY(c);
                    null != b && (a.some(a => JSON.stringify(a) === JSON.stringify(b)) || a.push(b))
                }
                E(c, d, 1 === a.length ? a[0] : null != (f = cZ(a)) ? f : {
                    allOf: a
                })
            }
            for (let b of null != (e = a.required) ? e : []) d.add(b)
        }
        let i = {
            type: "object",
            properties: c
        };
        if (d.size && (i.required = [...d]), b.every(a => !1 === a.additionalProperties)) i.additionalProperties = !1;
        else {
            let a = [];
            for (let c of b) {
                let b = cY(c);
                b && !a.some(a => JSON.stringify(a) === JSON.stringify(b)) && a.push(b)
            }
            1 === a.length ? i.additionalProperties = a[0] : a.length > 1 && (i.additionalProperties = {
                allOf: a
            })
        }
        return i
    }

    function c$(a, b) {
        var c, d, e, f, g, h, i, j;
        let k = a.seen.get(b);
        if (!k) throw Error("Unprocessed schema. This is a bug in Zod.");
        let l = b => {
            var c, d, e;
            let f = a.seen.get(b);
            if (null === f.ref) return;
            let g = null != (c = f.def) ? c : f.schema,
                h = {
                    ...g
                },
                i = f.ref;
            if (f.ref = null, i) {
                l(i);
                let c = a.seen.get(i),
                    d = c.schema;
                if (d.$ref && ("draft-07" === a.target || "draft-04" === a.target || "openapi-3.0" === a.target) ? (g.allOf = null != (e = g.allOf) ? e : [], g.allOf.push(d)) : cQ(g, d), cQ(g, h), b._zod.parent === i)
                    for (let a in g) "$ref" !== a && "allOf" !== a && (a in h || delete g[a]);
                if (d.$ref && c.def)
                    for (let a in g) "$ref" !== a && "allOf" !== a && a in c.def && JSON.stringify(g[a]) === JSON.stringify(c.def[a]) && delete g[a]
            }
            let j = b._zod.parent;
            if (j && j !== i) {
                l(j);
                let b = a.seen.get(j);
                if ((null == b ? void 0 : b.schema.$ref) && (g.$ref = b.schema.$ref, b.def))
                    for (let a in g) "$ref" !== a && "allOf" !== a && a in b.def && JSON.stringify(g[a]) === JSON.stringify(b.def[a]) && delete g[a]
            }
            a.override({
                zodSchema: b,
                jsonSchema: g,
                path: null != (d = f.path) ? d : []
            })
        };
        if (!a.external || a.sharedEmitDoneFor !== a.external) {
            for (let b of [...a.seen.entries()].reverse()) l(b[0]);
            if ("openapi-3.0" !== a.target)
                for (let b of a.seen.entries()) ! function a(b) {
                    let c = b.anyOf;
                    if (!Array.isArray(c) || 0 === c.length || void 0 !== b.type) return;
                    let d = [];
                    for (let b of c) {
                        if (!b || "object" != typeof b) return;
                        a(b);
                        let c = Object.keys(b);
                        if (1 !== c.length || "type" !== c[0]) return;
                        let e = b.type;
                        for (let a of Array.isArray(e) ? e : [e]) {
                            if ("string" != typeof a) return;
                            d.includes(a) || d.push(a)
                        }
                    }
                    delete b.anyOf, b.type = 1 === d.length ? d[0] : d
                }(null != (h = b[1].def) ? h : b[1].schema);
            for (let b of a.deferred) b();
            if (a.intersections.length) {
                let b = new Map;
                for (let c of a.seen.values())
                    for (let a of [c.schema, c.def]) {
                        let c = null == a ? void 0 : a.allOf;
                        if (!Array.isArray(c)) continue;
                        let d = b.get(c);
                        d ? d.push(a) : b.set(c, [a])
                    }
                for (let c of a.intersections)
                    for (let a of null != (i = b.get(c)) ? i : []) ! function(a) {
                        let b = a.allOf;
                        if (!Array.isArray(b) || b.length < 2) return;
                        for (let b of cW)
                            if (b in a) return;
                        let c = b.filter(a => cX.some(b => Array.isArray(a[b]))),
                            d = null;
                        if (c.length) {
                            let a = c[0],
                                e = cX.find(b => Array.isArray(a[b]));
                            if (1 !== Object.keys(a).length) return;
                            let f = b.filter(b => b !== a),
                                g = a[e].map(a => cZ([...f, a]));
                            if (g.some(a => !a)) return;
                            d = {
                                [e]: g
                            }
                        } else d = cZ(b);
                        d && (delete a.allOf, cQ(a, d))
                    }(a)
            }
        }
        let m = {};
        if ("draft-2020-12" === a.target ? m.$schema = "https://json-schema.org/draft/2020-12/schema" : "draft-07" === a.target ? m.$schema = "http://json-schema.org/draft-07/schema#" : "draft-04" === a.target ? m.$schema = "http://json-schema.org/draft-04/schema#" : a.target, null == (e = a.external) ? void 0 : e.uri) {
            let c = null == (j = a.external.registry.get(b)) ? void 0 : j.id;
            if (!c) throw Error("Schema is missing an `id` property");
            m.$id = a.external.uri(c)
        }
        cQ(m, k.defId ? k.schema : null != (c = k.def) ? c : k.schema);
        let n = null == (f = a.metadataRegistry.get(b)) ? void 0 : f.id;
        void 0 !== n && m.id === n && delete m.id;
        let o = null != (d = null == (g = a.external) ? void 0 : g.defs) ? d : {};
        if (!a.external || a.sharedEmitDoneFor !== a.external)
            for (let b of a.seen.entries()) {
                let a = b[1];
                a.def && a.defId && (a.def.id === a.defId && delete a.def.id, E(o, a.defId, a.def))
            }
        a.external && (a.sharedEmitDoneFor = a.external), a.external || Object.keys(o).length > 0 && ("draft-2020-12" === a.target ? m.$defs = o : m.definitions = o);
        try {
            let c = JSON.parse(JSON.stringify(m));
            return Object.defineProperty(c, "~standard", {
                value: {
                    ...b["~standard"],
                    jsonSchema: {
                        input: c_(b, "input", a.processors),
                        output: c_(b, "output", a.processors)
                    }
                },
                enumerable: !1,
                writable: !1
            }), c
        } catch (a) {
            throw Error("Error converting schema to JSON.")
        }
    }
    let c_ = function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            return d => {
                let {
                    libraryOptions: e,
                    target: f
                } = null != d ? d : {}, g = cR({
                    ...null != e ? e : {},
                    target: f,
                    io: b,
                    processors: c
                });
                return cT(a, g), cV(g, a), c$(g, a)
            }
        },
        c0 = (a, b, c) => {
            (void 0 === a[b] || c > a[b]) && (a[b] = c)
        },
        c1 = (a, b, c) => {
            (void 0 === a[b] || c < a[b]) && (a[b] = c)
        },
        c2 = (a, b) => {
            c0(a, "minimum", b), c1(a, "maximum", b)
        },
        c3 = (a, b) => {
            null != a.multipleOf || (a.multipleOf = []), a.multipleOf.includes(b) || a.multipleOf.push(b)
        },
        c4 = (a, b) => {
            null != a.patterns || (a.patterns = new Set), a.patterns.add(b)
        },
        c5 = (a, b) => {
            a.mime = a.mime ? a.mime.filter(a => b.includes(a)) : [...b]
        },
        c6 = (a, b) => {
            a.format = b, b.includes("int") && (a.isInt = !0)
        },
        c7 = (a, b) => c0(a, "minimum", b.minimum),
        c8 = (a, b) => c1(a, "maximum", b.maximum),
        c9 = a => (b, c) => {
            c6(b, c.format);
            let [d, e] = a[c.format];
            c0(b, "minimum", d), c1(b, "maximum", e)
        },
        da = {
            greater_than: (a, b) => c0(a, b.inclusive ? "minimum" : "exclusiveMinimum", b.value),
            less_than: (a, b) => c1(a, b.inclusive ? "maximum" : "exclusiveMaximum", b.value),
            multiple_of: (a, b) => c3(a, b.value),
            number_format: c9(V),
            bigint_format: c9(W),
            min_length: c7,
            max_length: c8,
            length_equals: (a, b) => c2(a, b.length),
            min_size: c7,
            max_size: c8,
            size_equals: (a, b) => c2(a, b.size),
            string_format: (a, b) => {
                c6(a, b.format), b.pattern && c4(a, b.pattern), ("base64" === b.format || "base64url" === b.format) && (a.contentEncoding = b.format), (b.local || -1 === b.precision) && (a.laxFormat = !0)
            },
            mime_type: (a, b) => c5(a, b.mime)
        };

    function db(a) {
        var b, c, d, e;
        let f = {},
            g = a._zod.def;
        for (let d of a._zod.traits.has("$ZodCheck") ? [a, ...null != (b = g.checks) ? b : []] : null != (c = g.checks) ? c : []) null == (e = da[d._zod.def.check]) || e.call(da, f, d._zod.def);
        let h = a._zod.bag;
        for (let a of (void 0 !== h.minimum && c0(f, "minimum", h.minimum), void 0 !== h.exclusiveMinimum && c0(f, "exclusiveMinimum", h.exclusiveMinimum), void 0 !== h.maximum && c1(f, "maximum", h.maximum), void 0 !== h.exclusiveMaximum && c1(f, "exclusiveMaximum", h.exclusiveMaximum), void 0 !== h.multipleOf && c3(f, h.multipleOf), void 0 !== h.format && (null != f.format || (f.format = h.format), h.format.includes("int") && (f.isInt = !0)), h.mime && c5(f, h.mime), null != (d = h.patterns) ? d : [])) c4(f, a);
        return f
    }
    let dc = {
            guid: "uuid",
            url: "uri",
            datetime: "date-time",
            json_string: "json-string",
            regex: ""
        },
        dd = new Map([
            [bQ, /^$|^(?:[0-9a-zA-Z+/]{4})*(?:(?:[0-9a-zA-Z+/]{2}==)|(?:[0-9a-zA-Z+/]{3}=))?$/],
            [bS, /^(?:[A-Za-z0-9_-]{4})*(?:[A-Za-z0-9_-]{2,3})?$/]
        ]),
        de = a => {
            var b;
            return null != (b = dd.get(a)) ? b : a
        };

    function df(a) {
        let b = a._zod.def;
        return "pipe" === b.type && b.in._zod.traits.has("$ZodTransform") ? df(b.out) : "catch" === b.type ? df(b.innerType) : a._zod.optin
    }
    let dg = new WeakMap,
        dh = Symbol();

    function di(a, b, c, d, e) {
        let f = !1,
            g = JSON.stringify(a, (a, b) => "bigint" != typeof b ? b : (f = !0, null));
        return f ? (cS(b, c, d, e, "BigInt defaults cannot be represented in JSON Schema"), dh) : JSON.parse(g)
    }
    let dj = (a, b, c, d) => {
            let e = a._zod.def;
            cT(e.innerType, b, d), b.seen.get(a).ref = e.innerType
        },
        dk = new WeakSet([Object.prototype, Error.prototype]);

    function dl(a, b, c) {
        Object.defineProperty(a, b, {
            configurable: !0,
            enumerable: !1,
            get() {
                let a = c(this);
                return Object.defineProperty(this, b, {
                    value: a,
                    configurable: !0,
                    writable: !0
                }), a
            },
            set(a) {
                Object.defineProperty(this, b, {
                    value: a,
                    configurable: !0,
                    writable: !0
                })
            }
        })
    }
    let dm = ao("ZodError", (a, b) => {
            aw.init(a, b), a.name = "ZodError";
            let c = Object.getPrototypeOf(a);
            dk.has(c) || (dk.add(c), dl(c, "format", a => b => (function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : a => a.message,
                    c = {
                        _errors: []
                    },
                    d = function(a) {
                        let e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [];
                        for (let f of a.issues)
                            if ("invalid_union" === f.code && f.errors.length) f.errors.map(a => d({
                                issues: a
                            }, [...e, ...f.path]));
                            else if ("invalid_key" === f.code) d({
                            issues: f.issues
                        }, [...e, ...f.path]);
                        else if ("invalid_element" === f.code) d({
                            issues: f.issues
                        }, [...e, ...f.path]);
                        else {
                            let a = [...e, ...f.path];
                            if (0 === a.length) c._errors.push(b(f));
                            else {
                                let d = c,
                                    e = 0;
                                for (; e < a.length;) {
                                    let c = a[e],
                                        g = e === a.length - 1;
                                    if ("_errors" === c) {
                                        g && d._errors.push(b(f)), e++;
                                        continue
                                    }
                                    Object.prototype.hasOwnProperty.call(d, c) || Object.defineProperty(d, c, {
                                        value: {
                                            _errors: []
                                        },
                                        enumerable: !0,
                                        writable: !0,
                                        configurable: !0
                                    });
                                    let h = d[c];
                                    g && h._errors.push(b(f)), d = h, e++
                                }
                            }
                        }
                    };
                return d(a), c
            })(a, b)), dl(c, "flatten", a => b => (function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : a => a.message,
                    c = {},
                    d = [];
                for (let g of a.issues)
                    if (g.path.length > 0) {
                        var e, f;
                        (e = g.path[0], f = () => [], !Object.prototype.hasOwnProperty.call(c, e) && ("__proto__" === e ? Object.defineProperty(c, e, {
                            value: f(),
                            writable: !0,
                            enumerable: !0,
                            configurable: !0
                        }) : c[e] = f()), c[e]).push(b(g))
                    } else d.push(b(g));
                return {
                    formErrors: d,
                    fieldErrors: c
                }
            })(a, b)), dl(c, "addIssue", a => b => {
                a.issues.push(b), a.message = JSON.stringify(a.issues, B, 2)
            }), dl(c, "addIssues", a => b => {
                a.issues.push(...b), a.message = JSON.stringify(a.issues, B, 2)
            }), Object.defineProperty(c, "isEmpty", {
                configurable: !0,
                enumerable: !1,
                get() {
                    return 0 === this.issues.length
                }
            }))
        }, void 0, {
            Parent: Error
        }),
        dn = ay(dm),
        dp = az(dm),
        dq = aA(dm),
        dr = aC(dm),
        ds = (h = ay(dm), i = (a, b, c, d) => h(a, b, c ? {
            ...c,
            direction: "backward"
        } : {
            direction: "backward"
        }, ax(i, d))),
        dt = (j = ay(dm), k = (a, b, c, d) => j(a, b, c, ax(k, d))),
        du = (l = az(dm), m = async (a, b, c, d) => {
            let e = c ? {
                ...c,
                direction: "backward"
            } : {
                direction: "backward"
            };
            return await l(a, b, e, ax(m, d))
        }),
        dv = (n = az(dm), o = async (a, b, c, d) => await n(a, b, c, ax(o, d)));

    function dw() {
        ar.memoizer || as({
            memoizer: cD
        })
    }
    let dx = ao("ZodType", (a, b) => (ar.localeError || as({
            localeError: (() => {
                let a = {
                        string: {
                            unit: "characters",
                            verb: "to have"
                        },
                        file: {
                            unit: "bytes",
                            verb: "to have"
                        },
                        array: {
                            unit: "items",
                            verb: "to have"
                        },
                        set: {
                            unit: "items",
                            verb: "to have"
                        },
                        map: {
                            unit: "entries",
                            verb: "to have"
                        }
                    },
                    b = {
                        regex: "input",
                        email: "email address",
                        url: "URL",
                        emoji: "emoji",
                        uuid: "UUID",
                        uuidv4: "UUIDv4",
                        uuidv6: "UUIDv6",
                        nanoid: "nanoid",
                        guid: "GUID",
                        cuid: "cuid",
                        cuid2: "cuid2",
                        ulid: "ULID",
                        xid: "XID",
                        ksuid: "KSUID",
                        datetime: "ISO datetime",
                        date: "ISO date",
                        time: "ISO time",
                        duration: "ISO duration",
                        ipv4: "IPv4 address",
                        ipv6: "IPv6 address",
                        mac: "MAC address",
                        cidrv4: "IPv4 range",
                        cidrv6: "IPv6 range",
                        base64: "base64-encoded string",
                        base64url: "base64url-encoded string",
                        json_string: "JSON string",
                        e164: "E.164 number",
                        currency_code: "currency code",
                        credit_card: "credit card number",
                        iban: "IBAN",
                        jwt: "JWT",
                        template_literal: "input"
                    },
                    c = {
                        nan: "NaN"
                    };

                function d(a, b) {
                    var d;
                    return "number" !== a || "number" != typeof b || Number.isFinite(b) ? null != (d = c[a]) ? d : a : String(b)
                }
                return c => {
                    var e, f, g, h, i, j;
                    switch (c.code) {
                        case "invalid_type": {
                            let a = d(c.expected),
                                b = d(function(a) {
                                    let b = typeof a;
                                    switch (b) {
                                        case "number":
                                            return Number.isNaN(a) ? "nan" : "number";
                                        case "object":
                                            if (null === a) return "null";
                                            if (Array.isArray(a)) return "array";
                                            if (a && Object.getPrototypeOf(a) !== Object.prototype && "constructor" in a && a.constructor) return a.constructor.name
                                    }
                                    return b
                                }(c.input), c.input);
                            return "Invalid input: expected ".concat(a, ", received ").concat(b)
                        }
                        case "invalid_value":
                            if (1 === c.values.length) return "Invalid input: expected ".concat(U(c.values[0]));
                            return "Invalid option: expected one of ".concat(A(c.values, "|"));
                        case "too_big": {
                            let b = c.exact ? "exactly " : c.inclusive ? "<=" : "<",
                                d = null != (e = a[c.origin]) ? e : null;
                            if (d) return "Too big: expected ".concat(null != (f = c.origin) ? f : "value", " to have ").concat(b).concat(c.maximum.toString(), " ").concat(null != (g = d.unit) ? g : "elements");
                            return "Too big: expected ".concat(null != (h = c.origin) ? h : "value", " to be ").concat(b).concat(c.maximum.toString())
                        }
                        case "too_small": {
                            let b = c.exact ? "exactly " : c.inclusive ? ">=" : ">",
                                d = null != (i = a[c.origin]) ? i : null;
                            if (d) return "Too small: expected ".concat(c.origin, " to have ").concat(b).concat(c.minimum.toString(), " ").concat(d.unit);
                            return "Too small: expected ".concat(c.origin, " to be ").concat(b).concat(c.minimum.toString())
                        }
                        case "invalid_format":
                            if ("starts_with" === c.format) return 'Invalid string: must start with "'.concat(c.prefix, '"');
                            if ("ends_with" === c.format) return 'Invalid string: must end with "'.concat(c.suffix, '"');
                            if ("includes" === c.format) return 'Invalid string: must include "'.concat(c.includes, '"');
                            if ("regex" === c.format) return "Invalid string: must match pattern ".concat(c.pattern);
                            return "Invalid ".concat(null != (j = b[c.format]) ? j : c.format);
                        case "not_multiple_of":
                            return "Invalid number: must be a multiple of ".concat(c.divisor);
                        case "unrecognized_keys":
                            return "Unrecognized key".concat(c.keys.length > 1 ? "s" : "", ": ").concat(A(c.keys, ", "));
                        case "invalid_key":
                            return "Invalid key in ".concat(c.origin);
                        case "invalid_union":
                            if (c.options && Array.isArray(c.options) && c.options.length > 0) {
                                let a = c.options.map(a => "'".concat(a, "'")).join(" | ");
                                return "Invalid discriminator value. Expected ".concat(a)
                            }
                            if (!1 === c.inclusive) return "Invalid input: more than one option matched";
                            return "Invalid input";
                        case "invalid_element":
                            return "Invalid value in ".concat(c.origin);
                        default:
                            return "Invalid input"
                    }
                }
            })()
        }), bm.init(a, b), a.def = b, a.type = b.type, a), {
            check() {
                for (var a, b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                let e = this.def;
                return this.clone(K(e, {
                    checks: [...null != (a = e.checks) ? a : [], ...c.map(a => "function" == typeof a ? {
                        _zod: {
                            check: a,
                            def: {
                                check: "custom"
                            },
                            onattach: []
                        }
                    } : a)]
                }), {
                    parent: !0
                })
            },
            with() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(...b)
            },
            clone(a, b) {
                return S(this, a, b)
            },
            brand() {
                return this
            },
            register(a, b) {
                return a.add(this, b), this
            },
            refine(a, b) {
                return this.check(function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    return new ew({
                        type: "custom",
                        check: "custom",
                        fn: a,
                        ...T(b)
                    })
                }(a, b))
            },
            superRefine(a, b) {
                var c;
                let d, e;
                return this.check((c = b => (b.addIssue = a => {
                    "string" == typeof a ? b.issues.push(ag(a, b.value, d._zod.def)) : (a.fatal && (a.continue = !1), null != a.code || (a.code = "custom"), "input" in a || (a.input = b.value), null != a.inst || (a.inst = d), null != a.continue || (a.continue = !d._zod.def.abort), b.issues.push(ag(a)))
                }, a(b.value, b)), (e = new a2({
                    check: "custom",
                    ...T(b)
                }))._zod.check = c, d = e))
            },
            overwrite(a) {
                return this.check(cP(a))
            },
            optional() {
                return el(this)
            },
            exactOptional() {
                return new em({
                    type: "optional",
                    innerType: this
                })
            },
            nullable() {
                return eo(this)
            },
            nullish() {
                return el(eo(this))
            },
            nonoptional(a) {
                return new er({
                    type: "nonoptional",
                    innerType: this,
                    ...T(a)
                })
            },
            array() {
                return d8(this)
            },
            or(a) {
                return ed([this, a])
            },
            and(a) {
                return new ee({
                    type: "intersection",
                    left: this,
                    right: a
                })
            },
            transform(a) {
                return eu(this, new ej({
                    type: "transform",
                    transform: a
                }))
            },
            default (a) {
                return new ep({
                    type: "default",
                    innerType: this,
                    get defaultValue() {
                        return "function" == typeof a ? a() : P(a)
                    }
                })
            },
            prefault(a) {
                return new eq({
                    type: "prefault",
                    innerType: this,
                    get defaultValue() {
                        return "function" == typeof a ? a() : P(a)
                    }
                })
            },
            catch (a) {
                let b;
                return new es({
                    type: "catch",
                    innerType: this,
                    catchValue: "function" == typeof a ? a : ((b = () => a)["~constantCatch"] = !0, b)
                })
            },
            pipe(a) {
                return eu(this, a)
            },
            readonly() {
                return new ev({
                    type: "readonly",
                    innerType: this
                })
            },
            describe(a) {
                let b = this.clone();
                return cE.add(b, {
                    description: a
                }), b
            },
            meta() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                if (0 === b.length) return cE.get(this);
                let d = this.clone();
                return cE.add(d, b[0]), d
            },
            isOptional() {
                return this.safeParse(void 0).success
            },
            isNullable() {
                return this.safeParse(null).success
            },
            apply(a) {
                for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
                return 0 === c.length ? a(this) : a(this, ...c)
            },
            get "~standard"() {
                return ah(this, "~standard", {
                    ...bo(this),
                    jsonSchema: {
                        input: c_(this, "input"),
                        output: c_(this, "output")
                    }
                }, !1)
            },
            set "~standard"(a) {
                ah(this, "~standard", a)
            },
            parse: function a(b, c) {
                return dn(this, b, c, {
                    callee: a
                })
            },
            parseAsync: async function a(b, c) {
                return await dp(this, b, c, {
                    callee: a
                })
            },
            safeParse(a, b) {
                return dq(this, a, b)
            },
            async safeParseAsync(a, b) {
                return dr(this, a, b)
            },
            get spa() {
                return null === this || void 0 === this ? void 0 : this.safeParseAsync
            },
            set spa(a) {
                ah(this, "spa", a)
            },
            validate(a, b) {
                let c = this._zod.bag.validator;
                if (void 0 !== c) {
                    if (c(a) !== aD) return !0;
                    if (!0 === c.definite && void 0 === b) return !1
                }
                return function(a, b, c) {
                    let d, e = c ? {
                            ...c,
                            async: !1,
                            abortEarly: !0
                        } : {
                            async: !1,
                            abortEarly: !0
                        },
                        f = a._zod.bag.fallbackRun;
                    if (f ? (e[aE] = !0, d = f({
                            value: b,
                            issues: []
                        }, e)) : d = a._zod.run({
                            value: b,
                            issues: []
                        }, e), d instanceof Promise) throw new ap;
                    return 0 === d.issues.length
                }(this, a, b)
            },
            validateAsync(a, b) {
                return (async (a, b, c) => {
                    let d = c ? {
                            ...c,
                            async: !0,
                            abortEarly: !0
                        } : {
                            async: !0,
                            abortEarly: !0
                        },
                        e = a._zod.run({
                            value: b,
                            issues: []
                        }, d);
                    return e instanceof Promise && (e = await e), 0 === e.issues.length
                })(this, a, b)
            },
            encode: function a(b, c) {
                return ds(this, b, c, {
                    callee: a
                })
            },
            decode: function a(b, c) {
                return dt(this, b, c, {
                    callee: a
                })
            },
            encodeAsync: async function a(b, c) {
                return await du(this, b, c, {
                    callee: a
                })
            },
            decodeAsync: async function a(b, c) {
                return await dv(this, b, c, {
                    callee: a
                })
            },
            safeEncode(a, b) {
                let c;
                return c = b ? {
                    ...b,
                    direction: "backward"
                } : {
                    direction: "backward"
                }, aA(dm)(this, a, c)
            },
            safeDecode(a, b) {
                return aA(dm)(this, a, b)
            },
            async safeEncodeAsync(a, b) {
                return (async (a, b, c) => {
                    let d = c ? {
                        ...c,
                        direction: "backward"
                    } : {
                        direction: "backward"
                    };
                    return aC(dm)(a, b, d)
                })(this, a, b)
            },
            async safeDecodeAsync(a, b) {
                return (async (a, b, c) => aC(dm)(a, b, c))(this, a, b)
            },
            toJSONSchema(a) {
                return (function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    return c => {
                        let d = cR({
                            ...c,
                            processors: b
                        });
                        return cT(a, d), cV(d, a), c$(d, a)
                    }
                })(this, {})(a)
            },
            get description() {
                var a;
                return null == (a = cE.get(this)) ? void 0 : a.description
            },
            get _def() {
                return this._zod.def
            }
        }),
        dy = ao("_ZodString", (a, b) => {
            bp.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c) => {
                var d;
                c.type = "string";
                let {
                    minimum: e,
                    maximum: f,
                    format: g,
                    patterns: h,
                    contentEncoding: i,
                    laxFormat: j
                } = db(a);
                if ("number" == typeof e && (c.minLength = e), "number" == typeof f && (c.maxLength = f), g && (c.format = null != (d = dc[g]) ? d : g, "" === c.format && delete c.format, ("time" === g || j) && delete c.format), i && (c.contentEncoding = i), h && h.size > 0) {
                    let a = [...h].map(de);
                    1 === a.length ? c.pattern = a[0].source : a.length > 1 && (c.allOf = [...a.map(a => ({
                        ..."draft-07" === b.target || "draft-04" === b.target || "openapi-3.0" === b.target ? {
                            type: "string"
                        } : {},
                        pattern: a.source
                    }))])
                }
            })(a, b, c)
        }, ai({
            format: a => {
                var b;
                return null != (b = db(a).format) ? b : null
            },
            minLength: a => {
                var b;
                return null != (b = db(a).minimum) ? b : null
            },
            maxLength: a => {
                var b;
                return null != (b = db(a).maximum) ? b : null
            }
        }, {
            regex() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a, b) {
                    return new bd({
                        check: "string_format",
                        format: "regex",
                        ...T(b),
                        pattern: a
                    })
                }(...b))
            },
            includes() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a, b) {
                    return new bg({
                        check: "string_format",
                        format: "includes",
                        ...T(b),
                        includes: a
                    })
                }(...b))
            },
            startsWith() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a, b) {
                    return new bh({
                        check: "string_format",
                        format: "starts_with",
                        ...T(b),
                        prefix: a
                    })
                }(...b))
            },
            endsWith() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a, b) {
                    return new bi({
                        check: "string_format",
                        format: "ends_with",
                        ...T(b),
                        suffix: a
                    })
                }(...b))
            },
            min() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(cN(...b))
            },
            max() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(cM(...b))
            },
            length() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(cO(...b))
            },
            nonempty() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(cN(1, ...b))
            },
            lowercase(a) {
                return this.check(new be({
                    check: "string_format",
                    format: "lowercase",
                    ...T(a)
                }))
            },
            uppercase(a) {
                return this.check(new bf({
                    check: "string_format",
                    format: "uppercase",
                    ...T(a)
                }))
            },
            trim() {
                return this.check(cP(a => a.trim()))
            },
            normalize() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a) {
                    return cP(b => b.normalize(a))
                }(...b))
            },
            toLowerCase() {
                return this.check(cP(a => a.toLowerCase()))
            },
            toUpperCase() {
                return this.check(cP(a => a.toUpperCase()))
            },
            slugify() {
                return this.check(cP(a => a.toLowerCase().trim().replace(/[^\w\s-]/g, "").replace(/[\s_-]+/g, "-").replace(/^-+|-+$/g, "")))
            }
        })),
        dz = ao("ZodString", (a, b) => {
            bp.init(a, b), dy.init(a, b)
        }, {
            email(a) {
                return this.check(new dG({
                    type: "string",
                    format: "email",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            url(a) {
                return this.check(new dJ({
                    type: "string",
                    format: "url",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            jwt(a) {
                return this.check(new dY({
                    type: "string",
                    format: "jwt",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            emoji(a) {
                return this.check(new dK({
                    type: "string",
                    format: "emoji",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            guid(a) {
                return this.check(new dH({
                    type: "string",
                    format: "guid",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            uuid(a) {
                return this.check(new dI({
                    type: "string",
                    format: "uuid",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            uuidv4(a) {
                return this.check(new dI({
                    type: "string",
                    format: "uuid",
                    check: "string_format",
                    abort: !1,
                    version: "v4",
                    ...T(a)
                }))
            },
            uuidv6(a) {
                return this.check(new dI({
                    type: "string",
                    format: "uuid",
                    check: "string_format",
                    abort: !1,
                    version: "v6",
                    ...T(a)
                }))
            },
            uuidv7(a) {
                return this.check(new dI({
                    type: "string",
                    format: "uuid",
                    check: "string_format",
                    abort: !1,
                    version: "v7",
                    ...T(a)
                }))
            },
            nanoid(a) {
                return this.check(new dL({
                    type: "string",
                    format: "nanoid",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            cuid(a) {
                return this.check(new dM({
                    type: "string",
                    format: "cuid",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            cuid2(a) {
                return this.check(new dN({
                    type: "string",
                    format: "cuid2",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            ulid(a) {
                return this.check(new dO({
                    type: "string",
                    format: "ulid",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            base64(a) {
                return this.check(new dV({
                    type: "string",
                    format: "base64",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            base64url(a) {
                return this.check(new dW({
                    type: "string",
                    format: "base64url",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            xid(a) {
                return this.check(new dP({
                    type: "string",
                    format: "xid",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            ksuid(a) {
                return this.check(new dQ({
                    type: "string",
                    format: "ksuid",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            ipv4(a) {
                return this.check(new dR({
                    type: "string",
                    format: "ipv4",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            ipv6(a) {
                return this.check(new dS({
                    type: "string",
                    format: "ipv6",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            cidrv4(a) {
                return this.check(new dT({
                    type: "string",
                    format: "cidrv4",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            cidrv6(a) {
                return this.check(new dU({
                    type: "string",
                    format: "cidrv6",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            e164(a) {
                return this.check(new dX({
                    type: "string",
                    format: "e164",
                    check: "string_format",
                    abort: !1,
                    ...T(a)
                }))
            },
            datetime(a) {
                return this.check(new dC({
                    type: "string",
                    format: "datetime",
                    check: "string_format",
                    offset: !1,
                    local: !1,
                    precision: null,
                    ...T(a)
                }))
            },
            date(a) {
                return this.check(cG(dD, a))
            },
            time(a) {
                return this.check(new dE({
                    type: "string",
                    format: "time",
                    check: "string_format",
                    precision: null,
                    ...T(a)
                }))
            },
            duration(a) {
                return this.check(new dF({
                    type: "string",
                    format: "duration",
                    check: "string_format",
                    ...T(a)
                }))
            }
        });

    function dA(a) {
        return new dz(cF({
            type: "string",
            ...T(a)
        }))
    }
    let dB = ao("ZodStringFormat", (a, b) => {
            bq.init(a, b), dy.init(a, b)
        }),
        dC = ao("ZodISODateTime", (a, b) => {
            bF.init(a, b), dB.init(a, b)
        }),
        dD = ao("ZodISODate", (a, b) => {
            bG.init(a, b), dB.init(a, b)
        }),
        dE = ao("ZodISOTime", (a, b) => {
            bH.init(a, b), dB.init(a, b)
        }),
        dF = ao("ZodISODuration", (a, b) => {
            bI.init(a, b), dB.init(a, b)
        }),
        dG = ao("ZodEmail", (a, b) => {
            bt.init(a, b), dB.init(a, b)
        }),
        dH = ao("ZodGUID", (a, b) => {
            br.init(a, b), dB.init(a, b)
        }),
        dI = ao("ZodUUID", (a, b) => {
            bs.init(a, b), dB.init(a, b)
        }),
        dJ = ao("ZodURL", (a, b) => {
            bx.init(a, b), dB.init(a, b)
        }),
        dK = ao("ZodEmoji", (a, b) => {
            by.init(a, b), dB.init(a, b)
        }),
        dL = ao("ZodNanoID", (a, b) => {
            bz.init(a, b), dB.init(a, b)
        }),
        dM = ao("ZodCUID", (a, b) => {
            bA.init(a, b), dB.init(a, b)
        }),
        dN = ao("ZodCUID2", (a, b) => {
            bB.init(a, b), dB.init(a, b)
        }),
        dO = ao("ZodULID", (a, b) => {
            bC.init(a, b), dB.init(a, b)
        }),
        dP = ao("ZodXID", (a, b) => {
            bD.init(a, b), dB.init(a, b)
        }),
        dQ = ao("ZodKSUID", (a, b) => {
            bE.init(a, b), dB.init(a, b)
        }),
        dR = ao("ZodIPv4", (a, b) => {
            bJ.init(a, b), dB.init(a, b)
        }),
        dS = ao("ZodIPv6", (a, b) => {
            bM.init(a, b), dB.init(a, b)
        }),
        dT = ao("ZodCIDRv4", (a, b) => {
            bN.init(a, b), dB.init(a, b)
        }),
        dU = ao("ZodCIDRv6", (a, b) => {
            bO.init(a, b), dB.init(a, b)
        }),
        dV = ao("ZodBase64", (a, b) => {
            bR.init(a, b), dB.init(a, b)
        }),
        dW = ao("ZodBase64URL", (a, b) => {
            bT.init(a, b), dB.init(a, b)
        }),
        dX = ao("ZodE164", (a, b) => {
            bU.init(a, b), dB.init(a, b)
        }),
        dY = ao("ZodJWT", (a, b) => {
            bV.init(a, b), dB.init(a, b)
        }),
        dZ = ao("ZodNumber", (a, b) => {
            bW.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let {
                    minimum: e,
                    maximum: f,
                    multipleOf: g,
                    exclusiveMaximum: h,
                    exclusiveMinimum: i,
                    isInt: j
                } = db(a);
                c.type = j ? "integer" : "number";
                let k = "number" == typeof i && i >= (null != e ? e : -1 / 0),
                    l = "number" == typeof h && h <= (null != f ? f : 1 / 0),
                    m = "draft-04" === b.target || "openapi-3.0" === b.target;
                if (k ? m ? (c.minimum = i, c.exclusiveMinimum = !0) : c.exclusiveMinimum = i : "number" == typeof e && (c.minimum = e), l ? m ? (c.maximum = h, c.exclusiveMaximum = !0) : c.exclusiveMaximum = h : "number" == typeof f && (c.maximum = f), g) {
                    var n;
                    let e = new Set;
                    for (let f of g) Number.isFinite(f) && 0 !== f ? e.add(Math.abs(f)) : cS(a, b, c, d, "A multipleOf divisor of ".concat(f, " cannot be represented in JSON Schema"));
                    let [f, ...h] = e;
                    void 0 !== f && (c.multipleOf = f), h.length && (c.allOf = [...null != (n = c.allOf) ? n : [], ...h.map(a => ({
                        multipleOf: a
                    }))])
                }
            })(a, b, c, d), a.isFinite = !0
        }, ai({
            minValue: a => {
                let {
                    minimum: b,
                    exclusiveMinimum: c
                } = db(a);
                return Math.max(null != b ? b : -1 / 0, null != c ? c : -1 / 0)
            },
            maxValue: a => {
                let {
                    maximum: b,
                    exclusiveMaximum: c
                } = db(a);
                return Math.min(null != b ? b : 1 / 0, null != c ? c : 1 / 0)
            },
            isInt: a => {
                let {
                    isInt: b,
                    multipleOf: c
                } = db(a);
                return !!b || !!(null == c ? void 0 : c.some(Number.isSafeInteger))
            },
            format: a => {
                var b;
                return null != (b = db(a).format) ? b : null
            }
        }, {
            gt(a, b) {
                return this.check(cJ(a, b))
            },
            gte(a, b) {
                return this.check(cK(a, b))
            },
            min(a, b) {
                return this.check(cK(a, b))
            },
            lt(a, b) {
                return this.check(cH(a, b))
            },
            lte(a, b) {
                return this.check(cI(a, b))
            },
            max(a, b) {
                return this.check(cI(a, b))
            },
            int(a) {
                return this.check(d0(a))
            },
            safe(a) {
                return this.check(d0(a))
            },
            positive(a) {
                return this.check(cJ(0, a))
            },
            nonnegative(a) {
                return this.check(cK(0, a))
            },
            negative(a) {
                return this.check(cH(0, a))
            },
            nonpositive(a) {
                return this.check(cI(0, a))
            },
            multipleOf(a, b) {
                return this.check(cL(a, b))
            },
            step(a, b) {
                return this.check(cL(a, b))
            },
            finite() {
                return this
            }
        }));

    function d$(a) {
        return new dZ(cF({
            type: "number",
            checks: [],
            ...T(a)
        }))
    }
    let d_ = ao("ZodNumberFormat", (a, b) => {
        bX.init(a, b), dZ.init(a, b)
    });

    function d0(a) {
        return new d_({
            type: "number",
            check: "number_format",
            abort: !1,
            format: "safeint",
            ...T(a)
        })
    }
    let d1 = ao("ZodBoolean", (a, b) => {
        bY.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (a, b, c) => {
            b.type = "boolean"
        }
    });

    function d2(a) {
        return new d1({
            type: "boolean",
            ...T(a)
        })
    }
    let d3 = ao("ZodUnknown", (a, b) => {
        bZ.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (a, b, c) => void 0
    });

    function d4() {
        return new d3({
            type: "unknown"
        })
    }
    let d5 = ao("ZodNever", (a, b) => {
        b$.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (a, b, c) => {
            b.not = {}
        }
    });

    function d6(a) {
        return new d5({
            type: "never",
            ...T(a)
        })
    }
    let d7 = ao("ZodArray", (a, b) => {
        dw(), b0.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
            let e = a._zod.def,
                {
                    minimum: f,
                    maximum: g
                } = db(a);
            "number" == typeof f && (c.minItems = f), "number" == typeof g && (c.maxItems = g), c.type = "array", c.items = cT(e.element, b, {
                ...d,
                path: [...d.path, "items"]
            })
        })(a, b, c, d), a.element = b.element
    }, {
        min(a, b) {
            return this.check(cN(a, b))
        },
        nonempty(a) {
            return this.check(cN(1, a))
        },
        max(a, b) {
            return this.check(cM(a, b))
        },
        length(a, b) {
            return this.check(cO(a, b))
        },
        unwrap() {
            return this.element
        }
    });

    function d8(a, b) {
        return new d7({
            type: "array",
            element: a,
            ...T(b)
        })
    }
    let d9 = ao("ZodObject", (a, b) => {
        var c;
        let d, e;
        dw(), b6.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
            var e;
            let f = a._zod.def,
                g = f.shape;
            if (Object.getOwnPropertySymbols(g).length && cS(a, b, c, d, "Symbol keys cannot be represented in JSON Schema")) return;
            for (let a in c.type = "object", c.properties = {}, g) E(c.properties, a, cT(g[a], b, {
                ...d,
                path: [...d.path, "properties", a]
            }));
            let h = [];
            for (let a of Object.keys(g)) {
                let c = f.shape[a];
                ("input" === b.io ? void 0 === df(c) : void 0 === c._zod.optout) && h.push(a)
            }
            h.length > 0 && (c.required = h), (null == (e = f.catchall) ? void 0 : e._zod.def.type) === "never" ? c.additionalProperties = !1 : f.catchall ? f.catchall && (c.additionalProperties = cT(f.catchall, b, {
                ...d,
                path: [...d.path, "additionalProperties"]
            })) : "output" === b.io && (c.additionalProperties = !1)
        })(a, b, c, d), (e = (c = "shape") in(d = Object.getPrototypeOf(a)) ? void 0 : d) && Object.defineProperty(e, c, {
            configurable: !0,
            get() {
                let a = {
                    configurable: !0,
                    writable: !0,
                    enumerable: !1,
                    value: void 0
                };
                return Object.defineProperty(this, c, a), a.value = this._zod.def.shape, Object.defineProperty(this, c, a), a.value
            },
            set(a) {
                Object.defineProperty(this, c, {
                    configurable: !0,
                    writable: !0,
                    enumerable: !1,
                    value: a
                })
            }
        })
    }, {
        keyof() {
            var a;
            return new eh({
                type: "enum",
                entries: Array.isArray(a = Object.keys(this._zod.def.shape)) ? Object.fromEntries(a.map(a => [a, a])) : a,
                ...T(void 0)
            })
        },
        catchall(a) {
            return this.clone(K(this._zod.def, {
                catchall: a
            }))
        },
        passthrough() {
            return this.clone(K(this._zod.def, {
                catchall: d4()
            }))
        },
        loose() {
            return this.clone(K(this._zod.def, {
                catchall: d4()
            }))
        },
        strict() {
            return this.clone(K(this._zod.def, {
                catchall: d6()
            }))
        },
        strip() {
            return this.clone(K(this._zod.def, {
                catchall: void 0
            }))
        },
        extend(a) {
            if (!O(a)) throw Error("Invalid input to extend: expected a plain object");
            let b = this._zod.def.checks;
            if (b && b.length > 0) {
                let b = G(this);
                for (let c of Reflect.ownKeys(a))
                    if (void 0 !== Object.getOwnPropertyDescriptor(b, c)) throw Error("Cannot overwrite keys on object schemas containing refinements. Use `.safeExtend()` instead.")
            }
            return S(this, K(this._zod.def, {
                shape: Y(this, a)
            }))
        },
        safeExtend(a) {
            if (!O(a)) throw Error("Invalid input to safeExtend: expected a plain object");
            return S(this, K(this._zod.def, {
                shape: Y(this, a)
            }))
        },
        merge(a) {
            var b, c, d;
            if (!(null == a || null == (c = a._zod) ? void 0 : c.def)) throw Error("Invalid input to merge: expected an object schema. To merge a plain shape, use `.extend()`.");
            if (null == (d = this._zod.def.checks) ? void 0 : d.length) throw Error(".merge() cannot be used on object schemas containing refinements. Use .safeExtend() instead.");
            let e = {};
            return J(e, this, Reflect.ownKeys(G(this))), J(e, a, Reflect.ownKeys(G(a))), S(this, K(this._zod.def, {
                shape: e,
                get catchall() {
                    return a._zod.def.catchall
                },
                checks: null != (b = a._zod.def.checks) ? b : []
            }))
        },
        pick(a) {
            return function(a, b) {
                let c = a._zod.def,
                    d = c.checks;
                if (d && d.length > 0) throw Error(".pick() cannot be used on object schemas containing refinements");
                let e = {};
                return J(e, a, X(a, b)), S(a, K(c, {
                    shape: e,
                    checks: []
                }))
            }(this, a)
        },
        omit(a) {
            return function(a, b) {
                let c = a._zod.def,
                    d = c.checks;
                if (d && d.length > 0) throw Error(".omit() cannot be used on object schemas containing refinements");
                let e = new Set(X(a, b)),
                    f = {};
                return J(f, a, Reflect.ownKeys(G(a)).filter(a => !e.has(a))), S(a, K(c, {
                    shape: f,
                    checks: []
                }))
            }(this, a)
        },
        partial() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            return Z(ek, this, b[0])
        },
        exactPartial() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            return Z(em, this, b[0], "exactPartial")
        },
        required() {
            let a, b;
            for (var c, d = arguments.length, e = Array(d), f = 0; f < d; f++) e[f] = arguments[f];
            return a = (c = e[0]) ? new Set(X(this, c)) : void 0, J(b = {}, this, Reflect.ownKeys(G(this)), (b, c) => a && !a.has(c) ? b : new er({
                type: "nonoptional",
                innerType: b
            })), S(this, K(this._zod.def, {
                shape: b
            }))
        }
    });

    function ea(a, b) {
        return new d9({
            type: "object",
            shape: null != a ? a : {},
            ...T(b)
        })
    }

    function eb(a, b) {
        return new d9({
            type: "object",
            shape: a,
            catchall: d6(),
            ...T(b)
        })
    }
    let ec = ao("ZodUnion", (a, b) => {
        b8.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
            let e, f, g;
            f = !1 === (e = a._zod.def).inclusive, g = e.options.map((a, c) => cT(a, b, {
                ...d,
                path: [...d.path, f ? "oneOf" : "anyOf", c]
            })), f ? c.oneOf = g : c.anyOf = g
        }, a.options = b.options
    });

    function ed(a, b) {
        return new ec({
            type: "union",
            options: a,
            ...T(b)
        })
    }
    let ee = ao("ZodIntersection", (a, b) => {
            b9.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f, g, h, i;
                f = cT((e = a._zod.def).left, b, {
                    ...d,
                    path: [...d.path, "allOf", 0]
                }), g = cT(e.right, b, {
                    ...d,
                    path: [...d.path, "allOf", 1]
                }), c.allOf = i = [...(h = a => "allOf" in a && 1 === Object.keys(a).length)(f) ? f.allOf : [f], ...h(g) ? g.allOf : [g]], b.intersections.push(i)
            }
        }),
        ef = ao("ZodRecord", (a, b) => {
            dw(), cb.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let e = a._zod.def;
                c.type = "object";
                let f = e.keyType,
                    g = db(f).patterns;
                if ("loose" === e.mode && g && g.size > 0) {
                    let a = cT(e.valueType, b, {
                        ...d,
                        path: [...d.path, "patternProperties", "*"]
                    });
                    for (let b of (c.patternProperties = {}, g)) E(c.patternProperties, de(b).source, a)
                } else {
                    if ("draft-07" === b.target || "draft-2020-12" === b.target) {
                        c.propertyNames = cT(e.keyType, b, {
                            ...d,
                            path: [...d.path, "propertyNames"]
                        });
                        let f = dg.get(b);
                        f || (f = [], dg.set(b, f), b.deferred.push(() => (function(a) {
                            var b, c, d;
                            let e = new Map;
                            for (let b of a.seen.values()) b.def && !e.has(b.schema) && e.set(b.schema, b);
                            let f = new Map;
                            for (let g of null != (b = dg.get(a)) ? b : []) {
                                let b = a.seen.get(g),
                                    h = null == (d = null != (c = null == b ? void 0 : b.def) ? c : null == b ? void 0 : b.schema) ? void 0 : d.propertyNames;
                                if (!h || !0 === h || f.has(h)) continue;
                                let i = function a(b, c, d) {
                                    var e, f;
                                    if (c.$ref) {
                                        if (d.has(c)) return c;
                                        d.add(c);
                                        let e = null == (f = b.get(c)) ? void 0 : f.def;
                                        if (!e) return c;
                                        let g = a(b, e, d);
                                        return g === e ? c : g
                                    }
                                    for (let e of ["anyOf", "oneOf"]) {
                                        let f = c[e];
                                        if (!Array.isArray(f)) continue;
                                        let g = f.map(c => a(b, c, d));
                                        g.some((a, b) => a !== f[b]) && (c = {
                                            ...c,
                                            [e]: g
                                        })
                                    }
                                    let g = Array.isArray(c.type) ? c.type : [c.type],
                                        h = !g.includes("string") && g.some(a => "number" === a || "integer" === a),
                                        i = null != (e = c.enum) ? e : void 0 !== c.const ? [c.const] : void 0;
                                    if (!h && !(null == i ? void 0 : i.some(a => "number" == typeof a))) return c;
                                    let {
                                        minimum: j,
                                        maximum: k,
                                        exclusiveMinimum: l,
                                        exclusiveMaximum: m,
                                        multipleOf: n,
                                        format: o,
                                        id: p,
                                        ...q
                                    } = c;
                                    return q.enum ? q.enum = q.enum.map(a => "number" == typeof a ? String(a) : a) : "number" == typeof q.const && (q.const = String(q.const)), h && (q.type = "string", i || (q.pattern = (g.includes("number") ? a$ : aZ).source)), q
                                }(e, h, new Set);
                                i !== h && f.set(h, i)
                            }
                            if (f.size)
                                for (let b of a.seen.values())
                                    for (let a of [b.schema, b.def]) {
                                        let b = a && f.get(a.propertyNames);
                                        b && (a.propertyNames = b)
                                    }
                        })(b))), f.push(a)
                    }
                    c.additionalProperties = cT(e.valueType, b, {
                        ...d,
                        path: [...d.path, "additionalProperties"]
                    })
                }
                let h = f._zod.values,
                    i = "input" === b.io && void 0 !== df(e.valueType);
                if (h && !e.partial && !i) {
                    let a = [...h].filter(a => "string" == typeof a || "number" == typeof a);
                    a.length > 0 && (c.required = a.map(String))
                }
            })(a, b, c, d), a.keyType = b.keyType, a.valueType = b.valueType
        });

    function eg(a, b, c) {
        return new ef(b && b._zod ? {
            type: "record",
            keyType: a,
            valueType: b,
            ...T(c)
        } : {
            type: "record",
            keyType: dA(),
            valueType: a,
            ...T(b)
        })
    }
    let eh = ao("ZodEnum", (a, b) => {
            cc.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b) => {
                let c = z(a._zod.def.entries);
                if (0 === c.length) {
                    b.not = {};
                    return
                }
                c.every(a => "number" == typeof a) && (b.type = "number"), c.every(a => "string" == typeof a) && (b.type = "string"), b.enum = c
            })(a, c), a.enum = b.entries, a.options = [...a._zod.values];
            let c = new Set(Object.keys(b.entries));
            a.extract = (a, d) => {
                let e = {};
                for (let d of a)
                    if (c.has(d)) e[d] = b.entries[d];
                    else throw Error("Key ".concat(d, " not found in enum"));
                return new eh({
                    ...b,
                    checks: [],
                    ...T(d),
                    entries: e
                })
            }, a.exclude = (a, d) => {
                let e = {
                    ...b.entries
                };
                for (let b of a)
                    if (c.has(b)) delete e[b];
                    else throw Error("Key ".concat(b, " not found in enum"));
                return new eh({
                    ...b,
                    checks: [],
                    ...T(d),
                    entries: e
                })
            }
        }),
        ei = ao("ZodLiteral", (a, b) => {
            cd.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let e = a._zod.def;
                if (0 === e.values.length) {
                    c.not = {};
                    return
                }
                let f = [];
                for (let g of e.values)
                    if (void 0 === g) {
                        if (cS(a, b, c, d, "Literal `undefined` cannot be represented in JSON Schema")) return
                    } else if ("bigint" == typeof g) {
                    if (cS(a, b, c, d, "BigInt literals cannot be represented in JSON Schema")) return;
                    f.push(Number(g))
                } else f.push(g);
                if (0 === f.length);
                else if (1 === f.length) {
                    let a = f[0];
                    c.type = null === a ? "null" : typeof a, "draft-04" === b.target || "openapi-3.0" === b.target ? c.enum = [a] : c.const = a
                } else f.every(a => "number" == typeof a) && (c.type = "number"), f.every(a => "string" == typeof a) && (c.type = "string"), f.every(a => "boolean" == typeof a) && (c.type = "boolean"), f.every(a => null === a) && (c.type = "null"), c.enum = f
            })(a, b, c, d), a.values = new Set(b.values), Object.defineProperty(a, "value", {
                get() {
                    if (b.values.length > 1) throw Error("This schema contains multiple valid literal values. Use `.values` instead.");
                    return b.values[0]
                }
            })
        }),
        ej = ao("ZodTransform", (a, b) => {
            dw(), ce.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                cS(a, b, c, d, "Transforms cannot be represented in JSON Schema")
            }, a._zod.parse = (c, d) => {
                if ("backward" === d.direction) throw new aq(a.constructor.name);
                c.addIssue = d => {
                    "string" == typeof d ? c.issues.push(ag(d, c.value, b)) : (d.fatal && (d.continue = !1), null != d.code || (d.code = "custom"), "input" in d || (d.input = c.value), null != d.inst || (d.inst = a), c.issues.push(ag(d)))
                };
                let e = b.transform(c.value, c);
                return e instanceof Promise ? e.then(a => (c.value = a, c)) : (c.value = e, c)
            }
        }),
        ek = ao("ZodOptional", (a, b) => {
            cg.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => dj(a, b, c, d), a.unwrap = () => a._zod.def.innerType
        });

    function el(a) {
        return new ek({
            type: "optional",
            innerType: a
        })
    }
    let em = ao("ZodExactOptional", (a, b) => {
            ch.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => dj(a, b, c, d), a.unwrap = () => a._zod.def.innerType
        }),
        en = ao("ZodNullable", (a, b) => {
            ci.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f, g;
                f = cT((e = a._zod.def).innerType, b, d), g = b.seen.get(a), "openapi-3.0" === b.target ? (g.ref = e.innerType, c.nullable = !0) : c.anyOf = [f, {
                    type: "null"
                }]
            }, a.unwrap = () => a._zod.def.innerType
        });

    function eo(a) {
        return new en({
            type: "nullable",
            innerType: a
        })
    }
    let ep = ao("ZodDefault", (a, b) => {
            cj.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f;
                cT((e = a._zod.def).innerType, b, d), b.seen.get(a).ref = e.innerType, (f = di(e.defaultValue, a, b, c, d)) !== dh && (c.default = f)
            }, a.unwrap = () => a._zod.def.innerType, a.removeDefault = a.unwrap
        }),
        eq = ao("ZodPrefault", (a, b) => {
            cl.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let e = a._zod.def;
                if (cT(e.innerType, b, d), b.seen.get(a).ref = e.innerType, "input" !== b.io) return;
                let f = di(e.defaultValue, a, b, c, d);
                f !== dh && (c._prefault = f)
            })(a, b, c, d), a.unwrap = () => a._zod.def.innerType
        }),
        er = ao("ZodNonOptional", (a, b) => {
            cm.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e;
                cT((e = a._zod.def).innerType, b, d), b.seen.get(a).ref = e.innerType
            }, a.unwrap = () => a._zod.def.innerType
        }),
        es = ao("ZodCatch", (a, b) => {
            cp.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let e, f = a._zod.def;
                cT(f.innerType, b, d), b.seen.get(a).ref = f.innerType;
                try {
                    e = f.catchValue(void 0)
                } catch (e) {
                    cS(a, b, c, d, "Dynamic catch values are not supported in JSON Schema");
                    return
                }
                c.default = e
            })(a, b, c, d), a.unwrap = () => a._zod.def.innerType, a.removeCatch = a.unwrap
        }),
        et = ao("ZodPipe", (a, b) => {
            cq.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f, g;
                f = (e = a._zod.def).in._zod.traits.has("$ZodTransform"), cT(g = "input" === b.io ? f ? e.out : e.in : e.out, b, d), b.seen.get(a).ref = g
            }, a.in = b.in, a.out = b.out
        });

    function eu(a, b) {
        return new et({
            type: "pipe",
            in: a,
            out: b
        })
    }
    let ev = ao("ZodReadonly", (a, b) => {
            cs.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e;
                cT((e = a._zod.def).innerType, b, d), b.seen.get(a).ref = e.innerType, c.readOnly = !0
            }, a.unwrap = () => a._zod.def.innerType
        }),
        ew = ao("ZodCustom", (a, b) => {
            cu.init(a, b), dx.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                cS(a, b, c, d, "Custom types cannot be represented in JSON Schema")
            }
        });

    function ex(a) {
        return ea({
            dev: a.optional(),
            staging: a.optional(),
            prod: a.optional()
        })
    }
    let ey = {
            userId: ex(d8(d$())).optional(),
            roleSet: ex(d8(dA())).optional()
        },
        ez = ex(d8(d$())),
        eA = dA().regex(/^[A-Za-z0-9-]+$(?![\s\S])/).optional(),
        eB = eb({
            dev: (d = d$().int().min(0).max(100)).optional(),
            staging: d.optional(),
            prod: d.optional()
        }).refine(a => Object.keys(a).length > 0, "Set at least one environment.").meta({
            minProperties: 1
        }),
        eC = ea({
            description: dA(),
            creationDate: cG(dD, void 0)
        }),
        eD = eb({
            ...ey
        }),
        eE = eb({
            ...ey,
            universeId: ez
        }),
        eF = eb({
            ...ey,
            groupId: ez
        }),
        eG = eb({
            seed: eA,
            userId: eB
        }),
        eH = eb({
            seed: eA,
            universeId: eB
        }),
        eI = eb({
            seed: eA,
            groupId: eB
        }),
        eJ = {
            name: dA(),
            metadata: eC
        };

    function eK(a, b) {
        let c = {
            ...eJ,
            type: new ei({
                type: "literal",
                values: Array.isArray(a) ? a : [a],
                ...T(void 0)
            }),
            defaultValue: b,
            value: ex(b).optional()
        };
        return ed([ea({
            ...c,
            filters: ed([eD, eE]).optional(),
            rollout: ed([eG, eH]).optional()
        }), ea({
            ...c,
            filters: ed([eD, eF]).optional(),
            rollout: ed([eG, eI]).optional()
        })])
    }
    let eL = ed([eK("boolean", d2()), eK("number", d$()), eK("string", dA())]),
        eM = ed([d2(), d$(), dA()]),
        eN = ea({
            applicationId: dA(),
            namespace: dA()
        });
    ea({
        $schema: dA().optional(),
        name: dA(),
        owner: dA(),
        slack: dA(),
        slackNotificationChannel: dA().optional(),
        flags: d8(eL)
    });
    let eO = eN.extend({
            flags: eg(dA(), eM)
        }),
        eP = ed([ea({
            universeId: eg(dA(), eM)
        }), ea({
            groupId: eg(dA(), eM)
        })]).transform(a => {
            let [b] = "universeId" in a ? Object.values(a.universeId) : Object.values(a.groupId);
            return b
        }).pipe(eM),
        eQ = eN.extend({
            flags: eg(dA(), ed([eM, eP]))
        }),
        eR = ea({
            isOverrideAllowed: d2(),
            override: d8(ea({
                namespace: dA(),
                flags: eg(dA(), eM)
            })).optional()
        }),
        eS = "flag-overrides",
        eT = null,
        eU = !1;

    function eV(a) {
        if (null === a) throw Error("@rbx/flags: needs to be initialized first!")
    }

    function eW() {
        return eV(eT), eT
    }

    function eX() {
        return eU
    }

    function eY(a) {
        try {
            var b;
            null == eT || null == (b = eT.onFlagEvaluated) || b.call(eT, a)
        } catch (a) {}
    }
    async function eZ(a) {
        if (eV(eT), "development" === a.mode) throw Error("@rbx/flags: development overrides are enabled in a production build — is this intentional? Use 'authorized-only' mode with an authorize function for production.");
        if ("authorized-only" === a.mode) try {
            return await async function(a) {
                return g = void 0, !!("authorize" in a && await a.authorize().catch(() => !1) || a.useDefault && await async function() {
                    g = void 0;
                    try {
                        let a = eW(),
                            b = new URL("/barista-feature-flags/v1/override-status", a.baseUrl),
                            c = new URLSearchParams(window.location.search).get(eS);
                        c && b.searchParams.set(eS, c);
                        let d = await fetch(b, {
                            credentials: "include"
                        });
                        if (!d.ok) return !1;
                        let e = await d.json().then(a => eR.parseAsync(a));
                        return g = e.override, e.isOverrideAllowed
                    } catch (a) {
                        return !1
                    }
                }()) && (eU = !0, y(g), !0)
            }(a)
        } catch (a) {}
        return !1
    }
    a.s(["a", 0, eX, "c", 0, eQ, "g", 0, eW, "i", 0, function(a) {
        let {
            baseUrl: b,
            applicationId: c,
            onFlagEvaluated: d
        } = a;
        if (null !== eT) throw Error("@rbx/flags: config has already been initialized!");
        if (! function(a) {
                try {
                    return new URL(a), !0
                } catch (a) {
                    return !1
                }
            }(b)) throw Error("@rbx/flags: base URL is invalid!");
        return eT = {
            baseUrl: b,
            applicationId: c,
            onFlagEvaluated: d
        }, {
            enableOverrides: eZ
        }
    }, "r", 0, eY, "s", 0, eO], 422281);
    let e$ = new Map,
        e_ = new Map;

    function e0(a, b) {
        var c, d, e;
        let {
            namespace: f,
            name: g,
            defaultValue: h
        } = a;
        return d = eX() ? x(f, g) : void 0, e = b ? Object.values(b).pop() : void 0, null != (c = typeof d == typeof h ? Promise.resolve(d) : void 0 === e || e > 0 ? null : Promise.resolve(h)) ? c : (async function(a, b, c) {
            var d;
            let e = eW(),
                [f, g] = void 0 !== c && null != (d = Object.entries(c).pop()) ? d : [],
                h = void 0 !== f && void 0 !== g ? "".concat(a, ":").concat(f, ":").concat(g.toString()) : a,
                i = e$.get(h);
            if (void 0 === i) {
                let b = e_.get(h);
                if (void 0 === b) {
                    let c = new URL("/barista-feature-flags/v1/applications/".concat(e.applicationId, "/namespaces/").concat(a, "/flags"), e.baseUrl);
                    void 0 !== f && void 0 !== g && c.searchParams.set(f, g.toString()), b = fetch(c, {
                        method: "GET",
                        headers: {
                            Accept: "application/json"
                        },
                        credentials: "include"
                    }).then(async b => {
                        if (!b.ok) throw Error("@rbx/flags: failed to fetch namespace ".concat(a));
                        let c = void 0 !== f ? eQ : eO,
                            d = await b.json().then(a => c.parseAsync(a));
                        if (d.applicationId !== e.applicationId || d.namespace !== a) throw Error("@rbx/flags: mismatched response for ".concat(a));
                        return e$.set(h, d.flags), d.flags
                    }).finally(() => {
                        e_.delete(h)
                    }), e_.set(h, b)
                }
                i = await b
            }
            if (!(b in i)) throw Error("@rbx/flags: flag ".concat(a, "/").concat(b, " does not exist"));
            return i[b]
        })(f, g, b).catch(() => h)
    }

    function e1(a) {
        let {
            namespace: b,
            name: c,
            defaultValue: d
        } = a, e, f, g = null;
        return a => {
            let h = eX() ? x(b, c) : void 0,
                i = a ? Object.values(a).pop() : void 0;
            (null === g || h !== e || i !== f) && (e = h, f = i, g = e0({
                namespace: b,
                name: c,
                defaultValue: d
            }, a));
            let j = g,
                k = a ? {
                    ...a
                } : void 0;
            return Promise.resolve(j).then(a => {
                let d = eX() ? x(b, c) : void 0;
                g === j && h === d && eY({
                    namespace: b,
                    name: c,
                    value: a,
                    context: k
                })
            }), j
        }
    }
    a.s(["d", 0, e1, "e", 0, e0], 313227), a.s(["f", 0, e1], 366157)
}]);

//# debugId=356c563a-5d2e-59b4-ab19-1a3de3f471c2
//# sourceMappingURL=2o5npmhapbn61.js.map