;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "2c3ac02d-0d16-9183-ad66-5f05cde0745d")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 79187, a => {
    "use strict";
    let b, c, d, e, f, g, h, i, j, k;
    var l, m, n, o, p, q, r = a.i(776203),
        s = a.i(643766),
        t = ((o = t || {}).English = "en-US", o.Spanish = "es-ES", o.French = "fr-FR", o.German = "de-DE", o.Italian = "it-IT", o.BrazilPortuguese = "pt-BR", o.Korean = "ko-KR", o.SimplifiedChinese = "zh-CN", o.SimplifiedChineseJV = "zh-CJV", o.TraditionalChinese = "zh-TW", o.Japanese = "ja-JP", o.Russian = "ru-RU", o.Indonesian = "id-ID", o.Polish = "pl-PL", o.Vietnamese = "vi-VN", o.Turkish = "tr-TR", o.Arabic = "ar-001", o.Thai = "th-TH", o.Hindi = "hi-IN", o.Dutch = "nl-NL", o),
        u = ((m = u || {}).English = "en_us", m.Spanish = "es_es", m.French = "fr_fr", m.German = "de_de", m.Italian = "it_it", m.BrazilPortuguese = "pt_br", m.Korean = "ko_kr", m.SimplifiedChinese = "zh_cn", m.SimplifiedChineseJV = "zh_cjv", m.TraditionalChinese = "zh_tw", m.Japanese = "ja_jp", m.Russian = "ru_ru", m.Indonesian = "id_id", m.Polish = "pl_pl", m.Vietnamese = "vi_vn", m.Turkish = "tr_tr", m.Arabic = "ar_001", m.Thai = "th_th", m.Hindi = "hi_in", m.Dutch = "nl_nl", m),
        v = ((n = v || {}).English = "English", n.Spanish = "Español", n.French = "Français", n.German = "Deutsch", n.Italian = "Italiano", n.BrazilPortuguese = "Português (Brasil)", n.Korean = "한국어", n.SimplifiedChinese = "中文(简体)", n.SimplifiedChineseJV = "中文(简体)", n.TraditionalChinese = "中文(繁體)", n.Japanese = "日本語", n.Russian = "Русский", n.Indonesian = "Bahasa Indonesia", n.Polish = "Polski", n.Vietnamese = "Tiếng Việt", n.Turkish = "Türkçe", n.Arabic = "العربية", n.Thai = "ภาษาไทย", n.Hindi = "हिन्दी", n.Dutch = "Nederlands", n);
    let w = (0, s.createContext)(void 0);
    w.displayName = " Localization";
    let x = (0, s.createContext)({
        provider: null
    });
    x.displayName = "TranslationProvider";
    let y = (0, s.createContext)({
        resources: null,
        ready: !1
    });

    function z(a, b) {
        return Array.isArray(b) ? b.reduce((b, c, d) => (b[c] = a[d], b), {}) : {
            "": a.reduce((a, b) => Object.assign(a, b), {})
        }
    }
    y.displayName = "Translation";
    class A {
        loadTranslationResources(a, b) {
            return Promise.all(a.map(async a => {
                try {
                    return await this.loadTranslationResource(a, b)
                } catch (c) {
                    return console.warn("Failed to retrieve namespace ".concat(a, " for locale ").concat(b)), {}
                }
            }))
        }
        getTranslationResources(a, b) {
            return a.every(a => void 0 !== this.tryGetTranslationResourceFromCache(a, b)) ? a.map(a => {
                var c;
                return null != (c = this.tryGetTranslationResourceFromCache(a, b)) ? c : {}
            }) : null
        }
        async loadTranslationResource(a, b) {
            let c = this.tryGetTranslationResourceFromCache(a, b);
            if (c) return c;
            let d = "".concat(b, "-").concat(a);
            if (Object.hasOwn(this.translationResourceRequestCache, d)) return this.translationResourceRequestCache[d];
            let e = {};
            try {
                var f;
                let c = this.fetchTranslationResourceWithFallback(a, b);
                this.translationResourceRequestCache[d] = c, e = await c, null != (f = this.translationResourceCache)[b] || (f[b] = {}), this.translationResourceCache[b][a] = e
            } catch (c) {
                console.warn("Failed to retrieve translation resources of ".concat(a, " for ").concat(b))
            } finally {
                delete this.translationResourceRequestCache[d]
            }
            return e
        }
        tryGetTranslationResourceFromCache(a, b) {
            var c;
            return null == (c = this.translationResourceCache[b]) ? void 0 : c[a]
        }
        async fetchTranslationResourceWithFallback(a, b) {
            let c = {};
            try {
                c = await this.fetchTranslationResource(a, b)
            } catch (c) {
                console.warn("Failed to retrieve translation resources of ".concat(a, " for ").concat(b))
            }
            if (b !== this.fallbackLocale && (Object.values(c).some(a => null == a) || 0 === Object.keys(c).length)) try {
                let b = await this.loadTranslationResource(a, this.fallbackLocale);
                return Object.keys({
                    ...b,
                    ...c
                }).reduce((a, d) => {
                    var e;
                    return Object.assign(a, {
                        [d]: null != (e = c[d]) ? e : b[d]
                    }), a
                }, {})
            } catch (a) {}
            return c
        }
        constructor(a, b = a.locale) {
            (0, r._)(this, "defaultLocaleInfo", void 0), (0, r._)(this, "fallbackLocale", void 0), (0, r._)(this, "translationResourceCache", void 0), (0, r._)(this, "translationResourceRequestCache", void 0), this.defaultLocaleInfo = a, this.fallbackLocale = b, this.translationResourceCache = {}, this.translationResourceRequestCache = {}
        }
    }

    function B(a) {
        let b = Object.values(a).filter(a => "number" == typeof a);
        return Object.entries(a).filter(a => {
            let [c, d] = a;
            return -1 === b.indexOf(+c)
        }).map(a => {
            let [b, c] = a;
            return c
        })
    }

    function C(a) {
        let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "|";
        return a.map(a => W(a)).join(b)
    }

    function D(a, b) {
        return "bigint" == typeof b ? b.toString() : b
    }
    class E {
        get value() {
            let a = this._getter;
            return void 0 !== a && (this._value = a(), this._getter = void 0), this._value
        }
        constructor(a) {
            this._getter = a, this._value = void 0
        }
    }

    function F(a) {
        let b = +!!a.startsWith("^"),
            c = a.endsWith("$") ? a.length - 1 : a.length;
        return a.slice(b, c)
    }

    function G(a, b, c) {
        Object.defineProperty(a, b, {
            value: c,
            writable: !0,
            enumerable: !0,
            configurable: !0
        })
    }

    function H(a) {
        let b = Object.getOwnPropertyDescriptor(a, "shape");
        return (null == b ? void 0 : b.get) ? b.get.raw : null == b ? void 0 : b.value
    }

    function I(a) {
        var b;
        return null != (b = H(a._zod.def)) ? b : a._zod.def.shape
    }

    function J(a, b, c) {
        Object.defineProperty(a, b, {
            get() {
                let a = c();
                return G(this, b, a), a
            },
            enumerable: !0,
            configurable: !0
        })
    }

    function K(a, b, c) {
        b in a ? G(a, b, c) : a[b] = c
    }

    function L(a, b, c, d) {
        let e = I(b);
        for (let f of c) {
            let c = Object.getOwnPropertyDescriptor(e, f);
            c.enumerable && (c.get ? J(a, f, () => {
                let a = b._zod.def.shape[f];
                return d ? d(a, f) : a
            }) : K(a, f, d ? d(c.value, f) : c.value))
        }
    }

    function M() {
        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
        let d = {};
        for (let a of b) Object.assign(d, Object.getOwnPropertyDescriptors(a));
        return Object.defineProperties({}, d)
    }
    let N = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c]
    };

    function O(a) {
        return "object" == typeof a && null !== a && !Array.isArray(a)
    }
    let P = new E(() => {
        var a, b;
        if (as.jitless || "u" > typeof navigator && (null == (b = navigator) || null == (a = b.userAgent) ? void 0 : a.includes("Cloudflare"))) return !1;
        try {
            return Function(""), !0
        } catch (a) {
            return !1
        }
    });

    function Q(a) {
        if (!1 === O(a)) return !1;
        let b = a.constructor;
        if (void 0 === b || "function" != typeof b) return !0;
        let c = b.prototype;
        return !1 !== O(c) && !1 !== Object.prototype.hasOwnProperty.call(c, "isPrototypeOf")
    }

    function R(a) {
        return Q(a) ? {
            ...a
        } : Array.isArray(a) ? [...a] : a instanceof Map ? new Map(a) : a instanceof Set ? new Set(a) : a
    }
    let S = new Set(["string", "number", "symbol"]);

    function T(a) {
        return a.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")
    }

    function U(a, b, c) {
        let d = new a._zod.constr(null != b ? b : a._zod.def);
        return (!b || (null == c ? void 0 : c.parent)) && (d._zod.parent = a), d
    }

    function V(a) {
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

    function W(a) {
        return "bigint" == typeof a ? a.toString() + "n" : "string" == typeof a ? '"'.concat(a, '"') : "".concat(a)
    }
    let X = {
            safeint: [Number.MIN_SAFE_INTEGER, Number.MAX_SAFE_INTEGER],
            int32: [-0x80000000, 0x7fffffff],
            uint32: [0, 0xffffffff],
            float32: [-34028234663852886e22, 34028234663852886e22],
            float64: [-Number.MAX_VALUE, Number.MAX_VALUE]
        },
        Y = {
            int64: [BigInt("-9223372036854775808"), BigInt("9223372036854775807")],
            uint64: [BigInt(0), BigInt("18446744073709551615")]
        };

    function Z(a, b) {
        let c = I(a),
            d = [];
        for (let a of Reflect.ownKeys(b)) {
            var e;
            if (!(null == (e = Object.getOwnPropertyDescriptor(c, a)) ? void 0 : e.enumerable)) throw Error('Unrecognized key: "'.concat(String(a), '"'));
            b[a] && d.push(a)
        }
        return d
    }

    function $(a, b) {
        let c = {};
        for (let d of (L(c, a, Reflect.ownKeys(I(a))), Reflect.ownKeys(b))) {
            let a = Object.getOwnPropertyDescriptor(b, d);
            a.enumerable && (a.get ? J(c, d, () => b[d]) : K(c, d, a.value))
        }
        return c
    }

    function _(a, b, c) {
        let d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : "partial",
            e = b._zod.def.checks;
        if (e && e.length > 0) throw Error(".".concat(d, "() cannot be used on object schemas containing refinements"));
        let f = c ? new Set(Z(b, c)) : void 0,
            g = {};
        return L(g, b, Reflect.ownKeys(I(b)), a && ((b, c) => f && !f.has(c) ? b : new a({
            type: "optional",
            innerType: b
        }))), U(b, M(b._zod.def, {
            shape: g,
            checks: []
        }))
    }

    function aa(a) {
        var b;
        let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
        if (!0 === a.aborted) return !0;
        for (let d = c; d < a.issues.length; d++)
            if ((null == (b = a.issues[d]) ? void 0 : b.continue) !== !0) return !0;
        return !1
    }

    function ab(a, b) {
        return b.map(b => (null != b.path || (b.path = []), b.path.unshift(a), b))
    }

    function ac(a) {
        return "string" == typeof a ? a : null == a ? void 0 : a.message
    }

    function ad(a, b, c) {
        var d;
        for (let e = b; e < a.length; e++) null != (d = a[e]).schema || (d.schema = c)
    }

    function ae(a, b, c) {
        var d, e, f, g, h, i, j, k, l, m, n, o, p, q, r;
        let s = null == (j = a.inst) || null == (i = j._zod) ? void 0 : i.traits;
        (null == s ? void 0 : s.has("$ZodType")) && (s.has("$ZodCheck") && null != a.schema || (a.schema = a.inst));
        let t = a.schema !== a.inst ? null == (l = a.schema) || null == (k = l._zod.def) ? void 0 : k.error : void 0,
            u = a.message ? a.message : null != (d = null != (e = null != (f = null != (g = null != (h = ac(null == (o = a.inst) || null == (n = o._zod.def) || null == (m = n.error) ? void 0 : m.call(n, a))) ? h : ac(null == t ? void 0 : t(a))) ? g : ac(null == b || null == (p = b.error) ? void 0 : p.call(b, a))) ? f : ac(null == (q = c.customError) ? void 0 : q.call(c, a))) ? e : ac(null == (r = c.localeError) ? void 0 : r.call(c, a))) ? d : "Invalid input",
            v = {};
        for (let b of Object.keys(a)) "inst" !== b && "schema" !== b && "continue" !== b && "input" !== b && "__proto__" !== b && (v[b] = a[b]);
        return null != v.path || (v.path = []), v.message = u, (null == b ? void 0 : b.reportInput) && (v.input = a.input), v
    }
    let af = /[\uD800-\uDBFF]/;

    function ag(a) {
        let b = a.length;
        if (!af.test(a)) return b;
        let c = b;
        for (let d = 0; d < b - 1; d++)(64512 & a.charCodeAt(d)) == 55296 && (64512 & a.charCodeAt(d + 1)) == 56320 && (c--, d++);
        return c
    }

    function ah(a) {
        return Array.isArray(a) ? "array" : "string" == typeof a ? "string" : "unknown"
    }

    function ai() {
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

    function aj(a, b, c) {
        let d = !(arguments.length > 3) || void 0 === arguments[3] || arguments[3];
        return Object.defineProperty(a, b, {
            configurable: !0,
            writable: !0,
            enumerable: d,
            value: c
        }), c
    }
    let ak = !1,
        al = {
            configurable: !0,
            get() {
                ak = !0
            }
        };

    function am(a, c, d) {
        let e = Object.getPrototypeOf(a._zod);
        if (c in e && b !== a._zod) {
            b = void 0;
            return
        }
        b = a._zod, Object.defineProperty(e, c, {
            configurable: !0,
            get() {
                Object.defineProperty(this, c, al);
                let a = ak;
                ak = !1;
                try {
                    let b = d(this);
                    return ak ? delete this[c] : Object.defineProperty(this, c, {
                        configurable: !0,
                        writable: !0,
                        value: b
                    }), ak = ak || a, b
                } catch (b) {
                    throw delete this[c], ak = ak || a, b
                }
            },
            set(a) {
                Object.defineProperty(this, c, {
                    configurable: !0,
                    writable: !0,
                    value: a
                })
            }
        })
    }
    let an = {
            value: void 0,
            enumerable: !1
        },
        ao = "captureStackTrace" in Error ? Error : null;

    function ap(a, b, c, d) {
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
                an.value = new f(e);
                try {
                    Object.defineProperty(d, "_zod", an)
                } finally {
                    an.value = void 0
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
                                    return this == null ? c : aj(this, b, c.bind(this))
                                },
                                set(a) {
                                    aj(this, b, a)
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
                let b = ao;
                if (b) {
                    let c = b.stackTraceLimit;
                    if ("number" == typeof c) {
                        try {
                            b.stackTraceLimit = 0
                        } catch (b) {
                            return ao = null, new a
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
    class aq extends Error {
        constructor() {
            super("Encountered Promise during synchronous parse. Use .parseAsync() instead.")
        }
    }
    class ar extends Error {
        constructor(a) {
            super("Encountered unidirectional transform during encode: ".concat(a)), this.name = "ZodEncodeError"
        }
    }
    null != (p = globalThis).__zod_globalConfig || (p.__zod_globalConfig = {});
    let as = globalThis.__zod_globalConfig;

    function at(a) {
        return a && Object.assign(as, a), as
    }
    let au = {
            get: function() {
                let a = this._zod;
                return null != a.message || (a.message = JSON.stringify(a.def, D, 2)), a.message
            },
            set: function(a) {
                this._zod.message = a
            },
            enumerable: !0,
            configurable: !0
        },
        av = {
            value: void 0,
            enumerable: !1
        },
        aw = new WeakSet([Object.prototype, Error.prototype]),
        ax = ap("$ZodError", (a, b) => {
            a.name = "$ZodError", av.value = b, Object.defineProperty(a, "issues", av), av.value = void 0, Object.defineProperty(a, "message", au);
            let c = Object.getPrototypeOf(a);
            aw.has(c) || (aw.add(c), Object.defineProperty(c, "toString", {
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

    function ay(a, b) {
        var c;
        return {
            callee: null != (c = null == b ? void 0 : b.callee) ? c : a,
            Err: null == b ? void 0 : b.Err
        }
    }
    let az = a => {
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
                if (h instanceof Promise) throw new aq;
                if (h.issues.length) {
                    var i, j;
                    let c = new(null != (i = null == f ? void 0 : f.Err) ? i : a)(h.issues.map(a => ae(a, g, at())));
                    throw N(c, null != (j = null == f ? void 0 : f.callee) ? j : b), c
                }
                return h.value
            };
            return b
        },
        aA = a => {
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
                    let c = new(null != (i = null == f ? void 0 : f.Err) ? i : a)(h.issues.map(a => ae(a, g, at())));
                    throw N(c, null != (j = null == f ? void 0 : f.callee) ? j : b), c
                }
                return h.value
            };
            return b
        },
        aB = a => (b, c, d) => {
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
            if (f instanceof Promise) throw new aq;
            return f.issues.length ? aC(a, f.issues, e) : {
                success: !0,
                data: f.value
            }
        };

    function aC(a, b, c) {
        let d;
        return {
            success: !1,
            get error() {
                return d || (d = new a(b.map(a => ae(a, c, at()))), b = void 0, c = void 0), d
            },
            set error(a) {
                d = a, b = void 0, c = void 0
            }
        }
    }
    let aD = a => async (b, c, d) => {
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
        return f instanceof Promise && (f = await f), f.issues.length ? aC(a, f.issues, e) : {
            success: !0,
            data: f.value
        }
    }, aE = Symbol.for("zod.compile.invalid"), aF = Symbol.for("zod.compile.fallback"), aG = /^[cC][0-9a-z]{6,}$/, aH = /^[0-9a-z]+$/, aI = /^[0-7][0-9A-HJKMNP-TV-Za-hjkmnp-tv-z]{25}$/, aJ = /^[0-9a-vA-V]{20}$/, aK = /^[A-Za-z0-9]{27}$/, aL = /^[a-zA-Z0-9_-]{21}$/, aM = /^P(?:(\d+W)|(?!.*W)(?=\d|T\d)(\d+Y)?(\d+M)?(\d+D)?(T(?=\d)(\d+H)?(\d+M)?(\d+([.,]\d+)?S)?)?)$/, aN = /^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})$/, aO = a => a ? RegExp("^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-".concat(a, "[0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12})$")) : /^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-8][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}|00000000-0000-0000-0000-000000000000|ffffffff-ffff-ffff-ffff-ffffffffffff)$/, aP = /^(?:[A-Za-z0-9_'+\-]+\.)*[A-Za-z0-9_'+\-]*[A-Za-z0-9_+-]@(?:[A-Za-z0-9][A-Za-z0-9\-]*\.)+[A-Za-z]{2,}$/, aQ = /^(?:(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])$/, aR = /^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,5}(:[0-9a-fA-F]{1,4}){1,2}|([0-9a-fA-F]{1,4}:){1,4}(:[0-9a-fA-F]{1,4}){1,3}|([0-9a-fA-F]{1,4}:){1,3}(:[0-9a-fA-F]{1,4}){1,4}|([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|:((:[0-9a-fA-F]{1,4}){1,7}|:))$/, aS = /^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\/([0-9]|[1-2][0-9]|3[0-2])$/, aT = /^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,5}(:[0-9a-fA-F]{1,4}){1,2}|([0-9a-fA-F]{1,4}:){1,4}(:[0-9a-fA-F]{1,4}){1,3}|([0-9a-fA-F]{1,4}:){1,3}(:[0-9a-fA-F]{1,4}){1,4}|([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|:((:[0-9a-fA-F]{1,4}){1,7}|:))\/(12[0-8]|1[01][0-9]|[1-9]?[0-9])$/, aU = /^https?$/, aV = /^\+[1-9]\d{6,14}$/, aW = "(?:(?:\\d\\d[2468][048]|\\d\\d[13579][26]|\\d\\d0[48]|[02468][048]00|[13579][26]00)-02-29|\\d{4}-(?:(?:0[13578]|1[02])-(?:0[1-9]|[12]\\d|3[01])|(?:0[469]|11)-(?:0[1-9]|[12]\\d|30)|(?:02)-(?:0[1-9]|1\\d|2[0-8])))", aX = RegExp("^".concat(aW, "$"));

    function aY(a) {
        let b = "(?:[01]\\d|2[0-3]):[0-5]\\d";
        return "number" == typeof a.precision ? -1 === a.precision ? "".concat(b) : 0 === a.precision ? "".concat(b, ":[0-5]\\d") : "".concat(b, ":[0-5]\\d\\.\\d{").concat(a.precision, "}") : a.seconds ? "".concat(b, ":[0-5]\\d(?:\\.\\d+)?") : "".concat(b, "(?::[0-5]\\d(?:\\.\\d+)?)?")
    }
    let aZ = /^[\s\S]{0,}$/,
        a$ = /^-?\d+$/,
        a_ = /^-?\d+(?:\.\d+)?$/,
        a0 = /^[^A-Z]*$/,
        a1 = /^[^a-z]*$/,
        a2 = ap("$ZodCheck", (a, b) => {
            var c;
            null != a._zod || (a._zod = {}), a._zod.def = b, null != (c = a._zod).onattach || (c.onattach = [])
        }),
        a3 = a => {
            let b = a.value;
            return null != b && void 0 !== b.length
        },
        a4 = ap("$ZodCheckMaxLength", (a, b) => {
            var c;
            a2.init(a, b), null != (c = a._zod.def).when || (c.when = a3), a._zod.check = c => {
                let d = c.value,
                    e = d.length;
                if (("string" == typeof d && e > b.maximum ? ag(d) : e) <= b.maximum) return;
                let f = ah(d);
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
        a5 = ap("$ZodCheckMinLength", (a, b) => {
            var c;
            a2.init(a, b), null != (c = a._zod.def).when || (c.when = a3), a._zod.check = c => {
                let d = c.value,
                    e = d.length;
                if (("string" == typeof d && e >= b.minimum && e < 2 * b.minimum ? ag(d) : e) >= b.minimum) return;
                let f = ah(d);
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
        a6 = ap("$ZodCheckLengthEquals", (a, b) => {
            var c;
            a2.init(a, b), null != (c = a._zod.def).when || (c.when = a3), a._zod.check = c => {
                let d = c.value,
                    e = d.length,
                    f = "string" == typeof d && e >= b.length && e <= 2 * b.length ? ag(d) : e;
                if (f === b.length) return;
                let g = ah(d),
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
        a7 = ap("$ZodCheckStringFormat", (a, b) => {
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
        a8 = ap("$ZodCheckRegex", (a, b) => {
            a7.init(a, b), a._zod.check = c => {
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
        a9 = ap("$ZodCheckLowerCase", (a, b) => {
            null != b.pattern || (b.pattern = a0), a7.init(a, b)
        }),
        ba = ap("$ZodCheckUpperCase", (a, b) => {
            null != b.pattern || (b.pattern = a1), a7.init(a, b)
        }),
        bb = ap("$ZodCheckIncludes", (a, b) => {
            a2.init(a, b);
            let c = T(b.includes),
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
        bc = ap("$ZodCheckStartsWith", (a, b) => {
            a2.init(a, b);
            let c = RegExp("^".concat(T(b.prefix), ".*"));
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
        bd = ap("$ZodCheckEndsWith", (a, b) => {
            a2.init(a, b);
            let c = RegExp(".*".concat(T(b.suffix), "$"));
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
        be = ap("$ZodCheckOverwrite", (a, b) => {
            a2.init(a, b), a._zod.check = a => {
                a.value = b.tx(a.value)
            }
        });
    class bf {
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
    let bg = {
            major: 4,
            minor: 6,
            patch: 5
        },
        bh = ap("$ZodType", (a, b) => {
            var c, d;
            null != a || (a = {}), a._zod.def = b, a._zod.bag = a._zod.bag || {}, a._zod.version = bg;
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
                        let f = aa(b);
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
                            if (h instanceof Promise && (null == d ? void 0 : d.async) === !1) throw new aq;
                            if (e || h instanceof Promise) e = (null != e ? e : Promise.resolve()).then(async () => {
                                await h, b.issues.length !== c && (ad(b.issues, c, a), f || (f = aa(b, c)))
                            });
                            else {
                                if (b.issues.length === c) continue;
                                ad(b.issues, c, a), f || (f = aa(b, c))
                            }
                        }
                        return e ? e.then(() => b) : b
                    },
                    c = (c, d, e) => {
                        if (aa(c)) return c.aborted = !0, c;
                        let g = b(d, f, e);
                        if (g instanceof Promise) {
                            if (!1 === e.async) throw new aq;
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
                        if (!1 === e.async) throw new aq;
                        return g.then(a => b(a, f, e))
                    }
                    return b(g, f, e)
                }
            }
        }, {
            get "~standard"() {
                return aj(this, "~standard", bj(this), !1)
            },
            set "~standard"(a) {
                aj(this, "~standard", a)
            }
        }),
        bi = (a, b) => a.issues.length ? {
            issues: a.issues.map(a => ae(a, b, at()))
        } : {
            value: a.value
        };

    function bj(a) {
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
                    if (!(d instanceof Promise)) return bi(d, c)
                } catch (a) {}
                return async function(a, b) {
                    let c = {
                        async: !0
                    };
                    return bi(await a._zod.run({
                        value: b,
                        issues: []
                    }, c), c)
                }(a, b)
            },
            vendor: "zod",
            version: 1
        }
    }
    let bk = ap("$ZodString", (a, b) => {
            var c;
            bh.init(a, b), a._zod.pattern = null != (c = b.pattern) ? c : aZ, a._zod.parse = (c, d) => {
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
        bl = ap("$ZodStringFormat", (a, b) => {
            a7.init(a, b), bk.init(a, b)
        }),
        bm = ap("$ZodGUID", (a, b) => {
            null != b.pattern || (b.pattern = aN), bl.init(a, b)
        }),
        bn = ap("$ZodUUID", (a, b) => {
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
                null != b.pattern || (b.pattern = aO(a))
            } else null != b.pattern || (b.pattern = aO());
            bl.init(a, b)
        }),
        bo = ap("$ZodEmail", (a, b) => {
            null != b.pattern || (b.pattern = aP), bl.init(a, b)
        });

    function bp(a) {
        try {
            if ("u" > typeof URL && "function" == typeof URL.canParse) return URL.canParse(a);
            return new URL(a), !0
        } catch (a) {
            return !1
        }
    }
    let bq = /[\t\n\r]/g;

    function br(a) {
        return a.replace(bq, "")
    }
    let bs = ap("$ZodURL", (a, b) => {
            bl.init(a, b), a._zod.check = c => {
                try {
                    var d, e;
                    let f = c.value.trim(),
                        g = "normalize" in b || "hostname" in b || "protocol" in b ? function(a, b) {
                            var c, d;
                            if (!b.normalize && (null == (c = b.protocol) ? void 0 : c.source) === aU.source && !/^https?:\/\//i.test(a)) return 1;
                            try {
                                if ("u" > typeof URL) {
                                    let b = URL;
                                    if ("function" == typeof b.parse) return null != (d = b.parse(a)) ? d : 2
                                }
                                return new URL(a)
                            } catch (a) {
                                return 2
                            }
                        }(f, b) : bp(f) || 2;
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
                        c.value = br(f);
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
                    }), c.value = b.normalize ? g.href : br(f);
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
        bt = ap("$ZodEmoji", (a, b) => {
            null != b.pattern || (b.pattern = RegExp("^(?=[\\s\\S]*[\\u00A9\\u00AE\\u203C\\u2049\\u2122\\u2139\\u2194-\\u2199\\u21A9-\\u21AA\\u231A-\\u231B\\u2328\\u23CF\\u23E9-\\u23F3\\u23F8-\\u23FA\\u24C2\\u25AA-\\u25AB\\u25B6\\u25C0\\u25FB-\\u25FE\\u2600-\\u2604\\u260E\\u2611\\u2614-\\u2615\\u2618\\u261D\\u2620\\u2622-\\u2623\\u2626\\u262A\\u262E-\\u262F\\u2638-\\u263A\\u2640\\u2642\\u2648-\\u2653\\u265F-\\u2660\\u2663\\u2665-\\u2666\\u2668\\u267B\\u267E-\\u267F\\u2692-\\u2697\\u2699\\u269B-\\u269C\\u26A0-\\u26A1\\u26A7\\u26AA-\\u26AB\\u26B0-\\u26B1\\u26BD-\\u26BE\\u26C4-\\u26C5\\u26C8\\u26CE-\\u26CF\\u26D1\\u26D3-\\u26D4\\u26E9-\\u26EA\\u26F0-\\u26F5\\u26F7-\\u26FA\\u26FD\\u2702\\u2705\\u2708-\\u270D\\u270F\\u2712\\u2714\\u2716\\u271D\\u2721\\u2728\\u2733-\\u2734\\u2744\\u2747\\u274C\\u274E\\u2753-\\u2755\\u2757\\u2763-\\u2764\\u2795-\\u2797\\u27A1\\u27B0\\u27BF\\u2934-\\u2935\\u2B05-\\u2B07\\u2B1B-\\u2B1C\\u2B50\\u2B55\\u3030\\u303D\\u3297\\u3299\\u{1F004}\\u{1F02C}-\\u{1F02F}\\u{1F094}-\\u{1F09F}\\u{1F0AF}-\\u{1F0B0}\\u{1F0C0}\\u{1F0CF}-\\u{1F0D0}\\u{1F0F6}-\\u{1F0FF}\\u{1F170}-\\u{1F171}\\u{1F17E}-\\u{1F17F}\\u{1F18E}\\u{1F191}-\\u{1F19A}\\u{1F1AE}-\\u{1F1E5}\\u{1F201}-\\u{1F20F}\\u{1F21A}\\u{1F22F}\\u{1F232}-\\u{1F23A}\\u{1F23C}-\\u{1F23F}\\u{1F249}-\\u{1F25F}\\u{1F266}-\\u{1F321}\\u{1F324}-\\u{1F393}\\u{1F396}-\\u{1F397}\\u{1F399}-\\u{1F39B}\\u{1F39E}-\\u{1F3F0}\\u{1F3F3}-\\u{1F3F5}\\u{1F3F7}-\\u{1F3FA}\\u{1F400}-\\u{1F4FD}\\u{1F4FF}-\\u{1F53D}\\u{1F549}-\\u{1F54E}\\u{1F550}-\\u{1F567}\\u{1F56F}-\\u{1F570}\\u{1F573}-\\u{1F57A}\\u{1F587}\\u{1F58A}-\\u{1F58D}\\u{1F590}\\u{1F595}-\\u{1F596}\\u{1F5A4}-\\u{1F5A5}\\u{1F5A8}\\u{1F5B1}-\\u{1F5B2}\\u{1F5BC}\\u{1F5C2}-\\u{1F5C4}\\u{1F5D1}-\\u{1F5D3}\\u{1F5DC}-\\u{1F5DE}\\u{1F5E1}\\u{1F5E3}\\u{1F5E8}\\u{1F5EF}\\u{1F5F3}\\u{1F5FA}-\\u{1F64F}\\u{1F680}-\\u{1F6C5}\\u{1F6CB}-\\u{1F6D2}\\u{1F6D5}-\\u{1F6E5}\\u{1F6E9}\\u{1F6EB}-\\u{1F6F0}\\u{1F6F3}-\\u{1F6FF}\\u{1F7DA}-\\u{1F7FF}\\u{1F80C}-\\u{1F80F}\\u{1F848}-\\u{1F84F}\\u{1F85A}-\\u{1F85F}\\u{1F888}-\\u{1F88F}\\u{1F8AE}-\\u{1F8AF}\\u{1F8BC}-\\u{1F8BF}\\u{1F8C2}-\\u{1F8CF}\\u{1F8D9}-\\u{1F8FF}\\u{1F90C}-\\u{1F93A}\\u{1F93C}-\\u{1F945}\\u{1F947}-\\u{1F9FF}\\u{1FA58}-\\u{1FA5F}\\u{1FA6E}-\\u{1FAFF}\\u{1FC00}-\\u{1FFFD}\\u{1F1E6}-\\u{1F1FF}\\u20E3])[\\u00A9\\u00AE\\u203C\\u2049\\u2122\\u2139\\u2194-\\u2199\\u21A9-\\u21AA\\u231A-\\u231B\\u2328\\u23CF\\u23E9-\\u23F3\\u23F8-\\u23FA\\u24C2\\u25AA-\\u25AB\\u25B6\\u25C0\\u25FB-\\u25FE\\u2600-\\u2604\\u260E\\u2611\\u2614-\\u2615\\u2618\\u261D\\u2620\\u2622-\\u2623\\u2626\\u262A\\u262E-\\u262F\\u2638-\\u263A\\u2640\\u2642\\u2648-\\u2653\\u265F-\\u2660\\u2663\\u2665-\\u2666\\u2668\\u267B\\u267E-\\u267F\\u2692-\\u2697\\u2699\\u269B-\\u269C\\u26A0-\\u26A1\\u26A7\\u26AA-\\u26AB\\u26B0-\\u26B1\\u26BD-\\u26BE\\u26C4-\\u26C5\\u26C8\\u26CE-\\u26CF\\u26D1\\u26D3-\\u26D4\\u26E9-\\u26EA\\u26F0-\\u26F5\\u26F7-\\u26FA\\u26FD\\u2702\\u2705\\u2708-\\u270D\\u270F\\u2712\\u2714\\u2716\\u271D\\u2721\\u2728\\u2733-\\u2734\\u2744\\u2747\\u274C\\u274E\\u2753-\\u2755\\u2757\\u2763-\\u2764\\u2795-\\u2797\\u27A1\\u27B0\\u27BF\\u2934-\\u2935\\u2B05-\\u2B07\\u2B1B-\\u2B1C\\u2B50\\u2B55\\u3030\\u303D\\u3297\\u3299\\u{1F004}\\u{1F02C}-\\u{1F02F}\\u{1F094}-\\u{1F09F}\\u{1F0AF}-\\u{1F0B0}\\u{1F0C0}\\u{1F0CF}-\\u{1F0D0}\\u{1F0F6}-\\u{1F0FF}\\u{1F170}-\\u{1F171}\\u{1F17E}-\\u{1F17F}\\u{1F18E}\\u{1F191}-\\u{1F19A}\\u{1F1AE}-\\u{1F1E5}\\u{1F201}-\\u{1F20F}\\u{1F21A}\\u{1F22F}\\u{1F232}-\\u{1F23A}\\u{1F23C}-\\u{1F23F}\\u{1F249}-\\u{1F25F}\\u{1F266}-\\u{1F321}\\u{1F324}-\\u{1F393}\\u{1F396}-\\u{1F397}\\u{1F399}-\\u{1F39B}\\u{1F39E}-\\u{1F3F0}\\u{1F3F3}-\\u{1F3F5}\\u{1F3F7}-\\u{1F3FA}\\u{1F400}-\\u{1F4FD}\\u{1F4FF}-\\u{1F53D}\\u{1F549}-\\u{1F54E}\\u{1F550}-\\u{1F567}\\u{1F56F}-\\u{1F570}\\u{1F573}-\\u{1F57A}\\u{1F587}\\u{1F58A}-\\u{1F58D}\\u{1F590}\\u{1F595}-\\u{1F596}\\u{1F5A4}-\\u{1F5A5}\\u{1F5A8}\\u{1F5B1}-\\u{1F5B2}\\u{1F5BC}\\u{1F5C2}-\\u{1F5C4}\\u{1F5D1}-\\u{1F5D3}\\u{1F5DC}-\\u{1F5DE}\\u{1F5E1}\\u{1F5E3}\\u{1F5E8}\\u{1F5EF}\\u{1F5F3}\\u{1F5FA}-\\u{1F64F}\\u{1F680}-\\u{1F6C5}\\u{1F6CB}-\\u{1F6D2}\\u{1F6D5}-\\u{1F6E5}\\u{1F6E9}\\u{1F6EB}-\\u{1F6F0}\\u{1F6F3}-\\u{1F6FF}\\u{1F7DA}-\\u{1F7FF}\\u{1F80C}-\\u{1F80F}\\u{1F848}-\\u{1F84F}\\u{1F85A}-\\u{1F85F}\\u{1F888}-\\u{1F88F}\\u{1F8AE}-\\u{1F8AF}\\u{1F8BC}-\\u{1F8BF}\\u{1F8C2}-\\u{1F8CF}\\u{1F8D9}-\\u{1F8FF}\\u{1F90C}-\\u{1F93A}\\u{1F93C}-\\u{1F945}\\u{1F947}-\\u{1F9FF}\\u{1FA58}-\\u{1FA5F}\\u{1FA6E}-\\u{1FAFF}\\u{1FC00}-\\u{1FFFD}\\u0023\\u002A\\u0030-\\u0039\\u200D\\u20E3\\uFE0F\\u{1F1E6}-\\u{1F1FF}\\u{1F3FB}-\\u{1F3FF}\\u{1F9B0}-\\u{1F9B3}\\u{E0020}-\\u{E007F}]+$", "u")), bl.init(a, b)
        }),
        bu = ap("$ZodNanoID", (a, b) => {
            var c;
            if (void 0 !== b.length && (!Number.isInteger(b.length) || b.length < 1)) throw Error("Invalid nanoid length: ".concat(b.length));
            null != b.pattern || (b.pattern = void 0 === b.length ? aL : (c = b.length, RegExp("^[a-zA-Z0-9_-]{".concat(c, "}$")))), bl.init(a, b)
        }),
        bv = ap("$ZodCUID", (a, b) => {
            null != b.pattern || (b.pattern = aG), bl.init(a, b)
        }),
        bw = ap("$ZodCUID2", (a, b) => {
            null != b.pattern || (b.pattern = aH), bl.init(a, b)
        }),
        bx = ap("$ZodULID", (a, b) => {
            null != b.pattern || (b.pattern = aI), bl.init(a, b)
        }),
        by = ap("$ZodXID", (a, b) => {
            null != b.pattern || (b.pattern = aJ), bl.init(a, b)
        }),
        bz = ap("$ZodKSUID", (a, b) => {
            null != b.pattern || (b.pattern = aK), bl.init(a, b)
        }),
        bA = ap("$ZodISODateTime", (a, b) => {
            let c, d, e;
            null != b.pattern || (c = ["Z"], b.offset && c.push("([+-](?:[01]\\d|2[0-3]):[0-5]\\d)"), d = "".concat(aY({
                precision: b.precision,
                seconds: !0
            }), "(?:").concat(c.join("|"), ")"), e = b.local ? "".concat(d, "|").concat(aY({
                precision: b.precision
            })) : d, b.pattern = RegExp("^".concat(aW, "T(?:").concat(e, ")$"))), bl.init(a, b)
        }),
        bB = ap("$ZodISODate", (a, b) => {
            null != b.pattern || (b.pattern = aX), bl.init(a, b)
        }),
        bC = ap("$ZodISOTime", (a, b) => {
            null != b.pattern || (b.pattern = RegExp("^".concat(aY(b), "$"))), bl.init(a, b)
        }),
        bD = ap("$ZodISODuration", (a, b) => {
            null != b.pattern || (b.pattern = aM), bl.init(a, b)
        }),
        bE = ap("$ZodIPv4", (a, b) => {
            null != b.pattern || (b.pattern = aQ), bl.init(a, b)
        }),
        bF = /^[0-9a-fA-F:.]+$/;

    function bG(a) {
        return !!bF.test(a) && bp("http://[".concat(a, "]"))
    }
    let bH = ap("$ZodIPv6", (a, b) => {
            null != b.pattern || (b.pattern = aR), bl.init(a, b), a._zod.check = c => {
                bG(c.value) || c.issues.push({
                    code: "invalid_format",
                    format: "ipv6",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bI = ap("$ZodCIDRv4", (a, b) => {
            null != b.pattern || (b.pattern = aS), bl.init(a, b)
        }),
        bJ = ap("$ZodCIDRv6", (a, b) => {
            null != b.pattern || (b.pattern = aT), bl.init(a, b), a._zod.check = c => {
                ! function(a) {
                    let b = a.split("/");
                    if (2 !== b.length) return !1;
                    let [c, d] = b;
                    if (!d) return !1;
                    let e = Number(d);
                    return "".concat(e) === d && !(e < 0) && !(e > 128) && bG(c)
                }(c.value) && c.issues.push({
                    code: "invalid_format",
                    format: "cidrv6",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        });

    function bK(a) {
        if ("" === a) return !0;
        if (/\s/.test(a) || a.length % 4 != 0) return !1;
        try {
            return atob(a), !0
        } catch (a) {
            return !1
        }
    }
    let bL = /^[0-9a-zA-Z+/]*={0,2}$/,
        bM = ap("$ZodBase64", (a, b) => {
            null != b.pattern || (b.pattern = bL), bl.init(a, b), a._zod.check = c => {
                bK(c.value) || c.issues.push({
                    code: "invalid_format",
                    format: "base64",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bN = /^[A-Za-z0-9_-]*$/,
        bO = ap("$ZodBase64URL", (a, b) => {
            null != b.pattern || (b.pattern = bN), bl.init(a, b), a._zod.check = c => {
                ! function(a) {
                    if (!bN.test(a)) return !1;
                    let b = a.replace(/[-_]/g, a => "-" === a ? "+" : "/");
                    return bK(b.padEnd(4 * Math.ceil(b.length / 4), "="))
                }(c.value) && c.issues.push({
                    code: "invalid_format",
                    format: "base64url",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        }),
        bP = ap("$ZodE164", (a, b) => {
            null != b.pattern || (b.pattern = aV), bl.init(a, b)
        }),
        bQ = ap("$ZodJWT", (a, b) => {
            bl.init(a, b), a._zod.check = c => {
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
        bR = ap("$ZodUnknown", (a, b) => {
            bh.init(a, b), a._zod.parse = a => a
        }),
        bS = ap("$ZodNever", (a, b) => {
            bh.init(a, b), a._zod.parse = (b, c) => (b.issues.push({
                expected: "never",
                code: "invalid_type",
                input: b.value,
                inst: a
            }), b)
        });

    function bT(a, b, c) {
        a.issues.length && b.issues.push(...ab(c, a.issues)), b.value[c] = a.value
    }
    let bU = ap("$ZodArray", (a, b) => {
        bh.init(a, b);
        let c = as.memoizer;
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
                if (i instanceof Promise) g.push(i.then(b => bT(b, d, a)));
                else if (bT(i, d, a), h && 0 !== i.issues.length && aa(i)) break
            }
            return g.length ? Promise.all(g).then(() => d) : d
        }
    });

    function bV(a, b, c, d, e, f) {
        let g = c in d,
            h = "optional" === f;
        if (g || !h || "optional" !== e) {
            if (a.issues.length) {
                if (void 0 !== e && h && !g) return;
                b.issues.push(...ab(c, a.issues))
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
    let bW = [];

    function bX(a) {
        var b, c, d, e, f;
        let g = Object.keys(a.shape),
            h = Object.getOwnPropertySymbols(a.shape),
            i = h.length ? h : bW,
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

    function bY(a, b, c, d, e, f, g) {
        let h = [],
            i = e.keySet,
            j = e.catchall._zod,
            k = j.def.type,
            l = j.optin,
            m = j.optout,
            n = 0;
        for (let e in b) {
            if (g && c.issues.length !== n) {
                if (aa(c, n)) break;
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
            f instanceof Promise ? a.push(f.then(a => bV(a, c, e, b, l, m))) : bV(f, c, e, b, l, m)
        }
        return (h.length && c.issues.push({
            code: "unrecognized_keys",
            keys: h,
            input: b,
            inst: f,
            continue: !0
        }), a.length) ? Promise.all(a).then(() => c) : c
    }
    let bZ = ap("$ZodObject", (a, b) => {
            var c;
            let d;
            bh.init(a, b);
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
            let g = new E(() => bX(b));
            am(a, "propValues", a => {
                let b = a.def.shape,
                    c = {};
                for (let a in b) {
                    let d = b[a]._zod;
                    if (d.values) {
                        for (let b of (Object.prototype.hasOwnProperty.call(c, a) || G(c, a, new Set), d.values)) c[a].add(b);
                        void 0 !== d.optin && c[a].add(void 0)
                    }
                }
                return c
            });
            let h = b.catchall,
                i = as.memoizer;
            null == i || i.attach(a), a._zod.parse = (b, c) => {
                null != d || (d = g.value);
                let e = b.value;
                if (!O(e)) return b.issues.push({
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
                        if (aa(b, l)) break;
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
                    i instanceof Promise ? f.push(i.then(c => bV(c, b, a, e, g, h))) : bV(i, b, a, e, g, h)
                }
                return h ? bY(f, e, b, c, g.value, a, !0 === k) : f.length ? Promise.all(f).then(() => b) : b
            }
        }),
        b$ = ap("$ZodObjectJIT", (a, b) => {
            let c, d;
            bZ.init(a, b);
            let e = a._zod.parse,
                f = new E(() => bX(b)),
                g = as.memoizer,
                h = !as.jitless,
                i = h && P.value,
                j = b.catchall;
            a._zod.parse = (k, l) => {
                null != d || (d = f.value);
                let m = k.value;
                return O(m) ? h && i && (null == l ? void 0 : l.async) === !1 && !0 !== l.jitless ? (c || (c = (b => {
                    let c = f.value,
                        d = c.symbolKeys,
                        e = new bf(["payload", "ctx"], {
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
                })(b.shape)), k = c(k, l), j) ? bY([], m, k, l, d, a, (null == l ? void 0 : l.abortEarly) === !0) : k : e(k, l) : (k.issues.push({
                    expected: "object",
                    code: "invalid_type",
                    input: m,
                    inst: a
                }), k)
            }
        });

    function b_(a, b, c, d) {
        for (let c of a)
            if (0 === c.issues.length) return b.value = c.value, b;
        let e = a.filter(a => !aa(a));
        return 1 === e.length ? (b.value = e[0].value, e[0]) : (b.issues.push({
            code: "invalid_union",
            input: b.value,
            inst: c,
            errors: a.map(a => a.issues.map(a => ae(a, d, at())))
        }), b)
    }
    let b0 = ap("$ZodUnion", (a, b) => {
            bh.init(a, b), am(a, "optin", a => a.def.options.some(a => "defaulted" === a._zod.optin) ? "defaulted" : a.def.options.some(a => void 0 !== a._zod.optin) ? "optional" : void 0), am(a, "optout", a => a.def.options.some(a => "optional" === a._zod.optout) ? "optional" : void 0), am(a, "values", a => {
                if (a.def.options.every(a => a._zod.values)) return new Set(a.def.options.flatMap(a => Array.from(a._zod.values)))
            }), am(a, "pattern", a => {
                if (a.def.options.every(a => a._zod.pattern)) {
                    let b = a.def.options.map(a => a._zod.pattern);
                    return RegExp("^(".concat(b.map(a => F(a.source)).join("|"), ")$"))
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
                return f ? Promise.all(g).then(b => b_(b, d, a, e)) : b_(g, d, a, e)
            }
        }),
        b1 = ap("$ZodIntersection", (a, b) => {
            bh.init(a, b), a._zod.parse = (a, c) => {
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
                    return b2(a, c, d)
                }) : b2(a, e, f)
            }
        });

    function b2(a, b, c) {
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
            if (Q(b) && Q(c)) {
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
            if (aa(a)) return a;
            throw Error("Unmergable intersection. Error path: ".concat(JSON.stringify(i.mergeErrorPath)))
        }
        return a.value = i.data, a
    }
    let b3 = ap("$ZodRecord", (a, b) => {
            bh.init(a, b);
            let c = as.memoizer;
            null == c || c.attach(a), a._zod.parse = (d, e) => {
                let f = d.value;
                if (!Q(f)) return d.issues.push({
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
                                    issues: h.issues.map(a => ae(a, e, at())),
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
                                a.issues.length && d.issues.push(...ab(c, a.issues)), d.value[i] = a.value
                            })) : (k.issues.length && d.issues.push(...ab(c, k.issues)), d.value[i] = k.value)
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
                        if ("string" == typeof j && a_.test(j) && c.issues.length) {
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
                                issues: c.issues.map(a => ae(a, e, at())),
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
                            a.issues.length && d.issues.push(...ab(j, a.issues)), d.value[k] = a.value
                        })) : (l.issues.length && d.issues.push(...ab(j, l.issues)), d.value[k] = l.value)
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
        b4 = ap("$ZodEnum", (a, b) => {
            bh.init(a, b);
            let c = B(b.entries),
                d = new Set(c);
            a._zod.values = d, am(a, "pattern", a => {
                let b = B(a.def.entries).filter(a => S.has(typeof a));
                return new RegExp(b.length ? "^(".concat(b.map(a => T(a.toString())).join("|"), ")$") : "^[^\\s\\S]$")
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
        b5 = ap("$ZodTransform", (a, b) => {
            var c;
            bh.init(a, b), a._zod.optin = "optional", null == (c = as.memoizer) || c.guard(a), a._zod.parse = (c, d) => {
                if ("backward" === d.direction) throw new ar(a.constructor.name);
                let e = b.transform(c.value, c);
                if (d.async) return (e instanceof Promise ? e : Promise.resolve(e)).then(a => (c.value = a, c));
                if (e instanceof Promise) throw new aq;
                return c.value = e, c
            }
        });

    function b6(a, b) {
        return a.value = b.issues.length ? void 0 : b.value, a
    }
    let b7 = ap("$ZodOptional", (a, b) => {
            bh.init(a, b), am(a, "optin", a => "defaulted" === a.def.innerType._zod.optin ? "defaulted" : "optional"), a._zod.optout = "optional", am(a, "values", a => {
                let b = a.def.innerType._zod.values;
                return b ? new Set([...b, void 0]) : void 0
            }), am(a, "pattern", a => {
                let b = a.def.innerType._zod.pattern;
                return b ? RegExp("^(".concat(F(b.source), ")?$")) : void 0
            }), a._zod.parse = (a, c) => {
                if (void 0 === a.value) {
                    if ("defaulted" !== b.innerType._zod.optin) return a;
                    let d = b.innerType._zod.run({
                        value: a.value,
                        issues: []
                    }, c);
                    return d instanceof Promise ? d.then(b => b6(a, b)) : b6(a, d)
                }
                return b.innerType._zod.run(a, c)
            }
        }),
        b8 = ap("$ZodExactOptional", (a, b) => {
            b7.init(a, b), am(a, "values", a => a.def.innerType._zod.values), am(a, "pattern", a => a.def.innerType._zod.pattern), a._zod.parse = (a, c) => b.innerType._zod.run(a, c)
        }),
        b9 = ap("$ZodNullable", (a, b) => {
            bh.init(a, b), am(a, "optin", a => a.def.innerType._zod.optin), am(a, "optout", a => a.def.innerType._zod.optout), am(a, "pattern", a => {
                let b = a.def.innerType._zod.pattern;
                return b ? RegExp("^(".concat(F(b.source), "|null)$")) : void 0
            }), am(a, "values", a => a.def.innerType._zod.values ? new Set([...a.def.innerType._zod.values, null]) : void 0), a._zod.parse = (a, c) => null === a.value ? a : b.innerType._zod.run(a, c)
        }),
        ca = ap("$ZodDefault", (a, b) => {
            bh.init(a, b), a._zod.optin = "defaulted", am(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => {
                if ("backward" === c.direction) return b.innerType._zod.run(a, c);
                if (void 0 === a.value) return a.value = b.defaultValue, a;
                let d = b.innerType._zod.run(a, c);
                return d instanceof Promise ? d.then(a => cb(a, b)) : cb(d, b)
            }
        });

    function cb(a, b) {
        return void 0 === a.value && (a.value = b.defaultValue), a
    }
    let cc = ap("$ZodPrefault", (a, b) => {
            bh.init(a, b), a._zod.optin = "defaulted", am(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => ("backward" === c.direction || void 0 === a.value && (a.value = b.defaultValue), b.innerType._zod.run(a, c))
        }),
        cd = ap("$ZodNonOptional", (a, b) => {
            bh.init(a, b), am(a, "values", a => {
                let b = a.def.innerType._zod.values;
                return b ? new Set([...b].filter(a => void 0 !== a)) : void 0
            }), a._zod.parse = (c, d) => {
                let e = b.innerType._zod.run(c, d);
                return e instanceof Promise ? e.then(b => ce(b, a)) : ce(e, a)
            }
        });

    function ce(a, b) {
        return a.issues.length || void 0 !== a.value || a.issues.push({
            code: "invalid_type",
            expected: "nonoptional",
            input: a.value,
            inst: b
        }), a
    }

    function cf(a, b, c, d) {
        return b.issues.length ? a.value = c.catchValue({
            ...b,
            value: a.value,
            error: {
                issues: b.issues.map(a => ae(a, d, at()))
            },
            input: a.value
        }) : (a.value = b.value, b.memo && (a.memo = !0)), a
    }
    let cg = ap("$ZodCatch", (a, b) => {
            bh.init(a, b), am(a, "optin", a => "defaulted" === a.def.innerType._zod.optin ? "defaulted" : "optional"), am(a, "optout", a => a.def.innerType._zod.optout), am(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => {
                if ("backward" === c.direction) return b.innerType._zod.run(a, c);
                let d = b.innerType._zod.run({
                    value: a.value,
                    issues: []
                }, c);
                return d instanceof Promise ? d.then(d => cf(a, d, b, c)) : cf(a, d, b, c)
            }
        }),
        ch = ap("$ZodPipe", (a, b) => {
            bh.init(a, b), am(a, "values", a => a.def.in._zod.values), am(a, "optin", a => a.def.in._zod.optin), am(a, "optout", a => a.def.out._zod.optout), am(a, "propValues", a => a.def.in._zod.propValues), a._zod.parse = (a, c) => {
                if ("backward" === c.direction) {
                    let d = b.out._zod.run(a, c);
                    return d instanceof Promise ? d.then(a => ci(a, b.in, c)) : ci(d, b.in, c)
                }
                let d = b.in._zod.run(a, c);
                return d instanceof Promise ? d.then(a => ci(a, b.out, c)) : ci(d, b.out, c)
            }
        });

    function ci(a, b, c) {
        return a.issues.some(a => "unrecognized_keys" !== a.code) ? (a.aborted = !0, a) : b._zod.run({
            value: a.value,
            issues: a.issues
        }, c)
    }
    let cj = ap("$ZodReadonly", (a, b) => {
        bh.init(a, b), am(a, "propValues", a => a.def.innerType._zod.propValues), am(a, "values", a => a.def.innerType._zod.values), am(a, "optin", a => {
            var b, c;
            return null == (c = a.def.innerType) || null == (b = c._zod) ? void 0 : b.optin
        }), am(a, "optout", a => {
            var b, c;
            return null == (c = a.def.innerType) || null == (b = c._zod) ? void 0 : b.optout
        }), a._zod.parse = (a, c) => {
            if ("backward" === c.direction) return b.innerType._zod.run(a, c);
            let d = b.innerType._zod.run(a, c);
            return d instanceof Promise ? d.then(ck) : ck(d)
        }
    });

    function ck(a) {
        return a.memo || (a.value = Object.freeze(a.value)), a
    }
    let cl = ap("$ZodCustom", (a, b) => {
        a2.init(a, b), bh.init(a, b), a._zod.parse = (a, b) => a, a._zod.check = c => {
            let d = c.value,
                e = b.fn(d);
            if (e instanceof Promise) return e.then(b => cm(b, c, d, a));
            cm(e, c, d, a)
        }
    });

    function cm(a, b, c, d) {
        if (!a) {
            var e;
            let a = {
                code: "custom",
                input: c,
                inst: d,
                path: [...null != (e = d._zod.def.path) ? e : []],
                continue: !d._zod.def.abort
            };
            d._zod.def.params && (a.params = d._zod.def.params), b.issues.push(ai(a))
        }
    }
    class cn extends Error {
        constructor() {
            super("Cannot parse a reference cycle that closes through a transform"), this.name = "ZodCyclicError"
        }
    }
    let co = "~memo",
        cp = [];

    function cq(a) {
        return null !== a && "object" == typeof a
    }

    function cr(a) {
        return a.map(a => a.path ? {
            ...a,
            path: a.path.slice()
        } : {
            ...a
        })
    }
    let cs = new WeakMap,
        ct = [],
        cu = {
            alloc(a, b, d) {
                let e = c;
                if (!e) return d;
                c = void 0;
                let f = {
                    value: d,
                    issues: null
                };
                return e.set(b.value, f), ct.push(f), d
            },
            guard(a) {
                var b;
                null != (b = a._zod).deferred || (b.deferred = []), a._zod.deferred.push(() => {
                    let b = a._zod.parse,
                        c = (a, c) => {
                            var d, e;
                            let f;
                            if ("backward" !== c.direction && (e = a.value, void 0 !== (f = null == (d = c[co]) ? void 0 : d.backEdges) && cq(e) && f.has(e))) throw new cn;
                            return b(a, c)
                        };
                    a._zod.parse = c, a._zod.run === b && (a._zod.run = c)
                })
            },
            attach(a) {
                var b;
                let d, e, f, g = !1;
                null != (b = a._zod).deferred || (b.deferred = []), a._zod.deferred.push(() => {
                    let b = a._zod.parse,
                        h = (i, j) => {
                            var k;
                            let l;
                            if (void 0 === d) {
                                let c = function a(b, c, d) {
                                    var e, f;
                                    let g = cs.get(b);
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
                                            let b = H(k);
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
                                    return c.delete(b), 1 !== (e = h) && cs.set(b, 2 === e), e
                                }(a, new Set);
                                if (0 === c) return a._zod.parse = b, a._zod.run === h && (a._zod.run = b), b(i, j);
                                2 === c || g ? d = !0 : g = !0
                            }
                            let m = i.value;
                            if (!cq(m)) return b(i, j);
                            let n = j[co];
                            if (n || (n = {
                                    buckets: new WeakMap,
                                    backEdges: void 0
                                }, j[co] = n), e === j) l = f;
                            else {
                                let b;
                                (b = (k = n).buckets.get(a)) || (b = new WeakMap, k.buckets.set(a, b)), l = b, e = j, f = l
                            }
                            let o = l.get(m);
                            if (o) return i.value = o.value, o.issues ? o.issues.length && i.issues.push(...cr(o.issues)) : (i.memo = !0, null != n.backEdges || (n.backEdges = new WeakSet), n.backEdges.add(o.value)), i;
                            c = l;
                            let p = ct.length,
                                q = b(i, j);
                            c = void 0;
                            let r = ct.length > p ? ct.pop() : void 0;
                            return q instanceof Promise ? q.then(a => (r && (r.issues = a.issues.length ? cr(a.issues) : cp), a)) : (r && (r.issues = q.issues.length ? cr(q.issues) : cp), q)
                        };
                    a._zod.parse = h, a._zod.run === b && (a._zod.run = h)
                })
            }
        };
    null != (q = globalThis).__zod_globalRegistry || (q.__zod_globalRegistry = new class {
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
    let cv = globalThis.__zod_globalRegistry;

    function cw(a, b) {
        return new a4({
            check: "max_length",
            ...V(b),
            maximum: a
        })
    }

    function cx(a, b) {
        return new a5({
            check: "min_length",
            ...V(b),
            minimum: a
        })
    }

    function cy(a, b) {
        return new a6({
            check: "length_equals",
            ...V(b),
            length: a
        })
    }

    function cz(a) {
        return new be({
            check: "overwrite",
            tx: a
        })
    }

    function cA(a) {
        for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
        for (let b of c)
            for (let c of Reflect.ownKeys(b)) Object.prototype.propertyIsEnumerable.call(b, c) && G(a, c, b[c]);
        return a
    }

    function cB(a) {
        var b, c, d, e, f, g, h, i, j;
        let k = null != (b = null == a ? void 0 : a.target) ? b : "draft-2020-12";
        return "draft-4" === k && (k = "draft-04"), "draft-7" === k && (k = "draft-07"), {
            processors: null != (c = a.processors) ? c : {},
            metadataRegistry: null != (d = null == a ? void 0 : a.metadata) ? d : cv,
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

    function cC(a, b, c, d, e) {
        let f = "function" == typeof b.unrepresentable ? b.unrepresentable({
            zodSchema: a,
            path: d.path,
            message: e
        }) : b.unrepresentable;
        if ("any" === f) return !1;
        if (void 0 === f || "throw" === f) throw Error(e);
        return Object.assign(c, f), !0
    }

    function cD(a, b) {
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
            d && (i.ref || (i.ref = d), cD(d, b, c), b.seen.get(d).isParent = !0)
        }
        let k = b.metadataRegistry.get(a);
        return k && cA(i.schema, k), "input" === b.io && function a(b, c) {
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

    function cE(a) {
        return a.replace(/~/g, "~0").replace(/\//g, "~1")
    }

    function cF(a, b) {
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
                            ref: "".concat(g("__shared"), "#/").concat(i, "/").concat(cE(j))
                        }
                    }
                    let j = "#/".concat(i, "/");
                    if (b[1] === g && !b[1].schema.id) return {
                        ref: "#"
                    };
                    let k = null != (c = b[1].schema.id) ? c : "__schema".concat(a.counter++);
                    return {
                        defId: k,
                        ref: j + cE(k)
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
    let cG = new Set(["type", "properties", "required", "additionalProperties"]),
        cH = ["oneOf", "anyOf"];

    function cI(a) {
        let b = a.additionalProperties;
        return void 0 === b || !1 === b || "object" != typeof b || null === b ? null : Object.keys(b).length ? b : null
    }

    function cJ(a) {
        let b = [];
        for (let c of a) {
            if ("object" != typeof c || "object" !== c.type) return null;
            for (let a in c)
                if (!cG.has(a)) return null;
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
                    let b = null != (g = null == (h = c.properties) ? void 0 : h[d]) ? g : cI(c);
                    null != b && (a.some(a => JSON.stringify(a) === JSON.stringify(b)) || a.push(b))
                }
                G(c, d, 1 === a.length ? a[0] : null != (f = cJ(a)) ? f : {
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
                let b = cI(c);
                b && !a.some(a => JSON.stringify(a) === JSON.stringify(b)) && a.push(b)
            }
            1 === a.length ? i.additionalProperties = a[0] : a.length > 1 && (i.additionalProperties = {
                allOf: a
            })
        }
        return i
    }

    function cK(a, b) {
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
                if (d.$ref && ("draft-07" === a.target || "draft-04" === a.target || "openapi-3.0" === a.target) ? (g.allOf = null != (e = g.allOf) ? e : [], g.allOf.push(d)) : cA(g, d), cA(g, h), b._zod.parent === i)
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
                        for (let b of cG)
                            if (b in a) return;
                        let c = b.filter(a => cH.some(b => Array.isArray(a[b]))),
                            d = null;
                        if (c.length) {
                            let a = c[0],
                                e = cH.find(b => Array.isArray(a[b]));
                            if (1 !== Object.keys(a).length) return;
                            let f = b.filter(b => b !== a),
                                g = a[e].map(a => cJ([...f, a]));
                            if (g.some(a => !a)) return;
                            d = {
                                [e]: g
                            }
                        } else d = cJ(b);
                        d && (delete a.allOf, cA(a, d))
                    }(a)
            }
        }
        let m = {};
        if ("draft-2020-12" === a.target ? m.$schema = "https://json-schema.org/draft/2020-12/schema" : "draft-07" === a.target ? m.$schema = "http://json-schema.org/draft-07/schema#" : "draft-04" === a.target ? m.$schema = "http://json-schema.org/draft-04/schema#" : a.target, null == (e = a.external) ? void 0 : e.uri) {
            let c = null == (j = a.external.registry.get(b)) ? void 0 : j.id;
            if (!c) throw Error("Schema is missing an `id` property");
            m.$id = a.external.uri(c)
        }
        cA(m, k.defId ? k.schema : null != (c = k.def) ? c : k.schema);
        let n = null == (f = a.metadataRegistry.get(b)) ? void 0 : f.id;
        void 0 !== n && m.id === n && delete m.id;
        let o = null != (d = null == (g = a.external) ? void 0 : g.defs) ? d : {};
        if (!a.external || a.sharedEmitDoneFor !== a.external)
            for (let b of a.seen.entries()) {
                let a = b[1];
                a.def && a.defId && (a.def.id === a.defId && delete a.def.id, G(o, a.defId, a.def))
            }
        a.external && (a.sharedEmitDoneFor = a.external), a.external || Object.keys(o).length > 0 && ("draft-2020-12" === a.target ? m.$defs = o : m.definitions = o);
        try {
            let c = JSON.parse(JSON.stringify(m));
            return Object.defineProperty(c, "~standard", {
                value: {
                    ...b["~standard"],
                    jsonSchema: {
                        input: cL(b, "input", a.processors),
                        output: cL(b, "output", a.processors)
                    }
                },
                enumerable: !1,
                writable: !1
            }), c
        } catch (a) {
            throw Error("Error converting schema to JSON.")
        }
    }
    let cL = function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            return d => {
                let {
                    libraryOptions: e,
                    target: f
                } = null != d ? d : {}, g = cB({
                    ...null != e ? e : {},
                    target: f,
                    io: b,
                    processors: c
                });
                return cD(a, g), cF(g, a), cK(g, a)
            }
        },
        cM = (a, b, c) => {
            (void 0 === a[b] || c > a[b]) && (a[b] = c)
        },
        cN = (a, b, c) => {
            (void 0 === a[b] || c < a[b]) && (a[b] = c)
        },
        cO = (a, b) => {
            cM(a, "minimum", b), cN(a, "maximum", b)
        },
        cP = (a, b) => {
            null != a.multipleOf || (a.multipleOf = []), a.multipleOf.includes(b) || a.multipleOf.push(b)
        },
        cQ = (a, b) => {
            null != a.patterns || (a.patterns = new Set), a.patterns.add(b)
        },
        cR = (a, b) => {
            a.mime = a.mime ? a.mime.filter(a => b.includes(a)) : [...b]
        },
        cS = (a, b) => {
            a.format = b, b.includes("int") && (a.isInt = !0)
        },
        cT = (a, b) => cM(a, "minimum", b.minimum),
        cU = (a, b) => cN(a, "maximum", b.maximum),
        cV = a => (b, c) => {
            cS(b, c.format);
            let [d, e] = a[c.format];
            cM(b, "minimum", d), cN(b, "maximum", e)
        },
        cW = {
            greater_than: (a, b) => cM(a, b.inclusive ? "minimum" : "exclusiveMinimum", b.value),
            less_than: (a, b) => cN(a, b.inclusive ? "maximum" : "exclusiveMaximum", b.value),
            multiple_of: (a, b) => cP(a, b.value),
            number_format: cV(X),
            bigint_format: cV(Y),
            min_length: cT,
            max_length: cU,
            length_equals: (a, b) => cO(a, b.length),
            min_size: cT,
            max_size: cU,
            size_equals: (a, b) => cO(a, b.size),
            string_format: (a, b) => {
                cS(a, b.format), b.pattern && cQ(a, b.pattern), ("base64" === b.format || "base64url" === b.format) && (a.contentEncoding = b.format), (b.local || -1 === b.precision) && (a.laxFormat = !0)
            },
            mime_type: (a, b) => cR(a, b.mime)
        };

    function cX(a) {
        var b, c, d, e;
        let f = {},
            g = a._zod.def;
        for (let d of a._zod.traits.has("$ZodCheck") ? [a, ...null != (b = g.checks) ? b : []] : null != (c = g.checks) ? c : []) null == (e = cW[d._zod.def.check]) || e.call(cW, f, d._zod.def);
        let h = a._zod.bag;
        for (let a of (void 0 !== h.minimum && cM(f, "minimum", h.minimum), void 0 !== h.exclusiveMinimum && cM(f, "exclusiveMinimum", h.exclusiveMinimum), void 0 !== h.maximum && cN(f, "maximum", h.maximum), void 0 !== h.exclusiveMaximum && cN(f, "exclusiveMaximum", h.exclusiveMaximum), void 0 !== h.multipleOf && cP(f, h.multipleOf), void 0 !== h.format && (null != f.format || (f.format = h.format), h.format.includes("int") && (f.isInt = !0)), h.mime && cR(f, h.mime), null != (d = h.patterns) ? d : [])) cQ(f, a);
        return f
    }
    let cY = {
            guid: "uuid",
            url: "uri",
            datetime: "date-time",
            json_string: "json-string",
            regex: ""
        },
        cZ = new Map([
            [bL, /^$|^(?:[0-9a-zA-Z+/]{4})*(?:(?:[0-9a-zA-Z+/]{2}==)|(?:[0-9a-zA-Z+/]{3}=))?$/],
            [bN, /^(?:[A-Za-z0-9_-]{4})*(?:[A-Za-z0-9_-]{2,3})?$/]
        ]),
        c$ = a => {
            var b;
            return null != (b = cZ.get(a)) ? b : a
        };

    function c_(a) {
        let b = a._zod.def;
        return "pipe" === b.type && b.in._zod.traits.has("$ZodTransform") ? c_(b.out) : "catch" === b.type ? c_(b.innerType) : a._zod.optin
    }
    let c0 = new WeakMap,
        c1 = Symbol();

    function c2(a, b, c, d, e) {
        let f = !1,
            g = JSON.stringify(a, (a, b) => "bigint" != typeof b ? b : (f = !0, null));
        return f ? (cC(b, c, d, e, "BigInt defaults cannot be represented in JSON Schema"), c1) : JSON.parse(g)
    }
    let c3 = (a, b, c, d) => {
            let e = a._zod.def;
            cD(e.innerType, b, d), b.seen.get(a).ref = e.innerType
        },
        c4 = new WeakSet([Object.prototype, Error.prototype]);

    function c5(a, b, c) {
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
    let c6 = ap("ZodError", (a, b) => {
            ax.init(a, b), a.name = "ZodError";
            let c = Object.getPrototypeOf(a);
            c4.has(c) || (c4.add(c), c5(c, "format", a => b => (function(a) {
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
            })(a, b)), c5(c, "flatten", a => b => (function(a) {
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
            })(a, b)), c5(c, "addIssue", a => b => {
                a.issues.push(b), a.message = JSON.stringify(a.issues, D, 2)
            }), c5(c, "addIssues", a => b => {
                a.issues.push(...b), a.message = JSON.stringify(a.issues, D, 2)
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
        c7 = az(c6),
        c8 = aA(c6),
        c9 = aB(c6),
        da = aD(c6),
        db = (d = az(c6), e = (a, b, c, f) => d(a, b, c ? {
            ...c,
            direction: "backward"
        } : {
            direction: "backward"
        }, ay(e, f))),
        dc = (f = az(c6), g = (a, b, c, d) => f(a, b, c, ay(g, d))),
        dd = (h = aA(c6), i = async (a, b, c, d) => {
            let e = c ? {
                ...c,
                direction: "backward"
            } : {
                direction: "backward"
            };
            return await h(a, b, e, ay(i, d))
        }),
        de = (j = aA(c6), k = async (a, b, c, d) => await j(a, b, c, ay(k, d)));

    function df() {
        as.memoizer || at({
            memoizer: cu
        })
    }
    let dg = ap("ZodType", (a, b) => (as.localeError || at({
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
                            if (1 === c.values.length) return "Invalid input: expected ".concat(W(c.values[0]));
                            return "Invalid option: expected one of ".concat(C(c.values, "|"));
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
                            return "Unrecognized key".concat(c.keys.length > 1 ? "s" : "", ": ").concat(C(c.keys, ", "));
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
        }), bh.init(a, b), a.def = b, a.type = b.type, a), {
            check() {
                for (var a, b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                let e = this.def;
                return this.clone(M(e, {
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
                return U(this, a, b)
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
                    return new d4({
                        type: "custom",
                        check: "custom",
                        fn: a,
                        ...V(b)
                    })
                }(a, b))
            },
            superRefine(a, b) {
                var c;
                let d, e;
                return this.check((c = b => (b.addIssue = a => {
                    "string" == typeof a ? b.issues.push(ai(a, b.value, d._zod.def)) : (a.fatal && (a.continue = !1), null != a.code || (a.code = "custom"), "input" in a || (a.input = b.value), null != a.inst || (a.inst = d), null != a.continue || (a.continue = !d._zod.def.abort), b.issues.push(ai(a)))
                }, a(b.value, b)), (e = new a2({
                    check: "custom",
                    ...V(b)
                }))._zod.check = c, d = e))
            },
            overwrite(a) {
                return this.check(cz(a))
            },
            optional() {
                return dV(this)
            },
            exactOptional() {
                return new dW({
                    type: "optional",
                    innerType: this
                })
            },
            nullable() {
                return dY(this)
            },
            nullish() {
                return dV(dY(this))
            },
            nonoptional(a) {
                return new d_({
                    type: "nonoptional",
                    innerType: this,
                    ...V(a)
                })
            },
            array() {
                return new dM({
                    type: "array",
                    element: this,
                    ...V(void 0)
                })
            },
            or(a) {
                return new dO({
                    type: "union",
                    options: [this, a],
                    ...V(void 0)
                })
            },
            and(a) {
                return new dP({
                    type: "intersection",
                    left: this,
                    right: a
                })
            },
            transform(a) {
                return d2(this, new dT({
                    type: "transform",
                    transform: a
                }))
            },
            default (a) {
                return new dZ({
                    type: "default",
                    innerType: this,
                    get defaultValue() {
                        return "function" == typeof a ? a() : R(a)
                    }
                })
            },
            prefault(a) {
                return new d$({
                    type: "prefault",
                    innerType: this,
                    get defaultValue() {
                        return "function" == typeof a ? a() : R(a)
                    }
                })
            },
            catch (a) {
                let b;
                return new d0({
                    type: "catch",
                    innerType: this,
                    catchValue: "function" == typeof a ? a : ((b = () => a)["~constantCatch"] = !0, b)
                })
            },
            pipe(a) {
                return d2(this, a)
            },
            readonly() {
                return new d3({
                    type: "readonly",
                    innerType: this
                })
            },
            describe(a) {
                let b = this.clone();
                return cv.add(b, {
                    description: a
                }), b
            },
            meta() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                if (0 === b.length) return cv.get(this);
                let d = this.clone();
                return cv.add(d, b[0]), d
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
                return aj(this, "~standard", {
                    ...bj(this),
                    jsonSchema: {
                        input: cL(this, "input"),
                        output: cL(this, "output")
                    }
                }, !1)
            },
            set "~standard"(a) {
                aj(this, "~standard", a)
            },
            parse: function a(b, c) {
                return c7(this, b, c, {
                    callee: a
                })
            },
            parseAsync: async function a(b, c) {
                return await c8(this, b, c, {
                    callee: a
                })
            },
            safeParse(a, b) {
                return c9(this, a, b)
            },
            async safeParseAsync(a, b) {
                return da(this, a, b)
            },
            get spa() {
                return null === this || void 0 === this ? void 0 : this.safeParseAsync
            },
            set spa(a) {
                aj(this, "spa", a)
            },
            validate(a, b) {
                let c = this._zod.bag.validator;
                if (void 0 !== c) {
                    if (c(a) !== aE) return !0;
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
                    if (f ? (e[aF] = !0, d = f({
                            value: b,
                            issues: []
                        }, e)) : d = a._zod.run({
                            value: b,
                            issues: []
                        }, e), d instanceof Promise) throw new aq;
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
                return db(this, b, c, {
                    callee: a
                })
            },
            decode: function a(b, c) {
                return dc(this, b, c, {
                    callee: a
                })
            },
            encodeAsync: async function a(b, c) {
                return await dd(this, b, c, {
                    callee: a
                })
            },
            decodeAsync: async function a(b, c) {
                return await de(this, b, c, {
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
                }, aB(c6)(this, a, c)
            },
            safeDecode(a, b) {
                return aB(c6)(this, a, b)
            },
            async safeEncodeAsync(a, b) {
                return (async (a, b, c) => {
                    let d = c ? {
                        ...c,
                        direction: "backward"
                    } : {
                        direction: "backward"
                    };
                    return aD(c6)(a, b, d)
                })(this, a, b)
            },
            async safeDecodeAsync(a, b) {
                return (async (a, b, c) => aD(c6)(a, b, c))(this, a, b)
            },
            toJSONSchema(a) {
                return (function(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    return c => {
                        let d = cB({
                            ...c,
                            processors: b
                        });
                        return cD(a, d), cF(d, a), cK(d, a)
                    }
                })(this, {})(a)
            },
            get description() {
                var a;
                return null == (a = cv.get(this)) ? void 0 : a.description
            },
            get _def() {
                return this._zod.def
            }
        }),
        dh = ap("_ZodString", (a, b) => {
            bk.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c) => {
                var d;
                c.type = "string";
                let {
                    minimum: e,
                    maximum: f,
                    format: g,
                    patterns: h,
                    contentEncoding: i,
                    laxFormat: j
                } = cX(a);
                if ("number" == typeof e && (c.minLength = e), "number" == typeof f && (c.maxLength = f), g && (c.format = null != (d = cY[g]) ? d : g, "" === c.format && delete c.format, ("time" === g || j) && delete c.format), i && (c.contentEncoding = i), h && h.size > 0) {
                    let a = [...h].map(c$);
                    1 === a.length ? c.pattern = a[0].source : a.length > 1 && (c.allOf = [...a.map(a => ({
                        ..."draft-07" === b.target || "draft-04" === b.target || "openapi-3.0" === b.target ? {
                            type: "string"
                        } : {},
                        pattern: a.source
                    }))])
                }
            })(a, b, c)
        }, function(a, b) {
            for (let c in a) {
                let d = a[c];
                Object.defineProperty(b, c, {
                    configurable: !0,
                    enumerable: !0,
                    get() {
                        return aj(this, c, d(this))
                    },
                    set(a) {
                        aj(this, c, a)
                    }
                })
            }
            return b
        }({
            format: a => {
                var b;
                return null != (b = cX(a).format) ? b : null
            },
            minLength: a => {
                var b;
                return null != (b = cX(a).minimum) ? b : null
            },
            maxLength: a => {
                var b;
                return null != (b = cX(a).maximum) ? b : null
            }
        }, {
            regex() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a, b) {
                    return new a8({
                        check: "string_format",
                        format: "regex",
                        ...V(b),
                        pattern: a
                    })
                }(...b))
            },
            includes() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a, b) {
                    return new bb({
                        check: "string_format",
                        format: "includes",
                        ...V(b),
                        includes: a
                    })
                }(...b))
            },
            startsWith() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a, b) {
                    return new bc({
                        check: "string_format",
                        format: "starts_with",
                        ...V(b),
                        prefix: a
                    })
                }(...b))
            },
            endsWith() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a, b) {
                    return new bd({
                        check: "string_format",
                        format: "ends_with",
                        ...V(b),
                        suffix: a
                    })
                }(...b))
            },
            min() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(cx(...b))
            },
            max() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(cw(...b))
            },
            length() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(cy(...b))
            },
            nonempty() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(cx(1, ...b))
            },
            lowercase(a) {
                return this.check(new a9({
                    check: "string_format",
                    format: "lowercase",
                    ...V(a)
                }))
            },
            uppercase(a) {
                return this.check(new ba({
                    check: "string_format",
                    format: "uppercase",
                    ...V(a)
                }))
            },
            trim() {
                return this.check(cz(a => a.trim()))
            },
            normalize() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return this.check(function(a) {
                    return cz(b => b.normalize(a))
                }(...b))
            },
            toLowerCase() {
                return this.check(cz(a => a.toLowerCase()))
            },
            toUpperCase() {
                return this.check(cz(a => a.toUpperCase()))
            },
            slugify() {
                return this.check(cz(a => a.toLowerCase().trim().replace(/[^\w\s-]/g, "").replace(/[\s_-]+/g, "-").replace(/^-+|-+$/g, "")))
            }
        })),
        di = ap("ZodString", (a, b) => {
            bk.init(a, b), dh.init(a, b)
        }, {
            email(a) {
                return this.check(new dq({
                    type: "string",
                    format: "email",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            url(a) {
                return this.check(new dt({
                    type: "string",
                    format: "url",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            jwt(a) {
                return this.check(new dI({
                    type: "string",
                    format: "jwt",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            emoji(a) {
                return this.check(new du({
                    type: "string",
                    format: "emoji",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            guid(a) {
                return this.check(new dr({
                    type: "string",
                    format: "guid",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            uuid(a) {
                return this.check(new ds({
                    type: "string",
                    format: "uuid",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            uuidv4(a) {
                return this.check(new ds({
                    type: "string",
                    format: "uuid",
                    check: "string_format",
                    abort: !1,
                    version: "v4",
                    ...V(a)
                }))
            },
            uuidv6(a) {
                return this.check(new ds({
                    type: "string",
                    format: "uuid",
                    check: "string_format",
                    abort: !1,
                    version: "v6",
                    ...V(a)
                }))
            },
            uuidv7(a) {
                return this.check(new ds({
                    type: "string",
                    format: "uuid",
                    check: "string_format",
                    abort: !1,
                    version: "v7",
                    ...V(a)
                }))
            },
            nanoid(a) {
                return this.check(new dv({
                    type: "string",
                    format: "nanoid",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            cuid(a) {
                return this.check(new dw({
                    type: "string",
                    format: "cuid",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            cuid2(a) {
                return this.check(new dx({
                    type: "string",
                    format: "cuid2",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            ulid(a) {
                return this.check(new dy({
                    type: "string",
                    format: "ulid",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            base64(a) {
                return this.check(new dF({
                    type: "string",
                    format: "base64",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            base64url(a) {
                return this.check(new dG({
                    type: "string",
                    format: "base64url",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            xid(a) {
                return this.check(new dz({
                    type: "string",
                    format: "xid",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            ksuid(a) {
                return this.check(new dA({
                    type: "string",
                    format: "ksuid",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            ipv4(a) {
                return this.check(new dB({
                    type: "string",
                    format: "ipv4",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            ipv6(a) {
                return this.check(new dC({
                    type: "string",
                    format: "ipv6",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            cidrv4(a) {
                return this.check(new dD({
                    type: "string",
                    format: "cidrv4",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            cidrv6(a) {
                return this.check(new dE({
                    type: "string",
                    format: "cidrv6",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            e164(a) {
                return this.check(new dH({
                    type: "string",
                    format: "e164",
                    check: "string_format",
                    abort: !1,
                    ...V(a)
                }))
            },
            datetime(a) {
                return this.check(new dl({
                    type: "string",
                    format: "datetime",
                    check: "string_format",
                    offset: !1,
                    local: !1,
                    precision: null,
                    ...V(a)
                }))
            },
            date(a) {
                return this.check(new dm({
                    type: "string",
                    format: "date",
                    check: "string_format",
                    ...V(a)
                }))
            },
            time(a) {
                return this.check(new dn({
                    type: "string",
                    format: "time",
                    check: "string_format",
                    precision: null,
                    ...V(a)
                }))
            },
            duration(a) {
                return this.check(new dp({
                    type: "string",
                    format: "duration",
                    check: "string_format",
                    ...V(a)
                }))
            }
        });

    function dj(a) {
        var b;
        return new di(((b = {
            type: "string",
            ...V(a)
        }).checks && (b.checks = [...b.checks]), b))
    }
    let dk = ap("ZodStringFormat", (a, b) => {
            bl.init(a, b), dh.init(a, b)
        }),
        dl = ap("ZodISODateTime", (a, b) => {
            bA.init(a, b), dk.init(a, b)
        }),
        dm = ap("ZodISODate", (a, b) => {
            bB.init(a, b), dk.init(a, b)
        }),
        dn = ap("ZodISOTime", (a, b) => {
            bC.init(a, b), dk.init(a, b)
        }),
        dp = ap("ZodISODuration", (a, b) => {
            bD.init(a, b), dk.init(a, b)
        }),
        dq = ap("ZodEmail", (a, b) => {
            bo.init(a, b), dk.init(a, b)
        }),
        dr = ap("ZodGUID", (a, b) => {
            bm.init(a, b), dk.init(a, b)
        }),
        ds = ap("ZodUUID", (a, b) => {
            bn.init(a, b), dk.init(a, b)
        }),
        dt = ap("ZodURL", (a, b) => {
            bs.init(a, b), dk.init(a, b)
        }),
        du = ap("ZodEmoji", (a, b) => {
            bt.init(a, b), dk.init(a, b)
        }),
        dv = ap("ZodNanoID", (a, b) => {
            bu.init(a, b), dk.init(a, b)
        }),
        dw = ap("ZodCUID", (a, b) => {
            bv.init(a, b), dk.init(a, b)
        }),
        dx = ap("ZodCUID2", (a, b) => {
            bw.init(a, b), dk.init(a, b)
        }),
        dy = ap("ZodULID", (a, b) => {
            bx.init(a, b), dk.init(a, b)
        }),
        dz = ap("ZodXID", (a, b) => {
            by.init(a, b), dk.init(a, b)
        }),
        dA = ap("ZodKSUID", (a, b) => {
            bz.init(a, b), dk.init(a, b)
        }),
        dB = ap("ZodIPv4", (a, b) => {
            bE.init(a, b), dk.init(a, b)
        }),
        dC = ap("ZodIPv6", (a, b) => {
            bH.init(a, b), dk.init(a, b)
        }),
        dD = ap("ZodCIDRv4", (a, b) => {
            bI.init(a, b), dk.init(a, b)
        }),
        dE = ap("ZodCIDRv6", (a, b) => {
            bJ.init(a, b), dk.init(a, b)
        }),
        dF = ap("ZodBase64", (a, b) => {
            bM.init(a, b), dk.init(a, b)
        }),
        dG = ap("ZodBase64URL", (a, b) => {
            bO.init(a, b), dk.init(a, b)
        }),
        dH = ap("ZodE164", (a, b) => {
            bP.init(a, b), dk.init(a, b)
        }),
        dI = ap("ZodJWT", (a, b) => {
            bQ.init(a, b), dk.init(a, b)
        }),
        dJ = ap("ZodUnknown", (a, b) => {
            bR.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (a, b, c) => void 0
        });

    function dK() {
        return new dJ({
            type: "unknown"
        })
    }
    let dL = ap("ZodNever", (a, b) => {
            bS.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (a, b, c) => {
                b.not = {}
            }
        }),
        dM = ap("ZodArray", (a, b) => {
            df(), bU.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let e = a._zod.def,
                    {
                        minimum: f,
                        maximum: g
                    } = cX(a);
                "number" == typeof f && (c.minItems = f), "number" == typeof g && (c.maxItems = g), c.type = "array", c.items = cD(e.element, b, {
                    ...d,
                    path: [...d.path, "items"]
                })
            })(a, b, c, d), a.element = b.element
        }, {
            min(a, b) {
                return this.check(cx(a, b))
            },
            nonempty(a) {
                return this.check(cx(1, a))
            },
            max(a, b) {
                return this.check(cw(a, b))
            },
            length(a, b) {
                return this.check(cy(a, b))
            },
            unwrap() {
                return this.element
            }
        }),
        dN = ap("ZodObject", (a, b) => {
            var c;
            let d, e;
            df(), b$.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                var e;
                let f = a._zod.def,
                    g = f.shape;
                if (Object.getOwnPropertySymbols(g).length && cC(a, b, c, d, "Symbol keys cannot be represented in JSON Schema")) return;
                for (let a in c.type = "object", c.properties = {}, g) G(c.properties, a, cD(g[a], b, {
                    ...d,
                    path: [...d.path, "properties", a]
                }));
                let h = [];
                for (let a of Object.keys(g)) {
                    let c = f.shape[a];
                    ("input" === b.io ? void 0 === c_(c) : void 0 === c._zod.optout) && h.push(a)
                }
                h.length > 0 && (c.required = h), (null == (e = f.catchall) ? void 0 : e._zod.def.type) === "never" ? c.additionalProperties = !1 : f.catchall ? f.catchall && (c.additionalProperties = cD(f.catchall, b, {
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
                return new dS({
                    type: "enum",
                    entries: Array.isArray(a = Object.keys(this._zod.def.shape)) ? Object.fromEntries(a.map(a => [a, a])) : a,
                    ...V(void 0)
                })
            },
            catchall(a) {
                return this.clone(M(this._zod.def, {
                    catchall: a
                }))
            },
            passthrough() {
                return this.clone(M(this._zod.def, {
                    catchall: dK()
                }))
            },
            loose() {
                return this.clone(M(this._zod.def, {
                    catchall: dK()
                }))
            },
            strict() {
                return this.clone(M(this._zod.def, {
                    catchall: new dL({
                        type: "never",
                        ...V(void 0)
                    })
                }))
            },
            strip() {
                return this.clone(M(this._zod.def, {
                    catchall: void 0
                }))
            },
            extend(a) {
                if (!Q(a)) throw Error("Invalid input to extend: expected a plain object");
                let b = this._zod.def.checks;
                if (b && b.length > 0) {
                    let b = I(this);
                    for (let c of Reflect.ownKeys(a))
                        if (void 0 !== Object.getOwnPropertyDescriptor(b, c)) throw Error("Cannot overwrite keys on object schemas containing refinements. Use `.safeExtend()` instead.")
                }
                return U(this, M(this._zod.def, {
                    shape: $(this, a)
                }))
            },
            safeExtend(a) {
                if (!Q(a)) throw Error("Invalid input to safeExtend: expected a plain object");
                return U(this, M(this._zod.def, {
                    shape: $(this, a)
                }))
            },
            merge(a) {
                var b, c, d;
                if (!(null == a || null == (c = a._zod) ? void 0 : c.def)) throw Error("Invalid input to merge: expected an object schema. To merge a plain shape, use `.extend()`.");
                if (null == (d = this._zod.def.checks) ? void 0 : d.length) throw Error(".merge() cannot be used on object schemas containing refinements. Use .safeExtend() instead.");
                let e = {};
                return L(e, this, Reflect.ownKeys(I(this))), L(e, a, Reflect.ownKeys(I(a))), U(this, M(this._zod.def, {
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
                    return L(e, a, Z(a, b)), U(a, M(c, {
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
                    let e = new Set(Z(a, b)),
                        f = {};
                    return L(f, a, Reflect.ownKeys(I(a)).filter(a => !e.has(a))), U(a, M(c, {
                        shape: f,
                        checks: []
                    }))
                }(this, a)
            },
            partial() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return _(dU, this, b[0])
            },
            exactPartial() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return _(dW, this, b[0], "exactPartial")
            },
            required() {
                let a, b;
                for (var c, d = arguments.length, e = Array(d), f = 0; f < d; f++) e[f] = arguments[f];
                return a = (c = e[0]) ? new Set(Z(this, c)) : void 0, L(b = {}, this, Reflect.ownKeys(I(this)), (b, c) => a && !a.has(c) ? b : new d_({
                    type: "nonoptional",
                    innerType: b
                })), U(this, M(this._zod.def, {
                    shape: b
                }))
            }
        }),
        dO = ap("ZodUnion", (a, b) => {
            b0.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f, g;
                f = !1 === (e = a._zod.def).inclusive, g = e.options.map((a, c) => cD(a, b, {
                    ...d,
                    path: [...d.path, f ? "oneOf" : "anyOf", c]
                })), f ? c.oneOf = g : c.anyOf = g
            }, a.options = b.options
        }),
        dP = ap("ZodIntersection", (a, b) => {
            b1.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f, g, h, i;
                f = cD((e = a._zod.def).left, b, {
                    ...d,
                    path: [...d.path, "allOf", 0]
                }), g = cD(e.right, b, {
                    ...d,
                    path: [...d.path, "allOf", 1]
                }), c.allOf = i = [...(h = a => "allOf" in a && 1 === Object.keys(a).length)(f) ? f.allOf : [f], ...h(g) ? g.allOf : [g]], b.intersections.push(i)
            }
        }),
        dQ = ap("ZodRecord", (a, b) => {
            df(), b3.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let e = a._zod.def;
                c.type = "object";
                let f = e.keyType,
                    g = cX(f).patterns;
                if ("loose" === e.mode && g && g.size > 0) {
                    let a = cD(e.valueType, b, {
                        ...d,
                        path: [...d.path, "patternProperties", "*"]
                    });
                    for (let b of (c.patternProperties = {}, g)) G(c.patternProperties, c$(b).source, a)
                } else {
                    if ("draft-07" === b.target || "draft-2020-12" === b.target) {
                        c.propertyNames = cD(e.keyType, b, {
                            ...d,
                            path: [...d.path, "propertyNames"]
                        });
                        let f = c0.get(b);
                        f || (f = [], c0.set(b, f), b.deferred.push(() => (function(a) {
                            var b, c, d;
                            let e = new Map;
                            for (let b of a.seen.values()) b.def && !e.has(b.schema) && e.set(b.schema, b);
                            let f = new Map;
                            for (let g of null != (b = c0.get(a)) ? b : []) {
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
                                    return q.enum ? q.enum = q.enum.map(a => "number" == typeof a ? String(a) : a) : "number" == typeof q.const && (q.const = String(q.const)), h && (q.type = "string", i || (q.pattern = (g.includes("number") ? a_ : a$).source)), q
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
                    c.additionalProperties = cD(e.valueType, b, {
                        ...d,
                        path: [...d.path, "additionalProperties"]
                    })
                }
                let h = f._zod.values,
                    i = "input" === b.io && void 0 !== c_(e.valueType);
                if (h && !e.partial && !i) {
                    let a = [...h].filter(a => "string" == typeof a || "number" == typeof a);
                    a.length > 0 && (c.required = a.map(String))
                }
            })(a, b, c, d), a.keyType = b.keyType, a.valueType = b.valueType
        });

    function dR(a, b, c) {
        return new dQ(b && b._zod ? {
            type: "record",
            keyType: a,
            valueType: b,
            ...V(c)
        } : {
            type: "record",
            keyType: dj(),
            valueType: a,
            ...V(b)
        })
    }
    let dS = ap("ZodEnum", (a, b) => {
            b4.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b) => {
                let c = B(a._zod.def.entries);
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
                return new dS({
                    ...b,
                    checks: [],
                    ...V(d),
                    entries: e
                })
            }, a.exclude = (a, d) => {
                let e = {
                    ...b.entries
                };
                for (let b of a)
                    if (c.has(b)) delete e[b];
                    else throw Error("Key ".concat(b, " not found in enum"));
                return new dS({
                    ...b,
                    checks: [],
                    ...V(d),
                    entries: e
                })
            }
        }),
        dT = ap("ZodTransform", (a, b) => {
            df(), b5.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                cC(a, b, c, d, "Transforms cannot be represented in JSON Schema")
            }, a._zod.parse = (c, d) => {
                if ("backward" === d.direction) throw new ar(a.constructor.name);
                c.addIssue = d => {
                    "string" == typeof d ? c.issues.push(ai(d, c.value, b)) : (d.fatal && (d.continue = !1), null != d.code || (d.code = "custom"), "input" in d || (d.input = c.value), null != d.inst || (d.inst = a), c.issues.push(ai(d)))
                };
                let e = b.transform(c.value, c);
                return e instanceof Promise ? e.then(a => (c.value = a, c)) : (c.value = e, c)
            }
        }),
        dU = ap("ZodOptional", (a, b) => {
            b7.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => c3(a, b, c, d), a.unwrap = () => a._zod.def.innerType
        });

    function dV(a) {
        return new dU({
            type: "optional",
            innerType: a
        })
    }
    let dW = ap("ZodExactOptional", (a, b) => {
            b8.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => c3(a, b, c, d), a.unwrap = () => a._zod.def.innerType
        }),
        dX = ap("ZodNullable", (a, b) => {
            b9.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f, g;
                f = cD((e = a._zod.def).innerType, b, d), g = b.seen.get(a), "openapi-3.0" === b.target ? (g.ref = e.innerType, c.nullable = !0) : c.anyOf = [f, {
                    type: "null"
                }]
            }, a.unwrap = () => a._zod.def.innerType
        });

    function dY(a) {
        return new dX({
            type: "nullable",
            innerType: a
        })
    }
    let dZ = ap("ZodDefault", (a, b) => {
            ca.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f;
                cD((e = a._zod.def).innerType, b, d), b.seen.get(a).ref = e.innerType, (f = c2(e.defaultValue, a, b, c, d)) !== c1 && (c.default = f)
            }, a.unwrap = () => a._zod.def.innerType, a.removeDefault = a.unwrap
        }),
        d$ = ap("ZodPrefault", (a, b) => {
            cc.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let e = a._zod.def;
                if (cD(e.innerType, b, d), b.seen.get(a).ref = e.innerType, "input" !== b.io) return;
                let f = c2(e.defaultValue, a, b, c, d);
                f !== c1 && (c._prefault = f)
            })(a, b, c, d), a.unwrap = () => a._zod.def.innerType
        }),
        d_ = ap("ZodNonOptional", (a, b) => {
            cd.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e;
                cD((e = a._zod.def).innerType, b, d), b.seen.get(a).ref = e.innerType
            }, a.unwrap = () => a._zod.def.innerType
        }),
        d0 = ap("ZodCatch", (a, b) => {
            cg.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => ((a, b, c, d) => {
                let e, f = a._zod.def;
                cD(f.innerType, b, d), b.seen.get(a).ref = f.innerType;
                try {
                    e = f.catchValue(void 0)
                } catch (e) {
                    cC(a, b, c, d, "Dynamic catch values are not supported in JSON Schema");
                    return
                }
                c.default = e
            })(a, b, c, d), a.unwrap = () => a._zod.def.innerType, a.removeCatch = a.unwrap
        }),
        d1 = ap("ZodPipe", (a, b) => {
            ch.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e, f, g;
                f = (e = a._zod.def).in._zod.traits.has("$ZodTransform"), cD(g = "input" === b.io ? f ? e.out : e.in : e.out, b, d), b.seen.get(a).ref = g
            }, a.in = b.in, a.out = b.out
        });

    function d2(a, b) {
        return new d1({
            type: "pipe",
            in: a,
            out: b
        })
    }
    let d3 = ap("ZodReadonly", (a, b) => {
            cj.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                let e;
                cD((e = a._zod.def).innerType, b, d), b.seen.get(a).ref = e.innerType, c.readOnly = !0
            }, a.unwrap = () => a._zod.def.innerType
        }),
        d4 = ap("ZodCustom", (a, b) => {
            cl.init(a, b), dg.init(a, b), a._zod.processJSONSchema = (b, c, d) => {
                cC(a, b, c, d, "Custom types cannot be represented in JSON Schema")
            }
        }),
        d5 = {
            [t.English]: u.English,
            [t.Spanish]: u.Spanish,
            [t.French]: u.French,
            [t.German]: u.German,
            [t.Italian]: u.Italian,
            [t.BrazilPortuguese]: u.BrazilPortuguese,
            [t.Korean]: u.Korean,
            [t.SimplifiedChinese]: u.SimplifiedChinese,
            [t.SimplifiedChineseJV]: u.SimplifiedChineseJV,
            [t.TraditionalChinese]: u.TraditionalChinese,
            [t.Japanese]: u.Japanese,
            [t.Russian]: u.Russian,
            [t.Indonesian]: u.Indonesian,
            [t.Polish]: u.Polish,
            [t.Vietnamese]: u.Vietnamese,
            [t.Turkish]: u.Turkish,
            [t.Arabic]: u.Arabic,
            [t.Thai]: u.Thai,
            [t.Hindi]: u.Hindi,
            [t.Dutch]: u.Dutch
        },
        d6 = (u.English, t.English, u.Spanish, t.Spanish, u.French, t.French, u.German, t.German, u.Italian, t.Italian, u.BrazilPortuguese, t.BrazilPortuguese, u.Korean, t.Korean, u.SimplifiedChinese, t.SimplifiedChinese, u.SimplifiedChineseJV, t.SimplifiedChineseJV, u.TraditionalChinese, t.TraditionalChinese, u.Japanese, t.Japanese, u.Russian, t.Russian, u.Indonesian, t.Indonesian, u.Polish, t.Polish, u.Vietnamese, t.Vietnamese, u.Turkish, t.Turkish, u.Arabic, t.Arabic, u.Thai, t.Thai, u.Hindi, t.Hindi, u.Dutch, t.Dutch, {
            [t.English]: v.English,
            [t.Spanish]: v.Spanish,
            [t.French]: v.French,
            [t.German]: v.German,
            [t.Italian]: v.Italian,
            [t.BrazilPortuguese]: v.BrazilPortuguese,
            [t.Korean]: v.Korean,
            [t.SimplifiedChinese]: v.SimplifiedChinese,
            [t.SimplifiedChineseJV]: v.SimplifiedChineseJV,
            [t.TraditionalChinese]: v.TraditionalChinese,
            [t.Japanese]: v.Japanese,
            [t.Russian]: v.Russian,
            [t.Indonesian]: v.Indonesian,
            [t.Polish]: v.Polish,
            [t.Vietnamese]: v.Vietnamese,
            [t.Turkish]: v.Turkish,
            [t.Arabic]: v.Arabic,
            [t.Thai]: v.Thai,
            [t.Hindi]: v.Hindi,
            [t.Dutch]: v.Dutch
        }),
        d7 = (u.English, v.English, u.Spanish, v.Spanish, u.French, v.French, u.German, v.German, u.Italian, v.Italian, u.BrazilPortuguese, v.BrazilPortuguese, u.Korean, v.Korean, u.SimplifiedChinese, v.SimplifiedChinese, u.SimplifiedChineseJV, v.SimplifiedChineseJV, u.TraditionalChinese, v.TraditionalChinese, u.Japanese, v.Japanese, u.Russian, v.Russian, u.Indonesian, v.Indonesian, u.Polish, v.Polish, u.Vietnamese, v.Vietnamese, u.Turkish, v.Turkish, u.Arabic, v.Arabic, u.Thai, v.Thai, u.Hindi, v.Hindi, u.Dutch, v.Dutch, /^(\w+)_(\w+)$/),
        d8 = /^(\w+)-(\w+)$/,
        d9 = dR(dj(), new dN({
            type: "object",
            shape: (l = {
                localizedString: dj()
            }, l),
            ...V(void 0)
        }).nullable().catch(null)),
        ea = dR(dj(), dj().nullable().catch(null)),
        eb = /{(.+?)}/,
        ec = /{(.+?)}/g,
        ed = /({.+?})/g;

    function ee(a) {
        return (0, s.createElement)(s.Fragment, null, ...a.map(a => "string" == typeof a || "number" == typeof a ? (0, s.createElement)("span", {
            style: {
                display: "contents"
            }
        }, a) : a))
    }
    let ef = a => void 0 !== a ? Object.entries(a).reduce((a, b) => {
        let [c, d] = b;
        return "string" == typeof d ? Object.assign(a.stringArgs, {
            [c]: d
        }) : Object.assign(a.htmlArgs, {
            [c]: d
        }), a
    }, {
        stringArgs: {},
        htmlArgs: {}
    }) : {};

    function eg(a, b) {
        return void 0 === b || 0 === Object.keys(b).length ? a : a.replaceAll(ec, (a, c) => {
            var d;
            return null != (d = b[c]) ? d : "{".concat(c, "}")
        })
    }

    function eh(a, b, c, d, e, f) {
        let g, h = a.split(ed);
        if (1 === h.length) return a;
        if (h = h.filter(a => !!a), void 0 !== f && 0 !== Object.keys(f).length) {
            let a = h.reduce((a, b, c) => {
                if ("string" != typeof b) return a;
                let d = eb.exec(b);
                if (d) {
                    let b = d[1];
                    if (Object.hasOwn(f, b)) {
                        let d = a[b];
                        if (!d) return Object.assign(a, {
                            [b]: [c]
                        });
                        d.push(c)
                    }
                }
                return a
            }, {});
            Object.entries(f).forEach(b => {
                let [c, d] = b;
                if (Object.hasOwn(a, c))
                    for (let b of a[c]) h[b] = d
            })
        }
        if (!Array.isArray(e) || 0 === e.length) return ee(h);
        let i = e.reduce((a, b) => {
                let {
                    opening: c,
                    closing: d,
                    content: e
                } = b;
                return Object.assign(a, {
                    ["{".concat(c, "}")]: {
                        match: "{".concat(d, "}"),
                        content: e
                    }
                })
            }, {}),
            j = [],
            k = [],
            l = [];
        for (; g = h.shift();)
            if ("string" == typeof g && eb.test(g))
                if (Object.hasOwn(i, g)) k.push(g), l.push(g);
                else {
                    let a = k.pop();
                    if (void 0 !== a) {
                        let {
                            match: e,
                            content: f
                        } = i[a];
                        if (g === e) {
                            let e, g = [];
                            for (; e = l.pop();)
                                if (e !== a) g.unshift(e);
                                else {
                                    let a = f(ee(g));
                                    0 === l.length ? j.push(a) : l.push(a);
                                    break
                                } if (void 0 === e) {
                                console.warn("[From context - ".concat(c, "] Unexpected condition encountered inside translateHTML for key ").concat(b, " of locale ").concat(d, "!"));
                                break
                            }
                        } else {
                            console.warn("[From context - ".concat(c, "] Unmatched closing tag ").concat(g, " encountered inside translateHTML for key ").concat(b, " of locale ").concat(d, "!"));
                            break
                        }
                    } else {
                        console.warn("[From context - ".concat(c, "] Unexpected condition encountered inside translateHTML for key ").concat(b, " of locale ").concat(d, "!"));
                        break
                    }
                }
        else 0 === l.length ? j.push(g) : l.push(g);
        return ee(j)
    }

    function ei() {
        let a = (0, s.useContext)(w),
            {
                key: b = "Unknown",
                resources: c,
                ready: d
            } = (0, s.useContext)(y),
            e = (0, s.useCallback)((d, e) => {
                if (void 0 === a) return console.warn("Localization context is missing, useTranslation cannot work outside of the LocalizationProvider"), "";
                let {
                    localeInfo: f
                } = a;
                if (null !== c) {
                    let a;
                    for (let b of Object.values(c)) Object.hasOwn(b, d) && (a = b[d]);
                    if (void 0 !== a) {
                        if (null != a) return eg(a, e);
                        console.warn("[From context - ".concat(b, "] The translation of key '").concat(d, "' for locale '").concat(f.locale, "' does not exist!"))
                    } else console.warn("[From context - ".concat(b, "] The translation key '").concat(d, "' doesn't exist for locale '").concat(f.locale, "'!"))
                }
                return ""
            }, [a, b, c]),
            f = (0, s.useCallback)((d, e, f) => {
                if (void 0 === a) return console.warn("Localization context is missing, useTranslation cannot work outside of the LocalizationProvider"), "";
                let {
                    localeInfo: g
                } = a;
                if (null !== c) {
                    let a = c[d];
                    if (void 0 !== a && Object.hasOwn(a, e)) {
                        let c = a[e];
                        if (null != c) return eg(c, f);
                        console.warn("[From context - ".concat(b, "] The translation of key '").concat(d, "::").concat(e, "' for locale '").concat(g.locale, "' does not exist!"))
                    } else console.warn("[From context - ".concat(b, "] The translation key '").concat(d, "::").concat(e, "' doesn't exist for locale '").concat(g.locale, "'!"))
                }
                return ""
            }, [a, b, c]),
            g = (0, s.useCallback)((c, d, f) => {
                if (void 0 === a) return console.warn("Localization context is missing, useTranslation cannot work outside of the LocalizationProvider"), "";
                let {
                    localeInfo: g
                } = a;
                if (void 0 === d && void 0 === f) return e(c);
                let {
                    stringArgs: h,
                    htmlArgs: i
                } = ef(f), j = e(c, h);
                return j ? eh(j, c, b, g.locale, d, i) : j
            }, [a, b, e]),
            h = (0, s.useCallback)((c, d, e, g) => {
                if (void 0 === a) return console.warn("Localization context is missing, useTranslation cannot work outside of the LocalizationProvider"), "";
                let {
                    localeInfo: h
                } = a;
                if (void 0 === e && void 0 === g) return f(c, d);
                let {
                    stringArgs: i,
                    htmlArgs: j
                } = ef(g), k = f(c, d, i);
                return k ? eh(k, d, b, h.locale, e, j) : k
            }, [a, b, f]);
        return (0, s.useMemo)(() => ({
            ready: d,
            translate: e,
            translateWithNamespace: f,
            translateHTML: g,
            translateWithNamespaceHTML: h
        }), [d, e, f, g, h])
    }
    let ej = a => {
        let {
            namespace: b,
            translationKey: c,
            args: d,
            fallback: e = null
        } = a, {
            translateWithNamespace: f,
            ready: g
        } = ei(), h = (g ? f(b, c, d) : "") || e;
        return "string" == typeof h || "number" == typeof h || "bigint" == typeof h ? "" === h ? null : s.default.createElement("span", null, h) : h
    };
    a.s(["A", 0, ei, "I", 0, function(a) {
        let {
            ready: b,
            translateWithNamespace: c,
            translateWithNamespaceHTML: d
        } = ei(), e = (0, s.useCallback)((b, d) => c(a, b, d), [a, c]), f = (0, s.useCallback)((b, c, e) => d(a, b, c, e), [a, d]);
        return (0, s.useMemo)(() => ({
            ready: b,
            translate: e,
            translateHTML: f
        }), [b, e, f])
    }, "K", 0, function(a, b) {
        var c, d;
        let e = null != (c = null != (d = a.displayName) ? d : a.name) ? c : "Component",
            f = c => {
                let d = (0, s.useContext)(w),
                    {
                        provider: f
                    } = (0, s.useContext)(x),
                    [g, h] = (0, s.useState)(() => {
                        let a = null;
                        if ((null == d ? void 0 : d.ready) && null !== f) {
                            let {
                                localeInfo: {
                                    locale: c
                                }
                            } = d, e = f.getTranslationResources(b, c);
                            null !== e && (a = z(e, b))
                        } else void 0 === d && console.warn("Localization context is missing, withTranslation cannot work outside of the LocalizationProvider"), null === f && console.warn("TranslationResourceProvider context is missing, withTranslation cannot work outside of the TranslationResourceProvider");
                        return a
                    }),
                    i = (0, s.useMemo)(() => ({
                        key: e,
                        resources: g,
                        ready: null !== g
                    }), [g]);
                return (0, s.useEffect)(() => {
                    if ((null == d ? void 0 : d.ready) && null !== f) {
                        let {
                            localeInfo: {
                                locale: a
                            }
                        } = d;
                        f.loadTranslationResources(b, a).then(a => {
                            h(z(a, b))
                        })
                    }
                }, [d, f]), s.default.createElement(y.Provider, {
                    value: i
                }, s.default.createElement(a, c))
            };
        return f.displayName = "WithTranslation(".concat(e, ")"), f
    }, "N", 0, a => {
        let {
            provider: b,
            children: c
        } = a, [d, e] = (0, s.useState)(!1), [f, g] = (0, s.useState)(b.defaultLocaleInfo), h = (0, s.useMemo)(() => ({
            ready: d,
            localeInfo: f,
            setLocaleInfo: g
        }), [d, f]), i = (0, s.useMemo)(() => ({
            provider: b
        }), [b]);
        return (0, s.useEffect)(() => {
            !async function() {
                try {
                    let {
                        locale: a,
                        nativeName: c
                    } = await b.loadRuntimeLocaleInfo();
                    g({
                        locale: a,
                        nativeName: c
                    })
                } catch (a) {
                    console.warn("Failed to load runtime locale info, fallback to default locale info")
                } finally {
                    e(!0)
                }
            }()
        }, [b]), s.default.createElement(w.Provider, {
            value: h
        }, s.default.createElement(x.Provider, {
            value: i
        }, c))
    }, "O", 0, v, "a", 0, a => a.replace(d7, (a, b, c) => "".concat(b.toLowerCase(), "-").concat(c.toUpperCase())), "c", 0, function(a) {
        let {
            namespace: b,
            translationKey: c,
            args: d,
            fallback: e
        } = a, {
            provider: f
        } = (0, s.useContext)(x), g = (0, s.useContext)(w), [h, i] = (0, s.useState)(null);
        (0, s.useEffect)(() => {
            if (null === f || !(null == g ? void 0 : g.ready)) return;
            let {
                localeInfo: {
                    locale: a
                }
            } = g;
            f.loadTranslationResources([b], a).then(a => {
                i(z(a, [b]))
            })
        }, [g, f, b]);
        let j = (0, s.useMemo)(() => ({
            key: "Translate-".concat(b),
            resources: h,
            ready: null !== h
        }), [b, h]);
        return null === f ? s.default.createElement(ej, {
            namespace: b,
            translationKey: c,
            args: d,
            fallback: e
        }) : s.default.createElement(y.Provider, {
            value: j
        }, s.default.createElement(ej, {
            namespace: b,
            translationKey: c,
            args: d,
            fallback: e
        }))
    }, "d", 0, class extends A {
        loadRuntimeLocaleInfo() {
            var a, b;
            return null != (a = null == (b = this.runtimeLocaleInfoLoader) ? void 0 : b.call(this)) ? a : Promise.resolve(this.defaultLocaleInfo)
        }
        async fetchTranslationResource(a, b) {
            let c = b.replace(d8, (a, b, c) => "".concat(b.toLowerCase(), "_").concat(c.toLowerCase())),
                d = "https://translations-cdn.".concat(this.cdnDomain, "/").concat(this.consumerId, "/latest/").concat(c, "/").concat(a, ".json"),
                e = Object.fromEntries(Object.entries(d9.parse(await fetch(d).then(a => a.json()))).map(a => {
                    var b;
                    let [c, d] = a;
                    return [c, null != (b = null == d ? void 0 : d.localizedString) ? b : null]
                }));
            if (!this.useLocalOverrides) return e;
            let f = await this.loadLocalOverrides(a, b);
            return {
                ...e,
                ...f
            }
        }
        async loadLocalOverrides(a, b) {
            try {
                let c = await fetch("".concat(this.localOverridesPath, "/").concat(b, "/").concat(a, ".json"));
                if (!c.ok) return {};
                return ea.parse(await c.json())
            } catch (a) {
                return {}
            }
        }
        constructor(a, {
            cdnDomain: b = "roblox.com",
            consumerId: c = 10,
            fallbackLocale: d,
            localOverridesPath: e = "/locales",
            useLocalOverrides: f = !1
        } = {}) {
            super(a, d), (0, r._)(this, "cdnDomain", void 0), (0, r._)(this, "consumerId", void 0), (0, r._)(this, "runtimeLocaleInfoLoader", void 0), (0, r._)(this, "localOverridesPath", void 0), (0, r._)(this, "useLocalOverrides", void 0), this.cdnDomain = b, this.consumerId = c, this.localOverridesPath = e, this.useLocalOverrides = f
        }
    }, "f", 0, a => d5[a], "t", 0, a => d6[a], "v", 0, t, "z", 0, function() {
        let a = (0, s.useContext)(w),
            b = (0, s.useMemo)(() => {
                if (void 0 !== a) {
                    let {
                        localeInfo: {
                            locale: b,
                            nativeName: c
                        },
                        setLocaleInfo: d
                    } = a;
                    return {
                        locale: b,
                        nativeName: c,
                        setLocaleInfo: d
                    }
                }
                return {
                    locale: null,
                    nativeName: null,
                    setLocaleInfo: a => {}
                }
            }, [a]);
        return void 0 === a && console.warn("Localization context is missing, useLocalization cannot work outside of the LocalizationProvider"), b
    }])
}]);

//# debugId=2c3ac02d-0d16-9183-ad66-5f05cde0745d
//# sourceMappingURL=2d_-zmv898mdb.js.map