;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "52b8125a-f434-ad3c-1b76-43e2bacdd2f1")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 913826, 913785, 462534, 232360, 155281, 862359, 644520, 880002, 879376, 223280, 575177, 620331, 702800, a => {
        let b, c;
        a.s(["BIGINT_FORMAT_RANGES", () => ae, "CONSTANT_CATCH", () => aQ, "Class", () => aH, "NUMBER_FORMAT_RANGES", () => ad, "aborted", () => ao, "allowsEval", () => S, "assert", () => r, "assertEqual", () => m, "assertIs", () => p, "assertNever", () => q, "assertNotEqual", () => n, "assignProp", () => D, "attachSchema", () => as, "base64ToUint8Array", () => aB, "base64urlToUint8Array", () => aD, "cached", () => w, "captureStackTrace", () => Q, "cleanEnum", () => aA, "cleanRegex", () => y, "clone", () => $, "cloneDef", () => K, "codePointLength", () => aw, "constantCatch", () => aR, "createTransparentProxy", () => aa, "defineLazy", () => B, "defineLazyInternal", () => aO, "derived", () => aL, "esc", () => O, "escapeRegex", () => Z, "explicitlyAborted", () => ap, "extend", () => ai, "finalizeIssue", () => at, "floatSafeRemainder", () => z, "getElementAtPath", () => L, "getEnumValues", () => s, "getLengthableOrigin", () => ax, "getParsedType", () => W, "getSizableOrigin", () => au, "hexToUint8Array", () => aF, "hide", () => aK, "installLazyProp", () => aP, "isObject", () => R, "isPlainObject", () => T, "issue", () => az, "joinValues", () => t, "jsonStringifyReplacer", () => u, "members", () => aI, "merge", () => al, "mergeDefs", () => J, "normalizeParams", () => _, "nullish", () => x, "numKeys", () => V, "objectClone", () => C, "omit", () => ah, "optionalKeys", () => ac, "own", () => aJ, "parsedType", () => ay, "partial", () => am, "pick", () => af, "prefixIssues", () => aq, "primitiveTypes", () => Y, "promiseAllObject", () => M, "propertyKeyTypes", () => X, "randomString", () => N, "rawShape", () => E, "required", () => an, "safeExtend", () => ak, "shallowClone", () => U, "slugify", () => P, "stringifyPrimitive", () => ab, "toZod", () => o, "uint8ArrayToBase64", () => aC, "uint8ArrayToBase64url", () => aE, "uint8ArrayToHex", () => aG, "unwrapMessage", () => ar], 462534), a.s(["$ZodAsyncError", () => i, "$ZodEncodeError", () => j, "$brand", () => h, "$constructor", () => g, "NEVER", () => d, "config", () => l, "globalConfig", () => k], 913785);
        let d = Object.freeze({
                status: "aborted"
            }),
            e = {
                value: void 0,
                enumerable: !1
            },
            f = "captureStackTrace" in Error ? Error : null;

        function g(a, b, c, d) {
            var g;

            function h(a) {
                this.def = a, this.constr = m, this.traits = new Set
            }
            h.prototype = {};
            let i = c && new WeakSet;

            function j(d, f) {
                if (d._zod) {
                    if (d._zod.traits.has(a)) return
                } else {
                    e.value = new h(f);
                    try {
                        Object.defineProperty(d, "_zod", e)
                    } finally {
                        e.value = void 0
                    }
                }
                if (d._zod.traits.add(a), b(d, f), i) {
                    let a = Object.getPrototypeOf(d),
                        b = d._zod.constr.prototype,
                        e = a;
                    for (; e && e !== b;) e = Object.getPrototypeOf(e);
                    let f = null != e ? e : a;
                    i.has(f) || (i.add(f), aI(f, c))
                }
                let g = m.prototype;
                for (let a in g) Object.prototype.hasOwnProperty.call(g, a) && (a in d || (d[a] = g[a].bind(d)))
            }
            let k = null != (g = null == d ? void 0 : d.Parent) ? g : Object;
            class l extends k {}

            function m(a) {
                var b;
                let c = (null == d ? void 0 : d.Parent) ? function(a) {
                    let b = f;
                    if (b) {
                        let c = b.stackTraceLimit;
                        if ("number" == typeof c) {
                            try {
                                b.stackTraceLimit = 0
                            } catch (b) {
                                return f = null, new a
                            }
                            try {
                                return new a
                            } finally {
                                b.stackTraceLimit = c
                            }
                        }
                    }
                    return new a
                }(l) : this;
                j(c, a);
                let e = c._zod.deferred;
                if (e) {
                    for (let a of e) a();
                    c._zod.deferred = void 0
                }
                let g = null == (b = globalThis.__zod_globalConfig) ? void 0 : b.postProcessor;
                return g && g(c), c
            }
            return Object.defineProperty(l, "name", {
                value: a
            }), Object.defineProperty(m, "init", {
                value: j
            }), Object.defineProperty(m, Symbol.hasInstance, {
                value: b => {
                    var c, e;
                    return null != d && !!d.Parent && b instanceof d.Parent || (null == b || null == (e = b._zod) || null == (c = e.traits) ? void 0 : c.has(a))
                }
            }), Object.defineProperty(m, "name", {
                value: a
            }), m
        }
        let h = Symbol("zod_brand");
        class i extends Error {
            constructor() {
                super("Encountered Promise during synchronous parse. Use .parseAsync() instead.")
            }
        }
        class j extends Error {
            constructor(a) {
                super("Encountered unidirectional transform during encode: ".concat(a)), this.name = "ZodEncodeError"
            }
        }
        null != (aS = globalThis).__zod_globalConfig || (aS.__zod_globalConfig = {});
        let k = globalThis.__zod_globalConfig;

        function l(a) {
            return a && Object.assign(k, a), k
        }

        function m(a) {
            return a
        }

        function n(a) {
            return a
        }

        function o() {
            return a => a
        }

        function p(a) {}

        function q(a) {
            throw Error("Unexpected value in exhaustive check")
        }

        function r(a) {}

        function s(a) {
            let b = Object.values(a).filter(a => "number" == typeof a);
            return Object.entries(a).filter(a => {
                let [c, d] = a;
                return -1 === b.indexOf(+c)
            }).map(a => {
                let [b, c] = a;
                return c
            })
        }

        function t(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "|";
            return a.map(a => ab(a)).join(b)
        }

        function u(a, b) {
            return "bigint" == typeof b ? b.toString() : b
        }
        class v {
            get value() {
                let a = this._getter;
                return void 0 !== a && (this._value = a(), this._getter = void 0), this._value
            }
            constructor(a) {
                this._getter = a, this._value = void 0
            }
        }

        function w(a) {
            return new v(a)
        }

        function x(a) {
            return null == a
        }

        function y(a) {
            let b = +!!a.startsWith("^"),
                c = a.endsWith("$") ? a.length - 1 : a.length;
            return a.slice(b, c)
        }

        function z(a, b) {
            let c = a / b,
                d = Math.round(c),
                e = 4 * Number.EPSILON * Math.max(Math.abs(c), 1);
            return Math.abs(c - d) < e ? 0 : c - d
        }
        let A = Symbol("evaluating");

        function B(a, b, c) {
            let d;
            Object.defineProperty(a, b, {
                get() {
                    if (d !== A) return void 0 === d && (d = A, d = c()), d
                },
                set(c) {
                    Object.defineProperty(a, b, {
                        value: c
                    })
                },
                configurable: !0
            })
        }

        function C(a) {
            return Object.create(Object.getPrototypeOf(a), Object.getOwnPropertyDescriptors(a))
        }

        function D(a, b, c) {
            Object.defineProperty(a, b, {
                value: c,
                writable: !0,
                enumerable: !0,
                configurable: !0
            })
        }

        function E(a) {
            let b = Object.getOwnPropertyDescriptor(a, "shape");
            return (null == b ? void 0 : b.get) ? b.get.raw : null == b ? void 0 : b.value
        }

        function F(a) {
            var b;
            return null != (b = E(a._zod.def)) ? b : a._zod.def.shape
        }

        function G(a, b, c) {
            Object.defineProperty(a, b, {
                get() {
                    let a = c();
                    return D(this, b, a), a
                },
                enumerable: !0,
                configurable: !0
            })
        }

        function H(a, b, c) {
            b in a ? D(a, b, c) : a[b] = c
        }

        function I(a, b, c, d) {
            let e = F(b);
            for (let f of c) {
                let c = Object.getOwnPropertyDescriptor(e, f);
                c.enumerable && (c.get ? G(a, f, () => {
                    let a = b._zod.def.shape[f];
                    return d ? d(a, f) : a
                }) : H(a, f, d ? d(c.value, f) : c.value))
            }
        }

        function J() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            let d = {};
            for (let a of b) Object.assign(d, Object.getOwnPropertyDescriptors(a));
            return Object.defineProperties({}, d)
        }

        function K(a) {
            return J(a._zod.def)
        }

        function L(a, b) {
            return b ? b.reduce((a, b) => null == a ? void 0 : a[b], a) : a
        }

        function M(a) {
            let b = Object.keys(a);
            return Promise.all(b.map(b => a[b])).then(a => {
                let c = {};
                for (let d = 0; d < b.length; d++) c[b[d]] = a[d];
                return c
            })
        }

        function N() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 10,
                b = "abcdefghijklmnopqrstuvwxyz",
                c = "";
            for (let d = 0; d < a; d++) c += b[Math.floor(Math.random() * b.length)];
            return c
        }

        function O(a) {
            return JSON.stringify(a)
        }

        function P(a) {
            return a.toLowerCase().trim().replace(/[^\w\s-]/g, "").replace(/[\s_-]+/g, "-").replace(/^-+|-+$/g, "")
        }
        let Q = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c]
        };

        function R(a) {
            return "object" == typeof a && null !== a && !Array.isArray(a)
        }
        let S = w(() => {
            var a, b;
            if (k.jitless || "u" > typeof navigator && (null == (b = navigator) || null == (a = b.userAgent) ? void 0 : a.includes("Cloudflare"))) return !1;
            try {
                return Function(""), !0
            } catch (a) {
                return !1
            }
        });

        function T(a) {
            if (!1 === R(a)) return !1;
            let b = a.constructor;
            if (void 0 === b || "function" != typeof b) return !0;
            let c = b.prototype;
            return !1 !== R(c) && !1 !== Object.prototype.hasOwnProperty.call(c, "isPrototypeOf")
        }

        function U(a) {
            return T(a) ? {
                ...a
            } : Array.isArray(a) ? [...a] : a instanceof Map ? new Map(a) : a instanceof Set ? new Set(a) : a
        }

        function V(a) {
            let b = 0;
            for (let c in a) Object.prototype.hasOwnProperty.call(a, c) && b++;
            return b
        }
        let W = a => {
                let b = typeof a;
                switch (b) {
                    case "undefined":
                        return "undefined";
                    case "string":
                        return "string";
                    case "number":
                        return Number.isNaN(a) ? "nan" : "number";
                    case "boolean":
                        return "boolean";
                    case "function":
                        return "function";
                    case "bigint":
                        return "bigint";
                    case "symbol":
                        return "symbol";
                    case "object":
                        if (Array.isArray(a)) return "array";
                        if (null === a) return "null";
                        if (a.then && "function" == typeof a.then && a.catch && "function" == typeof a.catch) return "promise";
                        if ("u" > typeof Map && a instanceof Map) return "map";
                        if ("u" > typeof Set && a instanceof Set) return "set";
                        if ("u" > typeof Date && a instanceof Date) return "date";
                        if ("u" > typeof File && a instanceof File) return "file";
                        return "object";
                    default:
                        throw Error("Unknown data type: ".concat(b))
                }
            },
            X = new Set(["string", "number", "symbol"]),
            Y = new Set(["string", "number", "bigint", "boolean", "symbol", "undefined"]);

        function Z(a) {
            return a.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")
        }

        function $(a, b, c) {
            let d = new a._zod.constr(null != b ? b : a._zod.def);
            return (!b || (null == c ? void 0 : c.parent)) && (d._zod.parent = a), d
        }

        function _(a) {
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

        function aa(a) {
            let b;
            return new Proxy({}, {
                get: (c, d, e) => (null != b || (b = a()), Reflect.get(b, d, e)),
                set: (c, d, e, f) => (null != b || (b = a()), Reflect.set(b, d, e, f)),
                has: (c, d) => (null != b || (b = a()), Reflect.has(b, d)),
                deleteProperty: (c, d) => (null != b || (b = a()), Reflect.deleteProperty(b, d)),
                ownKeys: c => (null != b || (b = a()), Reflect.ownKeys(b)),
                getOwnPropertyDescriptor: (c, d) => (null != b || (b = a()), Reflect.getOwnPropertyDescriptor(b, d)),
                defineProperty: (c, d, e) => (null != b || (b = a()), Reflect.defineProperty(b, d, e))
            })
        }

        function ab(a) {
            return "bigint" == typeof a ? a.toString() + "n" : "string" == typeof a ? '"'.concat(a, '"') : "".concat(a)
        }

        function ac(a) {
            return Object.keys(a).filter(b => void 0 !== a[b]._zod.optin && "optional" === a[b]._zod.optout)
        }
        let ad = {
                safeint: [Number.MIN_SAFE_INTEGER, Number.MAX_SAFE_INTEGER],
                int32: [-0x80000000, 0x7fffffff],
                uint32: [0, 0xffffffff],
                float32: [-34028234663852886e22, 34028234663852886e22],
                float64: [-Number.MAX_VALUE, Number.MAX_VALUE]
            },
            ae = {
                int64: [BigInt("-9223372036854775808"), BigInt("9223372036854775807")],
                uint64: [BigInt(0), BigInt("18446744073709551615")]
            };

        function af(a, b) {
            let c = a._zod.def,
                d = c.checks;
            if (d && d.length > 0) throw Error(".pick() cannot be used on object schemas containing refinements");
            let e = {};
            return I(e, a, ag(a, b)), $(a, J(c, {
                shape: e,
                checks: []
            }))
        }

        function ag(a, b) {
            let c = F(a),
                d = [];
            for (let a of Reflect.ownKeys(b)) {
                var e;
                if (!(null == (e = Object.getOwnPropertyDescriptor(c, a)) ? void 0 : e.enumerable)) throw Error('Unrecognized key: "'.concat(String(a), '"'));
                b[a] && d.push(a)
            }
            return d
        }

        function ah(a, b) {
            let c = a._zod.def,
                d = c.checks;
            if (d && d.length > 0) throw Error(".omit() cannot be used on object schemas containing refinements");
            let e = new Set(ag(a, b)),
                f = {};
            return I(f, a, Reflect.ownKeys(F(a)).filter(a => !e.has(a))), $(a, J(c, {
                shape: f,
                checks: []
            }))
        }

        function ai(a, b) {
            if (!T(b)) throw Error("Invalid input to extend: expected a plain object");
            let c = a._zod.def.checks;
            if (c && c.length > 0) {
                let c = F(a);
                for (let a of Reflect.ownKeys(b))
                    if (void 0 !== Object.getOwnPropertyDescriptor(c, a)) throw Error("Cannot overwrite keys on object schemas containing refinements. Use `.safeExtend()` instead.")
            }
            return $(a, J(a._zod.def, {
                shape: aj(a, b)
            }))
        }

        function aj(a, b) {
            let c = {};
            I(c, a, Reflect.ownKeys(F(a)));
            for (let a of Reflect.ownKeys(b)) {
                let d = Object.getOwnPropertyDescriptor(b, a);
                d.enumerable && (d.get ? G(c, a, () => b[a]) : H(c, a, d.value))
            }
            return c
        }

        function ak(a, b) {
            if (!T(b)) throw Error("Invalid input to safeExtend: expected a plain object");
            return $(a, J(a._zod.def, {
                shape: aj(a, b)
            }))
        }

        function al(a, b) {
            var c, d, e;
            if (!(null == b || null == (d = b._zod) ? void 0 : d.def)) throw Error("Invalid input to merge: expected an object schema. To merge a plain shape, use `.extend()`.");
            if (null == (e = a._zod.def.checks) ? void 0 : e.length) throw Error(".merge() cannot be used on object schemas containing refinements. Use .safeExtend() instead.");
            let f = {};
            I(f, a, Reflect.ownKeys(F(a))), I(f, b, Reflect.ownKeys(F(b)));
            let g = J(a._zod.def, {
                shape: f,
                get catchall() {
                    return b._zod.def.catchall
                },
                checks: null != (c = b._zod.def.checks) ? c : []
            });
            return $(a, g)
        }

        function am(a, b, c) {
            let d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : "partial",
                e = b._zod.def.checks;
            if (e && e.length > 0) throw Error(".".concat(d, "() cannot be used on object schemas containing refinements"));
            let f = c ? new Set(ag(b, c)) : void 0,
                g = {};
            return I(g, b, Reflect.ownKeys(F(b)), a && ((b, c) => f && !f.has(c) ? b : new a({
                type: "optional",
                innerType: b
            }))), $(b, J(b._zod.def, {
                shape: g,
                checks: []
            }))
        }

        function an(a, b, c) {
            let d = c ? new Set(ag(b, c)) : void 0,
                e = {};
            return I(e, b, Reflect.ownKeys(F(b)), (b, c) => d && !d.has(c) ? b : new a({
                type: "nonoptional",
                innerType: b
            })), $(b, J(b._zod.def, {
                shape: e
            }))
        }

        function ao(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
            if (!0 === a.aborted) return !0;
            for (let d = b; d < a.issues.length; d++) {
                var c;
                if ((null == (c = a.issues[d]) ? void 0 : c.continue) !== !0) return !0
            }
            return !1
        }

        function ap(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
            if (!0 === a.aborted) return !0;
            for (let d = b; d < a.issues.length; d++) {
                var c;
                if ((null == (c = a.issues[d]) ? void 0 : c.continue) === !1) return !0
            }
            return !1
        }

        function aq(a, b) {
            return b.map(b => (null != b.path || (b.path = []), b.path.unshift(a), b))
        }

        function ar(a) {
            return "string" == typeof a ? a : null == a ? void 0 : a.message
        }

        function as(a, b, c) {
            var d;
            for (let e = b; e < a.length; e++) null != (d = a[e]).schema || (d.schema = c)
        }

        function at(a, b, c) {
            var d, e, f, g, h, i, j, k, l, m, n, o, p, q, r;
            let s = null == (j = a.inst) || null == (i = j._zod) ? void 0 : i.traits;
            (null == s ? void 0 : s.has("$ZodType")) && (s.has("$ZodCheck") && null != a.schema || (a.schema = a.inst));
            let t = a.schema !== a.inst ? null == (l = a.schema) || null == (k = l._zod.def) ? void 0 : k.error : void 0,
                u = a.message ? a.message : null != (d = null != (e = null != (f = null != (g = null != (h = ar(null == (o = a.inst) || null == (n = o._zod.def) || null == (m = n.error) ? void 0 : m.call(n, a))) ? h : ar(null == t ? void 0 : t(a))) ? g : ar(null == b || null == (p = b.error) ? void 0 : p.call(b, a))) ? f : ar(null == (q = c.customError) ? void 0 : q.call(c, a))) ? e : ar(null == (r = c.localeError) ? void 0 : r.call(c, a))) ? d : "Invalid input",
                v = {};
            for (let b of Object.keys(a)) "inst" !== b && "schema" !== b && "continue" !== b && "input" !== b && "__proto__" !== b && (v[b] = a[b]);
            return null != v.path || (v.path = []), v.message = u, (null == b ? void 0 : b.reportInput) && (v.input = a.input), v
        }

        function au(a) {
            return a instanceof Set ? "set" : a instanceof Map ? "map" : a instanceof File ? "file" : "unknown"
        }
        let av = /[\uD800-\uDBFF]/;

        function aw(a) {
            let b = a.length;
            if (!av.test(a)) return b;
            let c = b;
            for (let d = 0; d < b - 1; d++)(64512 & a.charCodeAt(d)) == 55296 && (64512 & a.charCodeAt(d + 1)) == 56320 && (c--, d++);
            return c
        }

        function ax(a) {
            return Array.isArray(a) ? "array" : "string" == typeof a ? "string" : "unknown"
        }

        function ay(a) {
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
        }

        function az() {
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

        function aA(a) {
            return Object.entries(a).filter(a => {
                let [b, c] = a;
                return Number.isNaN(Number.parseInt(b, 10))
            }).map(a => a[1])
        }

        function aB(a) {
            let b = atob(a),
                c = new Uint8Array(b.length);
            for (let a = 0; a < b.length; a++) c[a] = b.charCodeAt(a);
            return c
        }

        function aC(a) {
            let b = "";
            for (let c = 0; c < a.length; c++) b += String.fromCharCode(a[c]);
            return btoa(b)
        }

        function aD(a) {
            let b = a.replace(/-/g, "+").replace(/_/g, "/"),
                c = "=".repeat((4 - b.length % 4) % 4);
            return aB(b + c)
        }

        function aE(a) {
            return aC(a).replace(/\+/g, "-").replace(/\//g, "_").replace(/=/g, "")
        }

        function aF(a) {
            let b = a.replace(/^0x/, "");
            if (b.length % 2 != 0) throw Error("Invalid hex string length");
            let c = new Uint8Array(b.length / 2);
            for (let a = 0; a < b.length; a += 2) c[a / 2] = Number.parseInt(b.slice(a, a + 2), 16);
            return c
        }

        function aG(a) {
            return Array.from(a).map(a => a.toString(16).padStart(2, "0")).join("")
        }
        class aH {
            constructor(...a) {}
        }

        function aI(a, b) {
            for (let c in b) {
                let d = Object.getOwnPropertyDescriptor(b, c);
                d.get ? Object.defineProperty(a, c, {
                    ...d,
                    enumerable: !1
                }) : function(a, b, c) {
                    Object.defineProperty(a, b, {
                        configurable: !0,
                        get() {
                            return this == null ? c : aJ(this, b, c.bind(this))
                        },
                        set(a) {
                            aJ(this, b, a)
                        }
                    })
                }(a, c, d.value)
            }
        }

        function aJ(a, b, c) {
            let d = !(arguments.length > 3) || void 0 === arguments[3] || arguments[3];
            return Object.defineProperty(a, b, {
                configurable: !0,
                writable: !0,
                enumerable: d,
                value: c
            }), c
        }

        function aK(a, b, c) {
            return aJ(a, b, c, !1)
        }

        function aL(a, b) {
            for (let c in a) {
                let d = a[c];
                Object.defineProperty(b, c, {
                    configurable: !0,
                    enumerable: !0,
                    get() {
                        return aJ(this, c, d(this))
                    },
                    set(a) {
                        aJ(this, c, a)
                    }
                })
            }
            return b
        }
        let aM = !1,
            aN = {
                configurable: !0,
                get() {
                    aM = !0
                }
            };

        function aO(a, c, d) {
            let e = Object.getPrototypeOf(a._zod);
            if (c in e && b !== a._zod) {
                b = void 0;
                return
            }
            b = a._zod, Object.defineProperty(e, c, {
                configurable: !0,
                get() {
                    Object.defineProperty(this, c, aN);
                    let a = aM;
                    aM = !1;
                    try {
                        let b = d(this);
                        return aM ? delete this[c] : Object.defineProperty(this, c, {
                            configurable: !0,
                            writable: !0,
                            value: b
                        }), aM = aM || a, b
                    } catch (b) {
                        throw delete this[c], aM = aM || a, b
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

        function aP(a, b, c, d) {
            let e, f = b in (e = Object.getPrototypeOf(a)) ? void 0 : e;
            f && Object.defineProperty(f, b, {
                configurable: !0,
                get() {
                    let a = {
                        configurable: !0,
                        writable: !0,
                        enumerable: d,
                        value: void 0
                    };
                    return Object.defineProperty(this, b, a), a.value = c(this), Object.defineProperty(this, b, a), a.value
                },
                set(a) {
                    Object.defineProperty(this, b, {
                        configurable: !0,
                        writable: !0,
                        enumerable: d,
                        value: a
                    })
                }
            })
        }
        let aQ = "~constantCatch";

        function aR(a) {
            let b = () => a;
            return b[aQ] = !0, b
        }
        var aS, aT, aU = a.i(462534);
        let aV = /^[cC][0-9a-z]{6,}$/,
            aW = /^[0-9a-z]+$/,
            aX = /^[0-7][0-9A-HJKMNP-TV-Za-hjkmnp-tv-z]{25}$/,
            aY = /^[0-9a-vA-V]{20}$/,
            aZ = /^[A-Za-z0-9]{27}$/,
            a$ = /^[a-zA-Z0-9_-]{21}$/;

        function a_(a) {
            return new RegExp("^[a-zA-Z0-9_-]{".concat(a, "}$"))
        }
        let a0 = /^P(?:(\d+W)|(?!.*W)(?=\d|T\d)(\d+Y)?(\d+M)?(\d+D)?(T(?=\d)(\d+H)?(\d+M)?(\d+([.,]\d+)?S)?)?)$/,
            a1 = /^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})$/,
            a2 = a => a ? new RegExp("^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-".concat(a, "[0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12})$")) : /^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-8][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}|00000000-0000-0000-0000-000000000000|ffffffff-ffff-ffff-ffff-ffffffffffff)$/,
            a3 = a2(4),
            a4 = a2(6),
            a5 = a2(7),
            a6 = /^(?:[A-Za-z0-9_'+\-]+\.)*[A-Za-z0-9_'+\-]*[A-Za-z0-9_+-]@(?:[A-Za-z0-9][A-Za-z0-9\-]*\.)+[A-Za-z]{2,}$/,
            a7 = /^[^\s@"]{1,64}@[^\s@]{1,255}$/u;

        function a8() {
            return RegExp("^(?=[\\s\\S]*[\\p{Extended_Pictographic}\\p{Regional_Indicator}\\u20E3])[\\p{Extended_Pictographic}\\p{Emoji_Component}]+$", "u")
        }
        let a9 = /^(?:(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])$/,
            ba = /^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,5}(:[0-9a-fA-F]{1,4}){1,2}|([0-9a-fA-F]{1,4}:){1,4}(:[0-9a-fA-F]{1,4}){1,3}|([0-9a-fA-F]{1,4}:){1,3}(:[0-9a-fA-F]{1,4}){1,4}|([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|:((:[0-9a-fA-F]{1,4}){1,7}|:))$/,
            bb = a => {
                let b = Z(null != a ? a : ":");
                return new RegExp("^(?:[0-9A-F]{2}".concat(b, "){5}[0-9A-F]{2}$|^(?:[0-9a-f]{2}").concat(b, "){5}[0-9a-f]{2}$"))
            },
            bc = /^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\/([0-9]|[1-2][0-9]|3[0-2])$/,
            bd = /^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,5}(:[0-9a-fA-F]{1,4}){1,2}|([0-9a-fA-F]{1,4}:){1,4}(:[0-9a-fA-F]{1,4}){1,3}|([0-9a-fA-F]{1,4}:){1,3}(:[0-9a-fA-F]{1,4}){1,4}|([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|:((:[0-9a-fA-F]{1,4}){1,7}|:))\/(12[0-8]|1[01][0-9]|[1-9]?[0-9])$/,
            be = /^$|^(?:[0-9a-zA-Z+/]{4})*(?:(?:[0-9a-zA-Z+/]{2}==)|(?:[0-9a-zA-Z+/]{3}=))?$/,
            bf = /^(?:[A-Za-z0-9_-]{4})*(?:[A-Za-z0-9_-]{2,3})?$/,
            bg = /^https?$/,
            bh = /^\+[1-9]\d{6,14}$/,
            bi = /^\d(?:[ -]?\d){11,18}$/,
            bj = /^[A-Z]{2}(?!00|01|99)\d{2}[A-Z0-9]{11,30}$/,
            bk = "(?:(?:\\d\\d[2468][048]|\\d\\d[13579][26]|\\d\\d0[48]|[02468][048]00|[13579][26]00)-02-29|\\d{4}-(?:(?:0[13578]|1[02])-(?:0[1-9]|[12]\\d|3[01])|(?:0[469]|11)-(?:0[1-9]|[12]\\d|30)|(?:02)-(?:0[1-9]|1\\d|2[0-8])))",
            bl = new RegExp("^".concat(bk, "$"));

        function bm(a) {
            let b = "(?:[01]\\d|2[0-3]):[0-5]\\d";
            return "number" == typeof a.precision ? -1 === a.precision ? "".concat(b) : 0 === a.precision ? "".concat(b, ":[0-5]\\d") : "".concat(b, ":[0-5]\\d\\.\\d{").concat(a.precision, "}") : a.seconds ? "".concat(b, ":[0-5]\\d(?:\\.\\d+)?") : "".concat(b, "(?::[0-5]\\d(?:\\.\\d+)?)?")
        }

        function bn(a) {
            return new RegExp("^".concat(bm(a), "$"))
        }

        function bo(a) {
            let b = ["Z"];
            a.offset && b.push("([+-](?:[01]\\d|2[0-3]):[0-5]\\d)");
            let c = "".concat(bm({
                    precision: a.precision,
                    seconds: !0
                }), "(?:").concat(b.join("|"), ")"),
                d = a.local ? "".concat(c, "|").concat(bm({
                    precision: a.precision
                })) : c;
            return new RegExp("^".concat(bk, "T(?:").concat(d, ")$"))
        }
        let bp = /^[\s\S]{0,}$/,
            bq = a => {
                var b, c;
                let d = a ? "[\\s\\S]{".concat(null != (b = null == a ? void 0 : a.minimum) ? b : 0, ",").concat(null != (c = null == a ? void 0 : a.maximum) ? c : "", "}") : "[\\s\\S]*";
                return new RegExp("^".concat(d, "$"))
            },
            br = /^-?\d+n?$/,
            bs = /^-?\d+$/,
            bt = /^-?\d+(?:\.\d+)?$/,
            bu = /^(?:true|false)$/i,
            bv = /^null$/i,
            bw = /^undefined$/i,
            bx = /^[^A-Z]*$/,
            by = /^[^a-z]*$/;

        function bz(a, b) {
            return new RegExp("^[A-Za-z0-9+/]{".concat(a, "}").concat(b, "$"))
        }

        function bA(a) {
            return new RegExp("^[A-Za-z0-9_-]{".concat(a, "}$"))
        }
        let bB = bz(22, "=="),
            bC = bA(22),
            bD = bz(27, "="),
            bE = bA(27),
            bF = bz(43, "="),
            bG = bA(43),
            bH = bz(64, ""),
            bI = bA(64),
            bJ = bz(86, "=="),
            bK = bA(86);
        a.s(["anyString", 0, bp, "base64", 0, be, "base64url", 0, bf, "bigint", 0, br, "boolean", 0, bu, "browserEmail", 0, /^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$/, "cidrv4", 0, bc, "cidrv6", 0, bd, "creditCard", 0, bi, "cuid", 0, aV, "cuid2", 0, aW, "currencyCode", 0, /^(?:AED|AFN|ALL|AMD|AOA|ARS|AUD|AWG|AZN|BAM|BBD|BDT|BHD|BIF|BMD|BND|BOB|BOV|BRL|BSD|BTN|BWP|BYN|BZD|CAD|CDF|CHE|CHF|CHW|CLF|CLP|CNY|COP|COU|CRC|CUP|CVE|CZK|DJF|DKK|DOP|DZD|EGP|ERN|ETB|EUR|FJD|FKP|GBP|GEL|GHS|GIP|GMD|GNF|GTQ|GYD|HKD|HNL|HTG|HUF|IDR|ILS|INR|IQD|IRR|ISK|JMD|JOD|JPY|KES|KGS|KHR|KMF|KPW|KRW|KWD|KYD|KZT|LAK|LBP|LKR|LRD|LSL|LYD|MAD|MDL|MGA|MKD|MMK|MNT|MOP|MRU|MUR|MVR|MWK|MXN|MXV|MYR|MZN|NAD|NGN|NIO|NOK|NPR|NZD|OMR|PAB|PEN|PGK|PHP|PKR|PLN|PYG|QAR|RON|RSD|RUB|RWF|SAR|SBD|SCR|SDG|SEK|SGD|SHP|SLE|SOS|SRD|SSP|STN|SVC|SYP|SZL|THB|TJS|TMT|TND|TOP|TRY|TTD|TWD|TZS|UAH|UGX|USD|USN|UYI|UYU|UYW|UZS|VED|VES|VND|VUV|WST|XAD|XAF|XAG|XAU|XBA|XBB|XBC|XBD|XCD|XCG|XDR|XOF|XPD|XPF|XPT|XSU|XTS|XUA|XXX|YER|ZAR|ZMW|ZWG)$/, "date", 0, bl, "datetime", 0, bo, "domain", 0, /^(?=.{1,253}$)([a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?\.)+[a-zA-Z]{2,63}$/, "duration", 0, a0, "e164", 0, bh, "email", 0, a6, "emoji", 0, a8, "extendedDuration", 0, /^[-+]?P(?!$)(?:(?:[-+]?\d+Y)|(?:[-+]?\d+[.,]\d+Y$))?(?:(?:[-+]?\d+M)|(?:[-+]?\d+[.,]\d+M$))?(?:(?:[-+]?\d+W)|(?:[-+]?\d+[.,]\d+W$))?(?:(?:[-+]?\d+D)|(?:[-+]?\d+[.,]\d+D$))?(?:T(?=[\d+-])(?:(?:[-+]?\d+H)|(?:[-+]?\d+[.,]\d+H$))?(?:(?:[-+]?\d+M)|(?:[-+]?\d+[.,]\d+M$))?(?:[-+]?\d+(?:[.,]\d+)?S)?)??$/, "guid", 0, a1, "hex", 0, /^[0-9a-fA-F]*$/, "hostname", 0, /^(?=.{1,253}\.?$)[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[-0-9a-zA-Z]{0,61}[0-9a-zA-Z])?)*\.?$/, "html5Email", 0, /^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$/, "httpProtocol", 0, bg, "iban", 0, bj, "idnEmail", 0, a7, "integer", 0, bs, "ipv4", 0, a9, "ipv6", 0, ba, "ksuid", 0, aZ, "lowercase", 0, bx, "mac", 0, bb, "md5_base64", 0, bB, "md5_base64url", 0, bC, "md5_hex", 0, /^[0-9a-fA-F]{32}$/, "nanoid", 0, a$, "nanoidOfLength", 0, a_, "null", 0, bv, "number", 0, bt, "rfc5322Email", 0, /^(([^<>()\[\]\\.,;:\s@"]+(\.[^<>()\[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/, "sha1_base64", 0, bD, "sha1_base64url", 0, bE, "sha1_hex", 0, /^[0-9a-fA-F]{40}$/, "sha256_base64", 0, bF, "sha256_base64url", 0, bG, "sha256_hex", 0, /^[0-9a-fA-F]{64}$/, "sha384_base64", 0, bH, "sha384_base64url", 0, bI, "sha384_hex", 0, /^[0-9a-fA-F]{96}$/, "sha512_base64", 0, bJ, "sha512_base64url", 0, bK, "sha512_hex", 0, /^[0-9a-fA-F]{128}$/, "string", 0, bq, "time", 0, bn, "ulid", 0, aX, "undefined", 0, bw, "unicodeEmail", 0, a7, "uppercase", 0, by, "uuid", 0, a2, "uuid4", 0, a3, "uuid6", 0, a4, "uuid7", 0, a5, "xid", 0, aY], 43496);
        var bL = a.i(43496);

        function bM(a, b, c, d) {
            let e = Math.abs(a),
                f = e % 10,
                g = e % 100;
            return g >= 11 && g <= 19 ? d : 1 === f ? b : f >= 2 && f <= 4 ? c : d
        }

        function bN() {
            return {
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
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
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
                        d = {
                            nan: "NaN"
                        };

                    function e(a, b) {
                        var c;
                        return "number" !== a || "number" != typeof b || Number.isFinite(b) ? null != (c = d[a]) ? c : a : String(b)
                    }
                    return a => {
                        var d, f, g, h;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = e(a.expected),
                                    c = e(ay(a.input), a.input);
                                return "Invalid input: expected ".concat(b, ", received ").concat(c)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Invalid input: expected ".concat(ab(a.values[0]));
                                return "Invalid option: expected one of ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.exact ? "exactly " : a.inclusive ? "<=" : "<",
                                    e = b(a.origin);
                                if (e) return "Too big: expected ".concat(null != (d = a.origin) ? d : "value", " to have ").concat(c).concat(a.maximum.toString(), " ").concat(null != (f = e.unit) ? f : "elements");
                                return "Too big: expected ".concat(null != (g = a.origin) ? g : "value", " to be ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.exact ? "exactly " : a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Too small: expected ".concat(a.origin, " to have ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Too small: expected ".concat(a.origin, " to be ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Invalid string: must start with "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Invalid string: must end with "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Invalid string: must include "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Invalid string: must match pattern ".concat(a.pattern);
                                return "Invalid ".concat(null != (h = c[a.format]) ? h : a.format);
                            case "not_multiple_of":
                                return "Invalid number: must be a multiple of ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Unrecognized key".concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Invalid key in ".concat(a.origin);
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "Invalid discriminator value. Expected ".concat(b)
                                }
                                if (!1 === a.inclusive) return "Invalid input: more than one option matched";
                                return "Invalid input";
                            case "invalid_element":
                                return "Invalid value in ".concat(a.origin);
                            default:
                                return "Invalid input"
                        }
                    }
                })()
            }
        }

        function bO(a, b, c) {
            return 1 === Math.abs(a) ? b : c
        }

        function bP(a) {
            if (!a) return "";
            let b = a[a.length - 1];
            return a + (["ա", "ե", "ը", "ի", "ո", "ու", "օ"].includes(b) ? "ն" : "ը")
        }

        function bQ() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "តួអក្សរ",
                            verb: "គួរមាន"
                        },
                        file: {
                            unit: "បៃ",
                            verb: "គួរមាន"
                        },
                        array: {
                            unit: "ធាតុ",
                            verb: "គួរមាន"
                        },
                        set: {
                            unit: "ធាតុ",
                            verb: "គួរមាន"
                        },
                        map: {
                            unit: "ធាតុ",
                            verb: "គួរមាន"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ទិន្នន័យបញ្ចូល",
                            email: "អាសយដ្ឋានអ៊ីមែល",
                            url: "URL",
                            emoji: "សញ្ញាអារម្មណ៍",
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
                            datetime: "កាលបរិច្ឆេទ និងម៉ោង ISO",
                            date: "កាលបរិច្ឆេទ ISO",
                            time: "ម៉ោង ISO",
                            duration: "រយៈពេល ISO",
                            ipv4: "អាសយដ្ឋាន IPv4",
                            ipv6: "អាសយដ្ឋាន IPv6",
                            mac: "អាសយដ្ឋាន MAC",
                            cidrv4: "ដែនអាសយដ្ឋាន IPv4",
                            cidrv6: "ដែនអាសយដ្ឋាន IPv6",
                            base64: "ខ្សែអក្សរអ៊ិកូដ base64",
                            base64url: "ខ្សែអក្សរអ៊ិកូដ base64url",
                            json_string: "ខ្សែអក្សរ JSON",
                            e164: "លេខ E.164",
                            credit_card: "លេខប័ណ្ណឥណទាន",
                            currency_code: "កូដរូបិយប័ណ្ណ",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "ទិន្នន័យបញ្ចូល"
                        },
                        d = {
                            nan: "NaN",
                            number: "លេខ",
                            array: "អារេ (Array)",
                            null: "គ្មានតម្លៃ (null)"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "ទិន្នន័យបញ្ចូលមិនត្រឹមត្រូវ៖ ត្រូវការ instanceof ".concat(a.expected, " ប៉ុន្តែទទួលបាន ").concat(g);
                                return "ទិន្នន័យបញ្ចូលមិនត្រឹមត្រូវ៖ ត្រូវការ ".concat(b, " ប៉ុន្តែទទួលបាន ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "ទិន្នន័យបញ្ចូលមិនត្រឹមត្រូវ៖ ត្រូវការ ".concat(ab(a.values[0]));
                                return "ជម្រើសមិនត្រឹមត្រូវ៖ ត្រូវជាមួយក្នុងចំណោម ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "ធំពេក៖ ត្រូវការ ".concat(null != (g = a.origin) ? g : "តម្លៃ", " ").concat(c, " ").concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "ធាតុ");
                                return "ធំពេក៖ ត្រូវការ ".concat(null != (i = a.origin) ? i : "តម្លៃ", " ").concat(c, " ").concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "តូចពេក៖ ត្រូវការ ".concat(a.origin, " ").concat(c, " ").concat(a.minimum.toString(), " ").concat(d.unit);
                                return "តូចពេក៖ ត្រូវការ ".concat(a.origin, " ").concat(c, " ").concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'ខ្សែអក្សរមិនត្រឹមត្រូវ៖ ត្រូវចាប់ផ្តើមដោយ "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'ខ្សែអក្សរមិនត្រឹមត្រូវ៖ ត្រូវបញ្ចប់ដោយ "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'ខ្សែអក្សរមិនត្រឹមត្រូវ៖ ត្រូវមាន "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "ខ្សែអក្សរមិនត្រឹមត្រូវ៖ ត្រូវតែផ្គូផ្គងនឹងទម្រង់ដែលបានកំណត់ ".concat(a.pattern);
                                return "មិនត្រឹមត្រូវ៖ ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "លេខមិនត្រឹមត្រូវ៖ ត្រូវតែជាពហុគុណនៃ ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "រកឃើញសោមិនស្គាល់៖ ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "សោមិនត្រឹមត្រូវនៅក្នុង ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "ទិន្នន័យមិនត្រឹមត្រូវ";
                            case "invalid_element":
                                return "ទិន្នន័យមិនត្រឹមត្រូវនៅក្នុង ".concat(a.origin)
                        }
                    }
                })()
            }
        }
        let bR = a => a.charAt(0).toUpperCase() + a.slice(1);

        function bS(a) {
            let b = Math.abs(a),
                c = b % 10,
                d = b % 100;
            return d >= 11 && d <= 19 || 0 === c ? "many" : 1 === c ? "one" : "few"
        }

        function bT(a, b, c, d) {
            let e = Math.abs(a),
                f = e % 10,
                g = e % 100;
            return g >= 11 && g <= 19 ? d : 1 === f ? b : f >= 2 && f <= 4 ? c : d
        }

        function bU() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "символів",
                            verb: "матиме"
                        },
                        file: {
                            unit: "байтів",
                            verb: "матиме"
                        },
                        array: {
                            unit: "елементів",
                            verb: "матиме"
                        },
                        set: {
                            unit: "елементів",
                            verb: "матиме"
                        },
                        map: {
                            unit: "елементів",
                            verb: "матиме"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "вхідні дані",
                            email: "адреса електронної пошти",
                            url: "URL",
                            emoji: "емодзі",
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
                            datetime: "дата та час ISO",
                            date: "дата ISO",
                            time: "час ISO",
                            duration: "тривалість ISO",
                            ipv4: "адреса IPv4",
                            ipv6: "адреса IPv6",
                            mac: "адреса MAC",
                            cidrv4: "діапазон IPv4",
                            cidrv6: "діапазон IPv6",
                            base64: "рядок у кодуванні base64",
                            base64url: "рядок у кодуванні base64url",
                            json_string: "рядок JSON",
                            e164: "номер E.164",
                            credit_card: "номер кредитної картки",
                            currency_code: "код валюти",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "вхідні дані"
                        },
                        d = {
                            nan: "NaN",
                            number: "число",
                            array: "масив"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Неправильні вхідні дані: очікується instanceof ".concat(a.expected, ", отримано ").concat(g);
                                return "Неправильні вхідні дані: очікується ".concat(b, ", отримано ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Неправильні вхідні дані: очікується ".concat(ab(a.values[0]));
                                return "Неправильна опція: очікується одне з ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Занадто велике: очікується, що ".concat(null != (g = a.origin) ? g : "значення", " ").concat(d.verb, " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "елементів");
                                return "Занадто велике: очікується, що ".concat(null != (i = a.origin) ? i : "значення", " буде ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Занадто мале: очікується, що ".concat(a.origin, " ").concat(d.verb, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Занадто мале: очікується, що ".concat(a.origin, " буде ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Неправильний рядок: повинен починатися з "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Неправильний рядок: повинен закінчуватися на "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Неправильний рядок: повинен містити "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Неправильний рядок: повинен відповідати шаблону ".concat(a.pattern);
                                return "Неправильний ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Неправильне число: повинно бути кратним ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Нерозпізнаний ключ".concat(a.keys.length > 1 ? "і" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Неправильний ключ у ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Неправильні вхідні дані";
                            case "invalid_element":
                                return "Неправильне значення у ".concat(a.origin)
                        }
                    }
                })()
            }
        }
        a.s(["ar", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "حرف",
                            verb: "أن يحوي"
                        },
                        file: {
                            unit: "بايت",
                            verb: "أن يحوي"
                        },
                        array: {
                            unit: "عنصر",
                            verb: "أن يحوي"
                        },
                        set: {
                            unit: "عنصر",
                            verb: "أن يحوي"
                        },
                        map: {
                            unit: "عنصر",
                            verb: "أن يحوي"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "مدخل",
                            email: "بريد إلكتروني",
                            url: "رابط",
                            emoji: "إيموجي",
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
                            datetime: "تاريخ ووقت بمعيار ISO",
                            date: "تاريخ بمعيار ISO",
                            time: "وقت بمعيار ISO",
                            duration: "مدة بمعيار ISO",
                            ipv4: "عنوان IPv4",
                            ipv6: "عنوان IPv6",
                            mac: "عنوان MAC",
                            cidrv4: "مدى عناوين بصيغة IPv4",
                            cidrv6: "مدى عناوين بصيغة IPv6",
                            base64: "نَص بترميز base64-encoded",
                            base64url: "نَص بترميز base64url-encoded",
                            json_string: "نَص على هيئة JSON",
                            e164: "رقم هاتف بمعيار E.164",
                            credit_card: "رقم بطاقة الائتمان",
                            currency_code: "رمز العملة",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "مدخل"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "مدخلات غير مقبولة: يفترض إدخال instanceof ".concat(a.expected, "، ولكن تم إدخال ").concat(g);
                                return "مدخلات غير مقبولة: يفترض إدخال ".concat(b, "، ولكن تم إدخال ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "مدخلات غير مقبولة: يفترض إدخال ".concat(ab(a.values[0]));
                                return "اختيار غير مقبول: يتوقع انتقاء أحد هذه الخيارات: ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return " أكبر من اللازم: يفترض أن تكون ".concat(null != (g = a.origin) ? g : "القيمة", " ").concat(c, " ").concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "عنصر");
                                return "أكبر من اللازم: يفترض أن تكون ".concat(null != (i = a.origin) ? i : "القيمة", " ").concat(c, " ").concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "أصغر من اللازم: يفترض لـ ".concat(a.origin, " أن يكون ").concat(c, " ").concat(a.minimum.toString(), " ").concat(d.unit);
                                return "أصغر من اللازم: يفترض لـ ".concat(a.origin, " أن يكون ").concat(c, " ").concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'نَص غير مقبول: يجب أن يبدأ بـ "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'نَص غير مقبول: يجب أن ينتهي بـ "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'نَص غير مقبول: يجب أن يتضمَّن "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "نَص غير مقبول: يجب أن يطابق النمط ".concat(a.pattern);
                                return "".concat(null != (j = c[a.format]) ? j : a.format, " غير مقبول");
                            case "not_multiple_of":
                                return "رقم غير مقبول: يجب أن يكون من مضاعفات ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "معرف".concat(a.keys.length > 1 ? "ات" : "", " غريب").concat(a.keys.length > 1 ? "ة" : "", ": ").concat(t(a.keys, "، "));
                            case "invalid_key":
                                return "معرف غير مقبول في ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "مدخل غير مقبول";
                            case "invalid_element":
                                return "مدخل غير مقبول في ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "az", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "simvol",
                            verb: "olmalıdır"
                        },
                        file: {
                            unit: "bayt",
                            verb: "olmalıdır"
                        },
                        array: {
                            unit: "element",
                            verb: "olmalıdır"
                        },
                        set: {
                            unit: "element",
                            verb: "olmalıdır"
                        },
                        map: {
                            unit: "element",
                            verb: "olmalıdır"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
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
                            credit_card: "kredit kartı nömrəsi",
                            currency_code: "valyuta kodu",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "input"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Yanlış dəyər: gözlənilən instanceof ".concat(a.expected, ", daxil olan ").concat(g);
                                return "Yanlış dəyər: gözlənilən ".concat(b, ", daxil olan ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Yanlış dəyər: gözlənilən ".concat(ab(a.values[0]));
                                return "Yanlış seçim: aşağıdakılardan biri olmalıdır: ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Çox böyük: gözlənilən ".concat(null != (g = a.origin) ? g : "dəyər", " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "element");
                                return "Çox böyük: gözlənilən ".concat(null != (i = a.origin) ? i : "dəyər", " ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Çox kiçik: gözlənilən ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Çox kiçik: gözlənilən ".concat(a.origin, " ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Yanlış mətn: "'.concat(a.prefix, '" ilə başlamalıdır');
                                if ("ends_with" === a.format) return 'Yanlış mətn: "'.concat(a.suffix, '" ilə bitməlidir');
                                if ("includes" === a.format) return 'Yanlış mətn: "'.concat(a.includes, '" daxil olmalıdır');
                                if ("regex" === a.format) return "Yanlış mətn: ".concat(a.pattern, " şablonuna uyğun olmalıdır");
                                return "Yanlış ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Yanlış ədəd: ".concat(a.divisor, " ilə bölünə bilən olmalıdır");
                            case "unrecognized_keys":
                                return "Tanınmayan açar".concat(a.keys.length > 1 ? "lar" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " daxilində yanlış açar");
                            case "invalid_union":
                            default:
                                return "Yanlış dəyər";
                            case "invalid_element":
                                return "".concat(a.origin, " daxilində yanlış dəyər")
                        }
                    }
                })()
            }
        }, "be", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: {
                                one: "сімвал",
                                few: "сімвалы",
                                many: "сімвалаў"
                            },
                            verb: "мець"
                        },
                        array: {
                            unit: {
                                one: "элемент",
                                few: "элементы",
                                many: "элементаў"
                            },
                            verb: "мець"
                        },
                        set: {
                            unit: {
                                one: "элемент",
                                few: "элементы",
                                many: "элементаў"
                            },
                            verb: "мець"
                        },
                        map: {
                            unit: {
                                one: "элемент",
                                few: "элементы",
                                many: "элементаў"
                            },
                            verb: "мець"
                        },
                        file: {
                            unit: {
                                one: "байт",
                                few: "байты",
                                many: "байтаў"
                            },
                            verb: "мець"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "увод",
                            email: "email адрас",
                            url: "URL",
                            emoji: "эмодзі",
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
                            datetime: "ISO дата і час",
                            date: "ISO дата",
                            time: "ISO час",
                            duration: "ISO працягласць",
                            ipv4: "IPv4 адрас",
                            ipv6: "IPv6 адрас",
                            mac: "MAC адрас",
                            cidrv4: "IPv4 дыяпазон",
                            cidrv6: "IPv6 дыяпазон",
                            base64: "радок у фармаце base64",
                            base64url: "радок у фармаце base64url",
                            json_string: "JSON радок",
                            e164: "нумар E.164",
                            credit_card: "нумар крэдытнай карты",
                            currency_code: "код валюты",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "увод"
                        },
                        d = {
                            nan: "NaN",
                            number: "лік",
                            array: "масіў"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Няправільны ўвод: чакаўся instanceof ".concat(a.expected, ", атрымана ").concat(g);
                                return "Няправільны ўвод: чакаўся ".concat(b, ", атрымана ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Няправільны ўвод: чакалася ".concat(ab(a.values[0]));
                                return "Няправільны варыянт: чакаўся адзін з ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) {
                                    let b = bM(Number(a.maximum), d.unit.one, d.unit.few, d.unit.many);
                                    return "Занадта вялікі: чакалася, што ".concat(null != (h = a.origin) ? h : "значэнне", " павінна ").concat(d.verb, " ").concat(c).concat(a.maximum.toString(), " ").concat(b)
                                }
                                return "Занадта вялікі: чакалася, што ".concat(null != (g = a.origin) ? g : "значэнне", " павінна быць ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) {
                                    let b = bM(Number(a.minimum), d.unit.one, d.unit.few, d.unit.many);
                                    return "Занадта малы: чакалася, што ".concat(a.origin, " павінна ").concat(d.verb, " ").concat(c).concat(a.minimum.toString(), " ").concat(b)
                                }
                                return "Занадта малы: чакалася, што ".concat(a.origin, " павінна быць ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Няправільны радок: павінен пачынацца з "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Няправільны радок: павінен заканчвацца на "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Няправільны радок: павінен змяшчаць "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Няправільны радок: павінен адпавядаць шаблону ".concat(a.pattern);
                                return "Няправільны ".concat(null != (i = c[a.format]) ? i : a.format);
                            case "not_multiple_of":
                                return "Няправільны лік: павінен быць кратным ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Нераспазнаны ".concat(a.keys.length > 1 ? "ключы" : "ключ", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Няправільны ключ у ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Няправільны ўвод";
                            case "invalid_element":
                                return "Няправільнае значэнне ў ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "bg", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "символа",
                            verb: "да съдържа"
                        },
                        file: {
                            unit: "байта",
                            verb: "да съдържа"
                        },
                        array: {
                            unit: "елемента",
                            verb: "да съдържа"
                        },
                        set: {
                            unit: "елемента",
                            verb: "да съдържа"
                        },
                        map: {
                            unit: "елемента",
                            verb: "да съдържа"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "вход",
                            email: "имейл адрес",
                            url: "URL",
                            emoji: "емоджи",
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
                            datetime: "ISO време",
                            date: "ISO дата",
                            time: "ISO време",
                            duration: "ISO продължителност",
                            ipv4: "IPv4 адрес",
                            ipv6: "IPv6 адрес",
                            mac: "MAC адрес",
                            cidrv4: "IPv4 диапазон",
                            cidrv6: "IPv6 диапазон",
                            base64: "base64-кодиран низ",
                            base64url: "base64url-кодиран низ",
                            json_string: "JSON низ",
                            e164: "E.164 номер",
                            credit_card: "номер на кредитна карта",
                            currency_code: "код на валута",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "вход"
                        },
                        d = {
                            nan: "NaN",
                            number: "число",
                            array: "масив"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Невалиден вход: очакван instanceof ".concat(a.expected, ", получен ").concat(g);
                                return "Невалиден вход: очакван ".concat(b, ", получен ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Невалиден вход: очакван ".concat(ab(a.values[0]));
                                return "Невалидна опция: очаквано едно от ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Твърде голямо: очаква се ".concat(null != (g = a.origin) ? g : "стойност", " да съдържа ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "елемента");
                                return "Твърде голямо: очаква се ".concat(null != (i = a.origin) ? i : "стойност", " да бъде ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Твърде малко: очаква се ".concat(a.origin, " да съдържа ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Твърде малко: очаква се ".concat(a.origin, " да бъде ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format": {
                                if ("starts_with" === a.format) return 'Невалиден низ: трябва да започва с "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Невалиден низ: трябва да завършва с "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Невалиден низ: трябва да включва "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Невалиден низ: трябва да съвпада с ".concat(a.pattern);
                                let b = "Невалиден";
                                return "emoji" === a.format && (b = "Невалидно"), "datetime" === a.format && (b = "Невалидно"), "date" === a.format && (b = "Невалидна"), "time" === a.format && (b = "Невалидно"), "duration" === a.format && (b = "Невалидна"), "".concat(b, " ").concat(null != (j = c[a.format]) ? j : a.format)
                            }
                            case "not_multiple_of":
                                return "Невалидно число: трябва да бъде кратно на ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Неразпознат".concat(a.keys.length > 1 ? "и" : "", " ключ").concat(a.keys.length > 1 ? "ове" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Невалиден ключ в ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Невалиден вход";
                            case "invalid_element":
                                return "Невалидна стойност в ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "bn", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "অক্ষর",
                            verb: "থাকতে হবে"
                        },
                        file: {
                            unit: "বাইট",
                            verb: "থাকতে হবে"
                        },
                        array: {
                            unit: "আইটেম",
                            verb: "থাকতে হবে"
                        },
                        set: {
                            unit: "আইটেম",
                            verb: "থাকতে হবে"
                        },
                        map: {
                            unit: "এন্ট্রি",
                            verb: "থাকতে হবে"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ইনপুট",
                            email: "ইমেইল ঠিকানা",
                            url: "URL",
                            emoji: "ইমোজি",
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
                            datetime: "ISO তারিখ ও সময়",
                            date: "ISO তারিখ",
                            time: "ISO সময়",
                            duration: "ISO সময়কাল",
                            ipv4: "IPv4 ঠিকানা",
                            ipv6: "IPv6 ঠিকানা",
                            mac: "MAC ঠিকানা",
                            cidrv4: "IPv4 রেঞ্জ",
                            cidrv6: "IPv6 রেঞ্জ",
                            base64: "base64-এনকোডেড স্ট্রিং",
                            base64url: "base64url-এনকোডেড স্ট্রিং",
                            json_string: "JSON স্ট্রিং",
                            e164: "E.164 নম্বর",
                            credit_card: "ক্রেডিট কার্ড নম্বর",
                            currency_code: "মুদ্রা কোড",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "ইনপুট"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                return "অবৈধ ইনপুট: প্রত্যাশিত ".concat(b, ", প্রাপ্ত ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "অবৈধ ইনপুট: প্রত্যাশিত ".concat(ab(a.values[0]));
                                return "অবৈধ অপশন: ".concat(t(a.values, " | "), " এর মধ্যে একটি প্রত্যাশিত");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "অনেক বড়: ".concat(null != (g = a.origin) ? g : "মান", " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "এলিমেন্ট", " হতে হবে");
                                return "অনেক বড়: ".concat(null != (i = a.origin) ? i : "মান", " ").concat(c).concat(a.maximum.toString(), " হতে হবে")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "অনেক ছোট: ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " হতে হবে");
                                return "অনেক ছোট: ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " হতে হবে")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'অবৈধ স্ট্রিং: "'.concat(a.prefix, '" দিয়ে শুরু হতে হবে');
                                if ("ends_with" === a.format) return 'অবৈধ স্ট্রিং: "'.concat(a.suffix, '" দিয়ে শেষ হতে হবে');
                                if ("includes" === a.format) return 'অবৈধ স্ট্রিং: "'.concat(a.includes, '" অন্তর্ভুক্ত থাকতে হবে');
                                if ("regex" === a.format) return "অবৈধ স্ট্রিং: ".concat(a.pattern, " প্যাটার্ন মিলতে হবে");
                                return "অবৈধ ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "অবৈধ নম্বর: ".concat(a.divisor, " এর গুণিতক হতে হবে");
                            case "unrecognized_keys":
                                return "অচেনা কী".concat(a.keys.length > 1 ? "গুলো" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " এ অবৈধ কী");
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "অবৈধ ডিসক্রিমিনেটর মান। প্রত্যাশিত ".concat(b)
                                }
                                return "অবৈধ ইনপুট";
                            case "invalid_element":
                                return "".concat(a.origin, " এ অবৈধ মান");
                            default:
                                return "অবৈধ ইনপুট"
                        }
                    }
                })()
            }
        }, "ca", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "caràcters",
                            verb: "contenir"
                        },
                        file: {
                            unit: "bytes",
                            verb: "contenir"
                        },
                        array: {
                            unit: "elements",
                            verb: "contenir"
                        },
                        set: {
                            unit: "elements",
                            verb: "contenir"
                        },
                        map: {
                            unit: "elements",
                            verb: "contenir"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "entrada",
                            email: "adreça electrònica",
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
                            datetime: "data i hora ISO",
                            date: "data ISO",
                            time: "hora ISO",
                            duration: "durada ISO",
                            ipv4: "adreça IPv4",
                            ipv6: "adreça IPv6",
                            mac: "adreça MAC",
                            cidrv4: "rang IPv4",
                            cidrv6: "rang IPv6",
                            base64: "cadena codificada en base64",
                            base64url: "cadena codificada en base64url",
                            json_string: "cadena JSON",
                            e164: "número E.164",
                            credit_card: "número de targeta de crèdit",
                            currency_code: "codi de moneda",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "entrada"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Tipus invàlid: s'esperava instanceof ".concat(a.expected, ", s'ha rebut ").concat(g);
                                return "Tipus invàlid: s'esperava ".concat(b, ", s'ha rebut ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Valor invàlid: s'esperava ".concat(ab(a.values[0]));
                                return "Opció invàlida: s'esperava una de ".concat(t(a.values, " o "));
                            case "too_big": {
                                let c = a.inclusive ? "com a màxim" : "menys de",
                                    d = b(a.origin);
                                if (d) return "Massa gran: s'esperava que ".concat(null != (g = a.origin) ? g : "el valor", " contingués ").concat(c, " ").concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elements");
                                return "Massa gran: s'esperava que ".concat(null != (i = a.origin) ? i : "el valor", " fos ").concat(c, " ").concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? "com a mínim" : "més de",
                                    d = b(a.origin);
                                if (d) return "Massa petit: s'esperava que ".concat(a.origin, " contingués ").concat(c, " ").concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Massa petit: s'esperava que ".concat(a.origin, " fos ").concat(c, " ").concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Format invàlid: ha de començar amb "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return "Format invàlid: ha d'acabar amb \"".concat(a.suffix, '"');
                                if ("includes" === a.format) return "Format invàlid: ha d'incloure \"".concat(a.includes, '"');
                                if ("regex" === a.format) return "Format invàlid: ha de coincidir amb el patró ".concat(a.pattern);
                                return "Format invàlid per a ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Número invàlid: ha de ser múltiple de ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Clau".concat(a.keys.length > 1 ? "s" : "", " no reconeguda").concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Clau invàlida a ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Entrada invàlida";
                            case "invalid_element":
                                return "Element invàlid a ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "ckb", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "پیت",
                            verb: "بێت"
                        },
                        file: {
                            unit: "بایت",
                            verb: "بێت"
                        },
                        array: {
                            unit: "دانە",
                            verb: "بێت"
                        },
                        set: {
                            unit: "دانە",
                            verb: "بێت"
                        },
                        map: {
                            unit: "دانە",
                            verb: "بێت"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "regex",
                            email: "ئیمەیڵ",
                            url: "بەستەر (URL)",
                            emoji: "ئیمۆجی",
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
                            datetime: "ڕێکەوت و کات",
                            date: "ڕێکەوت",
                            time: "کات",
                            duration: "ماوە",
                            ipv4: "ناونیشانی IPv4",
                            ipv6: "ناونیشانی IPv6",
                            mac: "ناونیشانی MAC",
                            cidrv4: "مەودای IPv4",
                            cidrv6: "مەودای IPv6",
                            base64: "دەقی base64",
                            base64url: "دەقی base64url",
                            json_string: "دەقی JSON",
                            e164: "ژمارەی E.164",
                            credit_card: "ژمارەی کارتی کرێدیت",
                            currency_code: "کۆدی دراو",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "تێکردە"
                        },
                        d = {
                            nan: "NaN",
                            string: "نووسین",
                            number: "ژمارە",
                            boolean: "boolean",
                            array: "array",
                            object: "object",
                            date: "ڕێکەوت",
                            integer: "ژمارە",
                            float: "ژمارە",
                            null: "null",
                            undefined: "undefined",
                            function: "function",
                            symbol: "symbol",
                            unknown: "unknown",
                            promise: "promise",
                            void: "void",
                            never: "never",
                            map: "map",
                            set: "set"
                        };
                    return a => {
                        var e, f, g;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c,
                                    h = ["ا", "و", "ۆ", "وو", "ە", "ی", "ێ"].some(a => g.endsWith(a)) ? "یە" : "ە",
                                    i = /^[a-zA-Z]+$/.test(g);
                                if ("null" === c || "undefined" === c) return "داواکراوە";
                                return "چاوەڕوانکراوە ".concat(b, " بێت، بەڵام ").concat(g).concat(i ? "" : h)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "بەهاکە نادرووستە: چاوەڕوانکراوە ".concat(ab(a.values[0]), " بێت");
                                return "هەڵبژاردەی نادروست: چاوەڕوانکراوە یەکێک بێت لە ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = b(a.origin);
                                if (c) return "پێویستە بە لایەنی زۆرەوە ".concat(a.maximum.toString(), " ").concat(c.unit, " ").concat(c.verb);
                                return "پێویستە بە لایەنی زۆرەوە ".concat(a.maximum.toString(), " بێت")
                            }
                            case "too_small": {
                                let c = b(a.origin);
                                if (c) return "پێویستە بە لایەنی کەمەوە ".concat(a.minimum.toString(), " ").concat(c.unit, " ").concat(c.verb);
                                return "پێویستە بە لایەنی کەمەوە ".concat(a.minimum.toString(), " بێت")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'دەقی نادروست: پێویستە دەستپێبکات بە "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'دەقی نادروست: پێویستە کۆتاییبێت بە "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'دەقی نادروست: پێویستە "'.concat(a.includes, '" لەخۆبگرێت');
                                if ("regex" === a.format) return "دەقی نادروست: پێویستە لەگەڵ پاتێرنی ".concat(a.pattern, " بگونجێت");
                                return "بەهای ".concat(null != (g = c[a.format]) ? g : a.format, " نادروستە");
                            case "not_multiple_of":
                                return "ژمارەی نادروست: دەبێت چەند هێندە بێت بۆ ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "کلیلی نەناسراو: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "کلیلی نادروست لە ".concat(a.origin);
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "بەهای نەناسراو هەیە. بەهای چاوەڕوانکراو: ".concat(b)
                                }
                                return "یەکگرتنی نادروست";
                            case "invalid_element":
                                return "".concat(a.origin, " بەهاکە نادروستە");
                            default:
                                return "تێکردەی نادروست"
                        }
                    }
                })()
            }
        }, "cs", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "znaků",
                            verb: "mít"
                        },
                        file: {
                            unit: "bajtů",
                            verb: "mít"
                        },
                        array: {
                            unit: "prvků",
                            verb: "mít"
                        },
                        set: {
                            unit: "prvků",
                            verb: "mít"
                        },
                        map: {
                            unit: "prvků",
                            verb: "mít"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "regulární výraz",
                            email: "e-mailová adresa",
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
                            datetime: "datum a čas ve formátu ISO",
                            date: "datum ve formátu ISO",
                            time: "čas ve formátu ISO",
                            duration: "doba trvání ISO",
                            ipv4: "IPv4 adresa",
                            ipv6: "IPv6 adresa",
                            mac: "MAC adresa",
                            cidrv4: "rozsah IPv4",
                            cidrv6: "rozsah IPv6",
                            base64: "řetězec zakódovaný ve formátu base64",
                            base64url: "řetězec zakódovaný ve formátu base64url",
                            json_string: "řetězec ve formátu JSON",
                            e164: "číslo E.164",
                            credit_card: "číslo kreditní karty",
                            currency_code: "kód měny",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "vstup"
                        },
                        d = {
                            nan: "NaN",
                            number: "číslo",
                            string: "řetězec",
                            function: "funkce",
                            array: "pole"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l, m;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Neplatný vstup: očekáváno instanceof ".concat(a.expected, ", obdrženo ").concat(g);
                                return "Neplatný vstup: očekáváno ".concat(b, ", obdrženo ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Neplatný vstup: očekáváno ".concat(ab(a.values[0]));
                                return "Neplatná možnost: očekávána jedna z hodnot ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Hodnota je příliš velká: ".concat(null != (h = a.origin) ? h : "hodnota", " musí mít ").concat(c).concat(a.maximum.toString(), " ").concat(null != (i = d.unit) ? i : "prvků");
                                return "Hodnota je příliš velká: ".concat(null != (g = a.origin) ? g : "hodnota", " musí být ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Hodnota je příliš malá: ".concat(null != (k = a.origin) ? k : "hodnota", " musí mít ").concat(c).concat(a.minimum.toString(), " ").concat(null != (l = d.unit) ? l : "prvků");
                                return "Hodnota je příliš malá: ".concat(null != (j = a.origin) ? j : "hodnota", " musí být ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Neplatný řetězec: musí začínat na "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Neplatný řetězec: musí končit na "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Neplatný řetězec: musí obsahovat "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Neplatný řetězec: musí odpovídat vzoru ".concat(a.pattern);
                                return "Neplatný formát ".concat(null != (m = c[a.format]) ? m : a.format);
                            case "not_multiple_of":
                                return "Neplatné číslo: musí být násobkem ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Neznámé klíče: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Neplatný klíč v ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Neplatný vstup";
                            case "invalid_element":
                                return "Neplatná hodnota v ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "da", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "tegn",
                            verb: "havde"
                        },
                        file: {
                            unit: "bytes",
                            verb: "havde"
                        },
                        array: {
                            unit: "elementer",
                            verb: "indeholdt"
                        },
                        set: {
                            unit: "elementer",
                            verb: "indeholdt"
                        },
                        map: {
                            unit: "elementer",
                            verb: "indeholdt"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "input",
                            email: "e-mailadresse",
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
                            datetime: "ISO dato- og klokkeslæt",
                            date: "ISO-dato",
                            time: "ISO-klokkeslæt",
                            duration: "ISO-varighed",
                            ipv4: "IPv4-adresse",
                            ipv6: "IPv6-adresse",
                            mac: "MAC-adresse",
                            cidrv4: "IPv4-spektrum",
                            cidrv6: "IPv6-spektrum",
                            base64: "base64-kodet streng",
                            base64url: "base64url-kodet streng",
                            json_string: "JSON-streng",
                            e164: "E.164-nummer",
                            credit_card: "kreditkortnummer",
                            currency_code: "valutakode",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "input"
                        },
                        d = {
                            nan: "NaN",
                            string: "streng",
                            number: "tal",
                            boolean: "boolean",
                            array: "liste",
                            object: "objekt",
                            set: "sæt",
                            file: "fil"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Ugyldigt input: forventede instanceof ".concat(a.expected, ", fik ").concat(g);
                                return "Ugyldigt input: forventede ".concat(b, ", fik ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Ugyldig værdi: forventede ".concat(ab(a.values[0]));
                                return "Ugyldigt valg: forventede en af følgende ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    e = b(a.origin),
                                    f = null != (g = d[a.origin]) ? g : a.origin;
                                if (e) return "For stor: forventede ".concat(null != f ? f : "value", " ").concat(e.verb, " ").concat(c, " ").concat(a.maximum.toString(), " ").concat(null != (h = e.unit) ? h : "elementer");
                                return "For stor: forventede ".concat(null != f ? f : "value", " havde ").concat(c, " ").concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    e = b(a.origin),
                                    f = null != (i = d[a.origin]) ? i : a.origin;
                                if (e) return "For lille: forventede ".concat(f, " ").concat(e.verb, " ").concat(c, " ").concat(a.minimum.toString(), " ").concat(e.unit);
                                return "For lille: forventede ".concat(f, " havde ").concat(c, " ").concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Ugyldig streng: skal starte med "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Ugyldig streng: skal ende med "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Ugyldig streng: skal indeholde "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Ugyldig streng: skal matche mønsteret ".concat(a.pattern);
                                return "Ugyldig ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Ugyldigt tal: skal være deleligt med ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "".concat(a.keys.length > 1 ? "Ukendte nøgler" : "Ukendt nøgle", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Ugyldig nøgle i ".concat(a.origin);
                            case "invalid_union":
                                return "Ugyldigt input: matcher ingen af de tilladte typer";
                            case "invalid_element":
                                return "Ugyldig værdi i ".concat(a.origin);
                            default:
                                return "Ugyldigt input"
                        }
                    }
                })()
            }
        }, "de", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "Zeichen",
                            verb: "zu haben"
                        },
                        file: {
                            unit: "Bytes",
                            verb: "zu haben"
                        },
                        array: {
                            unit: "Elemente",
                            verb: "zu haben"
                        },
                        set: {
                            unit: "Elemente",
                            verb: "zu haben"
                        },
                        map: {
                            unit: "Elemente",
                            verb: "zu haben"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "Eingabe",
                            email: "E-Mail-Adresse",
                            url: "URL",
                            emoji: "Emoji",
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
                            datetime: "ISO-Datum und -Uhrzeit",
                            date: "ISO-Datum",
                            time: "ISO-Uhrzeit",
                            duration: "ISO-Dauer",
                            ipv4: "IPv4-Adresse",
                            ipv6: "IPv6-Adresse",
                            mac: "MAC-Adresse",
                            cidrv4: "IPv4-Bereich",
                            cidrv6: "IPv6-Bereich",
                            base64: "Base64-codierter String",
                            base64url: "Base64-URL-codierter String",
                            json_string: "JSON-String",
                            e164: "E.164-Nummer",
                            credit_card: "Kreditkartennummer",
                            currency_code: "Währungscode",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "Eingabe"
                        },
                        d = {
                            nan: "NaN",
                            number: "Zahl",
                            array: "Array"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Ungültige Eingabe: erwartet instanceof ".concat(a.expected, ", erhalten ").concat(g);
                                return "Ungültige Eingabe: erwartet ".concat(b, ", erhalten ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Ungültige Eingabe: erwartet ".concat(ab(a.values[0]));
                                return "Ungültige Option: erwartet eine von ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Zu groß: erwartet, dass ".concat(null != (g = a.origin) ? g : "Wert", " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "Elemente", " hat");
                                return "Zu groß: erwartet, dass ".concat(null != (i = a.origin) ? i : "Wert", " ").concat(c).concat(a.maximum.toString(), " ist")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Zu klein: erwartet, dass ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " hat");
                                return "Zu klein: erwartet, dass ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ist")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Ungültiger String: muss mit "'.concat(a.prefix, '" beginnen');
                                if ("ends_with" === a.format) return 'Ungültiger String: muss mit "'.concat(a.suffix, '" enden');
                                if ("includes" === a.format) return 'Ungültiger String: muss "'.concat(a.includes, '" enthalten');
                                if ("regex" === a.format) return "Ungültiger String: muss dem Muster ".concat(a.pattern, " entsprechen");
                                return "Ungültig: ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Ungültige Zahl: muss ein Vielfaches von ".concat(a.divisor, " sein");
                            case "unrecognized_keys":
                                return "".concat(a.keys.length > 1 ? "Unbekannte Schlüssel" : "Unbekannter Schlüssel", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Ungültiger Schlüssel in ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Ungültige Eingabe";
                            case "invalid_element":
                                return "Ungültiger Wert in ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "el", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "χαρακτήρες",
                            verb: "να έχει"
                        },
                        file: {
                            unit: "bytes",
                            verb: "να έχει"
                        },
                        array: {
                            unit: "στοιχεία",
                            verb: "να έχει"
                        },
                        set: {
                            unit: "στοιχεία",
                            verb: "να έχει"
                        },
                        map: {
                            unit: "καταχωρήσεις",
                            verb: "να έχει"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "είσοδος",
                            email: "διεύθυνση email",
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
                            datetime: "ISO ημερομηνία και ώρα",
                            date: "ISO ημερομηνία",
                            time: "ISO ώρα",
                            duration: "ISO διάρκεια",
                            ipv4: "διεύθυνση IPv4",
                            ipv6: "διεύθυνση IPv6",
                            mac: "διεύθυνση MAC",
                            cidrv4: "εύρος IPv4",
                            cidrv6: "εύρος IPv6",
                            base64: "συμβολοσειρά κωδικοποιημένη σε base64",
                            base64url: "συμβολοσειρά κωδικοποιημένη σε base64url",
                            json_string: "συμβολοσειρά JSON",
                            e164: "αριθμός E.164",
                            credit_card: "αριθμός πιστωτικής κάρτας",
                            currency_code: "κωδικός νομίσματος",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "είσοδος"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if ("string" == typeof a.expected && /^[A-Z]/.test(a.expected)) return "Μη έγκυρη είσοδος: αναμενόταν instanceof ".concat(a.expected, ", λήφθηκε ").concat(g);
                                return "Μη έγκυρη είσοδος: αναμενόταν ".concat(b, ", λήφθηκε ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Μη έγκυρη είσοδος: αναμενόταν ".concat(ab(a.values[0]));
                                return "Μη έγκυρη επιλογή: αναμενόταν ένα από ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Πολύ μεγάλο: αναμενόταν ".concat(null != (g = a.origin) ? g : "τιμή", " να έχει ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "στοιχεία");
                                return "Πολύ μεγάλο: αναμενόταν ".concat(null != (i = a.origin) ? i : "τιμή", " να είναι ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Πολύ μικρό: αναμενόταν ".concat(a.origin, " να έχει ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Πολύ μικρό: αναμενόταν ".concat(a.origin, " να είναι ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Μη έγκυρη συμβολοσειρά: πρέπει να ξεκινά με "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Μη έγκυρη συμβολοσειρά: πρέπει να τελειώνει με "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Μη έγκυρη συμβολοσειρά: πρέπει να περιέχει "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Μη έγκυρη συμβολοσειρά: πρέπει να ταιριάζει με το μοτίβο ".concat(a.pattern);
                                return "Μη έγκυρο: ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Μη έγκυρος αριθμός: πρέπει να είναι πολλαπλάσιο του ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Άγνωστ".concat(a.keys.length > 1 ? "α" : "ο", " κλειδ").concat(a.keys.length > 1 ? "ιά" : "ί", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Μη έγκυρο κλειδί στο ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Μη έγκυρη είσοδος";
                            case "invalid_element":
                                return "Μη έγκυρη τιμή στο ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "en", 0, bN, "eo", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "karaktrojn",
                            verb: "havi"
                        },
                        file: {
                            unit: "bajtojn",
                            verb: "havi"
                        },
                        array: {
                            unit: "elementojn",
                            verb: "havi"
                        },
                        set: {
                            unit: "elementojn",
                            verb: "havi"
                        },
                        map: {
                            unit: "elementojn",
                            verb: "havi"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "enigo",
                            email: "retadreso",
                            url: "URL",
                            emoji: "emoĝio",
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
                            datetime: "ISO-datotempo",
                            date: "ISO-dato",
                            time: "ISO-tempo",
                            duration: "ISO-daŭro",
                            ipv4: "IPv4-adreso",
                            ipv6: "IPv6-adreso",
                            mac: "MAC-adreso",
                            cidrv4: "IPv4-rango",
                            cidrv6: "IPv6-rango",
                            base64: "64-ume kodita karaktraro",
                            base64url: "URL-64-ume kodita karaktraro",
                            json_string: "JSON-karaktraro",
                            e164: "E.164-nombro",
                            credit_card: "kreditkarta numero",
                            currency_code: "valuta kodo",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "enigo"
                        },
                        d = {
                            nan: "NaN",
                            number: "nombro",
                            array: "tabelo",
                            null: "senvalora"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Nevalida enigo: atendiĝis instanceof ".concat(a.expected, ", riceviĝis ").concat(g);
                                return "Nevalida enigo: atendiĝis ".concat(b, ", riceviĝis ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Nevalida enigo: atendiĝis ".concat(ab(a.values[0]));
                                return "Nevalida opcio: atendiĝis unu el ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Tro granda: atendiĝis ke ".concat(null != (g = a.origin) ? g : "valoro", " havu ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elementojn");
                                return "Tro granda: atendiĝis ke ".concat(null != (i = a.origin) ? i : "valoro", " havu ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Tro malgranda: atendiĝis ke ".concat(a.origin, " havu ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Tro malgranda: atendiĝis ke ".concat(a.origin, " estu ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Nevalida karaktraro: devas komenciĝi per "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Nevalida karaktraro: devas finiĝi per "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Nevalida karaktraro: devas inkluzivi "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Nevalida karaktraro: devas kongrui kun la modelo ".concat(a.pattern);
                                return "Nevalida ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Nevalida nombro: devas esti oblo de ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Nekonata".concat(a.keys.length > 1 ? "j" : "", " ŝlosilo").concat(a.keys.length > 1 ? "j" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Nevalida ŝlosilo en ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Nevalida enigo";
                            case "invalid_element":
                                return "Nevalida valoro en ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "es", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "caracteres",
                            verb: "tener"
                        },
                        file: {
                            unit: "bytes",
                            verb: "tener"
                        },
                        array: {
                            unit: "elementos",
                            verb: "tener"
                        },
                        set: {
                            unit: "elementos",
                            verb: "tener"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "entrada",
                            email: "dirección de correo electrónico",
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
                            datetime: "fecha y hora ISO",
                            date: "fecha ISO",
                            time: "hora ISO",
                            duration: "duración ISO",
                            ipv4: "dirección IPv4",
                            ipv6: "dirección IPv6",
                            mac: "dirección MAC",
                            cidrv4: "rango IPv4",
                            cidrv6: "rango IPv6",
                            base64: "cadena codificada en base64",
                            base64url: "URL codificada en base64",
                            json_string: "cadena JSON",
                            e164: "número E.164",
                            credit_card: "número de tarjeta de crédito",
                            currency_code: "código de moneda",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "entrada"
                        },
                        d = {
                            nan: "NaN",
                            string: "texto",
                            number: "número",
                            boolean: "booleano",
                            array: "arreglo",
                            object: "objeto",
                            set: "conjunto",
                            file: "archivo",
                            date: "fecha",
                            bigint: "número grande",
                            symbol: "símbolo",
                            undefined: "indefinido",
                            null: "nulo",
                            function: "función",
                            map: "mapa",
                            record: "registro",
                            tuple: "tupla",
                            enum: "enumeración",
                            union: "unión",
                            literal: "literal",
                            promise: "promesa",
                            void: "vacío",
                            never: "nunca",
                            unknown: "desconocido",
                            any: "cualquiera"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Entrada inválida: se esperaba instanceof ".concat(a.expected, ", recibido ").concat(g);
                                return "Entrada inválida: se esperaba ".concat(b, ", recibido ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Entrada inválida: se esperaba ".concat(ab(a.values[0]));
                                return "Opción inválida: se esperaba una de ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    e = b(a.origin),
                                    f = null != (g = d[a.origin]) ? g : a.origin;
                                if (e) return "Demasiado grande: se esperaba que ".concat(null != f ? f : "valor", " tuviera ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = e.unit) ? h : "elementos");
                                return "Demasiado grande: se esperaba que ".concat(null != f ? f : "valor", " fuera ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    e = b(a.origin),
                                    f = null != (i = d[a.origin]) ? i : a.origin;
                                if (e) return "Demasiado pequeño: se esperaba que ".concat(f, " tuviera ").concat(c).concat(a.minimum.toString(), " ").concat(e.unit);
                                return "Demasiado pequeño: se esperaba que ".concat(f, " fuera ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Cadena inválida: debe comenzar con "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Cadena inválida: debe terminar en "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Cadena inválida: debe incluir "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Cadena inválida: debe coincidir con el patrón ".concat(a.pattern);
                                return "Inválido ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Número inválido: debe ser múltiplo de ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Llave".concat(a.keys.length > 1 ? "s" : "", " desconocida").concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Llave inválida en ".concat(null != (k = d[a.origin]) ? k : a.origin);
                            case "invalid_union":
                            default:
                                return "Entrada inválida";
                            case "invalid_element":
                                return "Valor inválido en ".concat(null != (l = d[a.origin]) ? l : a.origin)
                        }
                    }
                })()
            }
        }, "fa", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "کاراکتر",
                            verb: "داشته باشد"
                        },
                        file: {
                            unit: "بایت",
                            verb: "داشته باشد"
                        },
                        array: {
                            unit: "آیتم",
                            verb: "داشته باشد"
                        },
                        set: {
                            unit: "آیتم",
                            verb: "داشته باشد"
                        },
                        map: {
                            unit: "آیتم",
                            verb: "داشته باشد"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ورودی",
                            email: "آدرس ایمیل",
                            url: "URL",
                            emoji: "ایموجی",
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
                            datetime: "تاریخ و زمان ایزو",
                            date: "تاریخ ایزو",
                            time: "زمان ایزو",
                            duration: "مدت زمان ایزو",
                            ipv4: "IPv4 آدرس",
                            ipv6: "IPv6 آدرس",
                            mac: "MAC آدرس",
                            cidrv4: "IPv4 دامنه",
                            cidrv6: "IPv6 دامنه",
                            base64: "base64-encoded رشته",
                            base64url: "base64url-encoded رشته",
                            json_string: "JSON رشته",
                            e164: "E.164 عدد",
                            credit_card: "شماره کارت اعتباری",
                            currency_code: "کد ارز",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "ورودی"
                        },
                        d = {
                            nan: "NaN",
                            number: "عدد",
                            array: "آرایه"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "ورودی نامعتبر: می‌بایست instanceof ".concat(a.expected, " می‌بود، ").concat(g, " دریافت شد");
                                return "ورودی نامعتبر: می‌بایست ".concat(b, " می‌بود، ").concat(g, " دریافت شد")
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "ورودی نامعتبر: می‌بایست ".concat(ab(a.values[0]), " می‌بود");
                                return "گزینه نامعتبر: می‌بایست یکی از ".concat(t(a.values, "|"), " می‌بود");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "خیلی بزرگ: ".concat(null != (h = a.origin) ? h : "مقدار", " باید ").concat(c).concat(a.maximum.toString(), " ").concat(null != (i = d.unit) ? i : "عنصر", " باشد");
                                return "خیلی بزرگ: ".concat(null != (g = a.origin) ? g : "مقدار", " باید ").concat(c).concat(a.maximum.toString(), " باشد")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "خیلی کوچک: ".concat(a.origin, " باید ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " باشد");
                                return "خیلی کوچک: ".concat(a.origin, " باید ").concat(c).concat(a.minimum.toString(), " باشد")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'رشته نامعتبر: باید با "'.concat(a.prefix, '" شروع شود');
                                if ("ends_with" === a.format) return 'رشته نامعتبر: باید با "'.concat(a.suffix, '" تمام شود');
                                if ("includes" === a.format) return 'رشته نامعتبر: باید شامل "'.concat(a.includes, '" باشد');
                                if ("regex" === a.format) return "رشته نامعتبر: باید با الگوی ".concat(a.pattern, " مطابقت داشته باشد");
                                return "".concat(null != (j = c[a.format]) ? j : a.format, " نامعتبر");
                            case "not_multiple_of":
                                return "عدد نامعتبر: باید مضرب ".concat(a.divisor, " باشد");
                            case "unrecognized_keys":
                                return "کلید".concat(a.keys.length > 1 ? "های" : "", " ناشناس: ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "کلید ناشناس در ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "ورودی نامعتبر";
                            case "invalid_element":
                                return "مقدار نامعتبر در ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "fi", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "merkkiä",
                            subject: "merkkijonon"
                        },
                        file: {
                            unit: "tavua",
                            subject: "tiedoston"
                        },
                        array: {
                            unit: "alkiota",
                            subject: "listan"
                        },
                        set: {
                            unit: "alkiota",
                            subject: "joukon"
                        },
                        map: {
                            unit: "alkiota",
                            subject: "kuvauksen"
                        },
                        number: {
                            unit: "",
                            subject: "luvun"
                        },
                        bigint: {
                            unit: "",
                            subject: "suuren kokonaisluvun"
                        },
                        int: {
                            unit: "",
                            subject: "kokonaisluvun"
                        },
                        date: {
                            unit: "",
                            subject: "päivämäärän"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "säännöllinen lauseke",
                            email: "sähköpostiosoite",
                            url: "URL-osoite",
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
                            datetime: "ISO-aikaleima",
                            date: "ISO-päivämäärä",
                            time: "ISO-aika",
                            duration: "ISO-kesto",
                            ipv4: "IPv4-osoite",
                            ipv6: "IPv6-osoite",
                            mac: "MAC-osoite",
                            cidrv4: "IPv4-alue",
                            cidrv6: "IPv6-alue",
                            base64: "base64-koodattu merkkijono",
                            base64url: "base64url-koodattu merkkijono",
                            json_string: "JSON-merkkijono",
                            e164: "E.164-luku",
                            credit_card: "luottokortin numero",
                            currency_code: "valuuttakoodi",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "templaattimerkkijono"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Virheellinen tyyppi: odotettiin instanceof ".concat(a.expected, ", oli ").concat(g);
                                return "Virheellinen tyyppi: odotettiin ".concat(b, ", oli ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Virheellinen syöte: täytyy olla ".concat(ab(a.values[0]));
                                return "Virheellinen valinta: täytyy olla yksi seuraavista: ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Liian suuri: ".concat(d.subject, " täytyy olla ").concat(c).concat(a.maximum.toString(), " ").concat(d.unit).trim();
                                return "Liian suuri: arvon täytyy olla ".concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Liian pieni: ".concat(d.subject, " täytyy olla ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit).trim();
                                return "Liian pieni: arvon täytyy olla ".concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Virheellinen syöte: täytyy alkaa "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Virheellinen syöte: täytyy loppua "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Virheellinen syöte: täytyy sisältää "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Virheellinen syöte: täytyy vastata säännöllistä lauseketta ".concat(a.pattern);
                                return "Virheellinen ".concat(null != (g = c[a.format]) ? g : a.format);
                            case "not_multiple_of":
                                return "Virheellinen luku: täytyy olla luvun ".concat(a.divisor, " monikerta");
                            case "unrecognized_keys":
                                return "".concat(a.keys.length > 1 ? "Tuntemattomat avaimet" : "Tuntematon avain", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Virheellinen avain tietueessa";
                            case "invalid_union":
                                return "Virheellinen unioni";
                            case "invalid_element":
                                return "Virheellinen arvo joukossa";
                            default:
                                return "Virheellinen syöte"
                        }
                    }
                })()
            }
        }, "fr", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "caractères",
                            verb: "avoir"
                        },
                        file: {
                            unit: "octets",
                            verb: "avoir"
                        },
                        array: {
                            unit: "éléments",
                            verb: "avoir"
                        },
                        set: {
                            unit: "éléments",
                            verb: "avoir"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "expression régulière",
                            email: "adresse e-mail",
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
                            datetime: "date et heure ISO",
                            date: "date ISO",
                            time: "heure ISO",
                            duration: "durée ISO",
                            ipv4: "adresse IPv4",
                            ipv6: "adresse IPv6",
                            mac: "adresse MAC",
                            cidrv4: "plage IPv4",
                            cidrv6: "plage IPv6",
                            base64: "chaîne de caractères encodée en base64",
                            base64url: "chaîne de caractères encodée en base64url",
                            json_string: "chaîne de caractères JSON",
                            e164: "numéro au format E.164",
                            credit_card: "numéro de carte de crédit",
                            currency_code: "code de devise",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "entrée"
                        },
                        d = {
                            string: "chaîne de caractères",
                            number: "nombre",
                            int: "entier",
                            boolean: "booléen",
                            bigint: "grand entier",
                            symbol: "symbole",
                            undefined: "indéfini",
                            null: "null",
                            never: "jamais",
                            void: "vide",
                            date: "date",
                            array: "tableau",
                            object: "objet",
                            tuple: "tuple",
                            record: "record",
                            map: "map",
                            set: "ensemble",
                            file: "fichier",
                            nonoptional: "non optionnel",
                            nan: "NaN",
                            function: "fonction"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Entrée invalide : instance de ".concat(a.expected, " attendu, ").concat(g, " reçu");
                                return "Entrée invalide : ".concat(b, " attendu, ").concat(g, " reçu")
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Entrée invalide : ".concat(ab(a.values[0]), " attendu");
                                return "Option invalide : une valeur parmi ".concat(t(a.values, "|"), " attendue");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    e = b(a.origin);
                                if (e) return "Trop grand : ".concat(null != (g = d[a.origin]) ? g : "valeur", " doit ").concat(e.verb, " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = e.unit) ? h : "élément(s)");
                                return "Trop grand : ".concat(null != (i = d[a.origin]) ? i : "valeur", " doit être ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    e = b(a.origin);
                                if (e) return "Trop petit : ".concat(null != (j = d[a.origin]) ? j : "valeur", " doit ").concat(e.verb, " ").concat(c).concat(a.minimum.toString(), " ").concat(e.unit);
                                return "Trop petit : ".concat(null != (k = d[a.origin]) ? k : "valeur", " doit être ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Chaîne de caractères invalide : doit commencer par "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Chaîne de caractères invalide : doit se terminer par "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Chaîne de caractères invalide : doit inclure "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Chaîne de caractères invalide : doit correspondre au motif ".concat(a.pattern);
                                return "".concat(null != (l = c[a.format]) ? l : a.format, " invalide");
                            case "not_multiple_of":
                                return "Nombre invalide : doit être un multiple de ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Clé".concat(a.keys.length > 1 ? "s" : "", " non reconnue").concat(a.keys.length > 1 ? "s" : "", " : ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Clé invalide dans ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Entrée invalide";
                            case "invalid_element":
                                return "Valeur invalide dans ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "frCA", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "caractères",
                            verb: "avoir"
                        },
                        file: {
                            unit: "octets",
                            verb: "avoir"
                        },
                        array: {
                            unit: "éléments",
                            verb: "avoir"
                        },
                        set: {
                            unit: "éléments",
                            verb: "avoir"
                        },
                        map: {
                            unit: "éléments",
                            verb: "avoir"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "entrée",
                            email: "adresse courriel",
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
                            datetime: "date-heure ISO",
                            date: "date ISO",
                            time: "heure ISO",
                            duration: "durée ISO",
                            ipv4: "adresse IPv4",
                            ipv6: "adresse IPv6",
                            mac: "adresse MAC",
                            cidrv4: "plage IPv4",
                            cidrv6: "plage IPv6",
                            base64: "chaîne encodée en base64",
                            base64url: "chaîne encodée en base64url",
                            json_string: "chaîne JSON",
                            e164: "numéro E.164",
                            credit_card: "numéro de carte de crédit",
                            currency_code: "code de devise",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "entrée"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Entrée invalide : attendu instanceof ".concat(a.expected, ", reçu ").concat(g);
                                return "Entrée invalide : attendu ".concat(b, ", reçu ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Entrée invalide : attendu ".concat(ab(a.values[0]));
                                return "Option invalide : attendu l'une des valeurs suivantes ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "≤" : "<",
                                    d = b(a.origin);
                                if (d) return "Trop grand : attendu que ".concat(null != (g = a.origin) ? g : "la valeur", " ait ").concat(c).concat(a.maximum.toString(), " ").concat(d.unit);
                                return "Trop grand : attendu que ".concat(null != (h = a.origin) ? h : "la valeur", " soit ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? "≥" : ">",
                                    d = b(a.origin);
                                if (d) return "Trop petit : attendu que ".concat(a.origin, " ait ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Trop petit : attendu que ".concat(a.origin, " soit ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Chaîne invalide : doit commencer par "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Chaîne invalide : doit se terminer par "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Chaîne invalide : doit inclure "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Chaîne invalide : doit correspondre au motif ".concat(a.pattern);
                                return "".concat(null != (i = c[a.format]) ? i : a.format, " invalide");
                            case "not_multiple_of":
                                return "Nombre invalide : doit être un multiple de ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Clé".concat(a.keys.length > 1 ? "s" : "", " non reconnue").concat(a.keys.length > 1 ? "s" : "", " : ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Clé invalide dans ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Entrée invalide";
                            case "invalid_element":
                                return "Valeur invalide dans ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "gu", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "અક્ષર",
                            verb: "હોવા જોઈએ"
                        },
                        file: {
                            unit: "બાયટ",
                            verb: "હોવા જોઈએ"
                        },
                        array: {
                            unit: "આઇટમ",
                            verb: "હોવા જોઈએ"
                        },
                        set: {
                            unit: "આઇટમ",
                            verb: "હોવા જોઈએ"
                        },
                        map: {
                            unit: "એન્ટ્રી",
                            verb: "હોવા જોઈએ"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ઇનપુટ",
                            email: "ઈમેઇલ એડ્રેસ",
                            url: "URL",
                            emoji: "ઇમોજી",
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
                            datetime: "ISO તારીખ અને સમય",
                            date: "ISO તારીખ",
                            time: "ISO સમય",
                            duration: "ISO અવધિ",
                            ipv4: "IPv4 એડ્રેસ",
                            ipv6: "IPv6 એડ્રેસ",
                            mac: "MAC એડ્રેસ",
                            cidrv4: "IPv4 શ્રેણી",
                            cidrv6: "IPv6 શ્રેણી",
                            base64: "base64-એન્કોડેડ સ્ટ્રિંગ",
                            base64url: "base64url-એન્કોડેડ સ્ટ્રિંગ",
                            json_string: "JSON સ્ટ્રિંગ",
                            e164: "E.164 નંબર",
                            credit_card: "ક્રેડિટ કાર્ડ નંબર",
                            currency_code: "ચલણ કોડ",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "ઇનપુટ"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                return "અમાન્ય ઇનપુટ: અપેક્ષિત ".concat(b, ", પ્રાપ્ત ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "અમાન્ય ઇનપુટ: અપેક્ષિત ".concat(ab(a.values[0]));
                                return "અમાન્ય વિકલ્પ: ".concat(t(a.values, " | "), " માધ્યમથી એક અપેક્ષિત");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "ખૂબ મોટું: ".concat(null != (g = a.origin) ? g : "મૂલ્ય", " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "એલિમેન્ટ", " હોવા જોઈએ");
                                return "ખૂબ મોટું: ".concat(null != (i = a.origin) ? i : "મૂલ્ય", " ").concat(c).concat(a.maximum.toString(), " હોવું જોઈએ")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "ખૂબ નાનું: ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " હોવા જોઈએ");
                                return "ખૂબ નાનું: ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " હોવું જોઈએ")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'અમાન્ય સ્ટ્રિંગ: "'.concat(a.prefix, '" થી શરૂ થવું જોઈએ');
                                if ("ends_with" === a.format) return 'અમાન્ય સ્ટ્રિંગ: "'.concat(a.suffix, '" પર સમાપ્ત થવું જોઈએ');
                                if ("includes" === a.format) return 'અમાન્ય સ્ટ્રિંગ: "'.concat(a.includes, '" શામેલ હોવું જોઈએ');
                                if ("regex" === a.format) return "અમાન્ય સ્ટ્રિંગ: પેટર્ન ".concat(a.pattern, " સાથે મેળ ખાવું જોઈએ");
                                return "અમાન્ય ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "અમાન્ય નંબર: ".concat(a.divisor, " નો ગુણાંક હોવો જોઈએ");
                            case "unrecognized_keys":
                                return "ઓળખી શકાતા નહીં તે કી".concat(a.keys.length > 1 ? "ઓ" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " માં અમાન્ય કી");
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "અમાન્ય ડિસ્ક્રિમિનેટર મૂલ્ય. અપેક્ષિત ".concat(b)
                                }
                                return "અમાન્ય ઇનપુટ";
                            case "invalid_element":
                                return "".concat(a.origin, " માં અમાન્ય મૂલ્ય");
                            default:
                                return "અમાન્ય ઇનપુટ"
                        }
                    }
                })()
            }
        }, "he", 0, function() {
            let a, b, c, d, e, f, g, h, i;
            return {
                localeError: (a = {
                    string: {
                        label: "מחרוזת",
                        gender: "f"
                    },
                    number: {
                        label: "מספר",
                        gender: "m"
                    },
                    boolean: {
                        label: "ערך בוליאני",
                        gender: "m"
                    },
                    bigint: {
                        label: "BigInt",
                        gender: "m"
                    },
                    date: {
                        label: "תאריך",
                        gender: "m"
                    },
                    array: {
                        label: "מערך",
                        gender: "m"
                    },
                    object: {
                        label: "אובייקט",
                        gender: "m"
                    },
                    null: {
                        label: "ערך ריק (null)",
                        gender: "m"
                    },
                    undefined: {
                        label: "ערך לא מוגדר (undefined)",
                        gender: "m"
                    },
                    symbol: {
                        label: "סימבול (Symbol)",
                        gender: "m"
                    },
                    function: {
                        label: "פונקציה",
                        gender: "f"
                    },
                    map: {
                        label: "מפה (Map)",
                        gender: "f"
                    },
                    set: {
                        label: "קבוצה (Set)",
                        gender: "f"
                    },
                    file: {
                        label: "קובץ",
                        gender: "m"
                    },
                    promise: {
                        label: "Promise",
                        gender: "m"
                    },
                    NaN: {
                        label: "NaN",
                        gender: "m"
                    },
                    unknown: {
                        label: "ערך לא ידוע",
                        gender: "m"
                    },
                    value: {
                        label: "ערך",
                        gender: "m"
                    }
                }, b = {
                    string: {
                        unit: "תווים",
                        shortLabel: "קצר",
                        longLabel: "ארוך"
                    },
                    file: {
                        unit: "בייטים",
                        shortLabel: "קטן",
                        longLabel: "גדול"
                    },
                    array: {
                        unit: "פריטים",
                        shortLabel: "קטן",
                        longLabel: "גדול"
                    },
                    set: {
                        unit: "פריטים",
                        shortLabel: "קטן",
                        longLabel: "גדול"
                    },
                    number: {
                        unit: "",
                        shortLabel: "קטן",
                        longLabel: "גדול"
                    }
                }, c = b => b ? a[b] : void 0, d = b => {
                    let d = c(b);
                    return d ? d.label : null != b ? b : a.unknown.label
                }, e = a => "ה".concat(d(a)), f = a => {
                    var b;
                    let d = c(a);
                    return "f" === (null != (b = null == d ? void 0 : d.gender) ? b : "m") ? "צריכה להיות" : "צריך להיות"
                }, g = a => {
                    var c;
                    return a && null != (c = b[a]) ? c : null
                }, h = {
                    regex: {
                        label: "קלט",
                        gender: "m"
                    },
                    email: {
                        label: "כתובת אימייל",
                        gender: "f"
                    },
                    url: {
                        label: "כתובת רשת",
                        gender: "f"
                    },
                    emoji: {
                        label: "אימוג'י",
                        gender: "m"
                    },
                    uuid: {
                        label: "UUID",
                        gender: "m"
                    },
                    uuidv4: {
                        label: "UUIDv4",
                        gender: "m"
                    },
                    uuidv6: {
                        label: "UUIDv6",
                        gender: "m"
                    },
                    nanoid: {
                        label: "nanoid",
                        gender: "m"
                    },
                    guid: {
                        label: "GUID",
                        gender: "m"
                    },
                    cuid: {
                        label: "cuid",
                        gender: "m"
                    },
                    cuid2: {
                        label: "cuid2",
                        gender: "m"
                    },
                    ulid: {
                        label: "ULID",
                        gender: "m"
                    },
                    xid: {
                        label: "XID",
                        gender: "m"
                    },
                    ksuid: {
                        label: "KSUID",
                        gender: "m"
                    },
                    datetime: {
                        label: "תאריך וזמן ISO",
                        gender: "m"
                    },
                    date: {
                        label: "תאריך ISO",
                        gender: "m"
                    },
                    time: {
                        label: "זמן ISO",
                        gender: "m"
                    },
                    duration: {
                        label: "משך זמן ISO",
                        gender: "m"
                    },
                    ipv4: {
                        label: "כתובת IPv4",
                        gender: "f"
                    },
                    ipv6: {
                        label: "כתובת IPv6",
                        gender: "f"
                    },
                    mac: {
                        label: "כתובת MAC",
                        gender: "f"
                    },
                    cidrv4: {
                        label: "טווח IPv4",
                        gender: "m"
                    },
                    cidrv6: {
                        label: "טווח IPv6",
                        gender: "m"
                    },
                    base64: {
                        label: "מחרוזת בבסיס 64",
                        gender: "f"
                    },
                    base64url: {
                        label: "מחרוזת בבסיס 64 לכתובות רשת",
                        gender: "f"
                    },
                    json_string: {
                        label: "מחרוזת JSON",
                        gender: "f"
                    },
                    e164: {
                        label: "מספר E.164",
                        gender: "m"
                    },
                    credit_card: {
                        label: "מספר כרטיס אשראי",
                        gender: "m"
                    },
                    currency_code: {
                        label: "קוד מטבע",
                        gender: "m"
                    },
                    iban: {
                        label: "IBAN",
                        gender: "m"
                    },
                    jwt: {
                        label: "JWT",
                        gender: "m"
                    },
                    template_literal: {
                        label: "קלט",
                        gender: "m"
                    },
                    ends_with: {
                        label: "קלט",
                        gender: "m"
                    },
                    includes: {
                        label: "קלט",
                        gender: "m"
                    },
                    lowercase: {
                        label: "קלט",
                        gender: "m"
                    },
                    starts_with: {
                        label: "קלט",
                        gender: "m"
                    },
                    uppercase: {
                        label: "קלט",
                        gender: "m"
                    }
                }, i = {
                    nan: "NaN"
                }, b => {
                    var c, j, k, l, m, n, o, p, q, r, s, u, v, w, x, y, z, A, B, C, D;
                    switch (b.code) {
                        case "invalid_type": {
                            let e = b.expected,
                                f = null != (c = i[null != e ? e : ""]) ? c : d(e),
                                g = ay(b.input),
                                h = null != (j = null != (k = i[g]) ? k : null == (l = a[g]) ? void 0 : l.label) ? j : g;
                            if (/^[A-Z]/.test(b.expected)) return "קלט לא תקין: צריך להיות instanceof ".concat(b.expected, ", התקבל ").concat(h);
                            return "קלט לא תקין: צריך להיות ".concat(f, ", התקבל ").concat(h)
                        }
                        case "invalid_value": {
                            if (1 === b.values.length) return "ערך לא תקין: הערך חייב להיות ".concat(ab(b.values[0]));
                            let a = b.values.map(a => ab(a));
                            if (2 === b.values.length) return "ערך לא תקין: האפשרויות המתאימות הן ".concat(a[0], " או ").concat(a[1]);
                            let c = a[a.length - 1],
                                d = a.slice(0, -1).join(", ");
                            return "ערך לא תקין: האפשרויות המתאימות הן ".concat(d, " או ").concat(c)
                        }
                        case "too_big": {
                            let a = g(b.origin),
                                c = e(null != (m = b.origin) ? m : "value");
                            if ("string" === b.origin) return "".concat(null != (p = null == a ? void 0 : a.longLabel) ? p : "ארוך", " מדי: ").concat(c, " צריכה להכיל ").concat(b.maximum.toString(), " ").concat(null != (q = null == a ? void 0 : a.unit) ? q : "", " ").concat(b.inclusive ? "או פחות" : "לכל היותר").trim();
                            if ("number" === b.origin) {
                                let a = b.inclusive ? "קטן או שווה ל-".concat(b.maximum) : "קטן מ-".concat(b.maximum);
                                return "גדול מדי: ".concat(c, " צריך להיות ").concat(a)
                            }
                            if ("array" === b.origin || "set" === b.origin) {
                                let d = "set" === b.origin ? "צריכה" : "צריך",
                                    e = b.inclusive ? "".concat(b.maximum, " ").concat(null != (r = null == a ? void 0 : a.unit) ? r : "", " או פחות") : "פחות מ-".concat(b.maximum, " ").concat(null != (s = null == a ? void 0 : a.unit) ? s : "");
                                return "גדול מדי: ".concat(c, " ").concat(d, " להכיל ").concat(e).trim()
                            }
                            let d = b.inclusive ? "<=" : "<",
                                h = f(null != (n = b.origin) ? n : "value");
                            if (null == a ? void 0 : a.unit) return "".concat(a.longLabel, " מדי: ").concat(c, " ").concat(h, " ").concat(d).concat(b.maximum.toString(), " ").concat(a.unit);
                            return "".concat(null != (o = null == a ? void 0 : a.longLabel) ? o : "גדול", " מדי: ").concat(c, " ").concat(h, " ").concat(d).concat(b.maximum.toString())
                        }
                        case "too_small": {
                            let a = g(b.origin),
                                c = e(null != (u = b.origin) ? u : "value");
                            if ("string" === b.origin) return "".concat(null != (x = null == a ? void 0 : a.shortLabel) ? x : "קצר", " מדי: ").concat(c, " צריכה להכיל ").concat(b.minimum.toString(), " ").concat(null != (y = null == a ? void 0 : a.unit) ? y : "", " ").concat(b.inclusive ? "או יותר" : "לפחות").trim();
                            if ("number" === b.origin) {
                                let a = b.inclusive ? "גדול או שווה ל-".concat(b.minimum) : "גדול מ-".concat(b.minimum);
                                return "קטן מדי: ".concat(c, " צריך להיות ").concat(a)
                            }
                            if ("array" === b.origin || "set" === b.origin) {
                                let d = "set" === b.origin ? "צריכה" : "צריך";
                                if (1 === b.minimum && b.inclusive) {
                                    let a = (b.origin, "לפחות פריט אחד");
                                    return "קטן מדי: ".concat(c, " ").concat(d, " להכיל ").concat(a)
                                }
                                let e = b.inclusive ? "".concat(b.minimum, " ").concat(null != (z = null == a ? void 0 : a.unit) ? z : "", " או יותר") : "יותר מ-".concat(b.minimum, " ").concat(null != (A = null == a ? void 0 : a.unit) ? A : "");
                                return "קטן מדי: ".concat(c, " ").concat(d, " להכיל ").concat(e).trim()
                            }
                            let d = b.inclusive ? ">=" : ">",
                                h = f(null != (v = b.origin) ? v : "value");
                            if (null == a ? void 0 : a.unit) return "".concat(a.shortLabel, " מדי: ").concat(c, " ").concat(h, " ").concat(d).concat(b.minimum.toString(), " ").concat(a.unit);
                            return "".concat(null != (w = null == a ? void 0 : a.shortLabel) ? w : "קטן", " מדי: ").concat(c, " ").concat(h, " ").concat(d).concat(b.minimum.toString())
                        }
                        case "invalid_format": {
                            if ("starts_with" === b.format) return 'המחרוזת חייבת להתחיל ב "'.concat(b.prefix, '"');
                            if ("ends_with" === b.format) return 'המחרוזת חייבת להסתיים ב "'.concat(b.suffix, '"');
                            if ("includes" === b.format) return 'המחרוזת חייבת לכלול "'.concat(b.includes, '"');
                            if ("regex" === b.format) return "המחרוזת חייבת להתאים לתבנית ".concat(b.pattern);
                            let a = h[b.format],
                                c = null != (B = null == a ? void 0 : a.label) ? B : b.format,
                                d = null != (C = null == a ? void 0 : a.gender) ? C : "m";
                            return "".concat(c, " לא ").concat("f" === d ? "תקינה" : "תקין")
                        }
                        case "not_multiple_of":
                            return "מספר לא תקין: חייב להיות מכפלה של ".concat(b.divisor);
                        case "unrecognized_keys":
                            return "מפתח".concat(b.keys.length > 1 ? "ות" : "", " לא מזוה").concat(b.keys.length > 1 ? "ים" : "ה", ": ").concat(t(b.keys, ", "));
                        case "invalid_key":
                            return "שדה לא תקין באובייקט";
                        case "invalid_union":
                        default:
                            return "קלט לא תקין";
                        case "invalid_element": {
                            let a = e(null != (D = b.origin) ? D : "array");
                            return "ערך לא תקין ב".concat(a)
                        }
                    }
                })
            }
        }, "hi", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "अक्षर",
                            verb: "रखने के लिए"
                        },
                        file: {
                            unit: "बाइट्स",
                            verb: "रखने के लिए"
                        },
                        array: {
                            unit: "तत्व",
                            verb: "रखने के लिए"
                        },
                        set: {
                            unit: "तत्व",
                            verb: "रखने के लिए"
                        },
                        map: {
                            unit: "प्रविष्टियाँ",
                            verb: "रखने के लिए"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "इनपुट",
                            email: "ईमेल पता",
                            url: "URL",
                            emoji: "इमोजी",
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
                            datetime: "ISO तिथि और समय",
                            date: "ISO तिथि",
                            time: "ISO समय",
                            duration: "ISO अवधि",
                            ipv4: "IPv4 पता",
                            ipv6: "IPv6 पता",
                            mac: "MAC पता",
                            cidrv4: "IPv4 श्रेणी",
                            cidrv6: "IPv6 श्रेणी",
                            base64: "Base64-एन्कोडेड स्ट्रिंग",
                            base64url: "Base64URL-एन्कोडेड स्ट्रिंग",
                            json_string: "JSON स्ट्रिंग",
                            e164: "E.164 संख्या",
                            credit_card: "क्रेडिट कार्ड संख्या",
                            currency_code: "मुद्रा कोड",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "इनपुट"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                return "अमान्य इनपुट: अपेक्षित ".concat(b, ", प्राप्त ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "अमान्य इनपुट: अपेक्षित ".concat(ab(a.values[0]));
                                return "अमान्य विकल्प: अपेक्षित मानों में से एक ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "बहुत बड़ा: अपेक्षित था कि ".concat(null != (g = a.origin) ? g : "मान", " में ").concat(c).concat(a.maximum, " ").concat(d.unit, " हों");
                                return "बहुत बड़ा: अपेक्षित था कि ".concat(null != (h = a.origin) ? h : "मान", " ").concat(c).concat(a.maximum, " हो")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "बहुत छोटा: अपेक्षित था कि ".concat(a.origin, " में ").concat(c).concat(a.minimum, " ").concat(d.unit, " हों");
                                return "बहुत छोटा: अपेक्षित था कि ".concat(a.origin, " ").concat(c).concat(a.minimum, " हो")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'अमान्य स्ट्रिंग: "'.concat(a.prefix, '" से शुरू होना चाहिए');
                                if ("ends_with" === a.format) return 'अमान्य स्ट्रिंग: "'.concat(a.suffix, '" पर समाप्त होना चाहिए');
                                if ("includes" === a.format) return 'अमान्य स्ट्रिंग: इसमें "'.concat(a.includes, '" शामिल होना चाहिए');
                                if ("regex" === a.format) return "अमान्य स्ट्रिंग: पैटर्न ".concat(a.pattern, " से मेल खाना चाहिए");
                                return "अमान्य ".concat(null != (i = c[a.format]) ? i : a.format);
                            case "not_multiple_of":
                                return "अमान्य संख्या: यह ".concat(a.divisor, " का गुणज होना चाहिए");
                            case "unrecognized_keys":
                                return "अपरिचित कुंजी".concat(a.keys.length > 1 ? "याँ" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "अमान्य कुंजी: ".concat(a.origin, " में");
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "अमान्य डिस्क्रिमिनेटर मान: अपेक्षित ".concat(b)
                                }
                                return "अमान्य इनपुट";
                            case "invalid_element":
                                return "अमान्य मान: ".concat(a.origin, " में");
                            default:
                                return "अमान्य इनपुट"
                        }
                    }
                })()
            }
        }, "hr", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "znakova",
                            verb: "imati"
                        },
                        file: {
                            unit: "bajtova",
                            verb: "imati"
                        },
                        array: {
                            unit: "stavki",
                            verb: "imati"
                        },
                        set: {
                            unit: "stavki",
                            verb: "imati"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "unos",
                            email: "email adresa",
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
                            datetime: "ISO datum i vrijeme",
                            date: "ISO datum",
                            time: "ISO vrijeme",
                            duration: "ISO trajanje",
                            ipv4: "IPv4 adresa",
                            ipv6: "IPv6 adresa",
                            mac: "MAC adresa",
                            cidrv4: "IPv4 raspon",
                            cidrv6: "IPv6 raspon",
                            base64: "base64 kodirani tekst",
                            base64url: "base64url kodirani tekst",
                            json_string: "JSON tekst",
                            e164: "E.164 broj",
                            credit_card: "broj kreditne kartice",
                            currency_code: "kod valute",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "unos"
                        },
                        d = {
                            nan: "NaN",
                            string: "tekst",
                            number: "broj",
                            boolean: "boolean",
                            array: "niz",
                            object: "objekt",
                            set: "skup",
                            file: "datoteka",
                            date: "datum",
                            bigint: "bigint",
                            symbol: "simbol",
                            undefined: "undefined",
                            null: "null",
                            function: "funkcija",
                            map: "mapa"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Neispravan unos: očekuje se instanceof ".concat(a.expected, ", a primljeno je ").concat(g);
                                return "Neispravan unos: očekuje se ".concat(b, ", a primljeno je ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Neispravna vrijednost: očekivano ".concat(ab(a.values[0]));
                                return "Neispravna opcija: očekivano jedno od ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    e = b(a.origin),
                                    f = null != (g = d[a.origin]) ? g : a.origin;
                                if (e) return "Preveliko: očekivano da ".concat(null != f ? f : "vrijednost", " ima ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = e.unit) ? h : "elemenata");
                                return "Preveliko: očekivano da ".concat(null != f ? f : "vrijednost", " bude ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    e = b(a.origin),
                                    f = null != (i = d[a.origin]) ? i : a.origin;
                                if (e) return "Premalo: očekivano da ".concat(f, " ima ").concat(c).concat(a.minimum.toString(), " ").concat(e.unit);
                                return "Premalo: očekivano da ".concat(f, " bude ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Neispravan tekst: mora započinjati s "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Neispravan tekst: mora završavati s "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Neispravan tekst: mora sadržavati "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Neispravan tekst: mora odgovarati uzorku ".concat(a.pattern);
                                return "Neispravna ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Neispravan broj: mora biti višekratnik od ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Neprepoznat".concat(a.keys.length > 1 ? "i ključevi" : " ključ", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Neispravan ključ u ".concat(null != (k = d[a.origin]) ? k : a.origin);
                            case "invalid_union":
                            default:
                                return "Neispravan unos";
                            case "invalid_element":
                                return "Neispravna vrijednost u ".concat(null != (l = d[a.origin]) ? l : a.origin)
                        }
                    }
                })()
            }
        }, "hu", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "karakter",
                            verb: "legyen"
                        },
                        file: {
                            unit: "byte",
                            verb: "legyen"
                        },
                        array: {
                            unit: "elem",
                            verb: "legyen"
                        },
                        set: {
                            unit: "elem",
                            verb: "legyen"
                        },
                        map: {
                            unit: "elem",
                            verb: "legyen"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "bemenet",
                            email: "email cím",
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
                            datetime: "ISO időbélyeg",
                            date: "ISO dátum",
                            time: "ISO idő",
                            duration: "ISO időintervallum",
                            ipv4: "IPv4 cím",
                            ipv6: "IPv6 cím",
                            mac: "MAC cím",
                            cidrv4: "IPv4 tartomány",
                            cidrv6: "IPv6 tartomány",
                            base64: "base64-kódolt string",
                            base64url: "base64url-kódolt string",
                            json_string: "JSON string",
                            e164: "E.164 szám",
                            credit_card: "hitelkártyaszám",
                            currency_code: "pénznemkód",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "bemenet"
                        },
                        d = {
                            nan: "NaN",
                            number: "szám",
                            array: "tömb"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Érvénytelen bemenet: a várt érték instanceof ".concat(a.expected, ", a kapott érték ").concat(g);
                                return "Érvénytelen bemenet: a várt érték ".concat(b, ", a kapott érték ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Érvénytelen bemenet: a várt érték ".concat(ab(a.values[0]));
                                return "Érvénytelen opció: valamelyik érték várt ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Túl nagy: ".concat(null != (g = a.origin) ? g : "érték", " mérete túl nagy ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elem");
                                return "Túl nagy: a bemeneti érték ".concat(null != (i = a.origin) ? i : "érték", " túl nagy: ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Túl kicsi: a bemeneti érték ".concat(a.origin, " mérete túl kicsi ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Túl kicsi: a bemeneti érték ".concat(a.origin, " túl kicsi ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Érvénytelen string: "'.concat(a.prefix, '" értékkel kell kezdődnie');
                                if ("ends_with" === a.format) return 'Érvénytelen string: "'.concat(a.suffix, '" értékkel kell végződnie');
                                if ("includes" === a.format) return 'Érvénytelen string: "'.concat(a.includes, '" értéket kell tartalmaznia');
                                if ("regex" === a.format) return "Érvénytelen string: ".concat(a.pattern, " mintának kell megfelelnie");
                                return "Érvénytelen ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Érvénytelen szám: ".concat(a.divisor, " többszörösének kell lennie");
                            case "unrecognized_keys":
                                return "Ismeretlen kulcs".concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Érvénytelen kulcs ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Érvénytelen bemenet";
                            case "invalid_element":
                                return "Érvénytelen érték: ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "hy", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: {
                                one: "նշան",
                                many: "նշաններ"
                            },
                            verb: "ունենալ"
                        },
                        file: {
                            unit: {
                                one: "բայթ",
                                many: "բայթեր"
                            },
                            verb: "ունենալ"
                        },
                        array: {
                            unit: {
                                one: "տարր",
                                many: "տարրեր"
                            },
                            verb: "ունենալ"
                        },
                        set: {
                            unit: {
                                one: "տարր",
                                many: "տարրեր"
                            },
                            verb: "ունենալ"
                        },
                        map: {
                            unit: {
                                one: "տարր",
                                many: "տարրեր"
                            },
                            verb: "ունենալ"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "մուտք",
                            email: "էլ. հասցե",
                            url: "URL",
                            emoji: "էմոջի",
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
                            datetime: "ISO ամսաթիվ և ժամ",
                            date: "ISO ամսաթիվ",
                            time: "ISO ժամ",
                            duration: "ISO տևողություն",
                            ipv4: "IPv4 հասցե",
                            ipv6: "IPv6 հասցե",
                            mac: "MAC հասցե",
                            cidrv4: "IPv4 միջակայք",
                            cidrv6: "IPv6 միջակայք",
                            base64: "base64 ձևաչափով տող",
                            base64url: "base64url ձևաչափով տող",
                            json_string: "JSON տող",
                            e164: "E.164 համար",
                            credit_card: "կրեդիտ քարտի համար",
                            currency_code: "արժույթի կոդ",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "մուտք"
                        },
                        d = {
                            nan: "NaN",
                            number: "թիվ",
                            array: "զանգված"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Սխալ մուտքագրում․ սպասվում էր instanceof ".concat(a.expected, ", ստացվել է ").concat(g);
                                return "Սխալ մուտքագրում․ սպասվում էր ".concat(b, ", ստացվել է ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Սխալ մուտքագրում․ սպասվում էր ".concat(ab(a.values[1]));
                                return "Սխալ տարբերակ․ սպասվում էր հետևյալներից մեկը՝ ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) {
                                    let b = bO(Number(a.maximum), d.unit.one, d.unit.many);
                                    return "Չափազանց մեծ արժեք․ սպասվում է, որ ".concat(bP(null != (h = a.origin) ? h : "արժեք"), " կունենա ").concat(c).concat(a.maximum.toString(), " ").concat(b)
                                }
                                return "Չափազանց մեծ արժեք․ սպասվում է, որ ".concat(bP(null != (g = a.origin) ? g : "արժեք"), " լինի ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) {
                                    let b = bO(Number(a.minimum), d.unit.one, d.unit.many);
                                    return "Չափազանց փոքր արժեք․ սպասվում է, որ ".concat(bP(a.origin), " կունենա ").concat(c).concat(a.minimum.toString(), " ").concat(b)
                                }
                                return "Չափազանց փոքր արժեք․ սպասվում է, որ ".concat(bP(a.origin), " լինի ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Սխալ տող․ պետք է սկսվի "'.concat(a.prefix, '"-ով');
                                if ("ends_with" === a.format) return 'Սխալ տող․ պետք է ավարտվի "'.concat(a.suffix, '"-ով');
                                if ("includes" === a.format) return 'Սխալ տող․ պետք է պարունակի "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Սխալ տող․ պետք է համապատասխանի ".concat(a.pattern, " ձևաչափին");
                                return "Սխալ ".concat(null != (i = c[a.format]) ? i : a.format);
                            case "not_multiple_of":
                                return "Սխալ թիվ․ պետք է բազմապատիկ լինի ".concat(a.divisor, "-ի");
                            case "unrecognized_keys":
                                return "Չճանաչված բանալի".concat(a.keys.length > 1 ? "ներ" : "", ". ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Սխալ բանալի ".concat(bP(a.origin), "-ում");
                            case "invalid_union":
                            default:
                                return "Սխալ մուտքագրում";
                            case "invalid_element":
                                return "Սխալ արժեք ".concat(bP(a.origin), "-ում")
                        }
                    }
                })()
            }
        }, "id", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "karakter",
                            verb: "memiliki"
                        },
                        file: {
                            unit: "byte",
                            verb: "memiliki"
                        },
                        array: {
                            unit: "item",
                            verb: "memiliki"
                        },
                        set: {
                            unit: "item",
                            verb: "memiliki"
                        },
                        map: {
                            unit: "item",
                            verb: "memiliki"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "input",
                            email: "alamat email",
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
                            datetime: "tanggal dan waktu format ISO",
                            date: "tanggal format ISO",
                            time: "jam format ISO",
                            duration: "durasi format ISO",
                            ipv4: "alamat IPv4",
                            ipv6: "alamat IPv6",
                            mac: "alamat MAC",
                            cidrv4: "rentang alamat IPv4",
                            cidrv6: "rentang alamat IPv6",
                            base64: "string dengan enkode base64",
                            base64url: "string dengan enkode base64url",
                            json_string: "string JSON",
                            e164: "angka E.164",
                            credit_card: "nomor kartu kredit",
                            currency_code: "kode mata uang",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "input"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Input tidak valid: diharapkan instanceof ".concat(a.expected, ", diterima ").concat(g);
                                return "Input tidak valid: diharapkan ".concat(b, ", diterima ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Input tidak valid: diharapkan ".concat(ab(a.values[0]));
                                return "Pilihan tidak valid: diharapkan salah satu dari ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Terlalu besar: diharapkan ".concat(null != (g = a.origin) ? g : "value", " memiliki ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elemen");
                                return "Terlalu besar: diharapkan ".concat(null != (i = a.origin) ? i : "value", " menjadi ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Terlalu kecil: diharapkan ".concat(a.origin, " memiliki ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Terlalu kecil: diharapkan ".concat(a.origin, " menjadi ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'String tidak valid: harus dimulai dengan "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'String tidak valid: harus berakhir dengan "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'String tidak valid: harus menyertakan "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "String tidak valid: harus sesuai pola ".concat(a.pattern);
                                return "".concat(null != (j = c[a.format]) ? j : a.format, " tidak valid");
                            case "not_multiple_of":
                                return "Angka tidak valid: harus kelipatan dari ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Kunci tidak dikenali ".concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Kunci tidak valid di ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Input tidak valid";
                            case "invalid_element":
                                return "Nilai tidak valid di ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "is", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "stafi",
                            verb: "að hafa"
                        },
                        file: {
                            unit: "bæti",
                            verb: "að hafa"
                        },
                        array: {
                            unit: "hluti",
                            verb: "að hafa"
                        },
                        set: {
                            unit: "hluti",
                            verb: "að hafa"
                        },
                        map: {
                            unit: "hluti",
                            verb: "að hafa"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "gildi",
                            email: "netfang",
                            url: "vefslóð",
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
                            datetime: "ISO dagsetning og tími",
                            date: "ISO dagsetning",
                            time: "ISO tími",
                            duration: "ISO tímalengd",
                            ipv4: "IPv4 address",
                            ipv6: "IPv6 address",
                            mac: "MAC address",
                            cidrv4: "IPv4 range",
                            cidrv6: "IPv6 range",
                            base64: "base64-encoded strengur",
                            base64url: "base64url-encoded strengur",
                            json_string: "JSON strengur",
                            e164: "E.164 tölugildi",
                            credit_card: "kreditkortanúmer",
                            currency_code: "gjaldmiðilskóði",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "gildi"
                        },
                        d = {
                            nan: "NaN",
                            number: "númer",
                            array: "fylki"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Rangt gildi: Þú slóst inn ".concat(g, " þar sem á að vera instanceof ").concat(a.expected);
                                return "Rangt gildi: Þú slóst inn ".concat(g, " þar sem á að vera ").concat(b)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Rangt gildi: gert ráð fyrir ".concat(ab(a.values[0]));
                                return "Ógilt val: má vera eitt af eftirfarandi ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Of stórt: gert er ráð fyrir að ".concat(null != (g = a.origin) ? g : "gildi", " hafi ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "hluti");
                                return "Of stórt: gert er ráð fyrir að ".concat(null != (i = a.origin) ? i : "gildi", " sé ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Of lítið: gert er ráð fyrir að ".concat(a.origin, " hafi ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Of lítið: gert er ráð fyrir að ".concat(a.origin, " sé ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Ógildur strengur: verður að byrja á "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Ógildur strengur: verður að enda á "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Ógildur strengur: verður að innihalda "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Ógildur strengur: verður að fylgja mynstri ".concat(a.pattern);
                                return "Rangt ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Röng tala: verður að vera margfeldi af ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Óþekkt ".concat(a.keys.length > 1 ? "ir lyklar" : "ur lykill", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Rangur lykill í ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Rangt gildi";
                            case "invalid_element":
                                return "Rangt gildi í ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "it", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "caratteri",
                            verb: "avere"
                        },
                        file: {
                            unit: "byte",
                            verb: "avere"
                        },
                        array: {
                            unit: "elementi",
                            verb: "avere"
                        },
                        set: {
                            unit: "elementi",
                            verb: "avere"
                        },
                        map: {
                            unit: "elementi",
                            verb: "avere"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "input",
                            email: "indirizzo email",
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
                            datetime: "data e ora ISO",
                            date: "data ISO",
                            time: "ora ISO",
                            duration: "durata ISO",
                            ipv4: "indirizzo IPv4",
                            ipv6: "indirizzo IPv6",
                            mac: "indirizzo MAC",
                            cidrv4: "intervallo IPv4",
                            cidrv6: "intervallo IPv6",
                            base64: "stringa codificata in base64",
                            base64url: "URL codificata in base64",
                            json_string: "stringa JSON",
                            e164: "numero E.164",
                            credit_card: "numero di carta di credito",
                            currency_code: "codice valuta",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "input"
                        },
                        d = {
                            nan: "NaN",
                            number: "numero",
                            array: "vettore"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Input non valido: atteso instanceof ".concat(a.expected, ", ricevuto ").concat(g);
                                return "Input non valido: atteso ".concat(b, ", ricevuto ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Input non valido: atteso ".concat(ab(a.values[0]));
                                return "Opzione non valida: atteso uno tra ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Troppo grande: ".concat(null != (g = a.origin) ? g : "valore", " deve avere ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elementi");
                                return "Troppo grande: ".concat(null != (i = a.origin) ? i : "valore", " deve essere ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Troppo piccolo: ".concat(a.origin, " deve avere ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Troppo piccolo: ".concat(a.origin, " deve essere ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Stringa non valida: deve iniziare con "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Stringa non valida: deve terminare con "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Stringa non valida: deve includere "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Stringa non valida: deve corrispondere al pattern ".concat(a.pattern);
                                return "Input non valido: ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Numero non valido: deve essere un multiplo di ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Chiav".concat(a.keys.length > 1 ? "i" : "e", " non riconosciut").concat(a.keys.length > 1 ? "e" : "a", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Chiave non valida in ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Input non valido";
                            case "invalid_element":
                                return "Valore non valido in ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "ja", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "文字",
                            verb: "である"
                        },
                        file: {
                            unit: "バイト",
                            verb: "である"
                        },
                        array: {
                            unit: "要素",
                            verb: "である"
                        },
                        set: {
                            unit: "要素",
                            verb: "である"
                        },
                        map: {
                            unit: "要素",
                            verb: "である"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "入力値",
                            email: "メールアドレス",
                            url: "URL",
                            emoji: "絵文字",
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
                            datetime: "ISO日時",
                            date: "ISO日付",
                            time: "ISO時刻",
                            duration: "ISO期間",
                            ipv4: "IPv4アドレス",
                            ipv6: "IPv6アドレス",
                            mac: "MACアドレス",
                            cidrv4: "IPv4範囲",
                            cidrv6: "IPv6範囲",
                            base64: "base64エンコード文字列",
                            base64url: "base64urlエンコード文字列",
                            json_string: "JSON文字列",
                            e164: "E.164番号",
                            credit_card: "クレジットカード番号",
                            currency_code: "通貨コード",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "入力値"
                        },
                        d = {
                            nan: "NaN",
                            number: "数値",
                            array: "配列"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "無効な入力: instanceof ".concat(a.expected, "が期待されましたが、").concat(g, "が入力されました");
                                return "無効な入力: ".concat(b, "が期待されましたが、").concat(g, "が入力されました")
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "無効な入力: ".concat(ab(a.values[0]), "が期待されました");
                                return "無効な選択: ".concat(t(a.values, "、"), "のいずれかである必要があります");
                            case "too_big": {
                                let c = a.inclusive ? "以下である" : "より小さい",
                                    d = b(a.origin);
                                if (d) return "大きすぎる値: ".concat(null != (g = a.origin) ? g : "値", "は").concat(a.maximum.toString()).concat(null != (h = d.unit) ? h : "要素").concat(c, "必要があります");
                                return "大きすぎる値: ".concat(null != (i = a.origin) ? i : "値", "は").concat(a.maximum.toString()).concat(c, "必要があります")
                            }
                            case "too_small": {
                                let c = a.inclusive ? "以上である" : "より大きい",
                                    d = b(a.origin);
                                if (d) return "小さすぎる値: ".concat(a.origin, "は").concat(a.minimum.toString()).concat(d.unit).concat(c, "必要があります");
                                return "小さすぎる値: ".concat(a.origin, "は").concat(a.minimum.toString()).concat(c, "必要があります")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return '無効な文字列: "'.concat(a.prefix, '"で始まる必要があります');
                                if ("ends_with" === a.format) return '無効な文字列: "'.concat(a.suffix, '"で終わる必要があります');
                                if ("includes" === a.format) return '無効な文字列: "'.concat(a.includes, '"を含む必要があります');
                                if ("regex" === a.format) return "無効な文字列: パターン".concat(a.pattern, "に一致する必要があります");
                                return "無効な".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "無効な数値: ".concat(a.divisor, "の倍数である必要があります");
                            case "unrecognized_keys":
                                return "認識されていないキー".concat(a.keys.length > 1 ? "群" : "", ": ").concat(t(a.keys, "、"));
                            case "invalid_key":
                                return "".concat(a.origin, "内の無効なキー");
                            case "invalid_union":
                            default:
                                return "無効な入力";
                            case "invalid_element":
                                return "".concat(a.origin, "内の無効な値")
                        }
                    }
                })()
            }
        }, "ka", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "სიმბოლო",
                            verb: "უნდა შეიცავდეს"
                        },
                        file: {
                            unit: "ბაიტი",
                            verb: "უნდა შეიცავდეს"
                        },
                        array: {
                            unit: "ელემენტი",
                            verb: "უნდა შეიცავდეს"
                        },
                        set: {
                            unit: "ელემენტი",
                            verb: "უნდა შეიცავდეს"
                        },
                        map: {
                            unit: "ელემენტი",
                            verb: "უნდა შეიცავდეს"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "შეყვანა",
                            email: "ელ-ფოსტის მისამართი",
                            url: "URL",
                            emoji: "ემოჯი",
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
                            datetime: "თარიღი-დრო",
                            date: "თარიღი",
                            time: "დრო",
                            duration: "ხანგრძლივობა",
                            ipv4: "IPv4 მისამართი",
                            ipv6: "IPv6 მისამართი",
                            mac: "MAC მისამართი",
                            cidrv4: "IPv4 დიაპაზონი",
                            cidrv6: "IPv6 დიაპაზონი",
                            base64: "base64-კოდირებული ველი",
                            base64url: "base64url-კოდირებული ველი",
                            json_string: "JSON ველი",
                            e164: "E.164 ნომერი",
                            credit_card: "საკრედიტო ბარათის ნომერი",
                            currency_code: "ვალუტის კოდი",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "შეყვანა"
                        },
                        d = {
                            nan: "NaN",
                            number: "რიცხვი",
                            string: "ველი",
                            boolean: "ბულეანი",
                            function: "ფუნქცია",
                            array: "მასივი"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "არასწორი შეყვანა: მოსალოდნელი instanceof ".concat(a.expected, ", მიღებული ").concat(g);
                                return "არასწორი შეყვანა: მოსალოდნელი ".concat(b, ", მიღებული ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "არასწორი შეყვანა: მოსალოდნელი ".concat(ab(a.values[0]));
                                return "არასწორი ვარიანტი: მოსალოდნელია ერთ-ერთი ".concat(t(a.values, "|"), "-დან");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "ზედმეტად დიდი: მოსალოდნელი ".concat(null != (g = a.origin) ? g : "მნიშვნელობა", " ").concat(d.verb, " ").concat(c).concat(a.maximum.toString(), " ").concat(d.unit);
                                return "ზედმეტად დიდი: მოსალოდნელი ".concat(null != (h = a.origin) ? h : "მნიშვნელობა", " იყოს ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "ზედმეტად პატარა: მოსალოდნელი ".concat(a.origin, " ").concat(d.verb, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "ზედმეტად პატარა: მოსალოდნელი ".concat(a.origin, " იყოს ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'არასწორი ველი: უნდა იწყებოდეს "'.concat(a.prefix, '"-ით');
                                if ("ends_with" === a.format) return 'არასწორი ველი: უნდა მთავრდებოდეს "'.concat(a.suffix, '"-ით');
                                if ("includes" === a.format) return 'არასწორი ველი: უნდა შეიცავდეს "'.concat(a.includes, '"-ს');
                                if ("regex" === a.format) return "არასწორი ველი: უნდა შეესაბამებოდეს შაბლონს ".concat(a.pattern);
                                return "არასწორი ".concat(null != (i = c[a.format]) ? i : a.format);
                            case "not_multiple_of":
                                return "არასწორი რიცხვი: უნდა იყოს ".concat(a.divisor, "-ის ჯერადი");
                            case "unrecognized_keys":
                                return "უცნობი გასაღებ".concat(a.keys.length > 1 ? "ები" : "ი", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "არასწორი გასაღები ".concat(a.origin, "-ში");
                            case "invalid_union":
                            default:
                                return "არასწორი შეყვანა";
                            case "invalid_element":
                                return "არასწორი მნიშვნელობა ".concat(a.origin, "-ში")
                        }
                    }
                })()
            }
        }, "kh", 0, function() {
            return bQ()
        }, "km", 0, bQ, "kn", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "ಅಕ್ಷರಗಳು",
                            verb: "ಹೊಂದಲು"
                        },
                        file: {
                            unit: "ಬೈಟ್‌ಗಳು",
                            verb: "ಹೊಂದಲು"
                        },
                        array: {
                            unit: "ವಸ್ತುಗಳು",
                            verb: "ಹೊಂದಲು"
                        },
                        set: {
                            unit: "ವಸ್ತುಗಳು",
                            verb: "ಹೊಂದಲು"
                        },
                        map: {
                            unit: "entries",
                            verb: "ಹೊಂದಲು"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ಇನ್ಪುಟ್",
                            email: "email ವಿಳಾಸ",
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
                            datetime: "ISO ದಿನಾಂಕದ ಸಮಯ",
                            date: "ISO ದಿನಾಂಕ",
                            time: "ISO ಸಮಯ",
                            duration: "ISO ಅವಧಿ",
                            ipv4: "IPv4 ವಿಳಾಸ",
                            ipv6: "IPv6 ವಿಳಾಸ",
                            mac: "MAC ವಿಳಾಸ",
                            cidrv4: "IPv4 ವ್ಯಾಪ್ತಿಯ",
                            cidrv6: "IPv6 ವ್ಯಾಪ್ತಿಯ",
                            base64: "base64-encodedಸ್ಟ್ರಿಂಗ್",
                            base64url: "base64url-encodedಸ್ಟ್ರಿಂಗ್",
                            json_string: "JSONಸ್ಟ್ರಿಂಗ್",
                            e164: "E.164 ಸಂಖ್ಯೆ",
                            credit_card: "ಕ್ರೆಡಿಟ್ ಕಾರ್ಡ್ ಸಂಖ್ಯೆ",
                            currency_code: "ಕರೆನ್ಸಿ ಕೋಡ್",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "ಇನ್ಪುಟ್"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                return "ಅಮಾನ್ಯ ಇನ್‌ಪುಟ್: ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ ".concat(b, ", ಸ್ವೀಕರಿಸಿದನು ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "ಅಮಾನ್ಯ ಇನ್‌ಪುಟ್: ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ ".concat(ab(a.values[0]));
                                return "ಅಮಾನ್ಯ ಆಯ್ಕೆ: ಇವುಗಳಲ್ಲಿ ಒಂದನ್ನು ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "ತುಂಬಾ ದೊಡ್ಡದು: ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ ".concat(null != (g = a.origin) ? g : "value", " ಹೊಂದಲು ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "ಅಂಶಗಳು");
                                return "ತುಂಬಾ ದೊಡ್ಡದು: ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ ".concat(null != (i = a.origin) ? i : "value", " ಎಂದು ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "ತುಂಬಾ ಚಿಕ್ಕದು: ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ ".concat(a.origin, " ಹೊಂದಲು ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "ತುಂಬಾ ಚಿಕ್ಕದು: ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ ".concat(a.origin, " ಎಂದು ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'ಅಮಾನ್ಯವಾದ ಸ್ಟ್ರಿಂಗ್: ಇದರೊಂದಿಗೆ ಪ್ರಾರಂಭಿಸಬೇಕು "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'ಅಮಾನ್ಯವಾದ ಸ್ಟ್ರಿಂಗ್: ಇದರೊಂದಿಗೆ ಕೊನೆಗೊಳ್ಳಬೇಕು "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'ಅಮಾನ್ಯ ಸ್ಟ್ರಿಂಗ್: ಒಳಗೊಂಡಿರಬೇಕು "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "ಅಮಾನ್ಯವಾದ ಸ್ಟ್ರಿಂಗ್: ಮಾದರಿಗೆ ಹೊಂದಿಕೆಯಾಗಬೇಕು ".concat(a.pattern);
                                return "ಅಮಾನ್ಯ ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "ಅಮಾನ್ಯ ಸಂಖ್ಯೆ: ಬಹುಸಂಖ್ಯೆಯಾಗಿರಬೇಕು ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "ಗುರುತಿಸಲಾಗದ ಕೀ ".concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "ಅಮಾನ್ಯವಾದ ಕೀ ಇನ್ ".concat(a.origin);
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "ಅಮಾನ್ಯ ತಾರತಮ್ಯ ಮೌಲ್ಯ. ನಿರೀಕ್ಷಿಸಲಾಗಿದೆ ".concat(b)
                                }
                                return "ಅಮಾನ್ಯ ಇನ್‌ಪುಟ್";
                            case "invalid_element":
                                return "ರಲ್ಲಿ ಅಮಾನ್ಯ ಮೌಲ್ಯ ".concat(a.origin);
                            default:
                                return "ಅಮಾನ್ಯ ಇನ್‌ಪುಟ್"
                        }
                    }
                })()
            }
        }, "ko", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "문자",
                            verb: "to have"
                        },
                        file: {
                            unit: "바이트",
                            verb: "to have"
                        },
                        array: {
                            unit: "개",
                            verb: "to have"
                        },
                        set: {
                            unit: "개",
                            verb: "to have"
                        },
                        map: {
                            unit: "개",
                            verb: "to have"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "입력",
                            email: "이메일 주소",
                            url: "URL",
                            emoji: "이모지",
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
                            datetime: "ISO 날짜시간",
                            date: "ISO 날짜",
                            time: "ISO 시간",
                            duration: "ISO 기간",
                            ipv4: "IPv4 주소",
                            ipv6: "IPv6 주소",
                            mac: "MAC 주소",
                            cidrv4: "IPv4 범위",
                            cidrv6: "IPv6 범위",
                            base64: "base64 인코딩 문자열",
                            base64url: "base64url 인코딩 문자열",
                            json_string: "JSON 문자열",
                            e164: "E.164 번호",
                            credit_card: "신용카드 번호",
                            currency_code: "통화 코드",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "입력"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l, m;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "잘못된 입력: 예상 타입은 instanceof ".concat(a.expected, ", 받은 타입은 ").concat(g, "입니다");
                                return "잘못된 입력: 예상 타입은 ".concat(b, ", 받은 타입은 ").concat(g, "입니다")
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "잘못된 입력: 값은 ".concat(ab(a.values[0]), " 이어야 합니다");
                                return "잘못된 옵션: ".concat(t(a.values, "또는 "), " 중 하나여야 합니다");
                            case "too_big": {
                                let c = a.inclusive ? "이하" : "미만",
                                    d = "미만" === c ? "이어야 합니다" : "여야 합니다",
                                    e = b(a.origin),
                                    f = null != (g = null == e ? void 0 : e.unit) ? g : "요소";
                                if (e) return "".concat(null != (h = a.origin) ? h : "값", "이 너무 큽니다: ").concat(a.maximum.toString()).concat(f, " ").concat(c).concat(d);
                                return "".concat(null != (i = a.origin) ? i : "값", "이 너무 큽니다: ").concat(a.maximum.toString(), " ").concat(c).concat(d)
                            }
                            case "too_small": {
                                let c = a.inclusive ? "이상" : "초과",
                                    d = "이상" === c ? "이어야 합니다" : "여야 합니다",
                                    e = b(a.origin),
                                    f = null != (j = null == e ? void 0 : e.unit) ? j : "요소";
                                if (e) return "".concat(null != (l = a.origin) ? l : "값", "이 너무 작습니다: ").concat(a.minimum.toString()).concat(f, " ").concat(c).concat(d);
                                return "".concat(null != (k = a.origin) ? k : "값", "이 너무 작습니다: ").concat(a.minimum.toString(), " ").concat(c).concat(d)
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return '잘못된 문자열: "'.concat(a.prefix, '"(으)로 시작해야 합니다');
                                if ("ends_with" === a.format) return '잘못된 문자열: "'.concat(a.suffix, '"(으)로 끝나야 합니다');
                                if ("includes" === a.format) return '잘못된 문자열: "'.concat(a.includes, '"을(를) 포함해야 합니다');
                                if ("regex" === a.format) return "잘못된 문자열: 정규식 ".concat(a.pattern, " 패턴과 일치해야 합니다");
                                return "잘못된 ".concat(null != (m = c[a.format]) ? m : a.format);
                            case "not_multiple_of":
                                return "잘못된 숫자: ".concat(a.divisor, "의 배수여야 합니다");
                            case "unrecognized_keys":
                                return "인식할 수 없는 키: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "잘못된 키: ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "잘못된 입력";
                            case "invalid_element":
                                return "잘못된 값: ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "lt", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: {
                                one: "simbolis",
                                few: "simboliai",
                                many: "simbolių"
                            },
                            verb: {
                                smaller: {
                                    inclusive: "turi būti ne ilgesnė kaip",
                                    notInclusive: "turi būti trumpesnė kaip"
                                },
                                bigger: {
                                    inclusive: "turi būti ne trumpesnė kaip",
                                    notInclusive: "turi būti ilgesnė kaip"
                                }
                            }
                        },
                        file: {
                            unit: {
                                one: "baitas",
                                few: "baitai",
                                many: "baitų"
                            },
                            verb: {
                                smaller: {
                                    inclusive: "turi būti ne didesnis kaip",
                                    notInclusive: "turi būti mažesnis kaip"
                                },
                                bigger: {
                                    inclusive: "turi būti ne mažesnis kaip",
                                    notInclusive: "turi būti didesnis kaip"
                                }
                            }
                        },
                        array: {
                            unit: {
                                one: "elementą",
                                few: "elementus",
                                many: "elementų"
                            },
                            verb: {
                                smaller: {
                                    inclusive: "turi turėti ne daugiau kaip",
                                    notInclusive: "turi turėti mažiau kaip"
                                },
                                bigger: {
                                    inclusive: "turi turėti ne mažiau kaip",
                                    notInclusive: "turi turėti daugiau kaip"
                                }
                            }
                        },
                        set: {
                            unit: {
                                one: "elementą",
                                few: "elementus",
                                many: "elementų"
                            },
                            verb: {
                                smaller: {
                                    inclusive: "turi turėti ne daugiau kaip",
                                    notInclusive: "turi turėti mažiau kaip"
                                },
                                bigger: {
                                    inclusive: "turi turėti ne mažiau kaip",
                                    notInclusive: "turi turėti daugiau kaip"
                                }
                            }
                        }
                    };

                    function b(b, c, d, e) {
                        var f;
                        let g = null != (f = a[b]) ? f : null;
                        return null === g ? g : {
                            unit: g.unit[c],
                            verb: g.verb[e][d ? "inclusive" : "notInclusive"]
                        }
                    }
                    let c = {
                            regex: "įvestis",
                            email: "el. pašto adresas",
                            url: "URL",
                            emoji: "jaustukas",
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
                            datetime: "ISO data ir laikas",
                            date: "ISO data",
                            time: "ISO laikas",
                            duration: "ISO trukmė",
                            ipv4: "IPv4 adresas",
                            ipv6: "IPv6 adresas",
                            mac: "MAC adresas",
                            cidrv4: "IPv4 tinklo prefiksas (CIDR)",
                            cidrv6: "IPv6 tinklo prefiksas (CIDR)",
                            base64: "base64 užkoduota eilutė",
                            base64url: "base64url užkoduota eilutė",
                            json_string: "JSON eilutė",
                            e164: "E.164 numeris",
                            credit_card: "kredito kortelės numeris",
                            currency_code: "valiutos kodas",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "įvestis"
                        },
                        d = {
                            nan: "NaN",
                            number: "skaičius",
                            bigint: "sveikasis skaičius",
                            string: "eilutė",
                            boolean: "loginė reikšmė",
                            undefined: "neapibrėžta reikšmė",
                            function: "funkcija",
                            symbol: "simbolis",
                            array: "masyvas",
                            object: "objektas",
                            null: "nulinė reikšmė"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l, m, n, o, p, q, r, s;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Gautas tipas ".concat(g, ", o tikėtasi - instanceof ").concat(a.expected);
                                return "Gautas tipas ".concat(g, ", o tikėtasi - ").concat(b)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Privalo būti ".concat(ab(a.values[0]));
                                return "Privalo būti vienas iš ".concat(t(a.values, "|"), " pasirinkimų");
                            case "too_big": {
                                let c = null != (g = d[a.origin]) ? g : a.origin,
                                    e = b(a.origin, bS(Number(a.maximum)), null != (h = a.inclusive) && h, "smaller");
                                if (null == e ? void 0 : e.verb) return "".concat(bR(null != (i = null != c ? c : a.origin) ? i : "reikšmė"), " ").concat(e.verb, " ").concat(a.maximum.toString(), " ").concat(null != (j = e.unit) ? j : "elementų");
                                let f = a.inclusive ? "ne didesnis kaip" : "mažesnis kaip";
                                return "".concat(bR(null != (k = null != c ? c : a.origin) ? k : "reikšmė"), " turi būti ").concat(f, " ").concat(a.maximum.toString(), " ").concat(null == e ? void 0 : e.unit)
                            }
                            case "too_small": {
                                let c = null != (l = d[a.origin]) ? l : a.origin,
                                    e = b(a.origin, bS(Number(a.minimum)), null != (m = a.inclusive) && m, "bigger");
                                if (null == e ? void 0 : e.verb) return "".concat(bR(null != (n = null != c ? c : a.origin) ? n : "reikšmė"), " ").concat(e.verb, " ").concat(a.minimum.toString(), " ").concat(null != (o = e.unit) ? o : "elementų");
                                let f = a.inclusive ? "ne mažesnis kaip" : "didesnis kaip";
                                return "".concat(bR(null != (p = null != c ? c : a.origin) ? p : "reikšmė"), " turi būti ").concat(f, " ").concat(a.minimum.toString(), " ").concat(null == e ? void 0 : e.unit)
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Eilutė privalo prasidėti "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Eilutė privalo pasibaigti "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Eilutė privalo įtraukti "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Eilutė privalo atitikti ".concat(a.pattern);
                                return "Neteisingas ".concat(null != (q = c[a.format]) ? q : a.format);
                            case "not_multiple_of":
                                return "Skaičius privalo būti ".concat(a.divisor, " kartotinis.");
                            case "unrecognized_keys":
                                return "Neatpažint".concat(a.keys.length > 1 ? "i" : "as", " rakt").concat(a.keys.length > 1 ? "ai" : "as", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Rastas klaidingas raktas";
                            case "invalid_union":
                            default:
                                return "Klaidinga įvestis";
                            case "invalid_element": {
                                let b = null != (r = d[a.origin]) ? r : a.origin;
                                return "".concat(bR(null != (s = null != b ? b : a.origin) ? s : "reikšmė"), " turi klaidingą įvestį")
                            }
                        }
                    }
                })()
            }
        }, "mk", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "знаци",
                            verb: "да имаат"
                        },
                        file: {
                            unit: "бајти",
                            verb: "да имаат"
                        },
                        array: {
                            unit: "ставки",
                            verb: "да имаат"
                        },
                        set: {
                            unit: "ставки",
                            verb: "да имаат"
                        },
                        map: {
                            unit: "ставки",
                            verb: "да имаат"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "внес",
                            email: "адреса на е-пошта",
                            url: "URL",
                            emoji: "емоџи",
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
                            datetime: "ISO датум и време",
                            date: "ISO датум",
                            time: "ISO време",
                            duration: "ISO времетраење",
                            ipv4: "IPv4 адреса",
                            ipv6: "IPv6 адреса",
                            mac: "MAC адреса",
                            cidrv4: "IPv4 опсег",
                            cidrv6: "IPv6 опсег",
                            base64: "base64-енкодирана низа",
                            base64url: "base64url-енкодирана низа",
                            json_string: "JSON низа",
                            e164: "E.164 број",
                            credit_card: "број на кредитна картичка",
                            currency_code: "код на валута",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "внес"
                        },
                        d = {
                            nan: "NaN",
                            number: "број",
                            array: "низа"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Грешен внес: се очекува instanceof ".concat(a.expected, ", примено ").concat(g);
                                return "Грешен внес: се очекува ".concat(b, ", примено ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Invalid input: expected ".concat(ab(a.values[0]));
                                return "Грешана опција: се очекува една ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Премногу голем: се очекува ".concat(null != (g = a.origin) ? g : "вредноста", " да има ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "елементи");
                                return "Премногу голем: се очекува ".concat(null != (i = a.origin) ? i : "вредноста", " да биде ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Премногу мал: се очекува ".concat(a.origin, " да има ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Премногу мал: се очекува ".concat(a.origin, " да биде ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Неважечка низа: мора да започнува со "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Неважечка низа: мора да завршува со "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Неважечка низа: мора да вклучува "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Неважечка низа: мора да одгоара на патернот ".concat(a.pattern);
                                return "Invalid ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Грешен број: мора да биде делив со ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "".concat(a.keys.length > 1 ? "Непрепознаени клучеви" : "Непрепознаен клуч", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Грешен клуч во ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Грешен внес";
                            case "invalid_element":
                                return "Грешна вредност во ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "ms", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "aksara",
                            verb: "mempunyai"
                        },
                        file: {
                            unit: "bait",
                            verb: "mempunyai"
                        },
                        array: {
                            unit: "elemen",
                            verb: "mempunyai"
                        },
                        set: {
                            unit: "elemen",
                            verb: "mempunyai"
                        },
                        map: {
                            unit: "elemen",
                            verb: "mempunyai"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "input",
                            email: "alamat e-mel",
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
                            datetime: "tarikh masa ISO",
                            date: "tarikh ISO",
                            time: "masa ISO",
                            duration: "tempoh ISO",
                            ipv4: "alamat IPv4",
                            ipv6: "alamat IPv6",
                            mac: "alamat MAC",
                            cidrv4: "julat IPv4",
                            cidrv6: "julat IPv6",
                            base64: "string dikodkan base64",
                            base64url: "string dikodkan base64url",
                            json_string: "string JSON",
                            e164: "nombor E.164",
                            credit_card: "nombor kad kredit",
                            currency_code: "kod mata wang",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "input"
                        },
                        d = {
                            nan: "NaN",
                            number: "nombor"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Input tidak sah: dijangka instanceof ".concat(a.expected, ", diterima ").concat(g);
                                return "Input tidak sah: dijangka ".concat(b, ", diterima ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Input tidak sah: dijangka ".concat(ab(a.values[0]));
                                return "Pilihan tidak sah: dijangka salah satu daripada ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Terlalu besar: dijangka ".concat(null != (g = a.origin) ? g : "nilai", " ").concat(d.verb, " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elemen");
                                return "Terlalu besar: dijangka ".concat(null != (i = a.origin) ? i : "nilai", " adalah ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Terlalu kecil: dijangka ".concat(a.origin, " ").concat(d.verb, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Terlalu kecil: dijangka ".concat(a.origin, " adalah ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'String tidak sah: mesti bermula dengan "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'String tidak sah: mesti berakhir dengan "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'String tidak sah: mesti mengandungi "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "String tidak sah: mesti sepadan dengan corak ".concat(a.pattern);
                                return "".concat(null != (j = c[a.format]) ? j : a.format, " tidak sah");
                            case "not_multiple_of":
                                return "Nombor tidak sah: perlu gandaan ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Kunci tidak dikenali: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Kunci tidak sah dalam ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Input tidak sah";
                            case "invalid_element":
                                return "Nilai tidak sah dalam ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "ne", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "अक्षर",
                            verb: "हुनुपर्छ"
                        },
                        file: {
                            unit: "बाइट",
                            verb: "हुनुपर्छ"
                        },
                        array: {
                            unit: "तत्व",
                            verb: "हुनुपर्छ"
                        },
                        set: {
                            unit: "तत्व",
                            verb: "हुनुपर्छ"
                        },
                        map: {
                            unit: "प्रविष्टि",
                            verb: "हुनुपर्छ"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "इनपुट",
                            email: "इमेल ठेगाना",
                            url: "URL",
                            emoji: "इमोजी",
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
                            datetime: "ISO मिति र समय",
                            date: "ISO मिति",
                            time: "ISO समय",
                            duration: "ISO अवधि",
                            ipv4: "IPv4 ठेगाना",
                            ipv6: "IPv6 ठेगाना",
                            mac: "MAC ठेगाना",
                            cidrv4: "IPv4 दायरा",
                            cidrv6: "IPv6 दायरा",
                            base64: "base64-इन्कोड गरिएको स्ट्रिङ",
                            base64url: "base64url-इन्कोड गरिएको स्ट्रिङ",
                            json_string: "JSON स्ट्रिङ",
                            e164: "E.164 नम्बर",
                            credit_card: "क्रेडिट कार्ड नम्बर",
                            currency_code: "मुद्रा कोड",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "इनपुट"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                return "अमान्य इनपुट: अपेक्षित ".concat(b, ", प्राप्त ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "अमान्य इनपुट: अपेक्षित ".concat(ab(a.values[0]));
                                return "अमान्य विकल्प: अपेक्षित मानहरू मध्ये एक ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "धेरै ठूलो: ".concat(null != (g = a.origin) ? g : "मान", " मा ").concat(c).concat(a.maximum.toString(), " ").concat(d.unit, " ").concat(d.verb);
                                return "धेरै ठूलो: ".concat(null != (h = a.origin) ? h : "मान", " ").concat(c).concat(a.maximum.toString(), " हुनुपर्छ")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "धेरै सानो: ".concat(a.origin, " मा ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " ").concat(d.verb);
                                return "धेरै सानो: ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " हुनुपर्छ")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'अमान्य स्ट्रिङ: "'.concat(a.prefix, '" बाट सुरु हुनुपर्छ');
                                if ("ends_with" === a.format) return 'अमान्य स्ट्रिङ: "'.concat(a.suffix, '" मा समाप्त हुनुपर्छ');
                                if ("includes" === a.format) return 'अमान्य स्ट्रिङ: "'.concat(a.includes, '" समावेश हुनुपर्छ');
                                if ("regex" === a.format) return "अमान्य स्ट्रिङ: ढाँचा ".concat(a.pattern, " सँग मेल खानुपर्छ");
                                return "अमान्य ".concat(null != (i = c[a.format]) ? i : a.format);
                            case "not_multiple_of":
                                return "अमान्य संख्या: ".concat(a.divisor, " को गुणज हुनुपर्छ");
                            case "unrecognized_keys":
                                return "अपरिचित कुञ्जी".concat(a.keys.length > 1 ? "हरू" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "अमान्य कुञ्जी: ".concat(a.origin, " मा");
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "अमान्य डिस्क्रिमिनेटर मान: अपेक्षित ".concat(b)
                                }
                                return "अमान्य इनपुट";
                            case "invalid_element":
                                return "अमान्य मान: ".concat(a.origin, " मा");
                            default:
                                return "अमान्य इनपुट"
                        }
                    }
                })()
            }
        }, "nl", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "tekens",
                            verb: "heeft"
                        },
                        file: {
                            unit: "bytes",
                            verb: "heeft"
                        },
                        array: {
                            unit: "elementen",
                            verb: "heeft"
                        },
                        set: {
                            unit: "elementen",
                            verb: "heeft"
                        },
                        map: {
                            unit: "elementen",
                            verb: "heeft"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "invoer",
                            email: "emailadres",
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
                            datetime: "ISO datum en tijd",
                            date: "ISO datum",
                            time: "ISO tijd",
                            duration: "ISO duur",
                            ipv4: "IPv4-adres",
                            ipv6: "IPv6-adres",
                            mac: "MAC-adres",
                            cidrv4: "IPv4-bereik",
                            cidrv6: "IPv6-bereik",
                            base64: "base64-gecodeerde tekst",
                            base64url: "base64 URL-gecodeerde tekst",
                            json_string: "JSON string",
                            e164: "E.164-nummer",
                            credit_card: "creditcardnummer",
                            currency_code: "valutacode",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "invoer"
                        },
                        d = {
                            nan: "NaN",
                            number: "getal"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Ongeldige invoer: verwacht instanceof ".concat(a.expected, ", ontving ").concat(g);
                                return "Ongeldige invoer: verwacht ".concat(b, ", ontving ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Ongeldige invoer: verwacht ".concat(ab(a.values[0]));
                                return "Ongeldige optie: verwacht één van ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin),
                                    e = "date" === a.origin ? "laat" : "string" === a.origin ? "lang" : "groot";
                                if (d) return "Te ".concat(e, ": verwacht dat ").concat(null != (g = a.origin) ? g : "waarde", " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elementen", " ").concat(d.verb);
                                return "Te ".concat(e, ": verwacht dat ").concat(null != (i = a.origin) ? i : "waarde", " ").concat(c).concat(a.maximum.toString(), " is")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin),
                                    e = "date" === a.origin ? "vroeg" : "string" === a.origin ? "kort" : "klein";
                                if (d) return "Te ".concat(e, ": verwacht dat ").concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " ").concat(d.verb);
                                return "Te ".concat(e, ": verwacht dat ").concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " is")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Ongeldige tekst: moet met "'.concat(a.prefix, '" beginnen');
                                if ("ends_with" === a.format) return 'Ongeldige tekst: moet op "'.concat(a.suffix, '" eindigen');
                                if ("includes" === a.format) return 'Ongeldige tekst: moet "'.concat(a.includes, '" bevatten');
                                if ("regex" === a.format) return "Ongeldige tekst: moet overeenkomen met patroon ".concat(a.pattern);
                                return "Ongeldig: ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Ongeldig getal: moet een veelvoud van ".concat(a.divisor, " zijn");
                            case "unrecognized_keys":
                                return "Onbekende key".concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Ongeldige key in ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Ongeldige invoer";
                            case "invalid_element":
                                return "Ongeldige waarde in ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "nn", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "teikn",
                            verb: "å ha"
                        },
                        file: {
                            unit: "bytes",
                            verb: "å ha"
                        },
                        array: {
                            unit: "element",
                            verb: "å innehalde"
                        },
                        set: {
                            unit: "element",
                            verb: "å innehalde"
                        },
                        map: {
                            unit: "element",
                            verb: "å innehalde"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "input",
                            email: "e-postadresse",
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
                            datetime: "ISO dato- og klokkeslett",
                            date: "ISO-dato",
                            time: "ISO-klokkeslett",
                            duration: "ISO-varigheit",
                            ipv4: "IPv4-adresse",
                            ipv6: "IPv6-adresse",
                            mac: "MAC-adresse",
                            cidrv4: "IPv4-spekter",
                            cidrv6: "IPv6-spekter",
                            base64: "base64-enkoda streng",
                            base64url: "base64url-enkoda streng",
                            json_string: "JSON-streng",
                            e164: "E.164-nummer",
                            credit_card: "kredittkortnummer",
                            currency_code: "valutakode",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "input"
                        },
                        d = {
                            nan: "NaN",
                            number: "tal",
                            array: "liste"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Ugyldig input: forventa instanceof ".concat(a.expected, ", fekk ").concat(g);
                                return "Ugyldig input: forventa ".concat(b, ", fekk ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Ugyldig verdi: forventa ".concat(ab(a.values[0]));
                                return "Ugyldig val: forventa eitt av ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "For stor(t): forventa ".concat(null != (g = a.origin) ? g : "value", " til å ha ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "element");
                                return "For stor(t): forventa ".concat(null != (i = a.origin) ? i : "value", " til å ha ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "For lite(n): forventa ".concat(a.origin, " til å ha ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "For lite(n): forventa ".concat(a.origin, " til å ha ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Ugyldig streng: må starte med "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Ugyldig streng: må slutte med "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Ugyldig streng: må innehalde "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Ugyldig streng: må matche mønsteret ".concat(a.pattern);
                                return "Ugyldig ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Ugyldig tal: må vere eit multiplum av ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "".concat(a.keys.length > 1 ? "Ukjende nøklar" : "Ukjend nøkkel", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Ugyldig nøkkel i ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Ugyldig input";
                            case "invalid_element":
                                return "Ugyldig verdi i ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "no", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "tegn",
                            verb: "å ha"
                        },
                        file: {
                            unit: "bytes",
                            verb: "å ha"
                        },
                        array: {
                            unit: "elementer",
                            verb: "å inneholde"
                        },
                        set: {
                            unit: "elementer",
                            verb: "å inneholde"
                        },
                        map: {
                            unit: "elementer",
                            verb: "å inneholde"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "input",
                            email: "e-postadresse",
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
                            datetime: "ISO dato- og klokkeslett",
                            date: "ISO-dato",
                            time: "ISO-klokkeslett",
                            duration: "ISO-varighet",
                            ipv4: "IPv4-adresse",
                            ipv6: "IPv6-adresse",
                            mac: "MAC-adresse",
                            cidrv4: "IPv4-spekter",
                            cidrv6: "IPv6-spekter",
                            base64: "base64-enkodet streng",
                            base64url: "base64url-enkodet streng",
                            json_string: "JSON-streng",
                            e164: "E.164-nummer",
                            credit_card: "kredittkortnummer",
                            currency_code: "valutakode",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "input"
                        },
                        d = {
                            nan: "NaN",
                            number: "tall",
                            array: "liste"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Ugyldig input: forventet instanceof ".concat(a.expected, ", fikk ").concat(g);
                                return "Ugyldig input: forventet ".concat(b, ", fikk ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Ugyldig verdi: forventet ".concat(ab(a.values[0]));
                                return "Ugyldig valg: forventet en av ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "For stor(t): forventet ".concat(null != (g = a.origin) ? g : "value", " til å ha ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elementer");
                                return "For stor(t): forventet ".concat(null != (i = a.origin) ? i : "value", " til å ha ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "For lite(n): forventet ".concat(a.origin, " til å ha ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "For lite(n): forventet ".concat(a.origin, " til å ha ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Ugyldig streng: må starte med "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Ugyldig streng: må ende med "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Ugyldig streng: må inneholde "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Ugyldig streng: må matche mønsteret ".concat(a.pattern);
                                return "Ugyldig ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Ugyldig tall: må være et multiplum av ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "".concat(a.keys.length > 1 ? "Ukjente nøkler" : "Ukjent nøkkel", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Ugyldig nøkkel i ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Ugyldig input";
                            case "invalid_element":
                                return "Ugyldig verdi i ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "ota", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "harf",
                            verb: "olmalıdır"
                        },
                        file: {
                            unit: "bayt",
                            verb: "olmalıdır"
                        },
                        array: {
                            unit: "unsur",
                            verb: "olmalıdır"
                        },
                        set: {
                            unit: "unsur",
                            verb: "olmalıdır"
                        },
                        map: {
                            unit: "unsur",
                            verb: "olmalıdır"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "giren",
                            email: "epostagâh",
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
                            datetime: "ISO hengâmı",
                            date: "ISO tarihi",
                            time: "ISO zamanı",
                            duration: "ISO müddeti",
                            ipv4: "IPv4 nişânı",
                            ipv6: "IPv6 nişânı",
                            mac: "MAC nişânı",
                            cidrv4: "IPv4 menzili",
                            cidrv6: "IPv6 menzili",
                            base64: "base64-şifreli metin",
                            base64url: "base64url-şifreli metin",
                            json_string: "JSON metin",
                            e164: "E.164 sayısı",
                            credit_card: "i'tibâr kartı numarası",
                            currency_code: "para birimi kodu",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "giren"
                        },
                        d = {
                            nan: "NaN",
                            number: "numara",
                            array: "saf",
                            null: "gayb"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Fâsit giren: umulan instanceof ".concat(a.expected, ", alınan ").concat(g);
                                return "Fâsit giren: umulan ".concat(b, ", alınan ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Fâsit giren: umulan ".concat(ab(a.values[0]));
                                return "Fâsit tercih: mûteberler ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Fazla büyük: ".concat(null != (g = a.origin) ? g : "value", ", ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elements", " sahip olmalıydı.");
                                return "Fazla büyük: ".concat(null != (i = a.origin) ? i : "value", ", ").concat(c).concat(a.maximum.toString(), " olmalıydı.")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Fazla küçük: ".concat(a.origin, ", ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " sahip olmalıydı.");
                                return "Fazla küçük: ".concat(a.origin, ", ").concat(c).concat(a.minimum.toString(), " olmalıydı.")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Fâsit metin: "'.concat(a.prefix, '" ile başlamalı.');
                                if ("ends_with" === a.format) return 'Fâsit metin: "'.concat(a.suffix, '" ile bitmeli.');
                                if ("includes" === a.format) return 'Fâsit metin: "'.concat(a.includes, '" ihtivâ etmeli.');
                                if ("regex" === a.format) return "Fâsit metin: ".concat(a.pattern, " nakşına uymalı.");
                                return "Fâsit ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Fâsit sayı: ".concat(a.divisor, " katı olmalıydı.");
                            case "unrecognized_keys":
                                return "Tanınmayan anahtar ".concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " için tanınmayan anahtar var.");
                            case "invalid_union":
                                return "Giren tanınamadı.";
                            case "invalid_element":
                                return "".concat(a.origin, " için tanınmayan kıymet var.");
                            default:
                                return "Kıymet tanınamadı."
                        }
                    }
                })()
            }
        }, "pl", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "znaków",
                            verb: "mieć"
                        },
                        file: {
                            unit: "bajtów",
                            verb: "mieć"
                        },
                        array: {
                            unit: "elementów",
                            verb: "mieć"
                        },
                        set: {
                            unit: "elementów",
                            verb: "mieć"
                        },
                        map: {
                            unit: "elementów",
                            verb: "mieć"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "wyrażenie",
                            email: "adres email",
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
                            datetime: "data i godzina w formacie ISO",
                            date: "data w formacie ISO",
                            time: "godzina w formacie ISO",
                            duration: "czas trwania ISO",
                            ipv4: "adres IPv4",
                            ipv6: "adres IPv6",
                            mac: "adres MAC",
                            cidrv4: "zakres IPv4",
                            cidrv6: "zakres IPv6",
                            base64: "ciąg znaków zakodowany w formacie base64",
                            base64url: "ciąg znaków zakodowany w formacie base64url",
                            json_string: "ciąg znaków w formacie JSON",
                            e164: "liczba E.164",
                            credit_card: "numer karty kredytowej",
                            currency_code: "kod waluty",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "wejście"
                        },
                        d = {
                            nan: "NaN",
                            number: "liczba",
                            array: "tablica"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l, m;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Nieprawidłowe dane wejściowe: oczekiwano instanceof ".concat(a.expected, ", otrzymano ").concat(g);
                                return "Nieprawidłowe dane wejściowe: oczekiwano ".concat(b, ", otrzymano ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Nieprawidłowe dane wejściowe: oczekiwano ".concat(ab(a.values[0]));
                                return "Nieprawidłowa opcja: oczekiwano jednej z wartości ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Za duża wartość: oczekiwano, że ".concat(null != (h = a.origin) ? h : "wartość", " będzie mieć ").concat(c).concat(a.maximum.toString(), " ").concat(null != (i = d.unit) ? i : "elementów");
                                return "Zbyt duż(y/a/e): oczekiwano, że ".concat(null != (g = a.origin) ? g : "wartość", " będzie wynosić ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Za mała wartość: oczekiwano, że ".concat(null != (k = a.origin) ? k : "wartość", " będzie mieć ").concat(c).concat(a.minimum.toString(), " ").concat(null != (l = d.unit) ? l : "elementów");
                                return "Zbyt mał(y/a/e): oczekiwano, że ".concat(null != (j = a.origin) ? j : "wartość", " będzie wynosić ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Nieprawidłowy ciąg znaków: musi zaczynać się od "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Nieprawidłowy ciąg znaków: musi kończyć się na "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Nieprawidłowy ciąg znaków: musi zawierać "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Nieprawidłowy ciąg znaków: musi odpowiadać wzorcowi ".concat(a.pattern);
                                return "Nieprawidłow(y/a/e) ".concat(null != (m = c[a.format]) ? m : a.format);
                            case "not_multiple_of":
                                return "Nieprawidłowa liczba: musi być wielokrotnością ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Nierozpoznane klucze".concat(a.keys.length > 1 ? "s" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Nieprawidłowy klucz w ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Nieprawidłowe dane wejściowe";
                            case "invalid_element":
                                return "Nieprawidłowa wartość w ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "ps", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "توکي",
                            verb: "ولري"
                        },
                        file: {
                            unit: "بایټس",
                            verb: "ولري"
                        },
                        array: {
                            unit: "توکي",
                            verb: "ولري"
                        },
                        set: {
                            unit: "توکي",
                            verb: "ولري"
                        },
                        map: {
                            unit: "توکي",
                            verb: "ولري"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ورودي",
                            email: "بریښنالیک",
                            url: "یو آر ال",
                            emoji: "ایموجي",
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
                            datetime: "نیټه او وخت",
                            date: "نېټه",
                            time: "وخت",
                            duration: "موده",
                            ipv4: "د IPv4 پته",
                            ipv6: "د IPv6 پته",
                            mac: "د MAC پته",
                            cidrv4: "د IPv4 ساحه",
                            cidrv6: "د IPv6 ساحه",
                            base64: "base64-encoded متن",
                            base64url: "base64url-encoded متن",
                            json_string: "JSON متن",
                            e164: "د E.164 شمېره",
                            credit_card: "د کریډیټ کارت شمیره",
                            currency_code: "د اسعارو کوډ",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "ورودي"
                        },
                        d = {
                            nan: "NaN",
                            number: "عدد",
                            array: "ارې"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "ناسم ورودي: باید instanceof ".concat(a.expected, " وای, مګر ").concat(g, " ترلاسه شو");
                                return "ناسم ورودي: باید ".concat(b, " وای, مګر ").concat(g, " ترلاسه شو")
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "ناسم ورودي: باید ".concat(ab(a.values[0]), " وای");
                                return "ناسم انتخاب: باید یو له ".concat(t(a.values, "|"), " څخه وای");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "ډیر لوی: ".concat(null != (h = a.origin) ? h : "ارزښت", " باید ").concat(c).concat(a.maximum.toString(), " ").concat(null != (i = d.unit) ? i : "عنصرونه", " ولري");
                                return "ډیر لوی: ".concat(null != (g = a.origin) ? g : "ارزښت", " باید ").concat(c).concat(a.maximum.toString(), " وي")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "ډیر کوچنی: ".concat(a.origin, " باید ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " ولري");
                                return "ډیر کوچنی: ".concat(a.origin, " باید ").concat(c).concat(a.minimum.toString(), " وي")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'ناسم متن: باید د "'.concat(a.prefix, '" سره پیل شي');
                                if ("ends_with" === a.format) return 'ناسم متن: باید د "'.concat(a.suffix, '" سره پای ته ورسيږي');
                                if ("includes" === a.format) return 'ناسم متن: باید "'.concat(a.includes, '" ولري');
                                if ("regex" === a.format) return "ناسم متن: باید د ".concat(a.pattern, " سره مطابقت ولري");
                                return "".concat(null != (j = c[a.format]) ? j : a.format, " ناسم دی");
                            case "not_multiple_of":
                                return "ناسم عدد: باید د ".concat(a.divisor, " مضرب وي");
                            case "unrecognized_keys":
                                return "ناسم ".concat(a.keys.length > 1 ? "کلیډونه" : "کلیډ", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "ناسم کلیډ په ".concat(a.origin, " کې");
                            case "invalid_union":
                            default:
                                return "ناسمه ورودي";
                            case "invalid_element":
                                return "ناسم عنصر په ".concat(a.origin, " کې")
                        }
                    }
                })()
            }
        }, "pt", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "caracteres"
                        },
                        file: {
                            unit: "bytes"
                        },
                        array: {
                            unit: "elementos"
                        },
                        set: {
                            unit: "elementos"
                        },
                        map: {
                            unit: "entradas"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "a entrada",
                            email: "o endereço de e-mail",
                            url: "o URL",
                            emoji: "o emoji",
                            uuid: "o UUID",
                            uuidv4: "o UUIDv4",
                            uuidv6: "o UUIDv6",
                            nanoid: "o nanoid",
                            guid: "o GUID",
                            cuid: "o cuid",
                            cuid2: "o cuid2",
                            ulid: "o ULID",
                            xid: "o XID",
                            ksuid: "o KSUID",
                            datetime: "a data e hora ISO",
                            date: "a data ISO",
                            time: "a hora ISO",
                            duration: "a duração ISO",
                            ipv4: "o endereço IPv4",
                            ipv6: "o endereço IPv6",
                            mac: "o endereço MAC",
                            cidrv4: "o intervalo de endereços IPv4",
                            cidrv6: "o intervalo de endereços IPv6",
                            base64: "o texto codificado em base64",
                            base64url: "o texto codificado em base64url",
                            json_string: "o texto JSON",
                            e164: "o número E.164",
                            credit_card: "o número de cartão de crédito",
                            currency_code: "o código de moeda",
                            iban: "o IBAN",
                            jwt: "o JWT",
                            template_literal: "a entrada"
                        },
                        d = {
                            definite: "o",
                            indefinite: "um"
                        },
                        e = {
                            definite: "a",
                            indefinite: "uma"
                        },
                        f = {
                            string: {
                                name: "texto",
                                articles: d
                            },
                            number: {
                                name: "número",
                                articles: d
                            },
                            int: {
                                name: "número inteiro",
                                articles: d
                            },
                            boolean: {
                                name: "valor booleano",
                                articles: d
                            },
                            bigint: {
                                name: "número bigint",
                                articles: d
                            },
                            symbol: {
                                name: "símbolo",
                                articles: d
                            },
                            undefined: {
                                name: 'valor "undefined"',
                                articles: d
                            },
                            null: {
                                name: 'valor "nulo"',
                                articles: d
                            },
                            never: {
                                name: 'valor "never"',
                                articles: d
                            },
                            void: {
                                name: 'valor "void"',
                                articles: d
                            },
                            date: {
                                name: "data",
                                articles: e
                            },
                            array: {
                                name: "vetor",
                                articles: d
                            },
                            object: {
                                name: "objeto",
                                articles: d
                            },
                            tuple: {
                                name: "tuplo",
                                articles: d
                            },
                            record: {
                                name: "registo",
                                articles: d
                            },
                            map: {
                                name: "mapa",
                                articles: d
                            },
                            set: {
                                name: "conjunto",
                                articles: d
                            },
                            file: {
                                name: "ficheiro",
                                articles: d
                            },
                            nonoptional: {
                                name: "valor não opcional",
                                articles: d
                            },
                            nan: {
                                name: 'valor "NaN"',
                                articles: d
                            },
                            function: {
                                name: "função",
                                articles: e
                            }
                        };

                    function g(a, b) {
                        var c;
                        let e = null != (c = f[a]) ? c : {
                            name: 'valor "'.concat(a, '"'),
                            articles: d
                        };
                        return "".concat(e.articles[b], " ").concat(e.name)
                    }
                    return a => {
                        var d, e, f;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = g(a.expected, "indefinite"),
                                    c = g(ay(a.input), "indefinite");
                                return "Entrada inválida: esperava ".concat(b, ", recebeu ").concat(c)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Entrada inválida: esperava ".concat(ab(a.values[0]));
                                return "Opção inválida: esperava uma das seguintes opções: ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    e = b(a.origin);
                                if (e) return "Demasiado grande: esperava que ".concat(g(a.origin, "definite"), " tivesse ").concat(c, " ").concat(a.maximum.toString(), " ").concat(null != (d = e.unit) ? d : "elementos");
                                return "Demasiado grande: esperava que ".concat(g(a.origin, "definite"), " fosse ").concat(c, " ").concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Demasiado pequeno: esperava que ".concat(g(a.origin, "definite"), " tivesse ").concat(c, " ").concat(a.minimum.toString(), " ").concat(null != (e = d.unit) ? e : "elementos");
                                return "Demasiado pequeno: esperava que ".concat(g(a.origin, "definite"), " fosse ").concat(c, " ").concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Texto inválido: deve começar por "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Texto inválido: deve terminar em "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Texto inválido: deve incluir "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Texto inválido: deve corresponder ao padrão ".concat(a.pattern);
                                return "Formato d".concat(null != (f = c[a.format]) ? f : a.format, " inválido");
                            case "not_multiple_of":
                                return "Número inválido: deve ser múltiplo de ".concat(a.divisor);
                            case "unrecognized_keys": {
                                let b = a.keys.length > 1 ? "s" : "";
                                return "Chave".concat(b, " inválida").concat(b, ": ").concat(t(a.keys, ", "))
                            }
                            case "invalid_key":
                            case "invalid_element":
                                return "Entrada inválida n".concat(g(a.origin, "definite"));
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "Valor de discriminação inválido. Esperava ".concat(b)
                                }
                                return "Entrada inválida";
                            default:
                                return "Entrada inválida"
                        }
                    }
                })()
            }
        }, "ptBR", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "caracteres"
                        },
                        file: {
                            unit: "bytes"
                        },
                        array: {
                            unit: "elementos"
                        },
                        set: {
                            unit: "elementos"
                        },
                        map: {
                            unit: "entradas"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "a entrada",
                            email: "o endereço de e-mail",
                            url: "o URL",
                            emoji: "o emoji",
                            uuid: "o UUID",
                            uuidv4: "o UUIDv4",
                            uuidv6: "o UUIDv6",
                            nanoid: "o nanoid",
                            guid: "o GUID",
                            cuid: "o cuid",
                            cuid2: "o cuid2",
                            ulid: "o ULID",
                            xid: "o XID",
                            ksuid: "o KSUID",
                            datetime: "a data e hora ISO",
                            date: "a data ISO",
                            time: "a hora ISO",
                            duration: "a duração ISO",
                            ipv4: "o endereço IPv4",
                            ipv6: "o endereço IPv6",
                            mac: "o endereço MAC",
                            cidrv4: "a faixa de endereços IPv4",
                            cidrv6: "a faixa de endereços IPv6",
                            base64: "o texto codificado em base64",
                            base64url: "o texto codificado em base64url",
                            json_string: "o texto JSON",
                            e164: "o número E.164",
                            credit_card: "o número de cartão de crédito",
                            currency_code: "o código de moeda",
                            iban: "o IBAN",
                            jwt: "o JWT",
                            template_literal: "a entrada"
                        },
                        d = {
                            definite: "o",
                            indefinite: "um"
                        },
                        e = {
                            definite: "a",
                            indefinite: "uma"
                        },
                        f = {
                            string: {
                                name: "texto",
                                articles: d
                            },
                            number: {
                                name: "número",
                                articles: d
                            },
                            int: {
                                name: "número inteiro",
                                articles: d
                            },
                            boolean: {
                                name: "valor booleano",
                                articles: d
                            },
                            bigint: {
                                name: "número bigint",
                                articles: d
                            },
                            symbol: {
                                name: "símbolo",
                                articles: d
                            },
                            undefined: {
                                name: 'valor "undefined"',
                                articles: d
                            },
                            null: {
                                name: 'valor "nulo"',
                                articles: d
                            },
                            never: {
                                name: 'valor "never"',
                                articles: d
                            },
                            void: {
                                name: 'valor "void"',
                                articles: d
                            },
                            date: {
                                name: "data",
                                articles: e
                            },
                            array: {
                                name: "vetor",
                                articles: d
                            },
                            object: {
                                name: "objeto",
                                articles: d
                            },
                            tuple: {
                                name: "tupla",
                                articles: e
                            },
                            record: {
                                name: "registro",
                                articles: d
                            },
                            map: {
                                name: "mapa",
                                articles: d
                            },
                            set: {
                                name: "conjunto",
                                articles: d
                            },
                            file: {
                                name: "arquivo",
                                articles: d
                            },
                            nonoptional: {
                                name: "valor não opcional",
                                articles: d
                            },
                            nan: {
                                name: 'valor "NaN"',
                                articles: d
                            },
                            function: {
                                name: "função",
                                articles: e
                            }
                        };

                    function g(a, b) {
                        var c;
                        let e = null != (c = f[a]) ? c : {
                            name: 'valor "'.concat(a, '"'),
                            articles: d
                        };
                        return "".concat(e.articles[b], " ").concat(e.name)
                    }
                    return a => {
                        var d, e, f;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = g(a.expected, "indefinite"),
                                    c = g(ay(a.input), "indefinite");
                                return "Entrada inválida: esperava ".concat(b, ", recebeu ").concat(c)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Entrada inválida: esperava ".concat(ab(a.values[0]));
                                return "Opção inválida: esperava uma das seguintes opções: ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    e = b(a.origin);
                                if (e) return "Grande demais: esperava que ".concat(g(a.origin, "definite"), " tivesse ").concat(c, " ").concat(a.maximum.toString(), " ").concat(null != (d = e.unit) ? d : "elementos");
                                return "Grande demais: esperava que ".concat(g(a.origin, "definite"), " fosse ").concat(c, " ").concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Pequeno demais: esperava que ".concat(g(a.origin, "definite"), " tivesse ").concat(c, " ").concat(a.minimum.toString(), " ").concat(null != (e = d.unit) ? e : "elementos");
                                return "Pequeno demais: esperava que ".concat(g(a.origin, "definite"), " fosse ").concat(c, " ").concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Texto inválido: deve começar com "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Texto inválido: deve terminar com "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Texto inválido: deve incluir "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Texto inválido: deve corresponder ao padrão ".concat(a.pattern);
                                return "Formato d".concat(null != (f = c[a.format]) ? f : a.format, " inválido");
                            case "not_multiple_of":
                                return "Número inválido: deve ser múltiplo de ".concat(a.divisor);
                            case "unrecognized_keys": {
                                let b = a.keys.length > 1 ? "s" : "";
                                return "Chave".concat(b, " inválida").concat(b, ": ").concat(t(a.keys, ", "))
                            }
                            case "invalid_key":
                            case "invalid_element":
                                return "Entrada inválida n".concat(g(a.origin, "definite"));
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "Valor de discriminação inválido. Esperava ".concat(b)
                                }
                                return "Entrada inválida";
                            default:
                                return "Entrada inválida"
                        }
                    }
                })()
            }
        }, "ro", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "caractere",
                            verb: "să aibă"
                        },
                        file: {
                            unit: "octeți",
                            verb: "să aibă"
                        },
                        array: {
                            unit: "elemente",
                            verb: "să aibă"
                        },
                        set: {
                            unit: "elemente",
                            verb: "să aibă"
                        },
                        map: {
                            unit: "intrări",
                            verb: "să aibă"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "intrare",
                            email: "adresă de email",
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
                            datetime: "dată și oră ISO",
                            date: "dată ISO",
                            time: "oră ISO",
                            duration: "durată ISO",
                            ipv4: "adresă IPv4",
                            ipv6: "adresă IPv6",
                            mac: "adresă MAC",
                            cidrv4: "interval IPv4",
                            cidrv6: "interval IPv6",
                            base64: "șir codat base64",
                            base64url: "șir codat base64url",
                            json_string: "șir JSON",
                            e164: "număr E.164",
                            credit_card: "număr de card de credit",
                            currency_code: "cod valutar",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "intrare"
                        },
                        d = {
                            nan: "NaN",
                            string: "șir",
                            number: "număr",
                            boolean: "boolean",
                            function: "funcție",
                            array: "matrice",
                            object: "obiect",
                            undefined: "nedefinit",
                            symbol: "simbol",
                            bigint: "număr mare",
                            void: "void",
                            never: "never",
                            map: "hartă",
                            set: "set"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                return "Intrare invalidă: așteptat ".concat(b, ", primit ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Intrare invalidă: așteptat ".concat(ab(a.values[0]));
                                return "Opțiune invalidă: așteptat una dintre ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Prea mare: așteptat ca ".concat(null != (g = a.origin) ? g : "valoarea", " ").concat(d.verb, " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elemente");
                                return "Prea mare: așteptat ca ".concat(null != (i = a.origin) ? i : "valoarea", " să fie ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Prea mic: așteptat ca ".concat(a.origin, " ").concat(d.verb, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Prea mic: așteptat ca ".concat(a.origin, " să fie ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Șir invalid: trebuie să înceapă cu "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Șir invalid: trebuie să se termine cu "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Șir invalid: trebuie să includă "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Șir invalid: trebuie să se potrivească cu modelul ".concat(a.pattern);
                                return "Format invalid: ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Număr invalid: trebuie să fie multiplu de ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Chei nerecunoscute: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Cheie invalidă în ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Intrare invalidă";
                            case "invalid_element":
                                return "Valoare invalidă în ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "ru", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: {
                                one: "символ",
                                few: "символа",
                                many: "символов"
                            },
                            verb: "иметь"
                        },
                        file: {
                            unit: {
                                one: "байт",
                                few: "байта",
                                many: "байт"
                            },
                            verb: "иметь"
                        },
                        array: {
                            unit: {
                                one: "элемент",
                                few: "элемента",
                                many: "элементов"
                            },
                            verb: "иметь"
                        },
                        set: {
                            unit: {
                                one: "элемент",
                                few: "элемента",
                                many: "элементов"
                            },
                            verb: "иметь"
                        },
                        map: {
                            unit: {
                                one: "элемент",
                                few: "элемента",
                                many: "элементов"
                            },
                            verb: "иметь"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ввод",
                            email: "email адрес",
                            url: "URL",
                            emoji: "эмодзи",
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
                            datetime: "ISO дата и время",
                            date: "ISO дата",
                            time: "ISO время",
                            duration: "ISO длительность",
                            ipv4: "IPv4 адрес",
                            ipv6: "IPv6 адрес",
                            mac: "MAC адрес",
                            cidrv4: "IPv4 диапазон",
                            cidrv6: "IPv6 диапазон",
                            base64: "строка в формате base64",
                            base64url: "строка в формате base64url",
                            json_string: "JSON строка",
                            e164: "номер E.164",
                            credit_card: "номер кредитной карты",
                            currency_code: "код валюты",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "ввод"
                        },
                        d = {
                            nan: "NaN",
                            number: "число",
                            array: "массив"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Неверный ввод: ожидалось instanceof ".concat(a.expected, ", получено ").concat(g);
                                return "Неверный ввод: ожидалось ".concat(b, ", получено ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Неверный ввод: ожидалось ".concat(ab(a.values[0]));
                                return "Неверный вариант: ожидалось одно из ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) {
                                    let b = bT(Number(a.maximum), d.unit.one, d.unit.few, d.unit.many);
                                    return "Слишком большое значение: ожидалось, что ".concat(null != (h = a.origin) ? h : "значение", " будет иметь ").concat(c).concat(a.maximum.toString(), " ").concat(b)
                                }
                                return "Слишком большое значение: ожидалось, что ".concat(null != (g = a.origin) ? g : "значение", " будет ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) {
                                    let b = bT(Number(a.minimum), d.unit.one, d.unit.few, d.unit.many);
                                    return "Слишком маленькое значение: ожидалось, что ".concat(a.origin, " будет иметь ").concat(c).concat(a.minimum.toString(), " ").concat(b)
                                }
                                return "Слишком маленькое значение: ожидалось, что ".concat(a.origin, " будет ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Неверная строка: должна начинаться с "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Неверная строка: должна заканчиваться на "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Неверная строка: должна содержать "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Неверная строка: должна соответствовать шаблону ".concat(a.pattern);
                                return "Неверный ".concat(null != (i = c[a.format]) ? i : a.format);
                            case "not_multiple_of":
                                return "Неверное число: должно быть кратным ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Нераспознанн".concat(a.keys.length > 1 ? "ые" : "ый", " ключ").concat(a.keys.length > 1 ? "и" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Неверный ключ в ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Неверные входные данные";
                            case "invalid_element":
                                return "Неверное значение в ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "sk", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "znakov",
                            verb: "mať"
                        },
                        file: {
                            unit: "bajtov",
                            verb: "mať"
                        },
                        array: {
                            unit: "prvkov",
                            verb: "mať"
                        },
                        set: {
                            unit: "prvkov",
                            verb: "mať"
                        },
                        map: {
                            unit: "položiek",
                            verb: "mať"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "regulárny výraz",
                            email: "e-mailová adresa",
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
                            datetime: "dátum a čas vo formáte ISO",
                            date: "dátum vo formáte ISO",
                            time: "čas vo formáte ISO",
                            duration: "doba trvania ISO",
                            ipv4: "IPv4 adresa",
                            ipv6: "IPv6 adresa",
                            mac: "MAC adresa",
                            cidrv4: "rozsah IPv4",
                            cidrv6: "rozsah IPv6",
                            base64: "reťazec zakódovaný vo formáte base64",
                            base64url: "reťazec zakódovaný vo formáte base64url",
                            json_string: "reťazec vo formáte JSON",
                            e164: "číslo E.164",
                            credit_card: "číslo kreditnej karty",
                            currency_code: "kód meny",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "vstup"
                        },
                        d = {
                            nan: "NaN",
                            number: "číslo",
                            string: "reťazec",
                            function: "funkcia",
                            array: "pole"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l, m;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Neplatný vstup: očakávané instanceof ".concat(a.expected, ", obdržané ").concat(g);
                                return "Neplatný vstup: očakávané ".concat(b, ", obdržané ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Neplatný vstup: očakávané ".concat(ab(a.values[0]));
                                return "Neplatný vstup: očakávaná jedna z hodnôt ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Hodnota je príliš veľká: ".concat(null != (h = a.origin) ? h : "hodnota", " musí mať ").concat(c).concat(a.maximum.toString(), " ").concat(null != (i = d.unit) ? i : "prvkov");
                                return "Hodnota je príliš veľká: ".concat(null != (g = a.origin) ? g : "hodnota", " musí byť ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Hodnota je príliš malá: ".concat(null != (k = a.origin) ? k : "hodnota", " musí mať ").concat(c).concat(a.minimum.toString(), " ").concat(null != (l = d.unit) ? l : "prvkov");
                                return "Hodnota je príliš malá: ".concat(null != (j = a.origin) ? j : "hodnota", " musí byť ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Neplatný reťazec: musí začínať na "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Neplatný reťazec: musí končiť na "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Neplatný reťazec: musí obsahovať "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Neplatný reťazec: musí zodpovedať vzoru ".concat(a.pattern);
                                return "Neplatný formát ".concat(null != (m = c[a.format]) ? m : a.format);
                            case "not_multiple_of":
                                return "Neplatné číslo: musí byť násobkom ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Neznáme klúče: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Neplatný klúč v ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Neplatný vstup";
                            case "invalid_element":
                                return "Neplatná hodnota v ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "sl", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "znakov",
                            verb: "imeti"
                        },
                        file: {
                            unit: "bajtov",
                            verb: "imeti"
                        },
                        array: {
                            unit: "elementov",
                            verb: "imeti"
                        },
                        set: {
                            unit: "elementov",
                            verb: "imeti"
                        },
                        map: {
                            unit: "elementov",
                            verb: "imeti"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "vnos",
                            email: "e-poštni naslov",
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
                            datetime: "ISO datum in čas",
                            date: "ISO datum",
                            time: "ISO čas",
                            duration: "ISO trajanje",
                            ipv4: "IPv4 naslov",
                            ipv6: "IPv6 naslov",
                            mac: "MAC naslov",
                            cidrv4: "obseg IPv4",
                            cidrv6: "obseg IPv6",
                            base64: "base64 kodiran niz",
                            base64url: "base64url kodiran niz",
                            json_string: "JSON niz",
                            e164: "E.164 številka",
                            credit_card: "številka kreditne kartice",
                            currency_code: "koda valute",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "vnos"
                        },
                        d = {
                            nan: "NaN",
                            number: "število",
                            array: "tabela"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Neveljaven vnos: pričakovano instanceof ".concat(a.expected, ", prejeto ").concat(g);
                                return "Neveljaven vnos: pričakovano ".concat(b, ", prejeto ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Neveljaven vnos: pričakovano ".concat(ab(a.values[0]));
                                return "Neveljavna možnost: pričakovano eno izmed ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Preveliko: pričakovano, da bo ".concat(null != (g = a.origin) ? g : "vrednost", " imelo ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "elementov");
                                return "Preveliko: pričakovano, da bo ".concat(null != (i = a.origin) ? i : "vrednost", " ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Premajhno: pričakovano, da bo ".concat(a.origin, " imelo ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Premajhno: pričakovano, da bo ".concat(a.origin, " ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Neveljaven niz: mora se začeti z "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Neveljaven niz: mora se končati z "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Neveljaven niz: mora vsebovati "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Neveljaven niz: mora ustrezati vzorcu ".concat(a.pattern);
                                return "Neveljaven ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Neveljavno število: mora biti večkratnik ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Neprepoznan".concat(a.keys.length > 1 ? "i ključi" : " ključ", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Neveljaven ključ v ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Neveljaven vnos";
                            case "invalid_element":
                                return "Neveljavna vrednost v ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "sv", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "tecken",
                            verb: "att ha"
                        },
                        file: {
                            unit: "bytes",
                            verb: "att ha"
                        },
                        array: {
                            unit: "objekt",
                            verb: "att innehålla"
                        },
                        set: {
                            unit: "objekt",
                            verb: "att innehålla"
                        },
                        map: {
                            unit: "objekt",
                            verb: "att innehålla"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "reguljärt uttryck",
                            email: "e-postadress",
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
                            datetime: "ISO-datum och tid",
                            date: "ISO-datum",
                            time: "ISO-tid",
                            duration: "ISO-varaktighet",
                            ipv4: "IPv4-adress",
                            ipv6: "IPv6-adress",
                            mac: "MAC-adress",
                            cidrv4: "IPv4-spektrum",
                            cidrv6: "IPv6-spektrum",
                            base64: "base64-kodad sträng",
                            base64url: "base64url-kodad sträng",
                            json_string: "JSON-sträng",
                            e164: "E.164-nummer",
                            credit_card: "kreditkortsnummer",
                            currency_code: "valutakod",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "mall-literal"
                        },
                        d = {
                            nan: "NaN",
                            number: "antal",
                            array: "lista"
                        };
                    return a => {
                        var e, f, g, h, i, j, k, l, m, n;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Ogiltig inmatning: förväntat instanceof ".concat(a.expected, ", fick ").concat(g);
                                return "Ogiltig inmatning: förväntat ".concat(b, ", fick ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Ogiltig inmatning: förväntat ".concat(ab(a.values[0]));
                                return "Ogiltigt val: förväntade en av ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "För stor(t): förväntade ".concat(null != (h = a.origin) ? h : "värdet", " att ha ").concat(c).concat(a.maximum.toString(), " ").concat(null != (i = d.unit) ? i : "element");
                                return "För stor(t): förväntat ".concat(null != (g = a.origin) ? g : "värdet", " att ha ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "För lite(t): förväntade ".concat(null != (k = a.origin) ? k : "värdet", " att ha ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "För lite(t): förväntade ".concat(null != (j = a.origin) ? j : "värdet", " att ha ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Ogiltig sträng: måste börja med "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Ogiltig sträng: måste sluta med "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Ogiltig sträng: måste innehålla "'.concat(a.includes, '"');
                                if ("regex" === a.format) return 'Ogiltig sträng: måste matcha mönstret "'.concat(a.pattern, '"');
                                return "Ogiltig(t) ".concat(null != (l = c[a.format]) ? l : a.format);
                            case "not_multiple_of":
                                return "Ogiltigt tal: måste vara en multipel av ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "".concat(a.keys.length > 1 ? "Okända nycklar" : "Okänd nyckel", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Ogiltig nyckel i ".concat(null != (m = a.origin) ? m : "värdet");
                            case "invalid_union":
                            default:
                                return "Ogiltig input";
                            case "invalid_element":
                                return "Ogiltigt värde i ".concat(null != (n = a.origin) ? n : "värdet")
                        }
                    }
                })()
            }
        }, "ta", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "எழுத்துக்கள்",
                            verb: "கொண்டிருக்க வேண்டும்"
                        },
                        file: {
                            unit: "பைட்டுகள்",
                            verb: "கொண்டிருக்க வேண்டும்"
                        },
                        array: {
                            unit: "உறுப்புகள்",
                            verb: "கொண்டிருக்க வேண்டும்"
                        },
                        set: {
                            unit: "உறுப்புகள்",
                            verb: "கொண்டிருக்க வேண்டும்"
                        },
                        map: {
                            unit: "உறுப்புகள்",
                            verb: "கொண்டிருக்க வேண்டும்"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "உள்ளீடு",
                            email: "மின்னஞ்சல் முகவரி",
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
                            datetime: "ISO தேதி நேரம்",
                            date: "ISO தேதி",
                            time: "ISO நேரம்",
                            duration: "ISO கால அளவு",
                            ipv4: "IPv4 முகவரி",
                            ipv6: "IPv6 முகவரி",
                            mac: "MAC முகவரி",
                            cidrv4: "IPv4 வரம்பு",
                            cidrv6: "IPv6 வரம்பு",
                            base64: "base64-encoded சரம்",
                            base64url: "base64url-encoded சரம்",
                            json_string: "JSON சரம்",
                            e164: "E.164 எண்",
                            credit_card: "கடன் அட்டை எண்",
                            currency_code: "நாணயக் குறியீடு",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "input"
                        },
                        d = {
                            nan: "NaN",
                            number: "எண்",
                            array: "அணி",
                            null: "வெறுமை"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "தவறான உள்ளீடு: எதிர்பார்க்கப்பட்டது instanceof ".concat(a.expected, ", பெறப்பட்டது ").concat(g);
                                return "தவறான உள்ளீடு: எதிர்பார்க்கப்பட்டது ".concat(b, ", பெறப்பட்டது ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "தவறான உள்ளீடு: எதிர்பார்க்கப்பட்டது ".concat(ab(a.values[0]));
                                return "தவறான விருப்பம்: எதிர்பார்க்கப்பட்டது ".concat(t(a.values, "|"), " இல் ஒன்று");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "மிக பெரியது: எதிர்பார்க்கப்பட்டது ".concat(null != (h = a.origin) ? h : "மதிப்பு", " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (i = d.unit) ? i : "உறுப்புகள்", " ஆக இருக்க வேண்டும்");
                                return "மிக பெரியது: எதிர்பார்க்கப்பட்டது ".concat(null != (g = a.origin) ? g : "மதிப்பு", " ").concat(c).concat(a.maximum.toString(), " ஆக இருக்க வேண்டும்")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "மிகச் சிறியது: எதிர்பார்க்கப்பட்டது ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " ஆக இருக்க வேண்டும்");
                                return "மிகச் சிறியது: எதிர்பார்க்கப்பட்டது ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ஆக இருக்க வேண்டும்")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'தவறான சரம்: "'.concat(a.prefix, '" இல் தொடங்க வேண்டும்');
                                if ("ends_with" === a.format) return 'தவறான சரம்: "'.concat(a.suffix, '" இல் முடிவடைய வேண்டும்');
                                if ("includes" === a.format) return 'தவறான சரம்: "'.concat(a.includes, '" ஐ உள்ளடக்க வேண்டும்');
                                if ("regex" === a.format) return "தவறான சரம்: ".concat(a.pattern, " முறைபாட்டுடன் பொருந்த வேண்டும்");
                                return "தவறான ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "தவறான எண்: ".concat(a.divisor, " இன் பலமாக இருக்க வேண்டும்");
                            case "unrecognized_keys":
                                return "அடையாளம் தெரியாத விசை".concat(a.keys.length > 1 ? "கள்" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " இல் தவறான விசை");
                            case "invalid_union":
                            default:
                                return "தவறான உள்ளீடு";
                            case "invalid_element":
                                return "".concat(a.origin, " இல் தவறான மதிப்பு")
                        }
                    }
                })()
            }
        }, "tg", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "аломат",
                            verb: "дошта бошад"
                        },
                        file: {
                            unit: "байт",
                            verb: "дошта бошад"
                        },
                        array: {
                            unit: "унсур",
                            verb: "дошта бошад"
                        },
                        set: {
                            unit: "унсур",
                            verb: "дошта бошад"
                        },
                        map: {
                            unit: "сабт",
                            verb: "дошта бошад"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "вуруд",
                            email: "суроғаи email",
                            url: "URL",
                            emoji: "эмоҷи",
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
                            datetime: "санаву вақти ISO",
                            date: "санаи ISO",
                            time: "вақти ISO",
                            duration: "давомнокии ISO",
                            ipv4: "суроғаи IPv4",
                            ipv6: "суроғаи IPv6",
                            mac: "суроғаи MAC",
                            cidrv4: "маҳдудаи IPv4",
                            cidrv6: "маҳдудаи IPv6",
                            base64: "сатри дар формати base64",
                            base64url: "сатри дар формати base64url",
                            json_string: "сатри JSON",
                            e164: "рақами E.164",
                            credit_card: "рақами корти кредитӣ",
                            currency_code: "рамзи асъор",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "вуруд"
                        },
                        d = {
                            nan: "NaN",
                            number: "рақам",
                            string: "сатр",
                            array: "массив",
                            object: "объект",
                            date: "сана"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                return "Вуруди нодуруст: ".concat(b, " интизор мерафт, ").concat(g, " гирифта шуд")
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Вуруди нодуруст: ".concat(ab(a.values[0]), " интизор мерафт");
                                return "Интихоби нодуруст: яке аз ".concat(t(a.values, "|"), " интизор мерафт");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Хеле калон: ".concat(null != (g = a.origin) ? g : "қимат", " бояд ").concat(c).concat(a.maximum.toString(), " ").concat(d.unit, " ").concat(d.verb);
                                return "Хеле калон: ".concat(null != (h = a.origin) ? h : "қимат", " бояд ").concat(c).concat(a.maximum.toString(), " бошад")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Хеле хурд: ".concat(a.origin, " бояд ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " ").concat(d.verb);
                                return "Хеле хурд: ".concat(a.origin, " бояд ").concat(c).concat(a.minimum.toString(), " бошад")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Сатри нодуруст: бояд бо "'.concat(a.prefix, '" оғоз шавад');
                                if ("ends_with" === a.format) return 'Сатри нодуруст: бояд бо "'.concat(a.suffix, '" анҷом ёбад');
                                if ("includes" === a.format) return 'Сатри нодуруст: бояд "'.concat(a.includes, '"-ро дар бар гирад');
                                if ("regex" === a.format) return "Сатри нодуруст: бояд ба намунаи ".concat(a.pattern, " мувофиқат кунад");
                                return "".concat(null != (i = c[a.format]) ? i : a.format, "-и нодуруст");
                            case "not_multiple_of":
                                return "Рақами нодуруст: бояд ба ".concat(a.divisor, " бе бақия тақсим шавад");
                            case "unrecognized_keys":
                                return "Калид".concat(a.keys.length > 1 ? "ҳои" : "и", " номаълум: ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Калиди нодуруст дар ".concat(a.origin);
                            case "invalid_union":
                                if (a.options && Array.isArray(a.options) && a.options.length > 0) {
                                    let b = a.options.map(a => "'".concat(a, "'")).join(" | ");
                                    return "Қимати нодурусти дискриминатор: ".concat(b, " интизор мерафт")
                                }
                                return "Вуруди нодуруст";
                            case "invalid_element":
                                return "Қимати нодуруст дар ".concat(a.origin);
                            default:
                                return "Вуруди нодуруст"
                        }
                    }
                })()
            }
        }, "th", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "ตัวอักษร",
                            verb: "ควรมี"
                        },
                        file: {
                            unit: "ไบต์",
                            verb: "ควรมี"
                        },
                        array: {
                            unit: "รายการ",
                            verb: "ควรมี"
                        },
                        set: {
                            unit: "รายการ",
                            verb: "ควรมี"
                        },
                        map: {
                            unit: "รายการ",
                            verb: "ควรมี"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ข้อมูลที่ป้อน",
                            email: "ที่อยู่อีเมล",
                            url: "URL",
                            emoji: "อิโมจิ",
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
                            datetime: "วันที่เวลาแบบ ISO",
                            date: "วันที่แบบ ISO",
                            time: "เวลาแบบ ISO",
                            duration: "ช่วงเวลาแบบ ISO",
                            ipv4: "ที่อยู่ IPv4",
                            ipv6: "ที่อยู่ IPv6",
                            mac: "ที่อยู่ MAC",
                            cidrv4: "ช่วง IP แบบ IPv4",
                            cidrv6: "ช่วง IP แบบ IPv6",
                            base64: "ข้อความแบบ Base64",
                            base64url: "ข้อความแบบ Base64 สำหรับ URL",
                            json_string: "ข้อความแบบ JSON",
                            e164: "เบอร์โทรศัพท์ระหว่างประเทศ (E.164)",
                            credit_card: "หมายเลขบัตรเครดิต",
                            currency_code: "รหัสสกุลเงิน",
                            iban: "IBAN",
                            jwt: "โทเคน JWT",
                            template_literal: "ข้อมูลที่ป้อน"
                        },
                        d = {
                            nan: "NaN",
                            number: "ตัวเลข",
                            array: "อาร์เรย์ (Array)",
                            null: "ไม่มีค่า (null)"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "ประเภทข้อมูลไม่ถูกต้อง: ควรเป็น instanceof ".concat(a.expected, " แต่ได้รับ ").concat(g);
                                return "ประเภทข้อมูลไม่ถูกต้อง: ควรเป็น ".concat(b, " แต่ได้รับ ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "ค่าไม่ถูกต้อง: ควรเป็น ".concat(ab(a.values[0]));
                                return "ตัวเลือกไม่ถูกต้อง: ควรเป็นหนึ่งใน ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "ไม่เกิน" : "น้อยกว่า",
                                    d = b(a.origin);
                                if (d) return "เกินกำหนด: ".concat(null != (g = a.origin) ? g : "ค่า", " ควรมี").concat(c, " ").concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "รายการ");
                                return "เกินกำหนด: ".concat(null != (i = a.origin) ? i : "ค่า", " ควรมี").concat(c, " ").concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? "อย่างน้อย" : "มากกว่า",
                                    d = b(a.origin);
                                if (d) return "น้อยกว่ากำหนด: ".concat(a.origin, " ควรมี").concat(c, " ").concat(a.minimum.toString(), " ").concat(d.unit);
                                return "น้อยกว่ากำหนด: ".concat(a.origin, " ควรมี").concat(c, " ").concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'รูปแบบไม่ถูกต้อง: ข้อความต้องขึ้นต้นด้วย "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'รูปแบบไม่ถูกต้อง: ข้อความต้องลงท้ายด้วย "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'รูปแบบไม่ถูกต้อง: ข้อความต้องมี "'.concat(a.includes, '" อยู่ในข้อความ');
                                if ("regex" === a.format) return "รูปแบบไม่ถูกต้อง: ต้องตรงกับรูปแบบที่กำหนด ".concat(a.pattern);
                                return "รูปแบบไม่ถูกต้อง: ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "ตัวเลขไม่ถูกต้อง: ต้องเป็นจำนวนที่หารด้วย ".concat(a.divisor, " ได้ลงตัว");
                            case "unrecognized_keys":
                                return "พบคีย์ที่ไม่รู้จัก: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "คีย์ไม่ถูกต้องใน ".concat(a.origin);
                            case "invalid_union":
                                return "ข้อมูลไม่ถูกต้อง: ไม่ตรงกับรูปแบบยูเนียนที่กำหนดไว้";
                            case "invalid_element":
                                return "ข้อมูลไม่ถูกต้องใน ".concat(a.origin);
                            default:
                                return "ข้อมูลไม่ถูกต้อง"
                        }
                    }
                })()
            }
        }, "tk", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "simwol",
                            verb: "bolmaly"
                        },
                        file: {
                            unit: "baýt",
                            verb: "bolmaly"
                        },
                        array: {
                            unit: "elementler",
                            verb: "bolmaly"
                        },
                        set: {
                            unit: "elementler",
                            verb: "bolmaly"
                        },
                        map: {
                            unit: "elementler",
                            verb: "bolmaly"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "giriş",
                            email: "e-poçta salgysy",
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
                            datetime: "ISO sene we wagt",
                            date: "ISO sene",
                            time: "ISO wagt",
                            duration: "ISO wagt aralygy",
                            ipv4: "IPv4 salgysy",
                            ipv6: "IPv6 salgysy",
                            mac: "MAC salgysy",
                            cidrv4: "IPv4 aralygy",
                            cidrv6: "IPv6 aralygy",
                            base64: "base64 bilen şifrlenen setir",
                            base64url: "base64url bilen şifrlenen setir",
                            json_string: "JSON setiri",
                            e164: "E.164 nomeri",
                            credit_card: "kredit kartynyň nomeri",
                            currency_code: "walýuta kody",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "şablon"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                return "Nädogry baha: garaşylan ".concat(b, " ýerine ").concat(g, " alyndy")
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Nädogry baha: ".concat(ab(a.values[0]), " bolmaly");
                                return "Nädogry saýlaw: aşakdakylardan biri bolmaly: ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Has uly: garaşylýan ".concat(null != (g = a.origin) ? g : "baha", " ").concat(c, " ").concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "element");
                                return "Has uly: garaşylýan ".concat(null != (i = a.origin) ? i : "baha", " ").concat(c, " ").concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Has kiçi: garaşylýan ".concat(a.origin, " ").concat(c, " ").concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Has kiçi: garaşylýan ".concat(a.origin, " ").concat(c, " ").concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Nädogry setir: "'.concat(a.prefix, '" bilen başlamaly');
                                if ("ends_with" === a.format) return 'Nädogry setir: "'.concat(a.suffix, '" bilen gutarmaly');
                                if ("includes" === a.format) return 'Nädogry setir: "'.concat(a.includes, '" saklamaly');
                                if ("regex" === a.format) return "Nädogry setir: ".concat(a.pattern, " nusga laýyk bolmaly");
                                return "Nädogry ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Nädogry san: ".concat(a.divisor, " bilen galyndysyz bölünmeli");
                            case "unrecognized_keys":
                                return "Tanalmaýan açar".concat(a.keys.length > 1 ? "lar" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " içinde nädogry açar");
                            case "invalid_union":
                            default:
                                return "Nädogry baha";
                            case "invalid_element":
                                return "".concat(a.origin, " içinde nädogry baha")
                        }
                    }
                })()
            }
        }, "tr", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "karakter",
                            verb: "olmalı"
                        },
                        file: {
                            unit: "bayt",
                            verb: "olmalı"
                        },
                        array: {
                            unit: "öğe",
                            verb: "olmalı"
                        },
                        set: {
                            unit: "öğe",
                            verb: "olmalı"
                        },
                        map: {
                            unit: "öğe",
                            verb: "olmalı"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "girdi",
                            email: "e-posta adresi",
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
                            datetime: "ISO tarih ve saat",
                            date: "ISO tarih",
                            time: "ISO saat",
                            duration: "ISO süre",
                            ipv4: "IPv4 adresi",
                            ipv6: "IPv6 adresi",
                            mac: "MAC adresi",
                            cidrv4: "IPv4 aralığı",
                            cidrv6: "IPv6 aralığı",
                            base64: "base64 ile şifrelenmiş metin",
                            base64url: "base64url ile şifrelenmiş metin",
                            json_string: "JSON dizesi",
                            e164: "E.164 sayısı",
                            credit_card: "kredi kartı numarası",
                            currency_code: "para birimi kodu",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "Şablon dizesi"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Geçersiz değer: beklenen instanceof ".concat(a.expected, ", alınan ").concat(g);
                                return "Geçersiz değer: beklenen ".concat(b, ", alınan ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Geçersiz değer: beklenen ".concat(ab(a.values[0]));
                                return "Geçersiz seçenek: aşağıdakilerden biri olmalı: ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Çok büyük: beklenen ".concat(null != (g = a.origin) ? g : "değer", " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "öğe");
                                return "Çok büyük: beklenen ".concat(null != (i = a.origin) ? i : "değer", " ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Çok küçük: beklenen ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Çok küçük: beklenen ".concat(a.origin, " ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Geçersiz metin: "'.concat(a.prefix, '" ile başlamalı');
                                if ("ends_with" === a.format) return 'Geçersiz metin: "'.concat(a.suffix, '" ile bitmeli');
                                if ("includes" === a.format) return 'Geçersiz metin: "'.concat(a.includes, '" içermeli');
                                if ("regex" === a.format) return "Geçersiz metin: ".concat(a.pattern, " desenine uymalı");
                                return "Geçersiz ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "Geçersiz sayı: ".concat(a.divisor, " ile tam bölünebilmeli");
                            case "unrecognized_keys":
                                return "Tanınmayan anahtar".concat(a.keys.length > 1 ? "lar" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " içinde geçersiz anahtar");
                            case "invalid_union":
                            default:
                                return "Geçersiz değer";
                            case "invalid_element":
                                return "".concat(a.origin, " içinde geçersiz değer")
                        }
                    }
                })()
            }
        }, "ua", 0, function() {
            return bU()
        }, "uk", 0, bU, "ur", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "حروف",
                            verb: "ہونا"
                        },
                        file: {
                            unit: "بائٹس",
                            verb: "ہونا"
                        },
                        array: {
                            unit: "آئٹمز",
                            verb: "ہونا"
                        },
                        set: {
                            unit: "آئٹمز",
                            verb: "ہونا"
                        },
                        map: {
                            unit: "آئٹمز",
                            verb: "ہونا"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ان پٹ",
                            email: "ای میل ایڈریس",
                            url: "یو آر ایل",
                            emoji: "ایموجی",
                            uuid: "یو یو آئی ڈی",
                            uuidv4: "یو یو آئی ڈی وی 4",
                            uuidv6: "یو یو آئی ڈی وی 6",
                            nanoid: "نینو آئی ڈی",
                            guid: "جی یو آئی ڈی",
                            cuid: "سی یو آئی ڈی",
                            cuid2: "سی یو آئی ڈی 2",
                            ulid: "یو ایل آئی ڈی",
                            xid: "ایکس آئی ڈی",
                            ksuid: "کے ایس یو آئی ڈی",
                            datetime: "آئی ایس او ڈیٹ ٹائم",
                            date: "آئی ایس او تاریخ",
                            time: "آئی ایس او وقت",
                            duration: "آئی ایس او مدت",
                            ipv4: "آئی پی وی 4 ایڈریس",
                            ipv6: "آئی پی وی 6 ایڈریس",
                            mac: "ایم اے سی ایڈریس",
                            cidrv4: "آئی پی وی 4 رینج",
                            cidrv6: "آئی پی وی 6 رینج",
                            base64: "بیس 64 ان کوڈڈ سٹرنگ",
                            base64url: "بیس 64 یو آر ایل ان کوڈڈ سٹرنگ",
                            json_string: "جے ایس او این سٹرنگ",
                            e164: "ای 164 نمبر",
                            credit_card: "کریڈٹ کارڈ نمبر",
                            currency_code: "کرنسی کوڈ",
                            iban: "IBAN",
                            jwt: "جے ڈبلیو ٹی",
                            template_literal: "ان پٹ"
                        },
                        d = {
                            nan: "NaN",
                            number: "نمبر",
                            array: "آرے",
                            null: "نل"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "غلط ان پٹ: instanceof ".concat(a.expected, " متوقع تھا، ").concat(g, " موصول ہوا");
                                return "غلط ان پٹ: ".concat(b, " متوقع تھا، ").concat(g, " موصول ہوا")
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "غلط ان پٹ: ".concat(ab(a.values[0]), " متوقع تھا");
                                return "غلط آپشن: ".concat(t(a.values, "|"), " میں سے ایک متوقع تھا");
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "بہت بڑا: ".concat(null != (g = a.origin) ? g : "ویلیو", " کے ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "عناصر", " ہونے متوقع تھے");
                                return "بہت بڑا: ".concat(null != (i = a.origin) ? i : "ویلیو", " کا ").concat(c).concat(a.maximum.toString(), " ہونا متوقع تھا")
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "بہت چھوٹا: ".concat(a.origin, " کے ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " ہونے متوقع تھے");
                                return "بہت چھوٹا: ".concat(a.origin, " کا ").concat(c).concat(a.minimum.toString(), " ہونا متوقع تھا")
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'غلط سٹرنگ: "'.concat(a.prefix, '" سے شروع ہونا چاہیے');
                                if ("ends_with" === a.format) return 'غلط سٹرنگ: "'.concat(a.suffix, '" پر ختم ہونا چاہیے');
                                if ("includes" === a.format) return 'غلط سٹرنگ: "'.concat(a.includes, '" شامل ہونا چاہیے');
                                if ("regex" === a.format) return "غلط سٹرنگ: پیٹرن ".concat(a.pattern, " سے میچ ہونا چاہیے");
                                return "غلط ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "غلط نمبر: ".concat(a.divisor, " کا مضاعف ہونا چاہیے");
                            case "unrecognized_keys":
                                return "غیر تسلیم شدہ کی".concat(a.keys.length > 1 ? "ز" : "", ": ").concat(t(a.keys, "، "));
                            case "invalid_key":
                                return "".concat(a.origin, " میں غلط کی");
                            case "invalid_union":
                            default:
                                return "غلط ان پٹ";
                            case "invalid_element":
                                return "".concat(a.origin, " میں غلط ویلیو")
                        }
                    }
                })()
            }
        }, "uz", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "belgi",
                            verb: "bo‘lishi kerak"
                        },
                        file: {
                            unit: "bayt",
                            verb: "bo‘lishi kerak"
                        },
                        array: {
                            unit: "element",
                            verb: "bo‘lishi kerak"
                        },
                        set: {
                            unit: "element",
                            verb: "bo‘lishi kerak"
                        },
                        map: {
                            unit: "yozuv",
                            verb: "bo‘lishi kerak"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "kirish",
                            email: "elektron pochta manzili",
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
                            datetime: "ISO sana va vaqti",
                            date: "ISO sana",
                            time: "ISO vaqt",
                            duration: "ISO davomiylik",
                            ipv4: "IPv4 manzil",
                            ipv6: "IPv6 manzil",
                            mac: "MAC manzil",
                            cidrv4: "IPv4 diapazon",
                            cidrv6: "IPv6 diapazon",
                            base64: "base64 kodlangan satr",
                            base64url: "base64url kodlangan satr",
                            json_string: "JSON satr",
                            e164: "E.164 raqam",
                            credit_card: "kredit karta raqami",
                            currency_code: "valyuta kodi",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "kirish"
                        },
                        d = {
                            nan: "NaN",
                            number: "raqam",
                            array: "massiv"
                        };
                    return a => {
                        var e, f, g, h, i;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Noto‘g‘ri kirish: kutilgan instanceof ".concat(a.expected, ", qabul qilingan ").concat(g);
                                return "Noto‘g‘ri kirish: kutilgan ".concat(b, ", qabul qilingan ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Noto‘g‘ri kirish: kutilgan ".concat(ab(a.values[0]));
                                return "Noto‘g‘ri variant: quyidagilardan biri kutilgan ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Juda katta: kutilgan ".concat(null != (g = a.origin) ? g : "qiymat", " ").concat(c).concat(a.maximum.toString(), " ").concat(d.unit, " ").concat(d.verb);
                                return "Juda katta: kutilgan ".concat(null != (h = a.origin) ? h : "qiymat", " ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Juda kichik: kutilgan ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit, " ").concat(d.verb);
                                return "Juda kichik: kutilgan ".concat(a.origin, " ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Noto‘g‘ri satr: "'.concat(a.prefix, '" bilan boshlanishi kerak');
                                if ("ends_with" === a.format) return 'Noto‘g‘ri satr: "'.concat(a.suffix, '" bilan tugashi kerak');
                                if ("includes" === a.format) return 'Noto‘g‘ri satr: "'.concat(a.includes, '" ni o‘z ichiga olishi kerak');
                                if ("regex" === a.format) return "Noto‘g‘ri satr: ".concat(a.pattern, " shabloniga mos kelishi kerak");
                                return "Noto‘g‘ri ".concat(null != (i = c[a.format]) ? i : a.format);
                            case "not_multiple_of":
                                return "Noto‘g‘ri raqam: ".concat(a.divisor, " ning karralisi bo‘lishi kerak");
                            case "unrecognized_keys":
                                return "Noma’lum kalit".concat(a.keys.length > 1 ? "lar" : "", ": ").concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " dagi kalit noto‘g‘ri");
                            case "invalid_union":
                            default:
                                return "Noto‘g‘ri kirish";
                            case "invalid_element":
                                return "".concat(a.origin, " da noto‘g‘ri qiymat")
                        }
                    }
                })()
            }
        }, "vi", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "ký tự",
                            verb: "có"
                        },
                        file: {
                            unit: "byte",
                            verb: "có"
                        },
                        array: {
                            unit: "phần tử",
                            verb: "có"
                        },
                        set: {
                            unit: "phần tử",
                            verb: "có"
                        },
                        map: {
                            unit: "phần tử",
                            verb: "có"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "đầu vào",
                            email: "địa chỉ email",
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
                            datetime: "ngày giờ ISO",
                            date: "ngày ISO",
                            time: "giờ ISO",
                            duration: "khoảng thời gian ISO",
                            ipv4: "địa chỉ IPv4",
                            ipv6: "địa chỉ IPv6",
                            mac: "địa chỉ MAC",
                            cidrv4: "dải IPv4",
                            cidrv6: "dải IPv6",
                            base64: "chuỗi mã hóa base64",
                            base64url: "chuỗi mã hóa base64url",
                            json_string: "chuỗi JSON",
                            e164: "số E.164",
                            credit_card: "số thẻ tín dụng",
                            currency_code: "mã tiền tệ",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "đầu vào"
                        },
                        d = {
                            nan: "NaN",
                            number: "số",
                            array: "mảng"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Đầu vào không hợp lệ: mong đợi instanceof ".concat(a.expected, ", nhận được ").concat(g);
                                return "Đầu vào không hợp lệ: mong đợi ".concat(b, ", nhận được ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Đầu vào không hợp lệ: mong đợi ".concat(ab(a.values[0]));
                                return "Tùy chọn không hợp lệ: mong đợi một trong các giá trị ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Quá lớn: mong đợi ".concat(null != (g = a.origin) ? g : "giá trị", " ").concat(d.verb, " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "phần tử");
                                return "Quá lớn: mong đợi ".concat(null != (i = a.origin) ? i : "giá trị", " ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Quá nhỏ: mong đợi ".concat(a.origin, " ").concat(d.verb, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "Quá nhỏ: mong đợi ".concat(a.origin, " ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Chuỗi không hợp lệ: phải bắt đầu bằng "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Chuỗi không hợp lệ: phải kết thúc bằng "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Chuỗi không hợp lệ: phải bao gồm "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Chuỗi không hợp lệ: phải khớp với mẫu ".concat(a.pattern);
                                return "".concat(null != (j = c[a.format]) ? j : a.format, " không hợp lệ");
                            case "not_multiple_of":
                                return "Số không hợp lệ: phải là bội số của ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Khóa không được nhận dạng: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Khóa không hợp lệ trong ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Đầu vào không hợp lệ";
                            case "invalid_element":
                                return "Giá trị không hợp lệ trong ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "yo", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "àmi",
                            verb: "ní"
                        },
                        file: {
                            unit: "bytes",
                            verb: "ní"
                        },
                        array: {
                            unit: "nkan",
                            verb: "ní"
                        },
                        set: {
                            unit: "nkan",
                            verb: "ní"
                        },
                        map: {
                            unit: "nkan",
                            verb: "ní"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "ẹ̀rọ ìbáwọlé",
                            email: "àdírẹ́sì ìmẹ́lì",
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
                            datetime: "àkókò ISO",
                            date: "ọjọ́ ISO",
                            time: "àkókò ISO",
                            duration: "àkókò tó pé ISO",
                            ipv4: "àdírẹ́sì IPv4",
                            ipv6: "àdírẹ́sì IPv6",
                            mac: "àdírẹ́sì MAC",
                            cidrv4: "àgbègbè IPv4",
                            cidrv6: "àgbègbè IPv6",
                            base64: "ọ̀rọ̀ tí a kọ́ ní base64",
                            base64url: "ọ̀rọ̀ base64url",
                            json_string: "ọ̀rọ̀ JSON",
                            e164: "nọ́mbà E.164",
                            credit_card: "nọmba kaadi gbese",
                            currency_code: "koodu owó",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "ẹ̀rọ ìbáwọlé"
                        },
                        d = {
                            nan: "NaN",
                            number: "nọ́mbà",
                            array: "akopọ"
                        };
                    return a => {
                        var e, f, g, h;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "Ìbáwọlé aṣìṣe: a ní láti fi instanceof ".concat(a.expected, ", àmọ̀ a rí ").concat(g);
                                return "Ìbáwọlé aṣìṣe: a ní láti fi ".concat(b, ", àmọ̀ a rí ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "Ìbáwọlé aṣìṣe: a ní láti fi ".concat(ab(a.values[0]));
                                return "Àṣàyàn aṣìṣe: yan ọ̀kan lára ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "Tó pọ̀ jù: a ní láti jẹ́ pé ".concat(null != (g = a.origin) ? g : "iye", " ").concat(d.verb, " ").concat(c).concat(a.maximum, " ").concat(d.unit);
                                return "Tó pọ̀ jù: a ní láti jẹ́ ".concat(c).concat(a.maximum)
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "Kéré ju: a ní láti jẹ́ pé ".concat(a.origin, " ").concat(d.verb, " ").concat(c).concat(a.minimum, " ").concat(d.unit);
                                return "Kéré ju: a ní láti jẹ́ ".concat(c).concat(a.minimum)
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return 'Ọ̀rọ̀ aṣìṣe: gbọ́dọ̀ bẹ̀rẹ̀ pẹ̀lú "'.concat(a.prefix, '"');
                                if ("ends_with" === a.format) return 'Ọ̀rọ̀ aṣìṣe: gbọ́dọ̀ parí pẹ̀lú "'.concat(a.suffix, '"');
                                if ("includes" === a.format) return 'Ọ̀rọ̀ aṣìṣe: gbọ́dọ̀ ní "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "Ọ̀rọ̀ aṣìṣe: gbọ́dọ̀ bá àpẹẹrẹ mu ".concat(a.pattern);
                                return "Aṣìṣe: ".concat(null != (h = c[a.format]) ? h : a.format);
                            case "not_multiple_of":
                                return "Nọ́mbà aṣìṣe: gbọ́dọ̀ jẹ́ èyà pípín ti ".concat(a.divisor);
                            case "unrecognized_keys":
                                return "Bọtìnì àìmọ̀: ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "Bọtìnì aṣìṣe nínú ".concat(a.origin);
                            case "invalid_union":
                            default:
                                return "Ìbáwọlé aṣìṣe";
                            case "invalid_element":
                                return "Iye aṣìṣe nínú ".concat(a.origin)
                        }
                    }
                })()
            }
        }, "zhCN", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "字符",
                            verb: "包含"
                        },
                        file: {
                            unit: "字节",
                            verb: "包含"
                        },
                        array: {
                            unit: "项",
                            verb: "包含"
                        },
                        set: {
                            unit: "项",
                            verb: "包含"
                        },
                        map: {
                            unit: "项",
                            verb: "包含"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "输入",
                            email: "电子邮件",
                            url: "URL",
                            emoji: "表情符号",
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
                            datetime: "ISO日期时间",
                            date: "ISO日期",
                            time: "ISO时间",
                            duration: "ISO时长",
                            ipv4: "IPv4地址",
                            ipv6: "IPv6地址",
                            mac: "MAC地址",
                            cidrv4: "IPv4网段",
                            cidrv6: "IPv6网段",
                            base64: "base64编码字符串",
                            base64url: "base64url编码字符串",
                            json_string: "JSON字符串",
                            e164: "E.164号码",
                            credit_card: "信用卡号",
                            currency_code: "货币代码",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "输入"
                        },
                        d = {
                            nan: "NaN",
                            number: "数字",
                            array: "数组",
                            null: "空值(null)"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "无效输入：期望 instanceof ".concat(a.expected, "，实际接收 ").concat(g);
                                return "无效输入：期望 ".concat(b, "，实际接收 ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "无效输入：期望 ".concat(ab(a.values[0]));
                                return "无效选项：期望以下之一 ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "数值过大：期望 ".concat(null != (g = a.origin) ? g : "值", " ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "个元素");
                                return "数值过大：期望 ".concat(null != (i = a.origin) ? i : "值", " ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "数值过小：期望 ".concat(a.origin, " ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "数值过小：期望 ".concat(a.origin, " ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return '无效字符串：必须以 "'.concat(a.prefix, '" 开头');
                                if ("ends_with" === a.format) return '无效字符串：必须以 "'.concat(a.suffix, '" 结尾');
                                if ("includes" === a.format) return '无效字符串：必须包含 "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "无效字符串：必须满足正则表达式 ".concat(a.pattern);
                                return "无效".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "无效数字：必须是 ".concat(a.divisor, " 的倍数");
                            case "unrecognized_keys":
                                return "出现未知的键(key): ".concat(t(a.keys, ", "));
                            case "invalid_key":
                                return "".concat(a.origin, " 中的键(key)无效");
                            case "invalid_union":
                            default:
                                return "无效输入";
                            case "invalid_element":
                                return "".concat(a.origin, " 中包含无效值(value)")
                        }
                    }
                })()
            }
        }, "zhTW", 0, function() {
            return {
                localeError: (() => {
                    let a = {
                        string: {
                            unit: "字元",
                            verb: "擁有"
                        },
                        file: {
                            unit: "位元組",
                            verb: "擁有"
                        },
                        array: {
                            unit: "項目",
                            verb: "擁有"
                        },
                        set: {
                            unit: "項目",
                            verb: "擁有"
                        },
                        map: {
                            unit: "項目",
                            verb: "擁有"
                        }
                    };

                    function b(b) {
                        var c;
                        return null != (c = a[b]) ? c : null
                    }
                    let c = {
                            regex: "輸入",
                            email: "郵件地址",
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
                            datetime: "ISO 日期時間",
                            date: "ISO 日期",
                            time: "ISO 時間",
                            duration: "ISO 期間",
                            ipv4: "IPv4 位址",
                            ipv6: "IPv6 位址",
                            mac: "MAC 位址",
                            cidrv4: "IPv4 範圍",
                            cidrv6: "IPv6 範圍",
                            base64: "base64 編碼字串",
                            base64url: "base64url 編碼字串",
                            json_string: "JSON 字串",
                            e164: "E.164 數值",
                            credit_card: "信用卡號",
                            currency_code: "貨幣代碼",
                            iban: "IBAN",
                            jwt: "JWT",
                            template_literal: "輸入"
                        },
                        d = {
                            nan: "NaN"
                        };
                    return a => {
                        var e, f, g, h, i, j;
                        switch (a.code) {
                            case "invalid_type": {
                                let b = null != (e = d[a.expected]) ? e : a.expected,
                                    c = ay(a.input),
                                    g = null != (f = d[c]) ? f : c;
                                if (/^[A-Z]/.test(a.expected)) return "無效的輸入值：預期為 instanceof ".concat(a.expected, "，但收到 ").concat(g);
                                return "無效的輸入值：預期為 ".concat(b, "，但收到 ").concat(g)
                            }
                            case "invalid_value":
                                if (1 === a.values.length) return "無效的輸入值：預期為 ".concat(ab(a.values[0]));
                                return "無效的選項：預期為以下其中之一 ".concat(t(a.values, "|"));
                            case "too_big": {
                                let c = a.inclusive ? "<=" : "<",
                                    d = b(a.origin);
                                if (d) return "數值過大：預期 ".concat(null != (g = a.origin) ? g : "值", " 應為 ").concat(c).concat(a.maximum.toString(), " ").concat(null != (h = d.unit) ? h : "個元素");
                                return "數值過大：預期 ".concat(null != (i = a.origin) ? i : "值", " 應為 ").concat(c).concat(a.maximum.toString())
                            }
                            case "too_small": {
                                let c = a.inclusive ? ">=" : ">",
                                    d = b(a.origin);
                                if (d) return "數值過小：預期 ".concat(a.origin, " 應為 ").concat(c).concat(a.minimum.toString(), " ").concat(d.unit);
                                return "數值過小：預期 ".concat(a.origin, " 應為 ").concat(c).concat(a.minimum.toString())
                            }
                            case "invalid_format":
                                if ("starts_with" === a.format) return '無效的字串：必須以 "'.concat(a.prefix, '" 開頭');
                                if ("ends_with" === a.format) return '無效的字串：必須以 "'.concat(a.suffix, '" 結尾');
                                if ("includes" === a.format) return '無效的字串：必須包含 "'.concat(a.includes, '"');
                                if ("regex" === a.format) return "無效的字串：必須符合格式 ".concat(a.pattern);
                                return "無效的 ".concat(null != (j = c[a.format]) ? j : a.format);
                            case "not_multiple_of":
                                return "無效的數字：必須為 ".concat(a.divisor, " 的倍數");
                            case "unrecognized_keys":
                                return "無法識別的鍵值".concat(a.keys.length > 1 ? "們" : "", "：").concat(t(a.keys, "、"));
                            case "invalid_key":
                                return "".concat(a.origin, " 中有無效的鍵值");
                            case "invalid_union":
                            default:
                                return "無效的輸入值";
                            case "invalid_element":
                                return "".concat(a.origin, " 中有無效的值")
                        }
                    }
                })()
            }
        }], 232360);
        var bV = a.i(232360);
        a.s([], 617130);
        var bW = a.i(617130);
        a.i(913785);
        let bX = {
                get: function() {
                    let a = this._zod;
                    return null != a.message || (a.message = JSON.stringify(a.def, u, 2)), a.message
                },
                set: function(a) {
                    this._zod.message = a
                },
                enumerable: !0,
                configurable: !0
            },
            bY = {
                value: void 0,
                enumerable: !1
            },
            bZ = new WeakSet([Object.prototype, Error.prototype]),
            b$ = (a, b) => {
                a.name = "$ZodError", bY.value = b, Object.defineProperty(a, "issues", bY), bY.value = void 0, Object.defineProperty(a, "message", bX);
                let c = Object.getPrototypeOf(a);
                bZ.has(c) || (bZ.add(c), Object.defineProperty(c, "toString", {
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
            },
            b_ = g("$ZodError", b$),
            b0 = g("$ZodError", b$, void 0, {
                Parent: Error
            });

        function b1(a) {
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
        }

        function b2(a) {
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
        }

        function b3(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : a => a.message,
                c = {
                    errors: []
                },
                d = function(a) {
                    var e;
                    let f = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [];
                    for (let g of a.issues)
                        if ("invalid_union" === g.code && g.errors.length) g.errors.map(a => d({
                            issues: a
                        }, [...f, ...g.path]));
                        else if ("invalid_key" === g.code) d({
                        issues: g.issues
                    }, [...f, ...g.path]);
                    else if ("invalid_element" === g.code) d({
                        issues: g.issues
                    }, [...f, ...g.path]);
                    else {
                        let a = [...f, ...g.path];
                        if (0 === a.length) {
                            c.errors.push(b(g));
                            continue
                        }
                        let d = c,
                            h = 0;
                        for (; h < a.length;) {
                            let c = a[h],
                                f = h === a.length - 1;
                            "string" == typeof c ? (null != d.properties || (d.properties = {}), Object.prototype.hasOwnProperty.call(d.properties, c) || Object.defineProperty(d.properties, c, {
                                value: {
                                    errors: []
                                },
                                enumerable: !0,
                                writable: !0,
                                configurable: !0
                            }), d = d.properties[c]) : (null != d.items || (d.items = []), null != (e = d.items)[c] || (e[c] = {
                                errors: []
                            }), d = d.items[c]), f && d.errors.push(b(g)), h++
                        }
                    }
                };
            return d(a), c
        }

        function b4(a) {
            let b = [];
            for (let c of a.map(a => "object" == typeof a ? a.key : a)) "number" == typeof c ? b.push("[".concat(c, "]")) : "symbol" == typeof c ? b.push("[".concat(JSON.stringify(String(c)), "]")) : /[^\w$]/.test(c) ? b.push("[".concat(JSON.stringify(c), "]")) : (b.length && b.push("."), b.push(c));
            return b.join("")
        }

        function b5(a) {
            let b = [];
            for (let d of [...a.issues].sort((a, b) => {
                    var c, d;
                    return (null != (c = a.path) ? c : []).length - (null != (d = b.path) ? d : []).length
                })) {
                var c;
                b.push("✖ ".concat(d.message)), (null == (c = d.path) ? void 0 : c.length) && b.push("  → at ".concat(b4(d.path)))
            }
            return b.join("\n")
        }

        function b6(a, b) {
            var c;
            return {
                callee: null != (c = null == b ? void 0 : b.callee) ? c : a,
                Err: null == b ? void 0 : b.Err
            }
        }
        a.s(["$ZodError", 0, b_, "$ZodRealError", 0, b0, "flattenError", 0, b1, "formatError", 0, b2, "prettifyError", 0, b5, "toDotPath", 0, b4, "treeifyError", 0, b3], 40632);
        let b7 = a => {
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
                    if (h instanceof Promise) throw new i;
                    if (h.issues.length) {
                        var j, k;
                        let c = new(null != (j = null == f ? void 0 : f.Err) ? j : a)(h.issues.map(a => at(a, g, l())));
                        throw Q(c, null != (k = null == f ? void 0 : f.callee) ? k : b), c
                    }
                    return h.value
                };
                return b
            },
            b8 = b7(b0),
            b9 = a => {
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
                        let c = new(null != (i = null == f ? void 0 : f.Err) ? i : a)(h.issues.map(a => at(a, g, l())));
                        throw Q(c, null != (j = null == f ? void 0 : f.callee) ? j : b), c
                    }
                    return h.value
                };
                return b
            },
            ca = b9(b0),
            cb = a => (b, c, d) => {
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
                if (f instanceof Promise) throw new i;
                return f.issues.length ? cd(a, f.issues, e) : {
                    success: !0,
                    data: f.value
                }
            },
            cc = cb(b0);

        function cd(a, b, c) {
            let d;
            return {
                success: !1,
                get error() {
                    return d || (d = new a(b.map(a => at(a, c, l()))), b = void 0, c = void 0), d
                },
                set error(a) {
                    d = a, b = void 0, c = void 0
                }
            }
        }
        let ce = a => async (b, c, d) => {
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
            return f instanceof Promise && (f = await f), f.issues.length ? cd(a, f.issues, e) : {
                success: !0,
                data: f.value
            }
        }, cf = ce(b0), cg = Symbol.for("zod.compile.invalid"), ch = Symbol.for("zod.compile.fallback"), ci = (a, b, c) => {
            let d = a._zod.bag.validator;
            if (void 0 !== d) {
                if (d(b) !== cg) return !0;
                if (!0 === d.definite && void 0 === c) return !1
            }
            var e = a,
                f = b,
                g = c;
            let h, j = g ? {
                    ...g,
                    async: !1,
                    abortEarly: !0
                } : {
                    async: !1,
                    abortEarly: !0
                },
                k = e._zod.bag.fallbackRun;
            if (k ? (j[ch] = !0, h = k({
                    value: f,
                    issues: []
                }, j)) : h = e._zod.run({
                    value: f,
                    issues: []
                }, j), h instanceof Promise) throw new i;
            return 0 === h.issues.length
        }, cj = async (a, b, c) => {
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
        }, ck = a => {
            let b = b7(a),
                c = (a, d, e, f) => b(a, d, e ? {
                    ...e,
                    direction: "backward"
                } : {
                    direction: "backward"
                }, b6(c, f));
            return c
        }, cl = ck(b0), cm = a => {
            let b = b7(a),
                c = (a, d, e, f) => b(a, d, e, b6(c, f));
            return c
        }, cn = cm(b0), co = a => {
            let b = b9(a),
                c = async (a, d, e, f) => {
                    let g = e ? {
                        ...e,
                        direction: "backward"
                    } : {
                        direction: "backward"
                    };
                    return await b(a, d, g, b6(c, f))
                };
            return c
        }, cp = co(b0), cq = a => {
            let b = b9(a),
                c = async (a, d, e, f) => await b(a, d, e, b6(c, f));
            return c
        }, cr = cq(b0), cs = a => (b, c, d) => {
            let e = d ? {
                ...d,
                direction: "backward"
            } : {
                direction: "backward"
            };
            return cb(a)(b, c, e)
        }, ct = cs(b0), cu = a => (b, c, d) => cb(a)(b, c, d), cv = cu(b0), cw = a => async (b, c, d) => {
            let e = d ? {
                ...d,
                direction: "backward"
            } : {
                direction: "backward"
            };
            return ce(a)(b, c, e)
        }, cx = cw(b0), cy = a => async (b, c, d) => ce(a)(b, c, d), cz = cy(b0);
        a.s(["_decode", 0, cm, "_decodeAsync", 0, cq, "_encode", 0, ck, "_encodeAsync", 0, co, "_parse", 0, b7, "_parseAsync", 0, b9, "_safeDecode", 0, cu, "_safeDecodeAsync", 0, cy, "_safeEncode", 0, cs, "_safeEncodeAsync", 0, cw, "_safeParse", 0, cb, "_safeParseAsync", 0, ce, "decode", 0, cn, "decodeAsync", 0, cr, "encode", 0, cl, "encodeAsync", 0, cp, "parse", 0, b8, "parseAsync", 0, ca, "safeDecode", 0, cv, "safeDecodeAsync", 0, cz, "safeEncode", 0, ct, "safeEncodeAsync", 0, cx, "safeParse", 0, cc, "safeParseAsync", 0, cf, "validate", 0, ci, "validateAsync", 0, cj], 155281), a.i(155281), a.i(40632);
        let cA = g("$ZodCheck", (a, b) => {
                var c;
                null != a._zod || (a._zod = {}), a._zod.def = b, null != (c = a._zod).onattach || (c.onattach = [])
            }),
            cB = a => {
                let b = a.value;
                return !x(b) && void 0 !== b.size
            },
            cC = a => {
                let b = a.value;
                return !x(b) && void 0 !== b.length
            },
            cD = {
                number: "number",
                bigint: "bigint",
                object: "date"
            },
            cE = g("$ZodCheckLessThan", (a, b) => {
                cA.init(a, b);
                let c = cD[typeof b.value];
                a._zod.check = d => {
                    var e;
                    (b.inclusive ? d.value <= b.value : d.value < b.value) || d.issues.push({
                        origin: null != (e = cD[typeof d.value]) ? e : c,
                        code: "too_big",
                        maximum: "object" == typeof b.value ? b.value.getTime() : b.value,
                        input: d.value,
                        inclusive: b.inclusive,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            cF = g("$ZodCheckGreaterThan", (a, b) => {
                cA.init(a, b);
                let c = cD[typeof b.value];
                a._zod.check = d => {
                    var e;
                    (b.inclusive ? d.value >= b.value : d.value > b.value) || d.issues.push({
                        origin: null != (e = cD[typeof d.value]) ? e : c,
                        code: "too_small",
                        minimum: "object" == typeof b.value ? b.value.getTime() : b.value,
                        input: d.value,
                        inclusive: b.inclusive,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            cG = g("$ZodCheckMultipleOf", (a, b) => {
                cA.init(a, b), a._zod.check = c => {
                    if (typeof c.value != typeof b.value) throw Error("Cannot mix number and bigint in multiple_of check.");
                    ("bigint" == typeof c.value ? b.value !== BigInt(0) && c.value % b.value === BigInt(0) : 0 === z(c.value, b.value)) || c.issues.push({
                        origin: typeof c.value,
                        code: "not_multiple_of",
                        divisor: b.value,
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            cH = g("$ZodCheckNumberFormat", (a, b) => {
                var c;
                cA.init(a, b), b.format = b.format || "float64";
                let d = null == (c = b.format) ? void 0 : c.includes("int"),
                    e = d ? "int" : "number",
                    [f, g] = ad[b.format];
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
            cI = g("$ZodCheckBigIntFormat", (a, b) => {
                cA.init(a, b);
                let [c, d] = ae[b.format];
                a._zod.check = e => {
                    let f = e.value;
                    f < c && e.issues.push({
                        origin: "bigint",
                        input: f,
                        code: "too_small",
                        minimum: c,
                        inclusive: !0,
                        inst: a,
                        continue: !b.abort
                    }), f > d && e.issues.push({
                        origin: "bigint",
                        input: f,
                        code: "too_big",
                        maximum: d,
                        inclusive: !0,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            cJ = g("$ZodCheckMaxSize", (a, b) => {
                var c;
                cA.init(a, b), null != (c = a._zod.def).when || (c.when = cB), a._zod.check = c => {
                    let d = c.value;
                    d.size <= b.maximum || c.issues.push({
                        origin: au(d),
                        code: "too_big",
                        maximum: b.maximum,
                        inclusive: !0,
                        input: d,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            cK = g("$ZodCheckMinSize", (a, b) => {
                var c;
                cA.init(a, b), null != (c = a._zod.def).when || (c.when = cB), a._zod.check = c => {
                    let d = c.value;
                    d.size >= b.minimum || c.issues.push({
                        origin: au(d),
                        code: "too_small",
                        minimum: b.minimum,
                        inclusive: !0,
                        input: d,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            cL = g("$ZodCheckSizeEquals", (a, b) => {
                var c;
                cA.init(a, b), null != (c = a._zod.def).when || (c.when = cB), a._zod.check = c => {
                    let d = c.value,
                        e = d.size;
                    if (e === b.size) return;
                    let f = e > b.size;
                    c.issues.push({
                        origin: au(d),
                        ...f ? {
                            code: "too_big",
                            maximum: b.size
                        } : {
                            code: "too_small",
                            minimum: b.size
                        },
                        inclusive: !0,
                        exact: !0,
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            cM = g("$ZodCheckMaxLength", (a, b) => {
                var c;
                cA.init(a, b), null != (c = a._zod.def).when || (c.when = cC), a._zod.check = c => {
                    let d = c.value,
                        e = d.length;
                    if (("string" == typeof d && e > b.maximum ? aw(d) : e) <= b.maximum) return;
                    let f = ax(d);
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
            cN = g("$ZodCheckMinLength", (a, b) => {
                var c;
                cA.init(a, b), null != (c = a._zod.def).when || (c.when = cC), a._zod.check = c => {
                    let d = c.value,
                        e = d.length;
                    if (("string" == typeof d && e >= b.minimum && e < 2 * b.minimum ? aw(d) : e) >= b.minimum) return;
                    let f = ax(d);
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
            cO = g("$ZodCheckLengthEquals", (a, b) => {
                var c;
                cA.init(a, b), null != (c = a._zod.def).when || (c.when = cC), a._zod.check = c => {
                    let d = c.value,
                        e = d.length,
                        f = "string" == typeof d && e >= b.length && e <= 2 * b.length ? aw(d) : e;
                    if (f === b.length) return;
                    let g = ax(d),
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
            cP = g("$ZodCheckStringFormat", (a, b) => {
                var c, d;
                cA.init(a, b), b.pattern ? null != (c = a._zod).check || (c.check = c => {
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
            cQ = g("$ZodCheckRegex", (a, b) => {
                cP.init(a, b), a._zod.check = c => {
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
            cR = g("$ZodCheckLowerCase", (a, b) => {
                null != b.pattern || (b.pattern = bx), cP.init(a, b)
            }),
            cS = g("$ZodCheckUpperCase", (a, b) => {
                null != b.pattern || (b.pattern = by), cP.init(a, b)
            }),
            cT = g("$ZodCheckIncludes", (a, b) => {
                cA.init(a, b);
                let c = Z(b.includes),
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
            cU = g("$ZodCheckStartsWith", (a, b) => {
                cA.init(a, b);
                let c = new RegExp("^".concat(Z(b.prefix), ".*"));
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
            cV = g("$ZodCheckEndsWith", (a, b) => {
                cA.init(a, b);
                let c = new RegExp(".*".concat(Z(b.suffix), "$"));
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
            });

        function cW(a, b, c) {
            a.issues.length && b.issues.push(...aq(c, a.issues))
        }
        let cX = g("$ZodCheckProperty", (a, b) => {
                cA.init(a, b), a._zod.check = a => {
                    let c = b.schema._zod.run({
                        value: a.value[b.property],
                        issues: []
                    }, {});
                    if (c instanceof Promise) return c.then(c => cW(c, a, b.property));
                    cW(c, a, b.property)
                }
            }),
            cY = g("$ZodCheckProperties", (a, b) => {
                let c;
                cA.init(a, b), aK(a, Symbol.iterator, function*() {
                    yield a
                }), a._zod.check = d => {
                    let e;
                    if (null == d.value) return void d.issues.push({
                        expected: "object",
                        code: "invalid_type",
                        input: d.value,
                        inst: a
                    });
                    null != c || (c = Reflect.ownKeys(b.shape).map(a => [a, b.shape[a]]));
                    let f = d.value;
                    for (let [a, b] of c) {
                        let c = b._zod.run({
                            value: f[a],
                            issues: []
                        }, {});
                        c instanceof Promise ? (null != e || (e = []), e.push(c.then(b => cW(b, d, a)))) : cW(c, d, a)
                    }
                    if (e) return Promise.all(e).then(() => void 0)
                }
            }),
            cZ = g("$ZodCheckMimeType", (a, b) => {
                cA.init(a, b);
                let c = new Set(b.mime);
                a._zod.check = d => {
                    c.has(d.value.type) || d.issues.push({
                        code: "invalid_value",
                        values: b.mime,
                        input: d.value.type,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            c$ = g("$ZodCheckOverwrite", (a, b) => {
                cA.init(a, b), a._zod.check = a => {
                    a.value = b.tx(a.value)
                }
            });
        a.s(["$ZodCheck", 0, cA, "$ZodCheckBigIntFormat", 0, cI, "$ZodCheckEndsWith", 0, cV, "$ZodCheckGreaterThan", 0, cF, "$ZodCheckIncludes", 0, cT, "$ZodCheckLengthEquals", 0, cO, "$ZodCheckLessThan", 0, cE, "$ZodCheckLowerCase", 0, cR, "$ZodCheckMaxLength", 0, cM, "$ZodCheckMaxSize", 0, cJ, "$ZodCheckMimeType", 0, cZ, "$ZodCheckMinLength", 0, cN, "$ZodCheckMinSize", 0, cK, "$ZodCheckMultipleOf", 0, cG, "$ZodCheckNumberFormat", 0, cH, "$ZodCheckOverwrite", 0, c$, "$ZodCheckProperties", 0, cY, "$ZodCheckProperty", 0, cX, "$ZodCheckRegex", 0, cQ, "$ZodCheckSizeEquals", 0, cL, "$ZodCheckStartsWith", 0, cU, "$ZodCheckStringFormat", 0, cP, "$ZodCheckUpperCase", 0, cS], 862359);
        class c_ {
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
        a.s(["Doc", 0, c_], 664508);
        let c0 = {
            major: 4,
            minor: 6,
            patch: 5
        };
        a.s(["version", 0, c0], 409437);
        let c1 = g("$ZodType", (a, b) => {
                var c, d;
                null != a || (a = {}), a._zod.def = b, a._zod.bag = a._zod.bag || {}, a._zod.version = c0;
                let e = a._zod.def.checks,
                    f = a._zod.traits.has("$ZodCheck") ? [a, ...null != e ? e : []] : (null == e ? void 0 : e.length) ? [...e] : [];
                for (let b of f)
                    for (let c of b._zod.onattach) c(a);
                if (0 === f.length) null != (c = a._zod).deferred || (c.deferred = []), null == (d = a._zod.deferred) || d.push(() => {
                    a._zod.run = a._zod.parse
                });
                else {
                    let b = (b, c, d) => {
                            let e;
                            if (b.memo) return b;
                            let f = ao(b);
                            for (let g of c) {
                                if (g._zod.def.when) {
                                    if (ap(b) || !g._zod.def.when(b)) continue
                                } else if (f) continue;
                                let c = b.issues.length,
                                    h = g._zod.check(b);
                                if (h instanceof Promise && (null == d ? void 0 : d.async) === !1) throw new i;
                                if (e || h instanceof Promise) e = (null != e ? e : Promise.resolve()).then(async () => {
                                    await h, b.issues.length !== c && (as(b.issues, c, a), f || (f = ao(b, c)))
                                });
                                else {
                                    if (b.issues.length === c) continue;
                                    as(b.issues, c, a), f || (f = ao(b, c))
                                }
                            }
                            return e ? e.then(() => b) : b
                        },
                        c = (c, d, e) => {
                            if (ao(c)) return c.aborted = !0, c;
                            let g = b(d, f, e);
                            if (g instanceof Promise) {
                                if (!1 === e.async) throw new i;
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
                            if (!1 === e.async) throw new i;
                            return g.then(a => b(a, f, e))
                        }
                        return b(g, f, e)
                    }
                }
            }, {
                get "~standard"() {
                    return aK(this, "~standard", c3(this))
                },
                set "~standard"(a) {
                    aJ(this, "~standard", a)
                }
            }),
            c2 = (a, b) => a.issues.length ? {
                issues: a.issues.map(a => at(a, b, l()))
            } : {
                value: a.value
            };

        function c3(a) {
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
                        if (!(d instanceof Promise)) return c2(d, c)
                    } catch (a) {}
                    return async function(a, b) {
                        let c = {
                            async: !0
                        };
                        return c2(await a._zod.run({
                            value: b,
                            issues: []
                        }, c), c)
                    }(a, b)
                },
                vendor: "zod",
                version: 1
            }
        }
        let c4 = g("$ZodString", (a, b) => {
                var c;
                c1.init(a, b), a._zod.pattern = null != (c = b.pattern) ? c : bp, a._zod.parse = (c, d) => {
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
            c5 = g("$ZodStringFormat", (a, b) => {
                cP.init(a, b), c4.init(a, b)
            }),
            c6 = g("$ZodGUID", (a, b) => {
                null != b.pattern || (b.pattern = a1), c5.init(a, b)
            }),
            c7 = g("$ZodUUID", (a, b) => {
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
                    null != b.pattern || (b.pattern = a2(a))
                } else null != b.pattern || (b.pattern = a2());
                c5.init(a, b)
            }),
            c8 = g("$ZodEmail", (a, b) => {
                null != b.pattern || (b.pattern = a6), c5.init(a, b)
            });

        function c9(a) {
            try {
                if ("u" > typeof URL && "function" == typeof URL.canParse) return URL.canParse(a);
                return new URL(a), !0
            } catch (a) {
                return !1
            }
        }

        function da(a, b) {
            return "normalize" in b || "hostname" in b || "protocol" in b ? db(a, b) : c9(a) || 2
        }

        function db(a, b) {
            var c, d;
            if (!b.normalize && (null == (c = b.protocol) ? void 0 : c.source) === bg.source && !/^https?:\/\//i.test(a)) return 1;
            try {
                if ("u" > typeof URL) {
                    let b = URL;
                    if ("function" == typeof b.parse) return null != (d = b.parse(a)) ? d : 2
                }
                return new URL(a)
            } catch (a) {
                return 2
            }
        }
        let dc = /[\t\n\r]/g;

        function dd(a) {
            return a.replace(dc, "")
        }

        function de(a, b) {
            return b.lastIndex = 0, b.test(a.hostname)
        }

        function df(a, b) {
            return b.lastIndex = 0, b.test(a.protocol.endsWith(":") ? a.protocol.slice(0, -1) : a.protocol)
        }
        let dg = g("$ZodURL", (a, b) => {
                c5.init(a, b), a._zod.check = c => {
                    try {
                        let d = c.value.trim(),
                            e = da(d, b);
                        if (1 === e) return void c.issues.push({
                            code: "invalid_format",
                            format: "url",
                            note: "Invalid URL format",
                            input: c.value,
                            inst: a,
                            continue: !b.abort
                        });
                        if (2 === e) return void c.issues.push({
                            code: "invalid_format",
                            format: "url",
                            input: c.value,
                            inst: a,
                            continue: !b.abort
                        });
                        if (!0 === e) {
                            c.value = dd(d);
                            return
                        }
                        b.hostname && !de(e, b.hostname) && c.issues.push({
                            code: "invalid_format",
                            format: "url",
                            note: "Invalid hostname",
                            pattern: b.hostname.source,
                            input: c.value,
                            inst: a,
                            continue: !b.abort
                        }), b.protocol && !df(e, b.protocol) && c.issues.push({
                            code: "invalid_format",
                            format: "url",
                            note: "Invalid protocol",
                            pattern: b.protocol.source,
                            input: c.value,
                            inst: a,
                            continue: !b.abort
                        }), c.value = b.normalize ? e.href : dd(d);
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
            dh = g("$ZodEmoji", (a, b) => {
                null != b.pattern || (b.pattern = a8()), c5.init(a, b)
            }),
            di = g("$ZodNanoID", (a, b) => {
                if (void 0 !== b.length && (!Number.isInteger(b.length) || b.length < 1)) throw Error("Invalid nanoid length: ".concat(b.length));
                null != b.pattern || (b.pattern = void 0 === b.length ? a$ : a_(b.length)), c5.init(a, b)
            }),
            dj = g("$ZodCUID", (a, b) => {
                null != b.pattern || (b.pattern = aV), c5.init(a, b)
            }),
            dk = g("$ZodCUID2", (a, b) => {
                null != b.pattern || (b.pattern = aW), c5.init(a, b)
            }),
            dl = g("$ZodULID", (a, b) => {
                null != b.pattern || (b.pattern = aX), c5.init(a, b)
            }),
            dm = g("$ZodXID", (a, b) => {
                null != b.pattern || (b.pattern = aY), c5.init(a, b)
            }),
            dn = g("$ZodKSUID", (a, b) => {
                null != b.pattern || (b.pattern = aZ), c5.init(a, b)
            }),
            dp = g("$ZodISODateTime", (a, b) => {
                null != b.pattern || (b.pattern = bo(b)), c5.init(a, b)
            }),
            dq = g("$ZodISODate", (a, b) => {
                null != b.pattern || (b.pattern = bl), c5.init(a, b)
            }),
            dr = g("$ZodISOTime", (a, b) => {
                null != b.pattern || (b.pattern = bn(b)), c5.init(a, b)
            }),
            ds = g("$ZodISODuration", (a, b) => {
                null != b.pattern || (b.pattern = a0), c5.init(a, b)
            }),
            dt = g("$ZodIPv4", (a, b) => {
                null != b.pattern || (b.pattern = a9), c5.init(a, b)
            }),
            du = /^[0-9a-fA-F:.]+$/;

        function dv(a) {
            return !!du.test(a) && c9("http://[".concat(a, "]"))
        }
        let dw = g("$ZodIPv6", (a, b) => {
                null != b.pattern || (b.pattern = ba), c5.init(a, b), a._zod.check = c => {
                    dv(c.value) || c.issues.push({
                        code: "invalid_format",
                        format: "ipv6",
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            dx = g("$ZodMAC", (a, b) => {
                null != b.pattern || (b.pattern = bb(b.delimiter)), c5.init(a, b)
            }),
            dy = g("$ZodCIDRv4", (a, b) => {
                null != b.pattern || (b.pattern = bc), c5.init(a, b)
            });

        function dz(a) {
            let b = a.split("/");
            if (2 !== b.length) return !1;
            let [c, d] = b;
            if (!d) return !1;
            let e = Number(d);
            return "".concat(e) === d && !(e < 0) && !(e > 128) && dv(c)
        }
        let dA = g("$ZodCIDRv6", (a, b) => {
            null != b.pattern || (b.pattern = bd), c5.init(a, b), a._zod.check = c => {
                dz(c.value) || c.issues.push({
                    code: "invalid_format",
                    format: "cidrv6",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        });

        function dB(a) {
            if ("" === a) return !0;
            if (/\s/.test(a) || a.length % 4 != 0) return !1;
            try {
                return atob(a), !0
            } catch (a) {
                return !1
            }
        }
        let dC = /^[0-9a-zA-Z+/]*={0,2}$/,
            dD = g("$ZodBase64", (a, b) => {
                null != b.pattern || (b.pattern = dC), c5.init(a, b), a._zod.check = c => {
                    dB(c.value) || c.issues.push({
                        code: "invalid_format",
                        format: "base64",
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            dE = /^[A-Za-z0-9_-]*$/;

        function dF(a) {
            if (!dE.test(a)) return !1;
            let b = a.replace(/[-_]/g, a => "-" === a ? "+" : "/");
            return dB(b.padEnd(4 * Math.ceil(b.length / 4), "="))
        }
        let dG = g("$ZodBase64URL", (a, b) => {
                null != b.pattern || (b.pattern = dE), c5.init(a, b), a._zod.check = c => {
                    dF(c.value) || c.issues.push({
                        code: "invalid_format",
                        format: "base64url",
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            dH = g("$ZodE164", (a, b) => {
                null != b.pattern || (b.pattern = bh), c5.init(a, b)
            }),
            dI = /[- ]/g;

        function dJ(a) {
            return !!bi.test(a) && function(a) {
                let b = a.length,
                    c = 1,
                    d = 0;
                for (; b;) {
                    let e = a.charCodeAt(--b) - 48;
                    c ^= 1, d += c ? [0, 2, 4, 6, 8, 1, 3, 5, 7, 9][e] : e
                }
                return d % 10 == 0
            }(a.replace(dI, ""))
        }
        let dK = g("$ZodCreditCard", (a, b) => {
            null != b.pattern || (b.pattern = bi), c5.init(a, b), a._zod.check = c => {
                dJ(c.value) || c.issues.push({
                    code: "invalid_format",
                    format: "credit_card",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        });

        function dL(a) {
            return !!bj.test(a) && function(a) {
                let b = 0,
                    c = a.length;
                for (let d = 4; d < c; d++) {
                    let c = a.charCodeAt(d);
                    b = (c >= 65 ? 100 * b + (c - 55) : 10 * b + (c - 48)) % 97
                }
                for (let c = 0; c < 4; c++) {
                    let d = a.charCodeAt(c);
                    b = (d >= 65 ? 100 * b + (d - 55) : 10 * b + (d - 48)) % 97
                }
                return 1 === b
            }(a)
        }
        let dM = g("$ZodIBAN", (a, b) => {
            null != b.pattern || (b.pattern = bj), c5.init(a, b), a._zod.check = c => {
                dL(c.value) || c.issues.push({
                    code: "invalid_format",
                    format: "iban",
                    input: c.value,
                    inst: a,
                    continue: !b.abort
                })
            }
        });

        function dN(a) {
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
        }
        let dO = g("$ZodJWT", (a, b) => {
                c5.init(a, b), a._zod.check = c => {
                    dN(c.value, b.alg) || c.issues.push({
                        code: "invalid_format",
                        format: "jwt",
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            dP = g("$ZodCustomStringFormat", (a, b) => {
                c5.init(a, b), a._zod.check = c => {
                    b.fn(c.value) || c.issues.push({
                        code: "invalid_format",
                        format: b.format,
                        input: c.value,
                        inst: a,
                        continue: !b.abort
                    })
                }
            }),
            dQ = g("$ZodNumber", (a, b) => {
                c1.init(a, b), a._zod.pattern = bt, a._zod.parse = (c, d) => {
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
            dR = g("$ZodNumberFormat", (a, b) => {
                cH.init(a, b), dQ.init(a, b)
            }),
            dS = g("$ZodBoolean", (a, b) => {
                c1.init(a, b), a._zod.pattern = bu, a._zod.parse = (c, d) => {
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
            dT = g("$ZodBigInt", (a, b) => {
                c1.init(a, b), a._zod.pattern = br, a._zod.parse = (c, d) => {
                    if (b.coerce) try {
                        c.value = BigInt(c.value)
                    } catch (a) {}
                    return "bigint" == typeof c.value || c.issues.push({
                        expected: "bigint",
                        code: "invalid_type",
                        input: c.value,
                        inst: a
                    }), c
                }
            }),
            dU = g("$ZodBigIntFormat", (a, b) => {
                cI.init(a, b), dT.init(a, b)
            }),
            dV = g("$ZodSymbol", (a, b) => {
                c1.init(a, b), a._zod.parse = (b, c) => {
                    let d = b.value;
                    return "symbol" == typeof d || b.issues.push({
                        expected: "symbol",
                        code: "invalid_type",
                        input: d,
                        inst: a
                    }), b
                }
            }),
            dW = g("$ZodUndefined", (a, b) => {
                c1.init(a, b), a._zod.pattern = bw, a._zod.values = new Set([void 0]), a._zod.parse = (b, c) => {
                    let d = b.value;
                    return void 0 === d || b.issues.push({
                        expected: "undefined",
                        code: "invalid_type",
                        input: d,
                        inst: a
                    }), b
                }
            }),
            dX = g("$ZodNull", (a, b) => {
                c1.init(a, b), a._zod.pattern = bv, a._zod.values = new Set([null]), a._zod.parse = (b, c) => {
                    let d = b.value;
                    return null === d || b.issues.push({
                        expected: "null",
                        code: "invalid_type",
                        input: d,
                        inst: a
                    }), b
                }
            }),
            dY = g("$ZodAny", (a, b) => {
                c1.init(a, b), a._zod.parse = a => a
            }),
            dZ = g("$ZodUnknown", (a, b) => {
                c1.init(a, b), a._zod.parse = a => a
            }),
            d$ = g("$ZodNever", (a, b) => {
                c1.init(a, b), a._zod.parse = (b, c) => (b.issues.push({
                    expected: "never",
                    code: "invalid_type",
                    input: b.value,
                    inst: a
                }), b)
            }),
            d_ = g("$ZodVoid", (a, b) => {
                c1.init(a, b), a._zod.parse = (b, c) => {
                    let d = b.value;
                    return void 0 === d || b.issues.push({
                        expected: "void",
                        code: "invalid_type",
                        input: d,
                        inst: a
                    }), b
                }
            }),
            d0 = g("$ZodDate", (a, b) => {
                c1.init(a, b), a._zod.parse = (c, d) => {
                    if (b.coerce) try {
                        c.value = new Date(c.value)
                    } catch (a) {}
                    let e = c.value,
                        f = e instanceof Date;
                    return f && !Number.isNaN(e.getTime()) || c.issues.push({
                        expected: "date",
                        code: "invalid_type",
                        input: e,
                        ...f ? {
                            received: "Invalid Date"
                        } : {},
                        inst: a
                    }), c
                }
            });

        function d1(a, b, c) {
            a.issues.length && b.issues.push(...aq(c, a.issues)), b.value[c] = a.value
        }
        let d2 = g("$ZodArray", (a, b) => {
            c1.init(a, b);
            let c = k.memoizer;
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
                    if (i instanceof Promise) g.push(i.then(b => d1(b, d, a)));
                    else if (d1(i, d, a), h && 0 !== i.issues.length && ao(i)) break
                }
                return g.length ? Promise.all(g).then(() => d) : d
            }
        });

        function d3(a, b, c, d, e, f) {
            let g = c in d,
                h = "optional" === f;
            if (g || !h || "optional" !== e) {
                if (a.issues.length) {
                    if (void 0 !== e && h && !g) return;
                    b.issues.push(...aq(c, a.issues))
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
        let d4 = [];

        function d5(a) {
            let b = Object.keys(a.shape),
                c = Object.getOwnPropertySymbols(a.shape),
                d = c.length ? c : d4,
                e = d.length ? [...b, ...d] : b;
            for (let b of e) {
                var f, g, h, i;
                if (!(null == (i = a.shape) || null == (h = i[b]) || null == (g = h._zod) || null == (f = g.traits) ? void 0 : f.has("$ZodType"))) throw Error('Invalid element at key "'.concat(String(b), '": expected a Zod schema'))
            }
            let j = ac(a.shape);
            return {
                ...a,
                allKeys: e,
                symbolKeys: d,
                keySet: new Set(b),
                numKeys: b.length,
                optionalKeys: new Set(j)
            }
        }

        function d6(a, b, c, d, e, f, g) {
            let h = [],
                i = e.keySet,
                j = e.catchall._zod,
                k = j.def.type,
                l = j.optin,
                m = j.optout,
                n = 0;
            for (let e in b) {
                if (g && c.issues.length !== n) {
                    if (ao(c, n)) break;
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
                f instanceof Promise ? a.push(f.then(a => d3(a, c, e, b, l, m))) : d3(f, c, e, b, l, m)
            }
            return (h.length && c.issues.push({
                code: "unrecognized_keys",
                keys: h,
                input: b,
                inst: f,
                continue: !0
            }), a.length) ? Promise.all(a).then(() => c) : c
        }
        let d7 = g("$ZodObject", (a, b) => {
                var c;
                let d;
                c1.init(a, b);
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
                let g = w(() => d5(b));
                aO(a, "propValues", a => {
                    let b = a.def.shape,
                        c = {};
                    for (let a in b) {
                        let d = b[a]._zod;
                        if (d.values) {
                            for (let b of (Object.prototype.hasOwnProperty.call(c, a) || D(c, a, new Set), d.values)) c[a].add(b);
                            void 0 !== d.optin && c[a].add(void 0)
                        }
                    }
                    return c
                });
                let h = b.catchall,
                    i = k.memoizer;
                null == i || i.attach(a), a._zod.parse = (b, c) => {
                    null != d || (d = g.value);
                    let e = b.value;
                    if (!R(e)) return b.issues.push({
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
                            if (ao(b, l)) break;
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
                        i instanceof Promise ? f.push(i.then(c => d3(c, b, a, e, g, h))) : d3(i, b, a, e, g, h)
                    }
                    return h ? d6(f, e, b, c, g.value, a, !0 === k) : f.length ? Promise.all(f).then(() => b) : b
                }
            }),
            d8 = g("$ZodObjectJIT", (a, b) => {
                let c, d;
                d7.init(a, b);
                let e = a._zod.parse,
                    f = w(() => d5(b)),
                    g = k.memoizer,
                    h = !k.jitless,
                    i = h && S.value,
                    j = b.catchall;
                a._zod.parse = (k, l) => {
                    null != d || (d = f.value);
                    let m = k.value;
                    return R(m) ? h && i && (null == l ? void 0 : l.async) === !1 && !0 !== l.jitless ? (c || (c = (b => {
                        let c = f.value,
                            d = c.symbolKeys,
                            e = new c_(["payload", "ctx"], {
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
                                f = "symbol" == typeof a ? "syms[".concat(d.indexOf(a), "]") : O(a),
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
                    })(b.shape)), k = c(k, l), j) ? d6([], m, k, l, d, a, (null == l ? void 0 : l.abortEarly) === !0) : k : e(k, l) : (k.issues.push({
                        expected: "object",
                        code: "invalid_type",
                        input: m,
                        inst: a
                    }), k)
                }
            });

        function d9(a, b, c, d) {
            for (let c of a)
                if (0 === c.issues.length) return b.value = c.value, b;
            let e = a.filter(a => !ao(a));
            return 1 === e.length ? (b.value = e[0].value, e[0]) : (b.issues.push({
                code: "invalid_union",
                input: b.value,
                inst: c,
                errors: a.map(a => a.issues.map(a => at(a, d, l())))
            }), b)
        }
        let ea = g("$ZodUnion", (a, b) => {
            c1.init(a, b), aO(a, "optin", a => a.def.options.some(a => "defaulted" === a._zod.optin) ? "defaulted" : a.def.options.some(a => void 0 !== a._zod.optin) ? "optional" : void 0), aO(a, "optout", a => a.def.options.some(a => "optional" === a._zod.optout) ? "optional" : void 0), aO(a, "values", a => {
                if (a.def.options.every(a => a._zod.values)) return new Set(a.def.options.flatMap(a => Array.from(a._zod.values)))
            }), aO(a, "pattern", a => {
                if (a.def.options.every(a => a._zod.pattern)) {
                    let b = a.def.options.map(a => a._zod.pattern);
                    return new RegExp("^(".concat(b.map(a => y(a.source)).join("|"), ")$"))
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
                return f ? Promise.all(g).then(b => d9(b, d, a, e)) : d9(g, d, a, e)
            }
        });

        function eb(a, b, c, d) {
            let e = [];
            for (let b = 0; b < a.length; b++) 0 === a[b].issues.length && e.push(b);
            return 1 === e.length ? b.value = a[e[0]].value : 0 === e.length ? b.issues.push({
                code: "invalid_union",
                input: b.value,
                inst: c,
                errors: a.map(a => a.issues.map(a => at(a, d, l())))
            }) : b.issues.push({
                code: "invalid_union",
                input: b.value,
                inst: c,
                errors: [],
                inclusive: !1,
                matches: e
            }), b
        }
        let ec = g("$ZodXor", (a, b) => {
            ea.init(a, b), b.inclusive = !1;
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
                    b instanceof Promise ? (g.push(b), f = !0) : g.push(b)
                }
                return f ? Promise.all(g).then(b => eb(b, d, a, e)) : eb(g, d, a, e)
            }
        });

        function ed(a, b) {
            let c = a._zod,
                d = c.bag.optionsMap;
            d || (d = ee(c.def), c.bag.optionsMap = d);
            let e = d.get(b);
            if (null === e) throw Error('Ambiguous discriminator value "'.concat(String(b), '"'));
            return e
        }

        function ee(a) {
            let b = new Map;
            for (let d of a.options) {
                var c;
                let e = null == (c = d._zod.propValues) ? void 0 : c[a.discriminator];
                if (!e || 0 === e.size) throw Error('Invalid discriminated union option at index "'.concat(a.options.indexOf(d), '"'));
                for (let a of e)
                    if (b.has(a)) {
                        if (void 0 !== a) throw Error('Duplicate discriminator value "'.concat(String(a), '"'));
                        b.set(a, null)
                    } else b.set(a, d)
            }
            return b
        }
        let ef = g("$ZodDiscriminatedUnion", (a, b) => {
                b.inclusive = !1, ea.init(a, b);
                let c = a._zod.parse;
                aO(a, "propValues", a => {
                    var b, c;
                    let d = {},
                        e = 0;
                    for (let b of a.def.options) {
                        let f = b._zod.propValues;
                        if (!f || 0 === Object.keys(f).length) throw Error('Invalid discriminated union option at index "'.concat(a.def.options.indexOf(b), '"'));
                        for (let [b, g] of((null == (c = f[a.def.discriminator]) ? void 0 : c.has(void 0)) && e++, Object.entries(f)))
                            for (let a of (Object.prototype.hasOwnProperty.call(d, b) || D(d, b, new Set), g)) d[b].add(a)
                    }
                    return !a.def.unionFallback && e > 1 && (null == (b = d[a.def.discriminator]) || b.delete(void 0)), d
                }), b.options.forEach((a, c) => {
                    let d = E(a._zod.def);
                    if (d && !Object.prototype.hasOwnProperty.call(d, b.discriminator)) throw Error('Invalid discriminated union option at index "'.concat(c, '"'))
                });
                let d = w(() => ee(b));
                a._zod.parse = (e, f) => {
                    let g = e.value;
                    if (!R(g)) return e.issues.push({
                        code: "invalid_type",
                        expected: "object",
                        input: g,
                        inst: a
                    }), e;
                    let h = null == g ? void 0 : g[b.discriminator],
                        i = d.value.get(h);
                    return i && (void 0 !== h || "backward" !== f.direction) ? i._zod.run(e, f) : b.unionFallback || "backward" === f.direction ? c(e, f) : (e.issues.push({
                        code: "invalid_union",
                        errors: [],
                        note: "No matching discriminator",
                        discriminator: b.discriminator,
                        options: Array.from(d.value.keys()).filter(a => null !== d.value.get(a)),
                        input: g,
                        path: [b.discriminator],
                        inst: a
                    }), e)
                }
            }),
            eg = g("$ZodIntersection", (a, b) => {
                c1.init(a, b), a._zod.parse = (a, c) => {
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
                        return ei(a, c, d)
                    }) : ei(a, e, f)
                }
            });

        function eh(a, b) {
            if (a === b || a instanceof Date && b instanceof Date && +a == +b) return {
                valid: !0,
                data: a
            };
            if (T(a) && T(b)) {
                let c = Object.keys(b),
                    d = Object.keys(a).filter(a => -1 !== c.indexOf(a)),
                    e = {
                        ...a,
                        ...b
                    };
                for (let c of (Object.prototype.hasOwnProperty.call(e, "__proto__") && delete e.__proto__, d)) {
                    if ("__proto__" === c) continue;
                    let d = eh(a[c], b[c]);
                    if (!d.valid) return {
                        valid: !1,
                        mergeErrorPath: [c, ...d.mergeErrorPath]
                    };
                    e[c] = d.data
                }
                return {
                    valid: !0,
                    data: e
                }
            }
            if (Array.isArray(a) && Array.isArray(b)) {
                if (a.length !== b.length) return {
                    valid: !1,
                    mergeErrorPath: []
                };
                let c = [];
                for (let d = 0; d < a.length; d++) {
                    let e = eh(a[d], b[d]);
                    if (!e.valid) return {
                        valid: !1,
                        mergeErrorPath: [d, ...e.mergeErrorPath]
                    };
                    c.push(e.data)
                }
                return {
                    valid: !0,
                    data: c
                }
            }
            return {
                valid: !1,
                mergeErrorPath: []
            }
        }

        function ei(a, b, c) {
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
            let i = eh(b.value, c.value);
            if (!i.valid) {
                if (ao(a)) return a;
                throw Error("Unmergable intersection. Error path: " + "".concat(JSON.stringify(i.mergeErrorPath)))
            }
            return a.value = i.data, a
        }
        let ej = g("$ZodTuple", (a, b) => {
            c1.init(a, b);
            let c = b.items,
                d = k.memoizer;
            null == d || d.attach(a), a._zod.parse = (e, f) => {
                let g = e.value;
                if (!Array.isArray(g)) return e.issues.push({
                    input: g,
                    inst: a,
                    expected: "tuple",
                    code: "invalid_type"
                }), e;
                e.value = d ? d.alloc(a, e, [], f) : [];
                let h = [],
                    i = ek(c, "optin"),
                    j = ek(c, "optout");
                if (!b.rest) {
                    if (g.length < i) return e.issues.push({
                        code: "too_small",
                        minimum: i,
                        inclusive: !0,
                        input: g,
                        inst: a,
                        origin: "array"
                    }), e;
                    g.length > c.length && e.issues.push({
                        code: "too_big",
                        maximum: c.length,
                        inclusive: !0,
                        input: g,
                        inst: a,
                        origin: "array"
                    })
                }
                let k = Array(c.length),
                    l = b.rest ? null == f ? void 0 : f.abortEarly : void 0,
                    m = !1;
                for (let a = 0; a < c.length; a++) {
                    let b = c[a]._zod.run({
                        value: g[a],
                        issues: []
                    }, f);
                    b instanceof Promise ? h.push(b.then(b => {
                        k[a] = b
                    })) : (k[a] = b, l && !m && b.issues.length && (m = ao(b)))
                }
                if (b.rest && !m) {
                    let a = c.length - 1,
                        d = g.slice(c.length),
                        i = e.issues.length;
                    for (let c of d) {
                        if (l && e.issues.length !== i) {
                            if (ao(e, i)) break;
                            i = e.issues.length
                        }
                        a++;
                        let d = b.rest._zod.run({
                            value: c,
                            issues: []
                        }, f);
                        d instanceof Promise ? h.push(d.then(b => el(b, e, a))) : el(d, e, a)
                    }
                }
                return h.length ? Promise.all(h).then(() => em(k, e, c, g, j)) : em(k, e, c, g, j)
            }
        });

        function ek(a, b) {
            for (let c = a.length - 1; c >= 0; c--)
                if (!("optin" === b ? void 0 !== a[c]._zod.optin : "optional" === a[c]._zod.optout)) return c + 1;
            return 0
        }

        function el(a, b, c) {
            a.issues.length && b.issues.push(...aq(c, a.issues)), b.value[c] = a.value
        }

        function em(a, b, c, d, e) {
            for (let f = 0; f < c.length; f++) {
                let g = a[f],
                    h = f < d.length;
                if (!h && f >= e && "optional" === c[f]._zod.optin) {
                    b.value.length = f;
                    break
                }
                if (g.issues.length) {
                    if (!h && f >= e) {
                        b.value.length = f;
                        break
                    }
                    b.issues.push(...aq(f, g.issues))
                }
                b.value[f] = g.value
            }
            for (let a = b.value.length - 1; a >= d.length && "optional" === c[a]._zod.optout && void 0 === b.value[a]; a--) b.value.length = a;
            return b
        }
        let en = g("$ZodRecord", (a, b) => {
                c1.init(a, b);
                let c = k.memoizer;
                null == c || c.attach(a), a._zod.parse = (d, e) => {
                    let f = d.value;
                    if (!T(f)) return d.issues.push({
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
                                        issues: h.issues.map(a => at(a, e, l())),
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
                                    a.issues.length && d.issues.push(...aq(c, a.issues)), d.value[i] = a.value
                                })) : (k.issues.length && d.issues.push(...aq(c, k.issues)), d.value[i] = k.value)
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
                            if ("string" == typeof j && bt.test(j) && c.issues.length) {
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
                                    issues: c.issues.map(a => at(a, e, l())),
                                    input: j,
                                    path: [j],
                                    inst: a
                                });
                                continue
                            }
                            let k = c.value;
                            if ("__proto__" === k) continue;
                            let m = b.valueType._zod.run({
                                value: f[j],
                                issues: []
                            }, e);
                            m instanceof Promise ? g.push(m.then(a => {
                                a.issues.length && d.issues.push(...aq(j, a.issues)), d.value[k] = a.value
                            })) : (m.issues.length && d.issues.push(...aq(j, m.issues)), d.value[k] = m.value)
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
            eo = g("$ZodMap", (a, b) => {
                c1.init(a, b);
                let c = k.memoizer;
                null == c || c.attach(a), a._zod.parse = (d, e) => {
                    let f = d.value;
                    if (!(f instanceof Map)) return d.issues.push({
                        expected: "map",
                        code: "invalid_type",
                        input: f,
                        inst: a
                    }), d;
                    let g = [];
                    d.value = c ? c.alloc(a, d, new Map, e) : new Map;
                    let h = null == e ? void 0 : e.abortEarly,
                        i = d.issues.length;
                    for (let [c, j] of f) {
                        if (h && d.issues.length !== i) {
                            if (ao(d, i)) break;
                            i = d.issues.length
                        }
                        let k = b.keyType._zod.run({
                                value: c,
                                issues: []
                            }, e),
                            l = b.valueType._zod.run({
                                value: j,
                                issues: []
                            }, e);
                        k instanceof Promise || l instanceof Promise ? g.push(Promise.all([k, l]).then(b => {
                            let [g, h] = b;
                            ep(g, h, d, c, f, a, e)
                        })) : ep(k, l, d, c, f, a, e)
                    }
                    return g.length ? Promise.all(g).then(() => d) : d
                }
            });

        function ep(a, b, c, d, e, f, g) {
            a.issues.length && (X.has(typeof d) ? c.issues.push(...aq(d, a.issues)) : c.issues.push({
                code: "invalid_key",
                origin: "map",
                input: e,
                inst: f,
                issues: a.issues.map(a => at(a, g, l()))
            })), b.issues.length && (X.has(typeof d) ? c.issues.push(...aq(d, b.issues)) : c.issues.push({
                origin: "map",
                code: "invalid_element",
                input: e,
                inst: f,
                key: d,
                issues: b.issues.map(a => at(a, g, l()))
            })), c.value.set(a.value, b.value)
        }
        let eq = g("$ZodSet", (a, b) => {
            c1.init(a, b);
            let c = k.memoizer;
            null == c || c.attach(a), a._zod.parse = (d, e) => {
                let f = d.value;
                if (!(f instanceof Set)) return d.issues.push({
                    input: f,
                    inst: a,
                    expected: "set",
                    code: "invalid_type"
                }), d;
                let g = [];
                d.value = c ? c.alloc(a, d, new Set, e) : new Set;
                let h = null == e ? void 0 : e.abortEarly,
                    i = d.issues.length;
                for (let a of f) {
                    if (h && d.issues.length !== i) {
                        if (ao(d, i)) break;
                        i = d.issues.length
                    }
                    let c = b.valueType._zod.run({
                        value: a,
                        issues: []
                    }, e);
                    c instanceof Promise ? g.push(c.then(a => er(a, d))) : er(c, d)
                }
                return g.length ? Promise.all(g).then(() => d) : d
            }
        });

        function er(a, b) {
            a.issues.length && b.issues.push(...a.issues), b.value.add(a.value)
        }
        let es = g("$ZodEnum", (a, b) => {
                c1.init(a, b);
                let c = s(b.entries),
                    d = new Set(c);
                a._zod.values = d, aO(a, "pattern", a => {
                    let b = s(a.def.entries).filter(a => X.has(typeof a));
                    return new RegExp(b.length ? "^(".concat(b.map(a => Z(a.toString())).join("|"), ")$") : "^[^\\s\\S]$")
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
            et = g("$ZodLiteral", (a, b) => {
                c1.init(a, b);
                let c = new Set(b.values);
                a._zod.values = c, aO(a, "pattern", a => {
                    let b = a.def.values;
                    return new RegExp(b.length ? "^(".concat(b.map(a => "string" == typeof a ? Z(a) : a ? Z(a.toString()) : String(a)).join("|"), ")$") : "^[^\\s\\S]$")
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
            eu = g("$ZodFile", (a, b) => {
                c1.init(a, b), a._zod.parse = (b, c) => {
                    let d = b.value;
                    return d instanceof File || b.issues.push({
                        expected: "file",
                        code: "invalid_type",
                        input: d,
                        inst: a
                    }), b
                }
            }),
            ev = g("$ZodTransform", (a, b) => {
                var c;
                c1.init(a, b), a._zod.optin = "optional", null == (c = k.memoizer) || c.guard(a), a._zod.parse = (c, d) => {
                    if ("backward" === d.direction) throw new j(a.constructor.name);
                    let e = b.transform(c.value, c);
                    if (d.async) return (e instanceof Promise ? e : Promise.resolve(e)).then(a => (c.value = a, c));
                    if (e instanceof Promise) throw new i;
                    return c.value = e, c
                }
            });

        function ew(a, b) {
            return a.value = b.issues.length ? void 0 : b.value, a
        }
        let ex = g("$ZodOptional", (a, b) => {
                c1.init(a, b), aO(a, "optin", a => "defaulted" === a.def.innerType._zod.optin ? "defaulted" : "optional"), a._zod.optout = "optional", aO(a, "values", a => {
                    let b = a.def.innerType._zod.values;
                    return b ? new Set([...b, void 0]) : void 0
                }), aO(a, "pattern", a => {
                    let b = a.def.innerType._zod.pattern;
                    return b ? new RegExp("^(".concat(y(b.source), ")?$")) : void 0
                }), a._zod.parse = (a, c) => {
                    if (void 0 === a.value) {
                        if ("defaulted" !== b.innerType._zod.optin) return a;
                        let d = b.innerType._zod.run({
                            value: a.value,
                            issues: []
                        }, c);
                        return d instanceof Promise ? d.then(b => ew(a, b)) : ew(a, d)
                    }
                    return b.innerType._zod.run(a, c)
                }
            }),
            ey = g("$ZodExactOptional", (a, b) => {
                ex.init(a, b), aO(a, "values", a => a.def.innerType._zod.values), aO(a, "pattern", a => a.def.innerType._zod.pattern), a._zod.parse = (a, c) => b.innerType._zod.run(a, c)
            }),
            ez = g("$ZodNullable", (a, b) => {
                c1.init(a, b), aO(a, "optin", a => a.def.innerType._zod.optin), aO(a, "optout", a => a.def.innerType._zod.optout), aO(a, "pattern", a => {
                    let b = a.def.innerType._zod.pattern;
                    return b ? new RegExp("^(".concat(y(b.source), "|null)$")) : void 0
                }), aO(a, "values", a => a.def.innerType._zod.values ? new Set([...a.def.innerType._zod.values, null]) : void 0), a._zod.parse = (a, c) => null === a.value ? a : b.innerType._zod.run(a, c)
            }),
            eA = g("$ZodDefault", (a, b) => {
                c1.init(a, b), a._zod.optin = "defaulted", aO(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => {
                    if ("backward" === c.direction) return b.innerType._zod.run(a, c);
                    if (void 0 === a.value) return a.value = b.defaultValue, a;
                    let d = b.innerType._zod.run(a, c);
                    return d instanceof Promise ? d.then(a => eB(a, b)) : eB(d, b)
                }
            });

        function eB(a, b) {
            return void 0 === a.value && (a.value = b.defaultValue), a
        }
        let eC = g("$ZodPrefault", (a, b) => {
                c1.init(a, b), a._zod.optin = "defaulted", aO(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => ("backward" === c.direction || void 0 === a.value && (a.value = b.defaultValue), b.innerType._zod.run(a, c))
            }),
            eD = g("$ZodNonOptional", (a, b) => {
                c1.init(a, b), aO(a, "values", a => {
                    let b = a.def.innerType._zod.values;
                    return b ? new Set([...b].filter(a => void 0 !== a)) : void 0
                }), a._zod.parse = (c, d) => {
                    let e = b.innerType._zod.run(c, d);
                    return e instanceof Promise ? e.then(b => eE(b, a)) : eE(e, a)
                }
            });

        function eE(a, b) {
            return a.issues.length || void 0 !== a.value || a.issues.push({
                code: "invalid_type",
                expected: "nonoptional",
                input: a.value,
                inst: b
            }), a
        }
        let eF = g("$ZodSuccess", (a, b) => {
            c1.init(a, b), a._zod.parse = (a, c) => {
                if ("backward" === c.direction) throw new j("ZodSuccess");
                let d = b.innerType._zod.run(a, c);
                return d instanceof Promise ? d.then(b => (a.value = 0 === b.issues.length, a)) : (a.value = 0 === d.issues.length, a)
            }
        });

        function eG(a, b, c, d) {
            return b.issues.length ? a.value = c.catchValue({
                ...b,
                value: a.value,
                error: {
                    issues: b.issues.map(a => at(a, d, l()))
                },
                input: a.value
            }) : (a.value = b.value, b.memo && (a.memo = !0)), a
        }
        let eH = g("$ZodCatch", (a, b) => {
                c1.init(a, b), aO(a, "optin", a => "defaulted" === a.def.innerType._zod.optin ? "defaulted" : "optional"), aO(a, "optout", a => a.def.innerType._zod.optout), aO(a, "values", a => a.def.innerType._zod.values), a._zod.parse = (a, c) => {
                    if ("backward" === c.direction) return b.innerType._zod.run(a, c);
                    let d = b.innerType._zod.run({
                        value: a.value,
                        issues: []
                    }, c);
                    return d instanceof Promise ? d.then(d => eG(a, d, b, c)) : eG(a, d, b, c)
                }
            }),
            eI = g("$ZodNaN", (a, b) => {
                c1.init(a, b), a._zod.parse = (b, c) => ("number" == typeof b.value && Number.isNaN(b.value) || b.issues.push({
                    input: b.value,
                    inst: a,
                    expected: "nan",
                    code: "invalid_type"
                }), b)
            }),
            eJ = g("$ZodPipe", (a, b) => {
                c1.init(a, b), aO(a, "values", a => a.def.in._zod.values), aO(a, "optin", a => a.def.in._zod.optin), aO(a, "optout", a => a.def.out._zod.optout), aO(a, "propValues", a => a.def.in._zod.propValues), a._zod.parse = (a, c) => {
                    if ("backward" === c.direction) {
                        let d = b.out._zod.run(a, c);
                        return d instanceof Promise ? d.then(a => eK(a, b.in, c)) : eK(d, b.in, c)
                    }
                    let d = b.in._zod.run(a, c);
                    return d instanceof Promise ? d.then(a => eK(a, b.out, c)) : eK(d, b.out, c)
                }
            });

        function eK(a, b, c) {
            return a.issues.some(a => "unrecognized_keys" !== a.code) ? (a.aborted = !0, a) : b._zod.run({
                value: a.value,
                issues: a.issues
            }, c)
        }
        let eL = g("$ZodCodec", (a, b) => {
            c1.init(a, b), aO(a, "values", a => a.def.in._zod.values), aO(a, "optin", a => a.def.in._zod.optin), aO(a, "optout", a => a.def.out._zod.optout), aO(a, "propValues", a => a.def.in._zod.propValues), a._zod.parse = (a, c) => {
                if ("forward" === (c.direction || "forward")) {
                    let d = b.in._zod.run(a, c);
                    return d instanceof Promise ? d.then(a => eM(a, b, c)) : eM(d, b, c)
                } {
                    let d = b.out._zod.run(a, c);
                    return d instanceof Promise ? d.then(a => eM(a, b, c)) : eM(d, b, c)
                }
            }
        });

        function eM(a, b, c) {
            if (a.issues.length) return a.aborted = !0, a;
            if ("forward" === (c.direction || "forward")) {
                let d = b.transform(a.value, a);
                return d instanceof Promise ? d.then(d => eN(a, d, b.out, c)) : eN(a, d, b.out, c)
            } {
                let d = b.reverseTransform(a.value, a);
                return d instanceof Promise ? d.then(d => eN(a, d, b.in, c)) : eN(a, d, b.in, c)
            }
        }

        function eN(a, b, c, d) {
            return a.issues.length ? (a.aborted = !0, a) : c._zod.run({
                value: b,
                issues: a.issues
            }, d)
        }
        let eO = g("$ZodPreprocess", (a, b) => {
                eJ.init(a, b)
            }),
            eP = g("$ZodReadonly", (a, b) => {
                c1.init(a, b), aO(a, "propValues", a => a.def.innerType._zod.propValues), aO(a, "values", a => a.def.innerType._zod.values), aO(a, "optin", a => {
                    var b, c;
                    return null == (c = a.def.innerType) || null == (b = c._zod) ? void 0 : b.optin
                }), aO(a, "optout", a => {
                    var b, c;
                    return null == (c = a.def.innerType) || null == (b = c._zod) ? void 0 : b.optout
                }), a._zod.parse = (a, c) => {
                    if ("backward" === c.direction) return b.innerType._zod.run(a, c);
                    let d = b.innerType._zod.run(a, c);
                    return d instanceof Promise ? d.then(eQ) : eQ(d)
                }
            });

        function eQ(a) {
            return a.memo || (a.value = Object.freeze(a.value)), a
        }
        let eR = g("$ZodTemplateLiteral", (a, b) => {
                c1.init(a, b);
                let c = [];
                for (let a of b.parts)
                    if ("object" == typeof a && null !== a) {
                        let b = function a(b) {
                            var c, d, e;
                            let f = b._zod.def,
                                g = null == (d = b._zod.pattern) ? void 0 : d.source,
                                h = null != (c = f.innerType) ? c : b._zod.innerType;
                            if (h) {
                                let b = null == (e = h._zod.pattern) ? void 0 : e.source,
                                    c = a(h);
                                return g && b && c && c !== b ? g.replace(y(b), () => y(c)) : g
                            }
                            if (f.options) {
                                let b = f.options.map(a);
                                if (b.every(Boolean)) return "^(".concat(b.map(a => y(a)).join("|"), ")$")
                            }
                            return function(a) {
                                var b, c, d, e, f, g;
                                let h, i, j = a._zod.def,
                                    k = j.pattern,
                                    l = !!(null == (c = j.format) ? void 0 : c.includes("int"));
                                for (let a of null != (b = j.checks) ? b : []) {
                                    let b = a._zod.def;
                                    b.pattern && (k = b.pattern), l || (l = !!(null == (g = b.format) ? void 0 : g.includes("int")));
                                    let c = null != (e = b.minimum) ? e : b.length,
                                        d = null != (f = b.maximum) ? f : b.length;
                                    void 0 !== c && (void 0 === h || c > h) && (h = c), void 0 !== d && (void 0 === i || d < i) && (i = d)
                                }
                                if (k) return k.source;
                                if (void 0 !== h && void 0 !== i && h > i) return "(?!)";
                                if (void 0 !== h || void 0 !== i) return bq({
                                    minimum: h,
                                    maximum: i
                                }).source;
                                let m = a._zod.pattern;
                                return null == (d = l && m === bt ? bs : m) ? void 0 : d.source
                            }(b)
                        }(a);
                        if (!b) throw Error("Invalid template literal part, no pattern found: ".concat([...a._zod.traits].shift()));
                        c.push(y(b))
                    } else if (null === a || Y.has(typeof a)) c.push(Z("".concat(a)));
                else throw Error("Invalid template literal part: ".concat(a));
                a._zod.pattern = new RegExp("^".concat(c.join(""), "$")), a._zod.parse = (c, d) => {
                    if ("string" != typeof c.value) return c.issues.push({
                        input: c.value,
                        inst: a,
                        expected: "string",
                        code: "invalid_type"
                    }), c;
                    if (a._zod.pattern.lastIndex = 0, !a._zod.pattern.test(c.value)) {
                        var e;
                        c.issues.push({
                            input: c.value,
                            inst: a,
                            code: "invalid_format",
                            format: null != (e = b.format) ? e : "template_literal",
                            pattern: a._zod.pattern.source
                        })
                    }
                    return c
                }
            }),
            eS = g("$ZodFunction", (a, b) => (c1.init(a, b), Object.defineProperty(a, "_def", {
                value: b
            }), a._zod.def = b, a.implement = b => {
                if ("function" != typeof b) throw Error("implement() must be called with a function");
                return Object.defineProperty(function() {
                    for (var c = arguments.length, d = Array(c), e = 0; e < c; e++) d[e] = arguments[e];
                    let f = Reflect.apply(b, this, a._def.input ? b8(a._def.input, d) : d);
                    return a._def.output ? b8(a._def.output, f) : f
                }, "_zod", {
                    value: a._zod,
                    enumerable: !1
                })
            }, a.implementAsync = b => {
                if ("function" != typeof b) throw Error("implementAsync() must be called with a function");
                return Object.defineProperty(async function() {
                    for (var c = arguments.length, d = Array(c), e = 0; e < c; e++) d[e] = arguments[e];
                    let f = a._def.input ? await ca(a._def.input, d) : d,
                        g = await Reflect.apply(b, this, f);
                    return a._def.output ? await ca(a._def.output, g) : g
                }, "_zod", {
                    value: a._zod,
                    enumerable: !1
                })
            }, a._zod.parse = (b, c) => ("function" != typeof b.value ? b.issues.push({
                code: "invalid_type",
                expected: "function",
                input: b.value,
                inst: a
            }) : a._def.output && "promise" === a._def.output._zod.def.type ? b.value = a.implementAsync(b.value) : b.value = a.implement(b.value), b), a.input = function() {
                for (var b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                let e = a.constructor;
                return new e(Array.isArray(c[0]) ? {
                    type: "function",
                    input: new ej({
                        type: "tuple",
                        items: c[0],
                        rest: c[1]
                    }),
                    output: a._def.output
                } : {
                    type: "function",
                    input: c[0],
                    output: a._def.output
                })
            }, a.output = b => new a.constructor({
                type: "function",
                input: a._def.input,
                output: b
            }), a)),
            eT = g("$ZodPromise", (a, b) => {
                c1.init(a, b), a._zod.parse = (a, c) => Promise.resolve(a.value).then(a => b.innerType._zod.run({
                    value: a,
                    issues: []
                }, c))
            }),
            eU = g("$ZodLazy", (a, b) => {
                c1.init(a, b), B(a._zod, "innerType", () => (b._cachedInner || (b._cachedInner = b.getter()), b._cachedInner)), aO(a, "pattern", a => {
                    var b, c;
                    return null == (c = a.innerType) || null == (b = c._zod) ? void 0 : b.pattern
                }), aO(a, "propValues", a => {
                    var b, c;
                    return null == (c = a.innerType) || null == (b = c._zod) ? void 0 : b.propValues
                }), aO(a, "optin", a => {
                    var b, c, d;
                    return null != (b = null == (d = a.innerType) || null == (c = d._zod) ? void 0 : c.optin) ? b : void 0
                }), aO(a, "optout", a => {
                    var b, c, d;
                    return null != (b = null == (d = a.innerType) || null == (c = d._zod) ? void 0 : c.optout) ? b : void 0
                }), a._zod.parse = (b, c) => a._zod.innerType._zod.run(b, c)
            }),
            eV = g("$ZodCustom", (a, b) => {
                cA.init(a, b), c1.init(a, b), a._zod.parse = (a, b) => a, a._zod.check = c => {
                    let d = c.value,
                        e = b.fn(d);
                    if (e instanceof Promise) return e.then(b => eW(b, c, d, a));
                    eW(e, c, d, a)
                }
            });

        function eW(a, b, c, d) {
            if (!a) {
                var e;
                let a = {
                    code: "custom",
                    input: c,
                    inst: d,
                    path: [...null != (e = d._zod.def.path) ? e : []],
                    continue: !d._zod.def.abort
                };
                d._zod.def.params && (a.params = d._zod.def.params), b.issues.push(az(a))
            }
        }
        a.s(["$B", 0, ez, "$z", 0, eH, "A1", 0, eF, "AI", 0, d7, "AQ", 0, dl, "Ao", 0, de, "BN", 0, eO, "Bs", 0, ds, "ER", 0, eR, "EX", 0, dU, "Ep", 0, dR, "Ey", 0, dV, "FA", 0, c4, "Fg", 0, eh, "GV", 0, dr, "GX", 0, c1, "Gj", 0, 1, "Gn", 0, eD, "HZ", 0, eo, "Hw", 0, dG, "J9", 0, eC, "JW", 0, dp, "Js", 0, eA, "K", 0, d$, "K0", 0, eu, "K1", 0, dQ, "KK", 0, c3, "KY", 0, dj, "Ko", 0, dm, "LU", 0, dO, "LW", 0, ea, "MU", 0, dK, "PR", 0, dw, "QG", 0, dt, "QH", 0, dW, "R2", 0, eL, "TX", 0, di, "UE", 0, c8, "VC", 0, ef, "VD", 0, dF, "Wi", 0, dL, "XF", 0, et, "XK", 0, d2, "YU", 0, dS, "Yr", 0, db, "Z4", 0, dD, "Zc", 0, eP, "Zo", 0, eI, "_U", 0, ex, "aO", 0, dd, "al", 0, ec, "bk", 0, dT, "bn", 0, d8, "dL", 0, eJ, "e", 0, dB, "e2", 0, eq, "ey", 0, en, "fC", 0, eT, "g9", 0, eU, "gL", 0, ed, "gR", 0, dx, "hB", 0, dP, "iD", 0, ej, "iX", 0, dC, "k2", 0, dq, "kd", 0, c5, "m2", 0, dg, "mZ", 0, dA, "nv", 0, dH, "o3", 0, d0, "on", 0, dh, "oo", 0, dE, "pN", 0, dN, "pU", 0, dM, "qD", 0, df, "qc", 0, dY, "rS", 0, dv, "rT", 0, dJ, "rr", 0, es, "sq", 0, dX, "t5", 0, dy, "t6", 0, dZ, "uq", 0, dz, "v_", 0, d_, "vg", 0, eV, "vh", 0, ev, "wI", 0, 2, "wi", 0, da, "x1", 0, c6, "xE", 0, dn, "xa", 0, ey, "xf", 0, eg, "xp", 0, dk, "ym", 0, c7, "z2", 0, eS, "zL", 0, c9], 644520), a.s(["$ZodAny", 0, dY, "$ZodArray", 0, d2, "$ZodBase64", 0, dD, "$ZodBase64URL", 0, dG, "$ZodBigInt", 0, dT, "$ZodBigIntFormat", 0, dU, "$ZodBoolean", 0, dS, "$ZodCIDRv4", 0, dy, "$ZodCIDRv6", 0, dA, "$ZodCUID", 0, dj, "$ZodCUID2", 0, dk, "$ZodCatch", 0, eH, "$ZodCodec", 0, eL, "$ZodCreditCard", 0, dK, "$ZodCustom", 0, eV, "$ZodCustomStringFormat", 0, dP, "$ZodDate", 0, d0, "$ZodDefault", 0, eA, "$ZodDiscriminatedUnion", 0, ef, "$ZodE164", 0, dH, "$ZodEmail", 0, c8, "$ZodEmoji", 0, dh, "$ZodEnum", 0, es, "$ZodExactOptional", 0, ey, "$ZodFile", 0, eu, "$ZodFunction", 0, eS, "$ZodGUID", 0, c6, "$ZodIBAN", 0, dM, "$ZodIPv4", 0, dt, "$ZodIPv6", 0, dw, "$ZodISODate", 0, dq, "$ZodISODateTime", 0, dp, "$ZodISODuration", 0, ds, "$ZodISOTime", 0, dr, "$ZodIntersection", 0, eg, "$ZodJWT", 0, dO, "$ZodKSUID", 0, dn, "$ZodLazy", 0, eU, "$ZodLiteral", 0, et, "$ZodMAC", 0, dx, "$ZodMap", 0, eo, "$ZodNaN", 0, eI, "$ZodNanoID", 0, di, "$ZodNever", 0, d$, "$ZodNonOptional", 0, eD, "$ZodNull", 0, dX, "$ZodNullable", 0, ez, "$ZodNumber", 0, dQ, "$ZodNumberFormat", 0, dR, "$ZodObject", 0, d7, "$ZodObjectJIT", 0, d8, "$ZodOptional", 0, ex, "$ZodPipe", 0, eJ, "$ZodPrefault", 0, eC, "$ZodPreprocess", 0, eO, "$ZodPromise", 0, eT, "$ZodReadonly", 0, eP, "$ZodRecord", 0, en, "$ZodSet", 0, eq, "$ZodString", 0, c4, "$ZodStringFormat", 0, c5, "$ZodSuccess", 0, eF, "$ZodSymbol", 0, dV, "$ZodTemplateLiteral", 0, eR, "$ZodTransform", 0, ev, "$ZodTuple", 0, ej, "$ZodType", 0, c1, "$ZodULID", 0, dl, "$ZodURL", 0, dg, "$ZodUUID", 0, c7, "$ZodUndefined", 0, dW, "$ZodUnion", 0, ea, "$ZodUnknown", 0, dZ, "$ZodVoid", 0, d_, "$ZodXID", 0, dm, "$ZodXor", 0, ec, "URL_BAD_FORMAT", 0, 1, "URL_UNPARSEABLE", 0, 2, "base64Charset", 0, dC, "base64urlCharset", 0, dE, "canParseURL", 0, c9, "clone", 0, $, "getDiscriminatedOption", 0, ed, "isValidBase64", 0, dB, "isValidBase64URL", 0, dF, "isValidCIDRv6", 0, dz, "isValidCreditCard", 0, dJ, "isValidIBAN", 0, dL, "isValidIPv6", 0, dv, "isValidJWT", 0, dN, "mergeValues", 0, eh, "parseURLObject", 0, db, "standardProps", 0, c3, "stripTabAndNewline", 0, dd, "urlHostnameOk", 0, de, "urlProtocolOk", 0, df, "validateURL", 0, da], 146995), a.i(146995);
        class eX extends Error {
            constructor() {
                super("Cannot parse a reference cycle that closes through a transform"), this.name = "ZodCyclicError"
            }
        }
        let eY = "~memo",
            eZ = [];

        function e$(a) {
            return null !== a && "object" == typeof a
        }

        function e_(a) {
            return a.map(a => a.path ? {
                ...a,
                path: a.path.slice()
            } : {
                ...a
            })
        }
        let e0 = new WeakMap;

        function e1(a, b, c) {
            var d, e, f;
            let g = e0.get(a);
            if (void 0 !== g) return 2 * !!g;
            if (b.has(a)) return 2;
            b.add(a);
            let h = 0,
                i = a => {
                    if (2 !== h && (null == a ? void 0 : a._zod)) {
                        let d = e1(a, b, c);
                        d > h && (h = d)
                    }
                },
                j = a => {
                    a > h && (h = a)
                },
                k = a._zod.def;
            switch (k.type) {
                case "object": {
                    let a = E(k);
                    j(a ? ((a, d) => {
                        let e = 0;
                        for (let g of Reflect.ownKeys(a)) {
                            var f;
                            let h = Object.getOwnPropertyDescriptor(a, g);
                            if (d && !h.enumerable) continue;
                            let i = h.get ? 1 : (null == (f = h.value) ? void 0 : f._zod) ? e1(h.value, b, c) : 0;
                            i > e && (e = i)
                        }
                        return e
                    })(a, !0) : 1), i(k.catchall);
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
                    let e = null != (d = k._cachedInner) ? d : c ? a._zod.innerType : void 0;
                    j(e ? e1(e, b, !1) : 1);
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
            return b.delete(a), e = a, 1 !== (f = h) && e0.set(e, 2 === f), f
        }

        function e2(a) {
            return 0 !== e1(a, new Set, !0)
        }
        let e3 = [],
            e4 = {
                alloc(a, b, d) {
                    let e = c;
                    if (!e) return d;
                    c = void 0;
                    let f = {
                        value: d,
                        issues: null
                    };
                    return e.set(b.value, f), e3.push(f), d
                },
                guard(a) {
                    var b;
                    null != (b = a._zod).deferred || (b.deferred = []), a._zod.deferred.push(() => {
                        let b = a._zod.parse,
                            c = (a, c) => {
                                if ("backward" !== c.direction && e6(c, a.value)) throw new eX;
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
                                    let c = e1(a, new Set, !1);
                                    if (0 === c) return a._zod.parse = b, a._zod.run === h && (a._zod.run = b), b(i, j);
                                    2 === c || g ? d = !0 : g = !0
                                }
                                let m = i.value;
                                if (!e$(m)) return b(i, j);
                                let n = j[eY];
                                if (n || (n = {
                                        buckets: new WeakMap,
                                        backEdges: void 0
                                    }, j[eY] = n), e === j) l = f;
                                else {
                                    let b;
                                    (b = (k = n).buckets.get(a)) || (b = new WeakMap, k.buckets.set(a, b)), l = b, e = j, f = l
                                }
                                let o = l.get(m);
                                if (o) return (i.value = o.value, o.issues) ? o.issues.length && i.issues.push(...e_(o.issues)) : (i.memo = !0, null != n.backEdges || (n.backEdges = new WeakSet), n.backEdges.add(o.value)), i;
                                c = l;
                                let p = e3.length,
                                    q = b(i, j);
                                c = void 0;
                                let r = e3.length > p ? e3.pop() : void 0;
                                return q instanceof Promise ? q.then(a => (r && (r.issues = a.issues.length ? e_(a.issues) : eZ), a)) : (r && (r.issues = q.issues.length ? e_(q.issues) : eZ), q)
                            };
                        a._zod.parse = h, a._zod.run === b && (a._zod.run = h)
                    })
                }
            };

        function e5() {
            return e4
        }

        function e6(a, b) {
            var c;
            let d = null == (c = a[eY]) ? void 0 : c.backEdges;
            return void 0 !== d && e$(b) && d.has(b)
        }
        a.s(["$ZodCyclicError", 0, eX, "isBackEdge", 0, e6, "isRecursiveSchema", 0, e2, "memoizer", 0, e5], 308644), a.i(308644), a.i(862359), a.i(409437);
        let e7 = Symbol("ZodOutput"),
            e8 = Symbol("ZodInput");
        class e9 {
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
        }

        function fa() {
            return new e9
        }
        null != (aT = globalThis).__zod_globalRegistry || (aT.__zod_globalRegistry = fa());
        let fb = globalThis.__zod_globalRegistry;
        a.s(["$ZodRegistry", 0, e9, "$input", 0, e8, "$output", 0, e7, "globalRegistry", 0, fb, "registry", 0, fa], 539930), a.i(539930), a.i(664508);
        let fc = Symbol.for("zod.compile.invalid"),
            fd = Symbol.for("zod.compile.fallback");
        class fe extends Error {
            constructor(a = "z.compile does not support async refinements, transforms, or checks") {
                super(a), this.name = "ZodCompileAsyncError"
            }
        }
        class ff extends Error {
            constructor(a, b = !0) {
                super("z.compile does not support ".concat(a, "; this schema must use the runtime parser")), this.name = "ZodCompileUnsupportedError", this.islandable = b
            }
        }

        function fg(a, b) {
            try {
                let b = fi(a),
                    c = fh(a, b);
                return c._zod.bag.validator = function(a, b) {
                    try {
                        return fi(a, {
                            assertOnly: !0
                        })
                    } catch (a) {
                        return b
                    }
                }(a, b), c
            } catch (c) {
                if (null == b ? void 0 : b.strict) throw c;
                return a
            }
        }

        function fh(a, b) {
            var c;
            if (e2(a)) throw new ff("a schema whose subtree contains a reference cycle");
            let d = $(a),
                e = a._zod.run,
                f = null != (c = e.__originalRun) ? c : e,
                g = (a, c) => {
                    if ((null == c ? void 0 : c.async) || (null == c ? void 0 : c.direction) === "backward" || (null == c ? void 0 : c.skipChecks) || (null == c ? void 0 : c[fd]) || c && e6(c, a.value)) return f(a, c);
                    let d = b(a.value);
                    return d !== fc ? (a.value = d, a) : (c && (c[fd] = !0), f(a, c))
                };
            return g.__originalRun = f, d._zod.bag.fallbackRun = f, d._zod.bag.validator = b, d._zod.run = g, e.__originalRun || function(a, b, c) {
                if ("function" == typeof b.safeParse) {
                    let d = b.safeParse;
                    a.safeParse = (a, b) => {
                        let e = c(a);
                        return e !== fc ? {
                            success: !0,
                            data: e
                        } : d(a, b)
                    }
                }
                if ("function" == typeof b.parse) {
                    let d = b.parse;
                    a.parse = (a, b) => {
                        let e = c(a);
                        return e !== fc ? e : d(a, b)
                    }
                }
            }(d, a, b), d
        }

        function fi(a, b) {
            let c, d = !0;
            try {
                d = e2(a)
            } catch (a) {}
            if (d) throw new ff("a schema whose subtree contains a reference cycle");
            let e = {
                    constants: new Map,
                    constantCounter: 0,
                    varCounter: 0,
                    definite: !0
                },
                f = new c_(["input"]),
                g = fx(f, e, a, "input", !(null == b ? void 0 : b.assertOnly));
            f.write(null === g ? "return true;" : "return ".concat(g, ";"));
            let h = ["INVALID", ...e.constants.keys()],
                i = [fc, ...e.constants.values()],
                j = f.content.join("\n"),
                k = (null == b ? void 0 : b.debug) ? h.length > 0 ? "// Constants: ".concat(h.join(", "), "\n").concat(j) : j : "",
                l = Function;
            try {
                c = new l(...h, "return (input) => {\n".concat(j, "\n}"))(...i)
            } catch (a) {
                throw new ff("this schema (generated code failed to evaluate: ".concat(a.message, ")"))
            }
            return (null == b ? void 0 : b.debug) && (c.code = k), c.definite = e.definite, c
        }

        function fj(a, b) {
            for (let [c, d] of a.constants)
                if (d === b) return c;
            let c = "c".concat(a.constantCounter++);
            return a.constants.set(c, b), c
        }

        function fk(a, b) {
            return a.definite = !1, fj(a, b)
        }

        function fl(a) {
            return "v".concat(a.varCounter++)
        }

        function fm(a, b) {
            let c = a._zod.run({
                value: b,
                issues: []
            }, {});
            return c && "function" == typeof c.then ? fc : 0 === c.issues.length ? c.value : fc
        }

        function fn(a, b, c, d) {
            let e = !(arguments.length > 4) || void 0 === arguments[4] || arguments[4],
                f = a.content.length,
                g = b.constants.size,
                h = b.constantCounter,
                i = b.varCounter;
            try {
                return fx(a, b, c, d, e)
            } catch (p) {
                var j, k, l, m;
                let e, n, o;
                if (!(p instanceof ff) || !p.islandable) throw p;
                if (a.content.length = f, b.constants.size > g)
                    for (let a of Array.from(b.constants.keys()).slice(g)) b.constants.delete(a);
                return b.constantCounter = h, b.varCounter = i, j = a, k = b, l = c, m = d, k.definite = !1, e = fj(k, l), n = fj(k, fm), o = fl(k), j.write("const ".concat(o, " = ").concat(n, "(").concat(e, ", ").concat(m, ");")), j.write("if (".concat(o, " === INVALID) return INVALID;")), o
            }
        }
        let fo = new Set(["max_size", "min_size", "size_equals", "max_length", "min_length", "length_equals"]);

        function fp(a, b, c, d) {
            let e = fj(b, aw),
                f = fl(b);
            return a.write("const ".concat(f, " = typeof ").concat(c, ' === "string" && ').concat(d, " ? ").concat(e, "(").concat(c, ") : ").concat(c, ".length;")), f
        }

        function fq(a, b) {
            if ("number" != typeof a || !Number.isFinite(a)) throw new ff("".concat(b, " bound of type ").concat(typeof a));
            return "".concat(a)
        }

        function fr(a, b) {
            if ("bigint" == typeof b) return "".concat(b, "n");
            if ("number" == typeof b) {
                if (Number.isNaN(b)) throw new ff("comparison check with NaN bound");
                return "".concat(b)
            }
            if (b instanceof Date) {
                if (Number.isNaN(b.getTime())) throw new ff("comparison check with Invalid Date bound");
                return fj(a, b)
            }
            throw new ff("comparison check bound of type ".concat(typeof b))
        }

        function fs(a, b, c) {
            let d = b.format;
            switch (d) {
                case "safeint":
                    a.write("if (!Number.isSafeInteger(".concat(c, ")) return INVALID;"));
                    break;
                case "int32":
                    a.write("if (!Number.isInteger(".concat(c, ") || ").concat(c, " < -2147483648 || ").concat(c, " > 2147483647) return INVALID;"));
                    break;
                case "uint32":
                    a.write("if (!Number.isInteger(".concat(c, ") || ").concat(c, " < 0 || ").concat(c, " > 4294967295) return INVALID;"));
                    break;
                case "float32":
                    a.write("if (!Number.isFinite(".concat(c, ") || ").concat(c, " < -3.4028234663852886e38 || ").concat(c, " > 3.4028234663852886e38) return INVALID;"));
                    break;
                case "float64":
                    a.write("if (!Number.isFinite(".concat(c, ")) return INVALID;"));
                    break;
                default:
                    throw new ff("number format ".concat(d))
            }
        }

        function ft() {
            throw new i
        }

        function fu(a) {
            this.issues.push(a)
        }
        let fv = new Set(["cidrv4", "cuid", "cuid2", "date", "datetime", "duration", "e164", "email", "emoji", "ends_with", "guid", "includes", "ipv4", "ksuid", "lowercase", "mac", "nanoid", "regex", "starts_with", "time", "ulid", "uppercase", "uuid", "xid"]);

        function fw(a, b, c, d) {
            let e = !(arguments.length > 4) || void 0 === arguments[4] || arguments[4],
                f = c.format;
            if ("base64" === f) {
                let c = fj(b, dB);
                return a.write("if (!".concat(c, "(").concat(d, ")) return INVALID;")), d
            }
            if ("base64url" === f) {
                let c = fj(b, dF);
                return a.write("if (!".concat(c, "(").concat(d, ")) return INVALID;")), d
            }
            if ("jwt" === f) {
                var g;
                let e = fj(b, dN),
                    f = fj(b, null != (g = c.alg) ? g : null);
                return a.write("if (!".concat(e, "(").concat(d, ", ").concat(f, ")) return INVALID;")), d
            }
            if ("ipv6" === f) {
                let c = fj(b, dv);
                return a.write("if (!".concat(c, "(").concat(d, ")) return INVALID;")), d
            }
            if ("cidrv6" === f) {
                let c = fj(b, dz);
                return a.write("if (!".concat(c, "(").concat(d, ")) return INVALID;")), d
            }
            if ("credit_card" === f) {
                let c = fj(b, dJ);
                return a.write("if (!".concat(c, "(").concat(d, ")) return INVALID;")), d
            }
            if ("iban" === f) {
                let c = fj(b, dL);
                return a.write("if (!".concat(c, "(").concat(d, ")) return INVALID;")), d
            }
            if ("url" === f || "httpurl" === f || c.normalize || void 0 !== c.hostname || void 0 !== c.protocol) {
                let f = fj(b, da),
                    g = fj(b, c),
                    h = fl(b),
                    i = fl(b);
                if (a.write("const ".concat(h, " = ").concat(d, ".trim();")), a.write("const ".concat(i, " = ").concat(f, "(").concat(h, ", ").concat(g, ");")), a.write("if (typeof ".concat(i, ' === "number") return INVALID;')), void 0 !== c.hostname) {
                    let c = fj(b, de);
                    a.write("if (!".concat(c, "(").concat(i, ", ").concat(g, ".hostname)) return INVALID;"))
                }
                if (void 0 !== c.protocol) {
                    let c = fj(b, df);
                    a.write("if (!".concat(c, "(").concat(i, ", ").concat(g, ".protocol)) return INVALID;"))
                }
                if (!e) return null;
                let j = fl(b),
                    k = c.normalize ? "".concat(i, ".href") : "".concat(fj(b, dd), "(").concat(h, ")");
                return a.write("const ".concat(j, " = ").concat(k, ";")), j
            }
            let h = c.fn;
            if (h) {
                if (fD(h)) throw new ff("async string format ".concat(f));
                let c = fj(b, h);
                return a.write("if (!".concat(c, "(").concat(d, ")) return INVALID;")), d
            }
            if (fv.has(f) && c.pattern) {
                let e = fj(b, c.pattern);
                return a.write("".concat(e, ".lastIndex = 0;")), a.write("if (!".concat(e, ".test(").concat(d, ")) return INVALID;")), d
            }
            let i = c.format;
            switch (i) {
                case "regex":
                    throw new ff("regex format without a pattern");
                case "lowercase":
                    a.write("if (".concat(d, " !== ").concat(d, ".toLowerCase()) return INVALID;"));
                    break;
                case "uppercase":
                    a.write("if (".concat(d, " !== ").concat(d, ".toUpperCase()) return INVALID;"));
                    break;
                case "includes":
                    a.write("if (!".concat(d, ".includes(").concat(O(c.includes), ")) return INVALID;"));
                    break;
                case "starts_with": {
                    let b = c.prefix;
                    a.write("if (".concat(d, ".slice(0, ").concat(b.length, ") !== ").concat(O(b), ") return INVALID;"));
                    break
                }
                case "ends_with": {
                    let b = c.suffix;
                    a.write("if (".concat(d, ".slice(-").concat(b.length, ") !== ").concat(O(b), ") return INVALID;"));
                    break
                }
                default:
                    throw new ff("string format ".concat(i))
            }
            return d
        }

        function fx(a, b, c, d) {
            var e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y, A, B, C, D, E, F, G, H, I, J, K, L, M, N, P, Q, R, S, V;
            let W, X = !(arguments.length > 4) || void 0 === arguments[4] || arguments[4],
                Y = c._zod.def,
                Z = Y.type;
            if (Y.coerce) throw new ff("coercion (z.coerce.".concat(Z, "())"));
            let $ = X || !!(null == (e = Y.checks) ? void 0 : e.length);
            switch (Z) {
                case "string":
                    W = function(a, b, c, d) {
                        let e = !(arguments.length > 4) || void 0 === arguments[4] || arguments[4];
                        a.write("if (typeof ".concat(d, ' !== "string") return INVALID;'));
                        let f = c._zod.def;
                        return void 0 === f.format ? d : fw(a, b, f, d, e)
                    }(a, b, c, d, $);
                    break;
                case "number":
                    let _;
                    f = a, g = c, h = d, f.write("if (typeof ".concat(h, ' !== "number" || !Number.isFinite(').concat(h, ")) return INVALID;")), "number_format" === (_ = g._zod.def).check && _.format && fs(f, {
                        format: _.format
                    }, h), W = h;
                    break;
                case "boolean":
                    i = a, j = d, i.write("if (typeof ".concat(j, ' !== "boolean") return INVALID;')), W = j;
                    break;
                case "bigint":
                    W = function(a, b, c) {
                        a.write("if (typeof ".concat(c, ' !== "bigint") return INVALID;'));
                        let d = b._zod.def;
                        if (d.format) switch (d.format) {
                            case "int64":
                                a.write("if (".concat(c, " < -9223372036854775808n || ").concat(c, " > 9223372036854775807n) return INVALID;"));
                                break;
                            case "uint64":
                                a.write("if (".concat(c, " < 0n || ").concat(c, " > 18446744073709551615n) return INVALID;"))
                        }
                        return c
                    }(a, c, d);
                    break;
                case "symbol":
                    k = a, l = d, k.write("if (typeof ".concat(l, ' !== "symbol") return INVALID;')), W = l;
                    break;
                case "undefined":
                    m = a, n = d, m.write("if (".concat(n, " !== undefined) return INVALID;")), W = n;
                    break;
                case "null":
                    o = a, p = d, o.write("if (".concat(p, " !== null) return INVALID;")), W = p;
                    break;
                case "any":
                case "unknown":
                    W = d;
                    break;
                case "never":
                    a.write("return INVALID;"), W = d;
                    break;
                case "void":
                    q = a, r = d, q.write("if (".concat(r, " !== undefined) return INVALID;")), W = r;
                    break;
                case "nan":
                    s = a, t = d, s.write("if (typeof ".concat(t, ' !== "number" || !Number.isNaN(').concat(t, ")) return INVALID;")), W = t;
                    break;
                case "date":
                    u = a, v = d, u.write("if (!(".concat(v, " instanceof Date) || Number.isNaN(").concat(v, ".getTime())) return INVALID;")), W = v;
                    break;
                case "object":
                    W = function(a, b, c, d) {
                        var e, f;
                        let g = !(arguments.length > 4) || void 0 === arguments[4] || arguments[4],
                            h = c._zod.def;
                        a.write("if (typeof ".concat(d, ' !== "object" || ').concat(d, " === null || Array.isArray(").concat(d, ")) return INVALID;"));
                        let i = h.shape,
                            j = Object.keys(i),
                            k = Object.getOwnPropertySymbols(i),
                            l = k.length ? [...j, ...k] : j,
                            m = a => "symbol" == typeof a ? fj(b, a) : O(a);
                        if (j.includes("__proto__")) throw new ff('object shape key "__proto__"');
                        let n = new Map;
                        for (let c of l) {
                            let f = i[c],
                                h = m(c),
                                j = fl(b);
                            if (a.write("const ".concat(j, " = ").concat(d, "[").concat(h, "];")), void 0 !== f._zod.optin) {
                                let e = fl(b);
                                a.write("let ".concat(e, " = (() => {")), a.indented(a => {
                                    let c = fn(a, b, f, j);
                                    a.write("return ".concat(c, ";"))
                                }), a.write("})();"), "optional" === f._zod.optout ? (a.write("if (".concat(e, " === INVALID) {")), a.indented(a => {
                                    a.write("if (".concat(h, " in ").concat(d, ") return INVALID;")), a.write("".concat(e, " = undefined;"))
                                }), a.write("}")) : a.write("if (".concat(e, " === INVALID) return INVALID;")), n.set(c, e)
                            } else {
                                void 0 === (e = f)._zod.optin && function a(b) {
                                    var c, d;
                                    if (b._zod.def.coerce) return !0;
                                    let e = b._zod.def;
                                    switch (e.type) {
                                        case "any":
                                        case "unknown":
                                        case "undefined":
                                        case "void":
                                        case "default":
                                        case "prefault":
                                        case "transform":
                                        case "custom":
                                        case "lazy":
                                        case "catch":
                                        default:
                                            return !0;
                                        case "string":
                                        case "number":
                                        case "boolean":
                                        case "bigint":
                                        case "symbol":
                                        case "null":
                                        case "never":
                                        case "nan":
                                        case "date":
                                        case "object":
                                        case "array":
                                        case "tuple":
                                        case "record":
                                        case "map":
                                        case "set":
                                        case "file":
                                        case "template_literal":
                                            return !1;
                                        case "nonoptional":
                                            return !!e.innerType && a(e.innerType);
                                        case "literal":
                                            return !!(null == (c = e.values) ? void 0 : c.includes(void 0));
                                        case "enum":
                                            return !!(null == (d = b._zod.values) ? void 0 : d.has(void 0));
                                        case "optional":
                                        case "nullable":
                                        case "readonly":
                                        case "success":
                                            return !e.innerType || a(e.innerType);
                                        case "union":
                                            return !e.options || e.options.some(a);
                                        case "intersection":
                                            if (!e.left || !e.right) return !0;
                                            return a(e.left) && a(e.right);
                                        case "pipe":
                                            return !e.in || a(e.in)
                                    }
                                }(e) && a.write("if (!(".concat(h, " in ").concat(d, ")) return INVALID;"));
                                let i = fn(a, b, f, j, g);
                                null !== i && n.set(c, i)
                            }
                        }
                        let o = h.catchall,
                            p = "none";
                        if (o) {
                            let b = o._zod.def.type;
                            if ("never" === b) {
                                let b = j.map(a => "k !== ".concat(O(a))).join(" && ") || "true";
                                a.write("for (const k in ".concat(d, ") {")), a.indented(a => {
                                    a.write("if (".concat(b, ") return INVALID;"))
                                }), a.write("}")
                            } else p = "unknown" !== b && "any" !== b || (null == (f = o._zod.def.checks) ? void 0 : f.length) ? "schema" : "passthrough"
                        }
                        let q = fl(b),
                            r = l.some(a => fz(i[a]) || fy(i[a]));
                        if (!g) {
                            if ("schema" === p) {
                                let c = j.length > 0 ? fj(b, new Set(j)) : null;
                                a.write("for (const k in ".concat(d, ") {")), a.indented(a => {
                                    a.write('if (k === "__proto__") continue;'), c && a.write("if (".concat(c, ".has(k)) continue;"));
                                    let e = fl(b);
                                    a.write("const ".concat(e, " = ").concat(d, "[k];")), fn(a, b, o, e, !1)
                                }), a.write("}")
                            }
                            return null
                        }
                        if (r)
                            for (let b of (a.write("const ".concat(q, " = {};")), l)) {
                                let c = m(b),
                                    e = n.get(b);
                                fy(i[b]) ? a.write("if (".concat(c, " in ").concat(d, ") ").concat(q, "[").concat(c, "] = ").concat(e, ";")) : fz(i[b]) ? a.write("if (".concat(e, " !== undefined || ").concat(c, " in ").concat(d, ") ").concat(q, "[").concat(c, "] = ").concat(e, ";")) : a.write("".concat(q, "[").concat(c, "] = ").concat(e, ";"))
                            } else {
                                let b = l.map(a => "".concat("symbol" == typeof a ? "[".concat(m(a), "]") : O(a), ": ").concat(n.get(a))).join(", ");
                                a.write("const ".concat(q, " = { ").concat(b, " };"))
                            }
                        if ("none" !== p) {
                            let c = j.length > 0 ? fj(b, new Set(j)) : null;
                            a.write("for (const k in ".concat(d, ") {")), a.indented(a => {
                                if (a.write('if (k === "__proto__") continue;'), c && a.write("if (".concat(c, ".has(k)) continue;")), "passthrough" === p) a.write("".concat(q, "[k] = ").concat(d, "[k];"));
                                else {
                                    let c = fl(b);
                                    a.write("const ".concat(c, " = ").concat(d, "[k];"));
                                    let e = fn(a, b, o, c);
                                    a.write("".concat(q, "[k] = ").concat(e, ";"))
                                }
                            }), a.write("}")
                        }
                        return q
                    }(a, b, c, d, $);
                    break;
                case "optional":
                    W = function(a, b, c, d) {
                        var e;
                        let f = !(arguments.length > 4) || void 0 === arguments[4] || arguments[4],
                            g = c._zod.def;
                        if ((null == (e = c._zod.traits) ? void 0 : e.has("$ZodExactOptional")) === !0) return fx(a, b, g.innerType, d, f);
                        if ("defaulted" === g.innerType._zod.optin) {
                            let c = fl(b),
                                e = fl(b);
                            return a.write("let ".concat(c, ";")), a.write("if (".concat(d, " === undefined) {")), a.indented(a => {
                                a.write("const ".concat(e, " = (() => {")), a.indented(a => {
                                    let c = fx(a, b, g.innerType, d);
                                    a.write("return ".concat(c, ";"))
                                }), a.write("})();"), a.write("if (".concat(e, " !== INVALID) ").concat(c, " = ").concat(e, ";"))
                            }), a.write("} else {"), a.indented(a => {
                                let e = fx(a, b, g.innerType, d);
                                a.write("".concat(c, " = ").concat(e, ";"))
                            }), a.write("}"), c
                        }
                        let h = f ? fl(b) : null;
                        return h && a.write("let ".concat(h, ";")), a.write("if (".concat(d, " !== undefined) {")), a.indented(a => {
                            let c = fx(a, b, g.innerType, d, f);
                            h && null !== c && a.write("".concat(h, " = ").concat(c, ";"))
                        }), a.write("}"), h
                    }(a, b, c, d, $);
                    break;
                case "nullable":
                    W = function(a, b, c, d) {
                        let e = !(arguments.length > 4) || void 0 === arguments[4] || arguments[4],
                            f = c._zod.def,
                            g = e ? fl(b) : null;
                        return g && a.write("let ".concat(g, " = null;")), a.write("if (".concat(d, " !== null) {")), a.indented(a => {
                            let c = fx(a, b, f.innerType, d, e);
                            g && null !== c && a.write("".concat(g, " = ").concat(c, ";"))
                        }), a.write("}"), g
                    }(a, b, c, d, $);
                    break;
                case "array":
                    W = function(a, b, c, d) {
                        let e = !(arguments.length > 4) || void 0 === arguments[4] || arguments[4],
                            f = c._zod.def;
                        a.write("if (!Array.isArray(".concat(d, ")) return INVALID;"));
                        let g = e ? fl(b) : null,
                            h = fl(b),
                            i = fl(b);
                        return g && a.write("const ".concat(g, " = new Array(").concat(d, ".length);")), a.write("for (let ".concat(h, " = 0; ").concat(h, " < ").concat(d, ".length; ").concat(h, "++) {")), a.indented(a => {
                            a.write("const ".concat(i, " = ").concat(d, "[").concat(h, "];"));
                            let c = fn(a, b, f.element, i, e);
                            g && null !== c && a.write("".concat(g, "[").concat(h, "] = ").concat(c, ";"))
                        }), a.write("}"), g
                    }(a, b, c, d, $);
                    break;
                case "literal":
                    W = function(a, b, c, d) {
                        let e = c._zod.def.values;
                        if (1 !== e.length) {
                            let c = fj(b, new Set(e));
                            return a.write("if (!".concat(c, ".has(").concat(d, ")) return INVALID;")), d
                        }
                        let f = e[0];
                        if ("number" == typeof f && Number.isNaN(f)) {
                            let c = fj(b, new Set(e));
                            return a.write("if (!".concat(c, ".has(").concat(d, ")) return INVALID;")), d
                        }
                        if ("string" == typeof f) a.write("if (".concat(d, " !== ").concat(O(f), ") return INVALID;"));
                        else if ("number" == typeof f || "boolean" == typeof f) a.write("if (".concat(d, " !== ").concat(f, ") return INVALID;"));
                        else if (null === f) a.write("if (".concat(d, " !== null) return INVALID;"));
                        else if (void 0 === f) a.write("if (".concat(d, " !== undefined) return INVALID;"));
                        else if ("bigint" == typeof f) a.write("if (".concat(d, " !== ").concat(f, "n) return INVALID;"));
                        else throw new ff("literal type ".concat(typeof f));
                        return d
                    }(a, b, c, d);
                    break;
                case "enum":
                    W = function(a, b, c, d) {
                        let e = c._zod.values;
                        if (!e) throw new ff("enum schema without enumerated values");
                        let f = fj(b, e);
                        return a.write("if (!".concat(f, ".has(").concat(d, ")) return INVALID;")), d
                    }(a, b, c, d);
                    break;
                case "readonly": {
                    let e = fA(a, b, c, d),
                        f = fl(b);
                    a.write("const ".concat(f, " = Object.freeze(").concat(e, ");")), W = f;
                    break
                }
                case "success":
                    fA(a, b, c, d), W = "true";
                    break;
                case "default":
                case "prefault":
                    W = function(a, b, c, d) {
                        let e = c._zod.def,
                            f = Object.getOwnPropertyDescriptor(c._zod.def, "defaultValue") ? () => c._zod.def.defaultValue : void 0;
                        if ("prefault" === c._zod.def.type) {
                            if (!f) return fx(a, b, e.innerType, d);
                            let c = fj(b, f),
                                g = fl(b);
                            return a.write("let ".concat(g, " = ").concat(d, ";")), a.write("if (".concat(d, " === undefined) ").concat(g, " = ").concat(c, "();")), fx(a, b, e.innerType, g)
                        }
                        let g = fl(b);
                        if (f) {
                            let c = fj(b, f),
                                h = fj(b, U);
                            a.write("let ".concat(g, ";")), a.write("if (".concat(d, " === undefined) {")), a.indented(a => {
                                a.write("".concat(g, " = ").concat(h, "(").concat(c, "());"))
                            }), a.write("} else {"), a.indented(a => {
                                let f = fx(a, b, e.innerType, d);
                                a.write("".concat(g, " = ").concat(f, " === undefined ? ").concat(h, "(").concat(c, "()) : ").concat(f, ";"))
                            }), a.write("}")
                        } else a.write("let ".concat(g, ";")), a.write("if (".concat(d, " !== undefined) {")), a.indented(a => {
                            let c = fx(a, b, e.innerType, d);
                            a.write("".concat(g, " = ").concat(c, ";"))
                        }), a.write("}");
                        return g
                    }(a, b, c, d);
                    break;
                case "nonoptional":
                    let aa, ab;
                    w = a, x = b, y = c, A = d, aa = fx(w, x, y._zod.def.innerType, A), ab = fl(x), w.write("const ".concat(ab, " = ").concat(aa, ";")), w.write("if (".concat(ab, " === undefined) return INVALID;")), W = ab;
                    break;
                case "tuple":
                    W = function(a, b, c, d) {
                        let e = c._zod.def,
                            f = e.items,
                            g = e.rest;
                        a.write("if (!Array.isArray(".concat(d, ")) return INVALID;"));
                        let h = fB(f, "optin"),
                            i = fB(f, "optout");
                        g ? a.write("if (".concat(d, ".length < ").concat(h, ") return INVALID;")) : a.write("if (".concat(d, ".length < ").concat(h, " || ").concat(d, ".length > ").concat(f.length, ") return INVALID;"));
                        let j = fl(b);
                        a.write("const ".concat(j, " = [];"));
                        for (let c = 0; c < f.length; c++) {
                            let e = f[c];
                            if (c >= i) a.write("if (".concat(j, ".length === ").concat(c, ") {")), a.indented(a => {
                                a.write("if (".concat(c, " < ").concat(d, ".length) {")), a.indented(a => {
                                    let f = fl(b);
                                    a.write("const ".concat(f, " = ").concat(d, "[").concat(c, "];"));
                                    let g = fn(a, b, e, f);
                                    a.write("".concat(j, "[").concat(c, "] = ").concat(g, ";"))
                                }), a.write("} else {"), a.indented(a => {
                                    if (fy(e)) return void a.write("".concat(j, ".length = ").concat(c, ";"));
                                    let d = fl(b),
                                        f = fl(b);
                                    a.write("const ".concat(d, " = undefined;")), a.write("const ".concat(f, " = (() => {")), a.indented(a => {
                                        let c = fn(a, b, e, d);
                                        a.write("return ".concat(c, ";"))
                                    }), a.write("})();"), a.write("if (".concat(f, " === INVALID || ").concat(f, " === undefined) ").concat(j, ".length = ").concat(c, ";")), a.write("else ".concat(j, "[").concat(c, "] = ").concat(f, ";"))
                                }), a.write("}")
                            }), a.write("}");
                            else {
                                let f = fl(b);
                                a.write("const ".concat(f, " = ").concat(d, "[").concat(c, "];"));
                                let g = fn(a, b, e, f);
                                a.write("".concat(j, "[").concat(c, "] = ").concat(g, ";"))
                            }
                        }
                        if (g) {
                            let c = fl(b),
                                e = fl(b);
                            a.write("for (let ".concat(c, " = ").concat(f.length, "; ").concat(c, " < ").concat(d, ".length; ").concat(c, "++) {")), a.indented(a => {
                                a.write("const ".concat(e, " = ").concat(d, "[").concat(c, "];"));
                                let f = fn(a, b, g, e);
                                a.write("".concat(j, "[").concat(c, "] = ").concat(f, ";"))
                            }), a.write("}")
                        }
                        return j
                    }(a, b, c, d);
                    break;
                case "union":
                    W = function(a, b, c, d) {
                        let e = c._zod.def,
                            f = e.options;
                        if (e.discriminator) return function(a, b, c, d) {
                            if (c.unionFallback) throw new ff("discriminated union with unionFallback");
                            if (0 === c.options.length) return a.write("return INVALID;"), d;
                            let e = fl(b),
                                f = fl(b);
                            a.write("const ".concat(e, " = ").concat(d, "?.[").concat(O(c.discriminator), "];")), a.write("let ".concat(f, ";"));
                            let g = !0,
                                h = new Set;
                            for (let j of c.options) {
                                var i;
                                let k = null == (i = j._zod.propValues) ? void 0 : i[c.discriminator];
                                if (!k || 0 === k.size) throw new ff("discriminated union option without static discriminator values");
                                for (let a of k) {
                                    if (h.has(a)) throw new ff("duplicate discriminator value ".concat(String(a)));
                                    h.add(a)
                                }
                                let l = Array.from(k, a => (function(a, b, c) {
                                        if ("string" == typeof c) return "".concat(b, " === ").concat(O(c));
                                        if ("number" == typeof c) return Number.isNaN(c) ? "Number.isNaN(".concat(b, ")") : "".concat(b, " === ").concat(c);
                                        if ("boolean" == typeof c) return "".concat(b, " === ").concat(c);
                                        if (null === c) return "".concat(b, " === null");
                                        if (void 0 === c) return "".concat(b, " === undefined");
                                        if ("bigint" == typeof c) return "".concat(b, " === ").concat(c, "n");
                                        if ("symbol" == typeof c) {
                                            let d = fj(a, c);
                                            return "".concat(b, " === ").concat(d)
                                        }
                                        throw new ff("literal discriminator value ".concat(String(c)))
                                    })(b, e, a)),
                                    m = g ? "if" : "else if";
                                a.write("".concat(m, " (").concat(l.join(" || "), ") {")), a.indented(a => {
                                    let c = fx(a, b, j, d);
                                    a.write("".concat(f, " = ").concat(c, ";"))
                                }), a.write("}"), g = !1
                            }
                            return a.write("else { return INVALID; }"), f
                        }(a, b, e, d);
                        if (!1 === e.inclusive) throw new ff("exclusive unions (z.xor)");
                        if (0 === f.length) return a.write("return INVALID;"), d;
                        if (1 === f.length) return fx(a, b, f[0], d);
                        if (f.every(a => {
                                var b;
                                return "literal" === a._zod.def.type && !(null == (b = a._zod.def.checks) ? void 0 : b.length)
                            })) {
                            let c = fj(b, new Set(f.flatMap(a => a._zod.def.values)));
                            return a.write("if (!".concat(c, ".has(").concat(d, ")) return INVALID;")), d
                        }
                        let g = fl(b);
                        a.write("let ".concat(g, ";"));
                        for (let c = 0; c < f.length; c++) {
                            let e = f[c];
                            0 === c ? a.write("".concat(g, " = (() => {")) : a.write("if (".concat(g, " === INVALID) ").concat(g, " = (() => {")), a.indented(a => {
                                let c = fx(a, b, e, d);
                                a.write("return ".concat(c, ";"))
                            }), a.write("})();")
                        }
                        return a.write("if (".concat(g, " === INVALID) return INVALID;")), g
                    }(a, b, c, d);
                    break;
                case "intersection":
                    let ac, ad, ae, af, ag;
                    B = a, C = b, D = c, E = d, ac = D._zod.def, C.definite = !1, ad = fn(B, C, ac.left, E), ae = fn(B, C, ac.right, E), af = fj(C, eh), ag = fl(C), B.write("const ".concat(ag, " = ").concat(af, "(").concat(ad, ", ").concat(ae, ");")), B.write("if (!".concat(ag, ".valid) return INVALID;")), W = "".concat(ag, ".data");
                    break;
                case "record":
                    W = function(a, b, c, d) {
                        var e, f, g, h;
                        let i = c._zod.def,
                            j = fj(b, T);
                        a.write("if (!".concat(j, "(").concat(d, ")) return INVALID;"));
                        let k = fl(b),
                            l = fl(b),
                            m = fl(b);
                        a.write("const ".concat(k, " = {};"));
                        let n = i.partial ? void 0 : i.keyType._zod.values;
                        if (n) {
                            let c = [];
                            for (let e of n) {
                                if ("string" != typeof e && "number" != typeof e && "symbol" != typeof e) throw new ff("record key value ".concat(String(e)));
                                let f = "number" == typeof e ? e.toString() : e;
                                if ("__proto__" === f) throw new ff('record key "__proto__"');
                                c.push(f);
                                let j = fj(b, e),
                                    l = fx(a, b, i.keyType, j),
                                    m = fl(b);
                                a.write("const ".concat(m, " = ").concat(d, "[").concat((g = b, "string" == typeof(h = f) ? O(h) : fj(g, h)), "];"));
                                let n = fn(a, b, i.valueType, m);
                                a.write("".concat(k, "[").concat(l, "] = ").concat(n, ";"))
                            }
                            let e = fj(b, new Set(c));
                            return a.write("for (const ".concat(l, " in ").concat(d, ") {")), a.indented(a => {
                                a.write("if (".concat(e, ".has(").concat(l, ")) continue;")), "loose" === i.mode ? a.write("if (".concat(l, ' !== "__proto__") ').concat(k, "[").concat(l, "] = ").concat(d, "[").concat(l, "];")) : a.write("return INVALID;")
                            }), a.write("}"), k
                        }
                        let o = i.keyType._zod.def;
                        if (!("string" === o.type && void 0 === o.format && !o.coerce && (null != (e = null == (f = o.checks) ? void 0 : f.length) ? e : 0) === 0)) {
                            let c = "loose" === i.mode,
                                e = fi(i.keyType);
                            !1 === e.definite && (b.definite = !1);
                            let f = fj(b, e),
                                g = fj(b, bt),
                                h = fl(b);
                            return fC(a, b, d, l, a => {
                                a.write("let ".concat(h, " = ").concat(f, "(").concat(l, ");")), a.write("if (".concat(h, " === INVALID && typeof ").concat(l, ' === "string" && ').concat(g, ".test(").concat(l, ")) ").concat(h, " = ").concat(f, "(Number(").concat(l, "));")), c ? a.write("if (".concat(h, " === INVALID) { ").concat(k, "[").concat(l, "] = ").concat(d, "[").concat(l, "]; continue; }")) : a.write("if (".concat(h, " === INVALID) return INVALID;")), a.write("if (".concat(h, ' === "__proto__") continue;'));
                                let e = fl(b);
                                a.write("const ".concat(e, " = ").concat(d, "[").concat(l, "];"));
                                let j = fn(a, b, i.valueType, e);
                                a.write("".concat(k, "[").concat(h, "] = ").concat(j, ";"))
                            }), k
                        }
                        return fC(a, b, d, l, a => {
                            a.write("const ".concat(m, " = ").concat(d, "[").concat(l, "];"));
                            let c = fn(a, b, i.valueType, m);
                            a.write("".concat(k, "[").concat(l, "] = ").concat(c, ";"))
                        }, "return INVALID;"), k
                    }(a, b, c, d);
                    break;
                case "map":
                    let ah, ai, aj, ak;
                    F = a, G = b, H = c, I = d, ah = H._zod.def, F.write("if (!(".concat(I, " instanceof Map)) return INVALID;")), ai = fl(G), aj = fl(G), ak = fl(G), F.write("const ".concat(ai, " = new Map();")), F.write("for (const [".concat(aj, ", ").concat(ak, "] of ").concat(I, ") {")), F.indented(a => {
                        let b = fx(a, G, ah.keyType, aj),
                            c = fx(a, G, ah.valueType, ak);
                        a.write("".concat(ai, ".set(").concat(b, ", ").concat(c, ");"))
                    }), F.write("}"), W = ai;
                    break;
                case "set":
                    let al, am, an;
                    J = a, K = b, L = c, M = d, al = L._zod.def, J.write("if (!(".concat(M, " instanceof Set)) return INVALID;")), am = fl(K), an = fl(K), J.write("const ".concat(am, " = new Set();")), J.write("for (const ".concat(an, " of ").concat(M, ") {")), J.indented(a => {
                        let b = fx(a, K, al.valueType, an);
                        a.write("".concat(am, ".add(").concat(b, ");"))
                    }), J.write("}"), W = am;
                    break;
                case "file":
                    N = a, P = d, N.write("if (!(".concat(P, " instanceof File)) return INVALID;")), W = P;
                    break;
                case "template_literal":
                    W = function(a, b, c, d) {
                        a.write("if (typeof ".concat(d, ' !== "string") return INVALID;'));
                        let e = c._zod.pattern;
                        if (e) {
                            let c = fj(b, e);
                            a.write("".concat(c, ".lastIndex = 0;")), a.write("if (!".concat(c, ".test(").concat(d, ")) return INVALID;"))
                        }
                        return d
                    }(a, b, c, d);
                    break;
                case "lazy":
                    let ao, ap, aq;
                    Q = a, R = b, S = c, V = d, ao = fk(R, S._zod.def.getter), ap = fj(R, {
                        parser: null
                    }), Q.write("if (!".concat(ap, ".parser) {")), Q.indented(a => {
                        a.write("const inner = ".concat(ao, "();")), a.write("".concat(ap, ".parser = function(input) {")), a.indented(a => {
                            a.write("const result = inner._zod.run({ value: input, issues: [] }, {});"), a.write("return result.issues.length === 0 ? result.value : INVALID;")
                        }), a.write("};")
                    }), Q.write("}"), aq = fl(R), Q.write("const ".concat(aq, " = ").concat(ap, ".parser(").concat(V, ");")), Q.write("if (".concat(aq, " === INVALID) return INVALID;")), W = aq;
                    break;
                case "pipe":
                    W = function(a, b, c, d) {
                        let e = c._zod.def,
                            f = fx(a, b, e.in, d);
                        if (!e.transform) return fx(a, b, e.out, f);
                        {
                            if (fD(e.transform)) throw new fe("z.compile: async transforms in pipes are not supported");
                            let c = e.transform,
                                d = fk(b, a => {
                                    let b = {
                                            value: a,
                                            issues: [],
                                            addIssue: fu
                                        },
                                        d = c(a, b);
                                    return d instanceof Promise ? fc : 0 === b.issues.length ? d : fc
                                }),
                                g = fl(b);
                            return a.write("const ".concat(g, " = ").concat(d, "(").concat(f, ");")), a.write("if (".concat(g, " === INVALID) return INVALID;")), fx(a, b, e.out, g)
                        }
                    }(a, b, c, d);
                    break;
                case "custom":
                    W = function(a, b, c, d) {
                        let e = c._zod.def;
                        if (e.fn) {
                            if (fD(e.fn)) throw new fe("z.compile: async custom predicates are not supported");
                            let c = fk(b, e.fn),
                                f = fj(b, ft),
                                g = fl(b);
                            a.write("const ".concat(g, " = ").concat(c, "(").concat(d, ");")), a.write("if (".concat(g, " instanceof Promise) ").concat(f, "();")), a.write("if (!".concat(g, ") return INVALID;"))
                        } else throw new ff("custom schema without a predicate function");
                        return d
                    }(a, b, c, d);
                    break;
                case "transform":
                    W = function(a, b, c, d) {
                        let e = c._zod.def;
                        if (e.transform) {
                            if (fD(e.transform)) throw new fe("z.compile: async transforms are not supported");
                            let c = e.transform,
                                f = fk(b, a => {
                                    let b = {
                                            value: a,
                                            issues: [],
                                            addIssue: fu
                                        },
                                        d = c(a, b);
                                    return d instanceof Promise ? fc : 0 === b.issues.length ? d : fc
                                }),
                                g = fl(b);
                            return a.write("const ".concat(g, " = ").concat(f, "(").concat(d, ");")), a.write("if (".concat(g, " === INVALID) return INVALID;")), g
                        }
                        return d
                    }(a, b, c, d);
                    break;
                case "catch":
                    W = function(a, b, c, d) {
                        let e = c._zod.def;
                        if (!e.catchValue[aQ]) throw new ff("catch with a callback (only a constant catch value compiles)", !1);
                        let f = fl(b);
                        a.write("let ".concat(f, " = (() => {")), a.indented(a => {
                            let c = fn(a, b, e.innerType, d);
                            a.write("return ".concat(c, ";"))
                        }), a.write("})();");
                        let g = fj(b, e.innerType),
                            h = fk(b, e.catchValue),
                            i = fj(b, fE);
                        return a.write("if (".concat(f, " === INVALID) {")), a.indented(a => {
                            a.write("".concat(f, " = ").concat(i, "(").concat(g, ", ").concat(h, ", ").concat(d, ");")), a.write("if (".concat(f, " === INVALID) return INVALID;"))
                        }), a.write("}"), f
                    }(a, b, c, d);
                    break;
                default:
                    throw new ff("schema type ".concat(Z))
            }
            return null === W ? null : function(a, b, c, d) {
                let e = c._zod.def.checks;
                if (!e || 0 === e.length) return d;
                let f = d;
                for (let c of e) {
                    let d = c._zod.def;
                    if (d.when && !fo.has(d.check)) throw new ff('check with a custom "when" condition');
                    switch (d.check) {
                        case "greater_than":
                            ! function(a, b, c, d) {
                                let e = c.inclusive ? "<" : "<=";
                                a.write("if (".concat(d, " ").concat(e, " ").concat(fr(b, c.value), ") return INVALID;"))
                            }(a, b, d, f);
                            break;
                        case "less_than":
                            ! function(a, b, c, d) {
                                let e = c.inclusive ? ">" : ">=";
                                a.write("if (".concat(d, " ").concat(e, " ").concat(fr(b, c.value), ") return INVALID;"))
                            }(a, b, d, f);
                            break;
                        case "multiple_of":
                            ! function(a, b, c, d) {
                                if ("bigint" == typeof c.value) {
                                    if (c.value === BigInt(0)) throw new ff("multiple_of check with a zero divisor");
                                    a.write("if (".concat(d, " % ").concat(c.value, "n !== 0n) return INVALID;"))
                                } else {
                                    let e = fj(b, z);
                                    a.write("if (".concat(e, "(").concat(d, ", ").concat(fq(c.value, "multiple_of"), ") !== 0) return INVALID;"))
                                }
                            }(a, b, d, f);
                            break;
                        case "number_format":
                            fs(a, d, f);
                            break;
                        case "min_length": {
                            let c = fq(d.minimum, "min_length"),
                                e = fp(a, b, f, "".concat(f, ".length >= ").concat(c, " && ").concat(f, ".length < ").concat(2 * d.minimum));
                            a.write("if (".concat(e, " < ").concat(c, ") return INVALID;"));
                            break
                        }
                        case "max_length": {
                            let c = fq(d.maximum, "max_length"),
                                e = fp(a, b, f, "".concat(f, ".length > ").concat(c));
                            a.write("if (".concat(e, " > ").concat(c, ") return INVALID;"));
                            break
                        }
                        case "length_equals": {
                            let c = fq(d.length, "length_equals"),
                                e = fp(a, b, f, "".concat(f, ".length >= ").concat(c, " && ").concat(f, ".length <= ").concat(2 * d.length));
                            a.write("if (".concat(e, " !== ").concat(c, ") return INVALID;"));
                            break
                        }
                        case "min_size":
                            a.write("if (".concat(f, ".size < ").concat(fq(d.minimum, "min_size"), ") return INVALID;"));
                            break;
                        case "max_size":
                            a.write("if (".concat(f, ".size > ").concat(fq(d.maximum, "max_size"), ") return INVALID;"));
                            break;
                        case "size_equals":
                            a.write("if (".concat(f, ".size !== ").concat(fq(d.size, "size_equals"), ") return INVALID;"));
                            break;
                        case "string_format":
                            f = fw(a, b, d, f);
                            break;
                        case "custom":
                            f = function(a, b, c, d) {
                                let e = c._zod.def;
                                if (e.fn) {
                                    if (fD(e.fn)) throw new fe("z.compile: async .refine() predicates are not supported");
                                    let c = fk(b, e.fn),
                                        f = fj(b, ft),
                                        g = fl(b);
                                    return a.write("const ".concat(g, " = ").concat(c, "(").concat(d, ");")), a.write("if (".concat(g, " instanceof Promise) ").concat(f, "();")), a.write("if (!".concat(g, ") return INVALID;")), d
                                }
                                if (c._zod.check) {
                                    if (fD(c._zod.check)) throw new fe("z.compile: async .superRefine() / check functions are not supported");
                                    let e = c._zod.check,
                                        f = fk(b, a => {
                                            let b = {
                                                value: a,
                                                issues: [],
                                                addIssue: fu
                                            };
                                            return e(b) instanceof Promise && ft(), 0 === b.issues.length ? b.value : fc
                                        }),
                                        g = fl(b);
                                    return a.write("const ".concat(g, " = ").concat(f, "(").concat(d, ");")), a.write("if (".concat(g, " === INVALID) return INVALID;")), g
                                }
                                throw new ff("custom check without a predicate or check function")
                            }(a, b, c, f);
                            break;
                        case "bigint_format":
                            ! function(a, b, c) {
                                let d = b.format;
                                if (d) switch (d) {
                                    case "int64":
                                        a.write("if (".concat(c, " < -9223372036854775808n || ").concat(c, " > 9223372036854775807n) return INVALID;"));
                                        break;
                                    case "uint64":
                                        a.write("if (".concat(c, " < 0n || ").concat(c, " > 18446744073709551615n) return INVALID;"));
                                        break;
                                    default:
                                        throw new ff("bigint format ".concat(d))
                                }
                            }(a, d, f);
                            break;
                        case "mime_type":
                            ! function(a, b, c, d) {
                                let e = c.mime;
                                if (e && e.length > 0) {
                                    let c = fj(b, new Set(e));
                                    a.write("if (!".concat(c, ".has(").concat(d, ".type)) return INVALID;"))
                                }
                            }(a, b, d, f);
                            break;
                        case "property":
                            ! function(a, b, c, d) {
                                let e = "".concat(d, "[").concat(JSON.stringify(c.property), "]");
                                fx(a, b, c.schema, e)
                            }(a, b, d, f);
                            break;
                        case "properties":
                            ! function(a, b, c, d) {
                                if (c.when) throw new ff('check with a custom "when" condition');
                                a.write("if (".concat(d, " == null) return INVALID;"));
                                let e = c.shape;
                                for (let c of Reflect.ownKeys(e)) {
                                    let f = "symbol" == typeof c ? fj(b, c) : O(c),
                                        g = fl(b);
                                    a.write("const ".concat(g, " = ").concat(d, "[").concat(f, "];")), fn(a, b, e[c], g, !1)
                                }
                            }(a, b, d, f);
                            break;
                        case "overwrite": {
                            let d = fl(b);
                            (function(a, b, c, d, e) {
                                let f = c._zod.def.tx;
                                if (!f) throw new ff("overwrite check without a transform function");
                                if (fD(f)) throw new fe("z.compile: async overwrite transforms are not supported");
                                let g = fj(b, f);
                                a.write("const ".concat(e, " = ").concat(g, "(").concat(d, ");"))
                            })(a, b, c, f, d), f = d;
                            break
                        }
                        default:
                            throw new ff("check type ".concat(d.check))
                    }
                }
                return f
            }(a, b, c, W)
        }

        function fy(a) {
            return "optional" === a._zod.optin && "optional" === a._zod.optout
        }

        function fz(a) {
            return ("defaulted" !== a._zod.optin || "optional" === a._zod.optout) && function a(b) {
                var c, d;
                let e = b._zod.def;
                switch (e.type) {
                    case "string":
                    case "number":
                    case "boolean":
                    case "bigint":
                    case "symbol":
                    case "null":
                    case "nan":
                    case "date":
                    case "object":
                    case "array":
                    case "tuple":
                    case "record":
                    case "map":
                    case "set":
                    case "file":
                    case "template_literal":
                    case "never":
                    case "success":
                        return !1;
                    case "literal":
                        return !!(null == (c = e.values) ? void 0 : c.includes(void 0));
                    case "enum":
                        return !!(null == (d = b._zod.values) ? void 0 : d.has(void 0));
                    case "optional":
                    default:
                        return !0;
                    case "nullable":
                    case "readonly":
                    case "nonoptional":
                        return !e.innerType || a(e.innerType);
                    case "union":
                        return !e.options || e.options.some(a);
                    case "intersection":
                        return !e.left || !e.right || a(e.left) || a(e.right);
                    case "pipe":
                        return !e.out || a(e.out)
                }
            }(a)
        }

        function fA(a, b, c, d) {
            return fx(a, b, c._zod.def.innerType, d)
        }

        function fB(a, b) {
            for (let c = a.length - 1; c >= 0; c--)
                if (!("optin" === b ? void 0 !== a[c]._zod.optin : "optional" === a[c]._zod.optout)) return c + 1;
            return 0
        }

        function fC(a, b, c, d, e, f) {
            let g = fj(b, Object.prototype.propertyIsEnumerable),
                h = fl(b),
                i = fl(b),
                j = fl(b);
            a.write("const ".concat(h, " = Object.getOwnPropertySymbols(").concat(c, ");")), a.write("const ".concat(i, " = Object.getOwnPropertyNames(").concat(c, ");")), a.write("for (let ".concat(j, " = 0; ").concat(j, " < ").concat(i, ".length; ").concat(j, "++) {")), a.indented(a => {
                a.write("const ".concat(d, " = ").concat(i, "[").concat(j, "];")), a.write("if (".concat(d, ' === "__proto__" || !').concat(g, ".call(").concat(c, ", ").concat(d, ")) continue;")), e(a)
            }), a.write("}"), a.write("for (let ".concat(j, " = 0; ").concat(j, " < ").concat(h, ".length; ").concat(j, "++) {")), a.indented(a => {
                a.write("const ".concat(d, " = ").concat(h, "[").concat(j, "];")), a.write("if (!".concat(g, ".call(").concat(c, ", ").concat(d, ")) continue;")), f ? a.write(f) : e(a)
            }), a.write("}")
        }

        function fD(a) {
            return "function" == typeof a && ("AsyncFunction" === a.constructor.name || "AsyncFunction" === a[Symbol.toStringTag])
        }

        function fE(a, b, c) {
            let d = a._zod.run({
                value: c,
                issues: []
            }, {});
            return d && "function" == typeof d.then ? fc : 0 === d.issues.length ? d.value : b()
        }

        function fF(a) {
            return a.checks && (a.checks = [...a.checks]), a
        }

        function fG(a, b) {
            return new a(fF({
                type: "string",
                ..._(b)
            }))
        }

        function fH(a, b) {
            return new a(fF({
                type: "string",
                coerce: !0,
                ..._(b)
            }))
        }

        function fI(a, b) {
            return new a({
                type: "string",
                format: "email",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fJ(a, b) {
            return new a({
                type: "string",
                format: "guid",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fK(a, b) {
            return new a({
                type: "string",
                format: "uuid",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fL(a, b) {
            return new a({
                type: "string",
                format: "uuid",
                check: "string_format",
                abort: !1,
                version: "v4",
                ..._(b)
            })
        }

        function fM(a, b) {
            return new a({
                type: "string",
                format: "uuid",
                check: "string_format",
                abort: !1,
                version: "v6",
                ..._(b)
            })
        }

        function fN(a, b) {
            return new a({
                type: "string",
                format: "uuid",
                check: "string_format",
                abort: !1,
                version: "v7",
                ..._(b)
            })
        }

        function fO(a, b) {
            return new a({
                type: "string",
                format: "url",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fP(a, b) {
            return new a({
                type: "string",
                format: "emoji",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fQ(a, b) {
            return new a({
                type: "string",
                format: "nanoid",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fR(a, b) {
            return new a({
                type: "string",
                format: "cuid",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fS(a, b) {
            return new a({
                type: "string",
                format: "cuid2",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fT(a, b) {
            return new a({
                type: "string",
                format: "ulid",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fU(a, b) {
            return new a({
                type: "string",
                format: "xid",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fV(a, b) {
            return new a({
                type: "string",
                format: "ksuid",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fW(a, b) {
            return new a({
                type: "string",
                format: "ipv4",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fX(a, b) {
            return new a({
                type: "string",
                format: "ipv6",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fY(a, b) {
            return new a({
                type: "string",
                format: "mac",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function fZ(a, b) {
            return new a({
                type: "string",
                format: "cidrv4",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function f$(a, b) {
            return new a({
                type: "string",
                format: "cidrv6",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function f_(a, b) {
            return new a({
                type: "string",
                format: "base64",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function f0(a, b) {
            return new a({
                type: "string",
                format: "base64url",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function f1(a, b) {
            return new a({
                type: "string",
                format: "e164",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function f2(a, b) {
            return new a({
                type: "string",
                format: "credit_card",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function f3(a, b) {
            return new a({
                type: "string",
                format: "iban",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }

        function f4(a, b) {
            return new a({
                type: "string",
                format: "jwt",
                check: "string_format",
                abort: !1,
                ..._(b)
            })
        }
        a.s(["INVALID", 0, fc, "ZodCompileAsyncError", 0, fe, "ZodCompileUnsupportedError", 0, ff, "compile", 0, fg, "compileFn", 0, fi, "withParser", 0, fh], 583787), a.i(583787);
        let f5 = {
            Any: null,
            Minute: -1,
            Second: 0,
            Millisecond: 3,
            Microsecond: 6
        };

        function f6(a, b) {
            return new a({
                type: "string",
                format: "datetime",
                check: "string_format",
                offset: !1,
                local: !1,
                precision: null,
                ..._(b)
            })
        }

        function f7(a, b) {
            return new a({
                type: "string",
                format: "date",
                check: "string_format",
                ..._(b)
            })
        }

        function f8(a, b) {
            return new a({
                type: "string",
                format: "time",
                check: "string_format",
                precision: null,
                ..._(b)
            })
        }

        function f9(a, b) {
            return new a({
                type: "string",
                format: "duration",
                check: "string_format",
                ..._(b)
            })
        }

        function ga(a, b) {
            return new a(fF({
                type: "number",
                checks: [],
                ..._(b)
            }))
        }

        function gb(a, b) {
            return new a(fF({
                type: "number",
                coerce: !0,
                checks: [],
                ..._(b)
            }))
        }

        function gc(a, b) {
            return new a({
                type: "number",
                check: "number_format",
                abort: !1,
                format: "safeint",
                ..._(b)
            })
        }

        function gd(a, b) {
            return new a({
                type: "number",
                check: "number_format",
                abort: !1,
                format: "float32",
                ..._(b)
            })
        }

        function ge(a, b) {
            return new a({
                type: "number",
                check: "number_format",
                abort: !1,
                format: "float64",
                ..._(b)
            })
        }

        function gf(a, b) {
            return new a({
                type: "number",
                check: "number_format",
                abort: !1,
                format: "int32",
                ..._(b)
            })
        }

        function gg(a, b) {
            return new a({
                type: "number",
                check: "number_format",
                abort: !1,
                format: "uint32",
                ..._(b)
            })
        }

        function gh(a, b) {
            return new a({
                type: "boolean",
                ..._(b)
            })
        }

        function gi(a, b) {
            return new a({
                type: "boolean",
                coerce: !0,
                ..._(b)
            })
        }

        function gj(a, b) {
            return new a({
                type: "bigint",
                ..._(b)
            })
        }

        function gk(a, b) {
            return new a({
                type: "bigint",
                coerce: !0,
                ..._(b)
            })
        }

        function gl(a, b) {
            return new a({
                type: "bigint",
                check: "bigint_format",
                abort: !1,
                format: "int64",
                ..._(b)
            })
        }

        function gm(a, b) {
            return new a({
                type: "bigint",
                check: "bigint_format",
                abort: !1,
                format: "uint64",
                ..._(b)
            })
        }

        function gn(a, b) {
            return new a({
                type: "symbol",
                ..._(b)
            })
        }

        function go(a, b) {
            return new a({
                type: "undefined",
                ..._(b)
            })
        }

        function gp(a, b) {
            return new a({
                type: "null",
                ..._(b)
            })
        }

        function gq(a) {
            return new a({
                type: "any"
            })
        }

        function gr(a) {
            return new a({
                type: "unknown"
            })
        }

        function gs(a, b) {
            return new a({
                type: "never",
                ..._(b)
            })
        }

        function gt(a, b) {
            return new a({
                type: "void",
                ..._(b)
            })
        }

        function gu(a, b) {
            return new a({
                type: "date",
                ..._(b)
            })
        }

        function gv(a, b) {
            return new a({
                type: "date",
                coerce: !0,
                ..._(b)
            })
        }

        function gw(a, b) {
            return new a({
                type: "nan",
                ..._(b)
            })
        }

        function gx(a, b) {
            return new cE({
                check: "less_than",
                ..._(b),
                value: a,
                inclusive: !1
            })
        }

        function gy(a, b) {
            return new cE({
                check: "less_than",
                ..._(b),
                value: a,
                inclusive: !0
            })
        }

        function gz(a, b) {
            return new cF({
                check: "greater_than",
                ..._(b),
                value: a,
                inclusive: !1
            })
        }

        function gA(a, b) {
            return new cF({
                check: "greater_than",
                ..._(b),
                value: a,
                inclusive: !0
            })
        }

        function gB(a) {
            return gz(0, a)
        }

        function gC(a) {
            return gx(0, a)
        }

        function gD(a) {
            return gy(0, a)
        }

        function gE(a) {
            return gA(0, a)
        }

        function gF(a, b) {
            return new cG({
                check: "multiple_of",
                ..._(b),
                value: a
            })
        }

        function gG(a, b) {
            return new cJ({
                check: "max_size",
                ..._(b),
                maximum: a
            })
        }

        function gH(a, b) {
            return new cK({
                check: "min_size",
                ..._(b),
                minimum: a
            })
        }

        function gI(a, b) {
            return new cL({
                check: "size_equals",
                ..._(b),
                size: a
            })
        }

        function gJ(a, b) {
            return new cM({
                check: "max_length",
                ..._(b),
                maximum: a
            })
        }

        function gK(a, b) {
            return new cN({
                check: "min_length",
                ..._(b),
                minimum: a
            })
        }

        function gL(a, b) {
            return new cO({
                check: "length_equals",
                ..._(b),
                length: a
            })
        }

        function gM(a, b) {
            return new cQ({
                check: "string_format",
                format: "regex",
                ..._(b),
                pattern: a
            })
        }

        function gN(a) {
            return new cR({
                check: "string_format",
                format: "lowercase",
                ..._(a)
            })
        }

        function gO(a) {
            return new cS({
                check: "string_format",
                format: "uppercase",
                ..._(a)
            })
        }

        function gP(a, b) {
            return new cT({
                check: "string_format",
                format: "includes",
                ..._(b),
                includes: a
            })
        }

        function gQ(a, b) {
            return new cU({
                check: "string_format",
                format: "starts_with",
                ..._(b),
                prefix: a
            })
        }

        function gR(a, b) {
            return new cV({
                check: "string_format",
                format: "ends_with",
                ..._(b),
                suffix: a
            })
        }

        function gS(a, b, c) {
            return new cX({
                check: "property",
                property: a,
                schema: b,
                ..._(c)
            })
        }

        function gT(a, b) {
            return new cY({
                check: "properties",
                shape: a,
                ..._(b)
            })
        }

        function gU(a, b) {
            return new cZ({
                check: "mime_type",
                mime: a,
                ..._(b)
            })
        }

        function gV(a) {
            return new c$({
                check: "overwrite",
                tx: a
            })
        }

        function gW(a) {
            return gV(b => b.normalize(a))
        }

        function gX() {
            return gV(a => a.trim())
        }

        function gY() {
            return gV(a => a.toLowerCase())
        }

        function gZ() {
            return gV(a => a.toUpperCase())
        }

        function g$() {
            return gV(a => P(a))
        }

        function g_(a, b, c) {
            return new a({
                type: "array",
                element: b,
                ..._(c)
            })
        }

        function g0(a, b, c) {
            return new a({
                type: "union",
                options: b,
                ..._(c)
            })
        }

        function g1(a, b, c) {
            return new a({
                type: "union",
                options: b,
                inclusive: !1,
                ..._(c)
            })
        }

        function g2(a, b, c, d) {
            return new a({
                type: "union",
                options: c,
                discriminator: b,
                ..._(d)
            })
        }

        function g3(a, b, c) {
            return new a({
                type: "intersection",
                left: b,
                right: c
            })
        }

        function g4(a, b, c, d) {
            let e = c instanceof c1,
                f = e ? d : c;
            return new a({
                type: "tuple",
                items: b,
                rest: e ? c : null,
                ..._(f)
            })
        }

        function g5(a, b, c, d) {
            return new a({
                type: "record",
                keyType: b,
                valueType: c,
                ..._(d)
            })
        }

        function g6(a, b, c, d) {
            return new a({
                type: "map",
                keyType: b,
                valueType: c,
                ..._(d)
            })
        }

        function g7(a, b, c) {
            return new a({
                type: "set",
                valueType: b,
                ..._(c)
            })
        }

        function g8(a, b, c) {
            return new a({
                type: "enum",
                entries: Array.isArray(b) ? Object.fromEntries(b.map(a => [a, a])) : b,
                ..._(c)
            })
        }

        function g9(a, b, c) {
            return new a({
                type: "enum",
                entries: b,
                ..._(c)
            })
        }

        function ha(a, b, c) {
            return new a({
                type: "literal",
                values: Array.isArray(b) ? b : [b],
                ..._(c)
            })
        }

        function hb(a, b) {
            return new a({
                type: "file",
                ..._(b)
            })
        }

        function hc(a, b) {
            return new a({
                type: "transform",
                transform: b
            })
        }

        function hd(a, b) {
            return new a({
                type: "optional",
                innerType: b
            })
        }

        function he(a, b) {
            return new a({
                type: "nullable",
                innerType: b
            })
        }

        function hf(a, b, c) {
            return new a({
                type: "default",
                innerType: b,
                get defaultValue() {
                    return "function" == typeof c ? c() : U(c)
                }
            })
        }

        function hg(a, b, c) {
            return new a({
                type: "nonoptional",
                innerType: b,
                ..._(c)
            })
        }

        function hh(a, b) {
            return new a({
                type: "success",
                innerType: b
            })
        }

        function hi(a, b, c) {
            return new a({
                type: "catch",
                innerType: b,
                catchValue: "function" == typeof c ? c : aR(c)
            })
        }

        function hj(a, b, c) {
            return new a({
                type: "pipe",
                in: b,
                out: c
            })
        }

        function hk(a, b) {
            return new a({
                type: "readonly",
                innerType: b
            })
        }

        function hl(a, b, c) {
            return new a({
                type: "template_literal",
                parts: b,
                ..._(c)
            })
        }

        function hm(a, b) {
            return new a({
                type: "lazy",
                getter: b
            })
        }

        function hn(a, b) {
            return new a({
                type: "promise",
                innerType: b
            })
        }

        function ho(a, b, c) {
            let d = _(c);
            return null != d.abort || (d.abort = !0), new a({
                type: "custom",
                check: "custom",
                fn: b,
                ...d
            })
        }

        function hp(a, b, c) {
            return new a({
                type: "custom",
                check: "custom",
                fn: b,
                ..._(c)
            })
        }

        function hq(a, b) {
            let c = hr(b => (b.addIssue = a => {
                if ("string" == typeof a) b.issues.push(az(a, b.value, c._zod.def));
                else a.fatal && (a.continue = !1), null != a.code || (a.code = "custom"), "input" in a || (a.input = b.value), null != a.inst || (a.inst = c), null != a.continue || (a.continue = !c._zod.def.abort), b.issues.push(az(a))
            }, a(b.value, b)), b);
            return c
        }

        function hr(a, b) {
            let c = new cA({
                check: "custom",
                ..._(b)
            });
            return c._zod.check = a, c
        }

        function hs(a) {
            let b = new cA({
                check: "describe"
            });
            return b._zod.onattach = [b => {
                var c;
                let d = null != (c = fb.get(b)) ? c : {};
                fb.add(b, {
                    ...d,
                    description: a
                })
            }], b._zod.check = () => {}, b
        }

        function ht(a) {
            let b = new cA({
                check: "meta"
            });
            return b._zod.onattach = [b => {
                var c;
                let d = null != (c = fb.get(b)) ? c : {};
                fb.add(b, {
                    ...d,
                    ...a
                })
            }], b._zod.check = () => {}, b
        }

        function hu(a, b) {
            var c, d, e, f, g, h;
            let i = _(b),
                j = null != (c = i.truthy) ? c : ["true", "1", "yes", "on", "y", "enabled"],
                k = null != (d = i.falsy) ? d : ["false", "0", "no", "off", "n", "disabled"];
            "sensitive" !== i.case && (j = j.map(a => "string" == typeof a ? a.toLowerCase() : a), k = k.map(a => "string" == typeof a ? a.toLowerCase() : a));
            let l = new Set(j),
                m = new Set(k),
                n = null != (e = a.Codec) ? e : eL,
                o = null != (f = a.Boolean) ? f : dS,
                p = new n({
                    type: "pipe",
                    in: new(null != (g = a.String) ? g : c4)({
                        type: "string",
                        error: i.error
                    }),
                    out: new o({
                        type: "boolean",
                        error: i.error
                    }),
                    transform: (a, b) => {
                        let c = a;
                        return "sensitive" !== i.case && (c = c.toLowerCase()), !!l.has(c) || !m.has(c) && (b.issues.push({
                            code: "invalid_value",
                            expected: "stringbool",
                            values: [...l, ...m],
                            input: b.value,
                            inst: p,
                            continue: !1
                        }), {})
                    },
                    reverseTransform: (a, b) => !0 === a ? j[0] || "true" : k[0] || "false",
                    error: i.error
                });
            return p._zod.bag.truthy = j, p._zod.bag.falsy = k, p._zod.bag.case = null != (h = i.case) ? h : "insensitive", p
        }

        function hv(a, b, c) {
            let d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {},
                e = {
                    check: "string_format",
                    type: "string",
                    format: b,
                    fn: "function" == typeof c ? c : a => c.test(a),
                    ..._(d)
                };
            return c instanceof RegExp && (e.pattern = c), new a(e)
        }

        function hw(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            for (let b of c)
                for (let c of Reflect.ownKeys(b)) Object.prototype.propertyIsEnumerable.call(b, c) && D(a, c, b[c]);
            return a
        }

        function hx(a) {
            var b, c, d, e, f, g, h, i, j;
            let k = null != (b = null == a ? void 0 : a.target) ? b : "draft-2020-12";
            return "draft-4" === k && (k = "draft-04"), "draft-7" === k && (k = "draft-07"), {
                processors: null != (c = a.processors) ? c : {},
                metadataRegistry: null != (d = null == a ? void 0 : a.metadata) ? d : fb,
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

        function hy(a, b, c, d, e) {
            let f = "function" == typeof b.unrepresentable ? b.unrepresentable({
                zodSchema: a,
                path: d.path,
                message: e
            }) : b.unrepresentable;
            if ("any" === f) return !1;
            if (void 0 === f || "throw" === f) throw Error(e);
            return Object.assign(c, f), !0
        }

        function hz(a, b) {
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
                d && (i.ref || (i.ref = d), hz(d, b, c), b.seen.get(d).isParent = !0)
            }
            let k = b.metadataRegistry.get(a);
            return k && hw(i.schema, k), "input" === b.io && function a(b, c) {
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

        function hA(a) {
            return a.replace(/~/g, "~0").replace(/\//g, "~1")
        }

        function hB(a, b) {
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
                                ref: "".concat(g("__shared"), "#/").concat(i, "/").concat(hA(j))
                            }
                        }
                        let j = "".concat("#", "/").concat(i, "/");
                        if (b[1] === g && !b[1].schema.id) return {
                            ref: "#"
                        };
                        let k = null != (c = b[1].schema.id) ? c : "__schema".concat(a.counter++);
                        return {
                            defId: k,
                            ref: j + hA(k)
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
                    if (a.cycle) throw Error("Cycle detected: " + "#/".concat(null == (d = a.cycle) ? void 0 : d.join("/"), "/<root>") + '\n\nSet the `cycles` parameter to `"ref"` to resolve cyclical schemas with defs.')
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
        a.s(["TimePrecision", 0, f5, "_any", 0, gq, "_array", 0, g_, "_base64", 0, f_, "_base64url", 0, f0, "_bigint", 0, gj, "_boolean", 0, gh, "_catch", 0, hi, "_check", 0, hr, "_cidrv4", 0, fZ, "_cidrv6", 0, f$, "_coercedBigint", 0, gk, "_coercedBoolean", 0, gi, "_coercedDate", 0, gv, "_coercedNumber", 0, gb, "_coercedString", 0, fH, "_creditCard", 0, f2, "_cuid", 0, fR, "_cuid2", 0, fS, "_custom", 0, ho, "_date", 0, gu, "_default", 0, hf, "_discriminatedUnion", 0, g2, "_e164", 0, f1, "_email", 0, fI, "_emoji", 0, fP, "_endsWith", 0, gR, "_enum", 0, g8, "_file", 0, hb, "_float32", 0, gd, "_float64", 0, ge, "_gt", 0, gz, "_gte", 0, gA, "_guid", 0, fJ, "_iban", 0, f3, "_includes", 0, gP, "_int", 0, gc, "_int32", 0, gf, "_int64", 0, gl, "_intersection", 0, g3, "_ipv4", 0, fW, "_ipv6", 0, fX, "_isoDate", 0, f7, "_isoDateTime", 0, f6, "_isoDuration", 0, f9, "_isoTime", 0, f8, "_jwt", 0, f4, "_ksuid", 0, fV, "_lazy", 0, hm, "_length", 0, gL, "_literal", 0, ha, "_lowercase", 0, gN, "_lt", 0, gx, "_lte", 0, gy, "_mac", 0, fY, "_map", 0, g6, "_max", 0, gy, "_maxLength", 0, gJ, "_maxSize", 0, gG, "_mime", 0, gU, "_min", 0, gA, "_minLength", 0, gK, "_minSize", 0, gH, "_multipleOf", 0, gF, "_nan", 0, gw, "_nanoid", 0, fQ, "_nativeEnum", 0, g9, "_negative", 0, gC, "_never", 0, gs, "_nonnegative", 0, gE, "_nonoptional", 0, hg, "_nonpositive", 0, gD, "_normalize", 0, gW, "_null", 0, gp, "_nullable", 0, he, "_number", 0, ga, "_optional", 0, hd, "_overwrite", 0, gV, "_pipe", 0, hj, "_positive", 0, gB, "_promise", 0, hn, "_properties", 0, gT, "_property", 0, gS, "_readonly", 0, hk, "_record", 0, g5, "_refine", 0, hp, "_regex", 0, gM, "_set", 0, g7, "_size", 0, gI, "_slugify", 0, g$, "_startsWith", 0, gQ, "_string", 0, fG, "_stringFormat", 0, hv, "_stringbool", 0, hu, "_success", 0, hh, "_superRefine", 0, hq, "_symbol", 0, gn, "_templateLiteral", 0, hl, "_toLowerCase", 0, gY, "_toUpperCase", 0, gZ, "_transform", 0, hc, "_trim", 0, gX, "_tuple", 0, g4, "_uint32", 0, gg, "_uint64", 0, gm, "_ulid", 0, fT, "_undefined", 0, go, "_union", 0, g0, "_unknown", 0, gr, "_uppercase", 0, gO, "_url", 0, fO, "_uuid", 0, fK, "_uuidv4", 0, fL, "_uuidv6", 0, fM, "_uuidv7", 0, fN, "_void", 0, gt, "_xid", 0, fU, "_xor", 0, g1, "describe", 0, hs, "meta", 0, ht], 880002), a.i(880002);
        let hC = new Set(["type", "properties", "required", "additionalProperties"]),
            hD = ["oneOf", "anyOf"];

        function hE(a) {
            let b = a.additionalProperties;
            return void 0 === b || !1 === b || "object" != typeof b || null === b ? null : Object.keys(b).length ? b : null
        }

        function hF(a) {
            let b = [];
            for (let c of a) {
                if ("object" != typeof c || "object" !== c.type) return null;
                for (let a in c)
                    if (!hC.has(a)) return null;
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
                        let b = null != (g = null == (h = c.properties) ? void 0 : h[d]) ? g : hE(c);
                        null != b && (a.some(a => JSON.stringify(a) === JSON.stringify(b)) || a.push(b))
                    }
                    D(c, d, 1 === a.length ? a[0] : null != (f = hF(a)) ? f : {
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
                    let b = hE(c);
                    b && !a.some(a => JSON.stringify(a) === JSON.stringify(b)) && a.push(b)
                }
                1 === a.length ? i.additionalProperties = a[0] : a.length > 1 && (i.additionalProperties = {
                    allOf: a
                })
            }
            return i
        }

        function hG(a, b) {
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
                    if (d.$ref && ("draft-07" === a.target || "draft-04" === a.target || "openapi-3.0" === a.target) ? (g.allOf = null != (e = g.allOf) ? e : [], g.allOf.push(d)) : hw(g, d), hw(g, h), b._zod.parent === i)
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
                            for (let b of hC)
                                if (b in a) return;
                            let c = b.filter(a => hD.some(b => Array.isArray(a[b]))),
                                d = null;
                            if (c.length) {
                                let a = c[0],
                                    e = hD.find(b => Array.isArray(a[b]));
                                if (1 !== Object.keys(a).length) return;
                                let f = b.filter(b => b !== a),
                                    g = a[e].map(a => hF([...f, a]));
                                if (g.some(a => !a)) return;
                                d = {
                                    [e]: g
                                }
                            } else d = hF(b);
                            d && (delete a.allOf, hw(a, d))
                        }(a)
                }
            }
            let m = {};
            if ("draft-2020-12" === a.target ? m.$schema = "https://json-schema.org/draft/2020-12/schema" : "draft-07" === a.target ? m.$schema = "http://json-schema.org/draft-07/schema#" : "draft-04" === a.target ? m.$schema = "http://json-schema.org/draft-04/schema#" : a.target, null == (e = a.external) ? void 0 : e.uri) {
                let c = null == (j = a.external.registry.get(b)) ? void 0 : j.id;
                if (!c) throw Error("Schema is missing an `id` property");
                m.$id = a.external.uri(c)
            }
            hw(m, k.defId ? k.schema : null != (c = k.def) ? c : k.schema);
            let n = null == (f = a.metadataRegistry.get(b)) ? void 0 : f.id;
            void 0 !== n && m.id === n && delete m.id;
            let o = null != (d = null == (g = a.external) ? void 0 : g.defs) ? d : {};
            if (!a.external || a.sharedEmitDoneFor !== a.external)
                for (let b of a.seen.entries()) {
                    let a = b[1];
                    a.def && a.defId && (a.def.id === a.defId && delete a.def.id, D(o, a.defId, a.def))
                }
            a.external && (a.sharedEmitDoneFor = a.external), a.external || Object.keys(o).length > 0 && ("draft-2020-12" === a.target ? m.$defs = o : m.definitions = o);
            try {
                let c = JSON.parse(JSON.stringify(m));
                return Object.defineProperty(c, "~standard", {
                    value: {
                        ...b["~standard"],
                        jsonSchema: {
                            input: hI(b, "input", a.processors),
                            output: hI(b, "output", a.processors)
                        }
                    },
                    enumerable: !1,
                    writable: !1
                }), c
            } catch (a) {
                throw Error("Error converting schema to JSON.")
            }
        }
        let hH = function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return c => {
                    let d = hx({
                        ...c,
                        processors: b
                    });
                    return hz(a, d), hB(d, a), hG(d, a)
                }
            },
            hI = function(a, b) {
                let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                return d => {
                    let {
                        libraryOptions: e,
                        target: f
                    } = null != d ? d : {}, g = hx({
                        ...null != e ? e : {},
                        target: f,
                        io: b,
                        processors: c
                    });
                    return hz(a, g), hB(g, a), hG(g, a)
                }
            };
        a.s(["createStandardJSONSchemaMethod", 0, hI, "createToJSONSchemaMethod", 0, hH, "extractDefs", 0, hB, "finalize", 0, hG, "handleUnrepresentable", 0, hy, "initializeContext", 0, hx, "process", 0, hz, "processSchema", 0, hz], 806499), a.i(806499);
        let hJ = (a, b, c) => {
                (void 0 === a[b] || c > a[b]) && (a[b] = c)
            },
            hK = (a, b, c) => {
                (void 0 === a[b] || c < a[b]) && (a[b] = c)
            },
            hL = (a, b) => {
                hJ(a, "minimum", b), hK(a, "maximum", b)
            },
            hM = (a, b) => {
                null != a.multipleOf || (a.multipleOf = []), a.multipleOf.includes(b) || a.multipleOf.push(b)
            },
            hN = (a, b) => {
                null != a.patterns || (a.patterns = new Set), a.patterns.add(b)
            },
            hO = (a, b) => {
                a.mime = a.mime ? a.mime.filter(a => b.includes(a)) : [...b]
            },
            hP = (a, b) => {
                a.format = b, b.includes("int") && (a.isInt = !0)
            },
            hQ = (a, b) => hJ(a, "minimum", b.minimum),
            hR = (a, b) => hK(a, "maximum", b.maximum),
            hS = a => (b, c) => {
                hP(b, c.format);
                let [d, e] = a[c.format];
                hJ(b, "minimum", d), hK(b, "maximum", e)
            },
            hT = {
                greater_than: (a, b) => hJ(a, b.inclusive ? "minimum" : "exclusiveMinimum", b.value),
                less_than: (a, b) => hK(a, b.inclusive ? "maximum" : "exclusiveMaximum", b.value),
                multiple_of: (a, b) => hM(a, b.value),
                number_format: hS(ad),
                bigint_format: hS(ae),
                min_length: hQ,
                max_length: hR,
                length_equals: (a, b) => hL(a, b.length),
                min_size: hQ,
                max_size: hR,
                size_equals: (a, b) => hL(a, b.size),
                string_format: (a, b) => {
                    hP(a, b.format), b.pattern && hN(a, b.pattern), ("base64" === b.format || "base64url" === b.format) && (a.contentEncoding = b.format), (b.local || -1 === b.precision) && (a.laxFormat = !0)
                },
                mime_type: (a, b) => hO(a, b.mime)
            };

        function hU(a) {
            var b, c, d, e;
            let f = {},
                g = a._zod.def;
            for (let d of a._zod.traits.has("$ZodCheck") ? [a, ...null != (b = g.checks) ? b : []] : null != (c = g.checks) ? c : []) null == (e = hT[d._zod.def.check]) || e.call(hT, f, d._zod.def);
            let h = a._zod.bag;
            for (let a of (void 0 !== h.minimum && hJ(f, "minimum", h.minimum), void 0 !== h.exclusiveMinimum && hJ(f, "exclusiveMinimum", h.exclusiveMinimum), void 0 !== h.maximum && hK(f, "maximum", h.maximum), void 0 !== h.exclusiveMaximum && hK(f, "exclusiveMaximum", h.exclusiveMaximum), void 0 !== h.multipleOf && hM(f, h.multipleOf), void 0 !== h.format && (null != f.format || (f.format = h.format), h.format.includes("int") && (f.isInt = !0)), h.mime && hO(f, h.mime), null != (d = h.patterns) ? d : [])) hN(f, a);
            return f
        }
        let hV = {
                guid: "uuid",
                url: "uri",
                datetime: "date-time",
                json_string: "json-string",
                regex: ""
            },
            hW = new Map([
                [dC, be],
                [dE, bf]
            ]),
            hX = a => {
                var b;
                return null != (b = hW.get(a)) ? b : a
            },
            hY = (a, b, c, d) => {
                c.type = "string";
                let {
                    minimum: e,
                    maximum: f,
                    format: g,
                    patterns: h,
                    contentEncoding: i,
                    laxFormat: j
                } = hU(a);
                if ("number" == typeof e && (c.minLength = e), "number" == typeof f && (c.maxLength = f), g) {
                    var k;
                    c.format = null != (k = hV[g]) ? k : g, "" === c.format && delete c.format, ("time" === g || j) && delete c.format
                }
                if (i && (c.contentEncoding = i), h && h.size > 0) {
                    let a = [...h].map(hX);
                    1 === a.length ? c.pattern = a[0].source : a.length > 1 && (c.allOf = [...a.map(a => ({
                        ..."draft-07" === b.target || "draft-04" === b.target || "openapi-3.0" === b.target ? {
                            type: "string"
                        } : {},
                        pattern: a.source
                    }))])
                }
            },
            hZ = (a, b, c, d) => {
                let {
                    minimum: e,
                    maximum: f,
                    multipleOf: g,
                    exclusiveMaximum: h,
                    exclusiveMinimum: i,
                    isInt: j
                } = hU(a);
                c.type = j ? "integer" : "number";
                let k = "number" == typeof i && i >= (null != e ? e : -1 / 0),
                    l = "number" == typeof h && h <= (null != f ? f : 1 / 0),
                    m = "draft-04" === b.target || "openapi-3.0" === b.target;
                if (k ? m ? (c.minimum = i, c.exclusiveMinimum = !0) : c.exclusiveMinimum = i : "number" == typeof e && (c.minimum = e), l ? m ? (c.maximum = h, c.exclusiveMaximum = !0) : c.exclusiveMaximum = h : "number" == typeof f && (c.maximum = f), g) {
                    var n;
                    let e = new Set;
                    for (let f of g) Number.isFinite(f) && 0 !== f ? e.add(Math.abs(f)) : hy(a, b, c, d, "A multipleOf divisor of ".concat(f, " cannot be represented in JSON Schema"));
                    let [f, ...h] = e;
                    void 0 !== f && (c.multipleOf = f), h.length && (c.allOf = [...null != (n = c.allOf) ? n : [], ...h.map(a => ({
                        multipleOf: a
                    }))])
                }
            },
            h$ = (a, b, c, d) => {
                c.type = "boolean"
            },
            h_ = (a, b, c, d) => {
                hy(a, b, c, d, "BigInt cannot be represented in JSON Schema")
            },
            h0 = (a, b, c, d) => {
                hy(a, b, c, d, "Symbols cannot be represented in JSON Schema")
            },
            h1 = (a, b, c, d) => {
                "openapi-3.0" === b.target ? (c.type = "string", c.nullable = !0, c.enum = [null]) : c.type = "null"
            },
            h2 = (a, b, c, d) => {
                hy(a, b, c, d, "Undefined cannot be represented in JSON Schema")
            },
            h3 = (a, b, c, d) => {
                hy(a, b, c, d, "Void cannot be represented in JSON Schema")
            },
            h4 = (a, b, c, d) => {
                c.not = {}
            },
            h5 = (a, b, c, d) => {},
            h6 = (a, b, c, d) => {},
            h7 = (a, b, c, d) => {
                hy(a, b, c, d, "Date cannot be represented in JSON Schema")
            },
            h8 = (a, b, c, d) => {
                let e = s(a._zod.def.entries);
                if (0 === e.length) {
                    c.not = {};
                    return
                }
                e.every(a => "number" == typeof a) && (c.type = "number"), e.every(a => "string" == typeof a) && (c.type = "string"), c.enum = e
            },
            h9 = (a, b, c, d) => {
                let e = a._zod.def;
                if (0 === e.values.length) {
                    c.not = {};
                    return
                }
                let f = [];
                for (let g of e.values)
                    if (void 0 === g) {
                        if (hy(a, b, c, d, "Literal `undefined` cannot be represented in JSON Schema")) return
                    } else if ("bigint" == typeof g) {
                    if (hy(a, b, c, d, "BigInt literals cannot be represented in JSON Schema")) return;
                    f.push(Number(g))
                } else f.push(g);
                if (0 === f.length);
                else if (1 === f.length) {
                    let a = f[0];
                    c.type = null === a ? "null" : typeof a, "draft-04" === b.target || "openapi-3.0" === b.target ? c.enum = [a] : c.const = a
                } else f.every(a => "number" == typeof a) && (c.type = "number"), f.every(a => "string" == typeof a) && (c.type = "string"), f.every(a => "boolean" == typeof a) && (c.type = "boolean"), f.every(a => null === a) && (c.type = "null"), c.enum = f
            },
            ia = (a, b, c, d) => {
                hy(a, b, c, d, "NaN cannot be represented in JSON Schema")
            },
            ib = (a, b, c, d) => {
                let e = a._zod.pattern;
                if (!e) throw Error("Pattern not found in template literal");
                c.type = "string", c.pattern = e.source
            },
            ic = (a, b, c, d) => {
                c.type = "string", c.format = "binary", c.contentEncoding = "binary";
                let {
                    minimum: e,
                    maximum: f,
                    mime: g
                } = hU(a);
                void 0 !== e && (c.minLength = e), void 0 !== f && (c.maxLength = f), g && (0 === g.length ? c.not = {} : 1 === g.length ? c.contentMediaType = g[0] : c.anyOf = g.map(a => ({
                    contentMediaType: a
                })))
            },
            id = (a, b, c, d) => {
                c.type = "boolean"
            },
            ie = (a, b, c, d) => {
                hy(a, b, c, d, "Custom types cannot be represented in JSON Schema")
            },
            ig = (a, b, c, d) => {
                hy(a, b, c, d, "Function types cannot be represented in JSON Schema")
            },
            ih = (a, b, c, d) => {
                hy(a, b, c, d, "Transforms cannot be represented in JSON Schema")
            },
            ii = (a, b, c, d) => {
                hy(a, b, c, d, "Map cannot be represented in JSON Schema")
            },
            ij = (a, b, c, d) => {
                hy(a, b, c, d, "Set cannot be represented in JSON Schema")
            },
            ik = (a, b, c, d) => {
                let e = a._zod.def,
                    {
                        minimum: f,
                        maximum: g
                    } = hU(a);
                "number" == typeof f && (c.minItems = f), "number" == typeof g && (c.maxItems = g), c.type = "array", c.items = hz(e.element, b, {
                    ...d,
                    path: [...d.path, "items"]
                })
            };

        function il(a) {
            let b = a._zod.def;
            return "pipe" === b.type && b.in._zod.traits.has("$ZodTransform") ? il(b.out) : "catch" === b.type ? il(b.innerType) : a._zod.optin
        }
        let im = (a, b, c, d) => {
                var e;
                let f = a._zod.def,
                    g = f.shape;
                if (Object.getOwnPropertySymbols(g).length && hy(a, b, c, d, "Symbol keys cannot be represented in JSON Schema")) return;
                for (let a in c.type = "object", c.properties = {}, g) D(c.properties, a, hz(g[a], b, {
                    ...d,
                    path: [...d.path, "properties", a]
                }));
                let h = [];
                for (let a of Object.keys(g)) {
                    let c = f.shape[a];
                    ("input" === b.io ? void 0 === il(c) : void 0 === c._zod.optout) && h.push(a)
                }
                h.length > 0 && (c.required = h), (null == (e = f.catchall) ? void 0 : e._zod.def.type) === "never" ? c.additionalProperties = !1 : f.catchall ? f.catchall && (c.additionalProperties = hz(f.catchall, b, {
                    ...d,
                    path: [...d.path, "additionalProperties"]
                })) : "output" === b.io && (c.additionalProperties = !1)
            },
            io = (a, b, c, d) => {
                let e = a._zod.def,
                    f = !1 === e.inclusive,
                    g = e.options.map((a, c) => hz(a, b, {
                        ...d,
                        path: [...d.path, f ? "oneOf" : "anyOf", c]
                    }));
                f ? c.oneOf = g : c.anyOf = g
            },
            ip = (a, b, c, d) => {
                let e = a._zod.def,
                    f = hz(e.left, b, {
                        ...d,
                        path: [...d.path, "allOf", 0]
                    }),
                    g = hz(e.right, b, {
                        ...d,
                        path: [...d.path, "allOf", 1]
                    }),
                    h = a => "allOf" in a && 1 === Object.keys(a).length,
                    i = [...h(f) ? f.allOf : [f], ...h(g) ? g.allOf : [g]];
                c.allOf = i, b.intersections.push(i)
            },
            iq = (a, b, c, d) => {
                let e = a._zod.def;
                c.type = "array";
                let f = "draft-2020-12" === b.target ? "prefixItems" : "items",
                    g = "draft-2020-12" === b.target || "openapi-3.0" === b.target ? "items" : "additionalItems",
                    h = e.items.map((a, c) => hz(a, b, {
                        ...d,
                        path: [...d.path, f, c]
                    })),
                    i = e.rest ? hz(e.rest, b, {
                        ...d,
                        path: [...d.path, g, ..."openapi-3.0" === b.target ? [e.items.length] : []]
                    }) : null,
                    j = e.items.length;
                for (; j > 0;) {
                    let a = e.items[j - 1];
                    if (!("input" === b.io ? void 0 !== il(a) : "optional" === a._zod.optout)) break;
                    j--
                }
                let k = e.items.length,
                    l = !e.rest;
                "draft-2020-12" === b.target ? (c.prefixItems = h, l ? c.items = !1 : i && (c.items = i)) : "openapi-3.0" === b.target ? (c.items = {
                    anyOf: h
                }, i && c.items.anyOf.push(i)) : (c.items = h, l ? c.additionalItems = !1 : i && (c.additionalItems = i)), j > 0 && (c.minItems = j), l && (c.maxItems = k);
                let {
                    minimum: m,
                    maximum: n
                } = hU(a);
                "number" == typeof m && (c.minItems = m), "number" == typeof n && (c.maxItems = n)
            },
            ir = new WeakMap,
            is = (a, b, c, d) => {
                let e = a._zod.def;
                c.type = "object";
                let f = e.keyType,
                    g = hU(f).patterns;
                if ("loose" === e.mode && g && g.size > 0) {
                    let a = hz(e.valueType, b, {
                        ...d,
                        path: [...d.path, "patternProperties", "*"]
                    });
                    for (let b of (c.patternProperties = {}, g)) D(c.patternProperties, hX(b).source, a)
                } else {
                    if ("draft-07" === b.target || "draft-2020-12" === b.target) {
                        c.propertyNames = hz(e.keyType, b, {
                            ...d,
                            path: [...d.path, "propertyNames"]
                        });
                        let f = ir.get(b);
                        f || (f = [], ir.set(b, f), b.deferred.push(() => (function(a) {
                            var b, c, d;
                            let e = new Map;
                            for (let b of a.seen.values()) b.def && !e.has(b.schema) && e.set(b.schema, b);
                            let f = new Map;
                            for (let g of null != (b = ir.get(a)) ? b : []) {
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
                                    return q.enum ? q.enum = q.enum.map(a => "number" == typeof a ? String(a) : a) : "number" == typeof q.const && (q.const = String(q.const)), h && (q.type = "string", i || (q.pattern = (g.includes("number") ? bt : bs).source)), q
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
                    c.additionalProperties = hz(e.valueType, b, {
                        ...d,
                        path: [...d.path, "additionalProperties"]
                    })
                }
                let h = f._zod.values,
                    i = "input" === b.io && void 0 !== il(e.valueType);
                if (h && !e.partial && !i) {
                    let a = [...h].filter(a => "string" == typeof a || "number" == typeof a);
                    a.length > 0 && (c.required = a.map(String))
                }
            },
            it = (a, b, c, d) => {
                let e = a._zod.def,
                    f = hz(e.innerType, b, d),
                    g = b.seen.get(a);
                "openapi-3.0" === b.target ? (g.ref = e.innerType, c.nullable = !0) : c.anyOf = [f, {
                    type: "null"
                }]
            },
            iu = (a, b, c, d) => {
                let e = a._zod.def;
                hz(e.innerType, b, d), b.seen.get(a).ref = e.innerType
            },
            iv = Symbol();

        function iw(a, b, c, d, e) {
            let f = !1,
                g = JSON.stringify(a, (a, b) => "bigint" != typeof b ? b : (f = !0, null));
            return f ? (hy(b, c, d, e, "BigInt defaults cannot be represented in JSON Schema"), iv) : JSON.parse(g)
        }
        let ix = (a, b, c, d) => {
                let e = a._zod.def;
                hz(e.innerType, b, d), b.seen.get(a).ref = e.innerType;
                let f = iw(e.defaultValue, a, b, c, d);
                f !== iv && (c.default = f)
            },
            iy = (a, b, c, d) => {
                let e = a._zod.def;
                if (hz(e.innerType, b, d), b.seen.get(a).ref = e.innerType, "input" !== b.io) return;
                let f = iw(e.defaultValue, a, b, c, d);
                f !== iv && (c._prefault = f)
            },
            iz = (a, b, c, d) => {
                let e, f = a._zod.def;
                hz(f.innerType, b, d), b.seen.get(a).ref = f.innerType;
                try {
                    e = f.catchValue(void 0)
                } catch (e) {
                    hy(a, b, c, d, "Dynamic catch values are not supported in JSON Schema");
                    return
                }
                c.default = e
            },
            iA = (a, b, c, d) => {
                let e = a._zod.def,
                    f = e.in._zod.traits.has("$ZodTransform"),
                    g = "input" === b.io ? f ? e.out : e.in : e.out;
                hz(g, b, d), b.seen.get(a).ref = g
            },
            iB = (a, b, c, d) => {
                let e = a._zod.def;
                hz(e.innerType, b, d), b.seen.get(a).ref = e.innerType, c.readOnly = !0
            },
            iC = (a, b, c, d) => {
                let e = a._zod.def;
                hz(e.innerType, b, d), b.seen.get(a).ref = e.innerType
            },
            iD = (a, b, c, d) => {
                let e = a._zod.def;
                hz(e.innerType, b, d), b.seen.get(a).ref = e.innerType
            },
            iE = (a, b, c, d) => {
                let e = a._zod.innerType;
                hz(e, b, d), b.seen.get(a).ref = e
            },
            iF = {
                string: hY,
                number: hZ,
                boolean: h$,
                bigint: h_,
                symbol: h0,
                null: h1,
                undefined: h2,
                void: h3,
                never: h4,
                any: h5,
                unknown: h6,
                date: h7,
                enum: h8,
                literal: h9,
                nan: ia,
                template_literal: ib,
                file: ic,
                success: id,
                custom: ie,
                function: ig,
                transform: ih,
                map: ii,
                set: ij,
                array: ik,
                object: im,
                union: io,
                intersection: ip,
                tuple: iq,
                record: is,
                nullable: it,
                nonoptional: iu,
                default: ix,
                prefault: iy,
                catch: iz,
                pipe: iA,
                readonly: iB,
                promise: iC,
                optional: iD,
                lazy: iE
            };

        function iG(a, b) {
            if ("_idmap" in a) {
                let c = hx({
                        ...b,
                        processors: iF
                    }),
                    d = {};
                for (let b of a._idmap.entries()) {
                    let [a, d] = b;
                    hz(d, c)
                }
                let e = {};
                for (let f of (c.external = {
                        registry: a,
                        uri: null == b ? void 0 : b.uri,
                        defs: d
                    }, a._idmap.entries())) {
                    let [a, b] = f;
                    hB(c, b), D(e, a, hG(c, b))
                }
                return Object.keys(d).length > 0 && (e.__shared = {
                    ["draft-2020-12" === c.target ? "$defs" : "definitions"]: d
                }), {
                    schemas: e
                }
            }
            let c = hx({
                ...b,
                processors: iF
            });
            return hz(a, c), hB(c, a), hG(c, a)
        }
        a.s(["$", 0, ig, "A", 0, io, "B", 0, ic, "C", 0, ia, "D", 0, hY, "E", 0, hU, "F", 0, iC, "G", 0, ik, "H", 0, ij, "I", 0, h3, "J", 0, ib, "L", 0, im, "N", 0, iq, "O", 0, iF, "P", 0, iD, "Q", 0, iB, "R", 0, h8, "Y", 0, hZ, "_", 0, ih, "b", 0, h_, "c", 0, h$, "d", 0, is, "e", 0, it, "g", 0, h2, "i", 0, iE, "j", 0, h9, "k", 0, h5, "l", 0, iu, "m", 0, h1, "n", 0, h7, "o", 0, h4, "p", 0, id, "q", 0, h0, "r", 0, iy, "s", 0, h6, "t", 0, ie, "u", 0, ix, "v", 0, ii, "w", 0, iA, "x", 0, iz, "y", 0, ip, "z", 0, iG], 879376), a.s(["$ZodAny", 0, dY, "$ZodArray", 0, d2, "$ZodAsyncError", 0, i, "$ZodBase64", 0, dD, "$ZodBase64URL", 0, dG, "$ZodBigInt", 0, dT, "$ZodBigIntFormat", 0, dU, "$ZodBoolean", 0, dS, "$ZodCIDRv4", 0, dy, "$ZodCIDRv6", 0, dA, "$ZodCUID", 0, dj, "$ZodCUID2", 0, dk, "$ZodCatch", 0, eH, "$ZodCheck", 0, cA, "$ZodCheckBigIntFormat", 0, cI, "$ZodCheckEndsWith", 0, cV, "$ZodCheckGreaterThan", 0, cF, "$ZodCheckIncludes", 0, cT, "$ZodCheckLengthEquals", 0, cO, "$ZodCheckLessThan", 0, cE, "$ZodCheckLowerCase", 0, cR, "$ZodCheckMaxLength", 0, cM, "$ZodCheckMaxSize", 0, cJ, "$ZodCheckMimeType", 0, cZ, "$ZodCheckMinLength", 0, cN, "$ZodCheckMinSize", 0, cK, "$ZodCheckMultipleOf", 0, cG, "$ZodCheckNumberFormat", 0, cH, "$ZodCheckOverwrite", 0, c$, "$ZodCheckProperties", 0, cY, "$ZodCheckProperty", 0, cX, "$ZodCheckRegex", 0, cQ, "$ZodCheckSizeEquals", 0, cL, "$ZodCheckStartsWith", 0, cU, "$ZodCheckStringFormat", 0, cP, "$ZodCheckUpperCase", 0, cS, "$ZodCodec", 0, eL, "$ZodCreditCard", 0, dK, "$ZodCustom", 0, eV, "$ZodCustomStringFormat", 0, dP, "$ZodCyclicError", 0, eX, "$ZodDate", 0, d0, "$ZodDefault", 0, eA, "$ZodDiscriminatedUnion", 0, ef, "$ZodE164", 0, dH, "$ZodEmail", 0, c8, "$ZodEmoji", 0, dh, "$ZodEncodeError", 0, j, "$ZodEnum", 0, es, "$ZodError", 0, b_, "$ZodExactOptional", 0, ey, "$ZodFile", 0, eu, "$ZodFunction", 0, eS, "$ZodGUID", 0, c6, "$ZodIBAN", 0, dM, "$ZodIPv4", 0, dt, "$ZodIPv6", 0, dw, "$ZodISODate", 0, dq, "$ZodISODateTime", 0, dp, "$ZodISODuration", 0, ds, "$ZodISOTime", 0, dr, "$ZodIntersection", 0, eg, "$ZodJWT", 0, dO, "$ZodKSUID", 0, dn, "$ZodLazy", 0, eU, "$ZodLiteral", 0, et, "$ZodMAC", 0, dx, "$ZodMap", 0, eo, "$ZodNaN", 0, eI, "$ZodNanoID", 0, di, "$ZodNever", 0, d$, "$ZodNonOptional", 0, eD, "$ZodNull", 0, dX, "$ZodNullable", 0, ez, "$ZodNumber", 0, dQ, "$ZodNumberFormat", 0, dR, "$ZodObject", 0, d7, "$ZodObjectJIT", 0, d8, "$ZodOptional", 0, ex, "$ZodPipe", 0, eJ, "$ZodPrefault", 0, eC, "$ZodPreprocess", 0, eO, "$ZodPromise", 0, eT, "$ZodReadonly", 0, eP, "$ZodRealError", 0, b0, "$ZodRecord", 0, en, "$ZodRegistry", 0, e9, "$ZodSet", 0, eq, "$ZodString", 0, c4, "$ZodStringFormat", 0, c5, "$ZodSuccess", 0, eF, "$ZodSymbol", 0, dV, "$ZodTemplateLiteral", 0, eR, "$ZodTransform", 0, ev, "$ZodTuple", 0, ej, "$ZodType", 0, c1, "$ZodULID", 0, dl, "$ZodURL", 0, dg, "$ZodUUID", 0, c7, "$ZodUndefined", 0, dW, "$ZodUnion", 0, ea, "$ZodUnknown", 0, dZ, "$ZodVoid", 0, d_, "$ZodXID", 0, dm, "$ZodXor", 0, ec, "$brand", 0, h, "$constructor", 0, g, "$input", 0, e8, "$output", 0, e7, "Doc", 0, c_, "INVALID", 0, fc, "JSONSchema", 0, bW, "JSONSchemaGenerator", 0, class {
            get metadataRegistry() {
                return this.ctx.metadataRegistry
            }
            get target() {
                return this.ctx.target
            }
            get unrepresentable() {
                return this.ctx.unrepresentable
            }
            get override() {
                return this.ctx.override
            }
            get io() {
                return this.ctx.io
            }
            get counter() {
                return this.ctx.counter
            }
            set counter(a) {
                this.ctx.counter = a
            }
            get seen() {
                return this.ctx.seen
            }
            process(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {
                    path: [],
                    schemaPath: []
                };
                return hz(a, this.ctx, b)
            }
            emit(a, b) {
                b && (b.cycles && (this.ctx.cycles = b.cycles), b.reused && (this.ctx.reused = b.reused), b.external && (this.ctx.external = b.external)), this.ctx.sharedDefsExtractedFor = void 0, this.ctx.sharedEmitDoneFor = void 0, hB(this.ctx, a);
                let {
                    "~standard": c,
                    ...d
                } = hG(this.ctx, a);
                return d
            }
            constructor(a) {
                var b;
                let c = null != (b = null == a ? void 0 : a.target) ? b : "draft-2020-12";
                "draft-4" === c && (c = "draft-04"), "draft-7" === c && (c = "draft-07"), this.ctx = hx({
                    processors: iF,
                    target: c,
                    ...(null == a ? void 0 : a.metadata) && {
                        metadata: a.metadata
                    },
                    ...(null == a ? void 0 : a.unrepresentable) && {
                        unrepresentable: a.unrepresentable
                    },
                    ...(null == a ? void 0 : a.override) && {
                        override: a.override
                    },
                    ...(null == a ? void 0 : a.io) && {
                        io: a.io
                    }
                })
            }
        }, "NEVER", 0, d, "TimePrecision", 0, f5, "URL_BAD_FORMAT", 0, 1, "URL_UNPARSEABLE", 0, 2, "ZodCompileAsyncError", 0, fe, "ZodCompileUnsupportedError", 0, ff, "_any", 0, gq, "_array", 0, g_, "_base64", 0, f_, "_base64url", 0, f0, "_bigint", 0, gj, "_boolean", 0, gh, "_catch", 0, hi, "_check", 0, hr, "_cidrv4", 0, fZ, "_cidrv6", 0, f$, "_coercedBigint", 0, gk, "_coercedBoolean", 0, gi, "_coercedDate", 0, gv, "_coercedNumber", 0, gb, "_coercedString", 0, fH, "_creditCard", 0, f2, "_cuid", 0, fR, "_cuid2", 0, fS, "_custom", 0, ho, "_date", 0, gu, "_decode", 0, cm, "_decodeAsync", 0, cq, "_default", 0, hf, "_discriminatedUnion", 0, g2, "_e164", 0, f1, "_email", 0, fI, "_emoji", 0, fP, "_encode", 0, ck, "_encodeAsync", 0, co, "_endsWith", 0, gR, "_enum", 0, g8, "_file", 0, hb, "_float32", 0, gd, "_float64", 0, ge, "_gt", 0, gz, "_gte", 0, gA, "_guid", 0, fJ, "_iban", 0, f3, "_includes", 0, gP, "_int", 0, gc, "_int32", 0, gf, "_int64", 0, gl, "_intersection", 0, g3, "_ipv4", 0, fW, "_ipv6", 0, fX, "_isoDate", 0, f7, "_isoDateTime", 0, f6, "_isoDuration", 0, f9, "_isoTime", 0, f8, "_jwt", 0, f4, "_ksuid", 0, fV, "_lazy", 0, hm, "_length", 0, gL, "_literal", 0, ha, "_lowercase", 0, gN, "_lt", 0, gx, "_lte", 0, gy, "_mac", 0, fY, "_map", 0, g6, "_max", 0, gy, "_maxLength", 0, gJ, "_maxSize", 0, gG, "_mime", 0, gU, "_min", 0, gA, "_minLength", 0, gK, "_minSize", 0, gH, "_multipleOf", 0, gF, "_nan", 0, gw, "_nanoid", 0, fQ, "_nativeEnum", 0, g9, "_negative", 0, gC, "_never", 0, gs, "_nonnegative", 0, gE, "_nonoptional", 0, hg, "_nonpositive", 0, gD, "_normalize", 0, gW, "_null", 0, gp, "_nullable", 0, he, "_number", 0, ga, "_optional", 0, hd, "_overwrite", 0, gV, "_parse", 0, b7, "_parseAsync", 0, b9, "_pipe", 0, hj, "_positive", 0, gB, "_promise", 0, hn, "_properties", 0, gT, "_property", 0, gS, "_readonly", 0, hk, "_record", 0, g5, "_refine", 0, hp, "_regex", 0, gM, "_safeDecode", 0, cu, "_safeDecodeAsync", 0, cy, "_safeEncode", 0, cs, "_safeEncodeAsync", 0, cw, "_safeParse", 0, cb, "_safeParseAsync", 0, ce, "_set", 0, g7, "_size", 0, gI, "_slugify", 0, g$, "_startsWith", 0, gQ, "_string", 0, fG, "_stringFormat", 0, hv, "_stringbool", 0, hu, "_success", 0, hh, "_superRefine", 0, hq, "_symbol", 0, gn, "_templateLiteral", 0, hl, "_toLowerCase", 0, gY, "_toUpperCase", 0, gZ, "_transform", 0, hc, "_trim", 0, gX, "_tuple", 0, g4, "_uint32", 0, gg, "_uint64", 0, gm, "_ulid", 0, fT, "_undefined", 0, go, "_union", 0, g0, "_unknown", 0, gr, "_uppercase", 0, gO, "_url", 0, fO, "_uuid", 0, fK, "_uuidv4", 0, fL, "_uuidv6", 0, fM, "_uuidv7", 0, fN, "_void", 0, gt, "_xid", 0, fU, "_xor", 0, g1, "base64Charset", 0, dC, "base64urlCharset", 0, dE, "canParseURL", 0, c9, "clone", 0, $, "compile", 0, fg, "compileFn", 0, fi, "config", 0, l, "createStandardJSONSchemaMethod", 0, hI, "createToJSONSchemaMethod", 0, hH, "decode", 0, cn, "decodeAsync", 0, cr, "describe", 0, hs, "encode", 0, cl, "encodeAsync", 0, cp, "extractDefs", 0, hB, "finalize", 0, hG, "flattenError", 0, b1, "formatError", 0, b2, "getDiscriminatedOption", 0, ed, "globalConfig", 0, k, "globalRegistry", 0, fb, "handleUnrepresentable", 0, hy, "initializeContext", 0, hx, "isBackEdge", 0, e6, "isRecursiveSchema", 0, e2, "isValidBase64", 0, dB, "isValidBase64URL", 0, dF, "isValidCIDRv6", 0, dz, "isValidCreditCard", 0, dJ, "isValidIBAN", 0, dL, "isValidIPv6", 0, dv, "isValidJWT", 0, dN, "locales", 0, bV, "memoizer", 0, e5, "mergeValues", 0, eh, "meta", 0, ht, "parse", 0, b8, "parseAsync", 0, ca, "parseURLObject", 0, db, "prettifyError", 0, b5, "process", 0, hz, "processSchema", 0, hz, "regexes", 0, bL, "registry", 0, fa, "safeDecode", 0, cv, "safeDecodeAsync", 0, cz, "safeEncode", 0, ct, "safeEncodeAsync", 0, cx, "safeParse", 0, cc, "safeParseAsync", 0, cf, "standardProps", 0, c3, "stripTabAndNewline", 0, dd, "toDotPath", 0, b4, "toJSONSchema", 0, iG, "toZod", 0, o, "treeifyError", 0, b3, "urlHostnameOk", 0, de, "urlProtocolOk", 0, df, "util", 0, aU, "validate", 0, ci, "validateAsync", 0, cj, "validateURL", 0, da, "version", 0, c0, "withParser", 0, fh], 895517), a.i(895517);
        var iH = bL;
        a.s(["f", 0, iH], 223280);
        var iH = bL,
            iI = aU;
        a.s(["f", 0, iI], 575177);
        var iI = aU;
        a.s(["f", 0, gK], 620331);
        let iJ = new WeakSet([Object.prototype, Error.prototype]);

        function iK(a, b, c) {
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
        let iL = g("ZodError", (a, b) => {
            b_.init(a, b), a.name = "ZodError";
            let c = Object.getPrototypeOf(a);
            iJ.has(c) || (iJ.add(c), iK(c, "format", a => b => b2(a, b)), iK(c, "flatten", a => b => b1(a, b)), iK(c, "addIssue", a => b => {
                a.issues.push(b), a.message = JSON.stringify(a.issues, u, 2)
            }), iK(c, "addIssues", a => b => {
                a.issues.push(...b), a.message = JSON.stringify(a.issues, u, 2)
            }), Object.defineProperty(c, "isEmpty", {
                configurable: !0,
                enumerable: !1,
                get() {
                    return 0 === this.issues.length
                }
            }))
        }, void 0, {
            Parent: Error
        });
        a.s(["ZodRealError", 0, iL], 726411);
        let iM = b7(iL),
            iN = b9(iL),
            iO = cb(iL),
            iP = ce(iL),
            iQ = ck(iL),
            iR = cm(iL),
            iS = co(iL),
            iT = cq(iL),
            iU = cs(iL),
            iV = cu(iL),
            iW = cw(iL),
            iX = cy(iL);

        function iY() {
            k.memoizer || l({
                memoizer: e5()
            })
        }
        a.s(["$", 0, iV, "G", 0, iR, "W", 0, iS, "X", 0, iX, "a", 0, iT, "f", 0, iU, "j", 0, iW, "l", 0, iP, "p", 0, iO, "q", 0, iQ, "s", 0, iN, "x", 0, iM], 702800);
        let iZ = g("ZodType", (a, b) => (k.localeError || l(bN()), c1.init(a, b), a.def = b, a.type = b.type, a), {
                check() {
                    for (var a, b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                    let e = this.def;
                    return this.clone(aU.mergeDefs(e, {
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
                    return $(this, a, b)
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
                        return hp(kc, a, b)
                    }(a, b))
                },
                superRefine(a, b) {
                    return this.check(hq(a, b))
                },
                overwrite(a) {
                    return this.check(gV(a))
                },
                optional() {
                    return j$(this)
                },
                exactOptional() {
                    var a;
                    return a = this, new j_({
                        type: "optional",
                        innerType: a
                    })
                },
                nullable() {
                    return j1(this)
                },
                nullish() {
                    return j$(j1(this))
                },
                nonoptional(a) {
                    var b, c;
                    return b = this, c = a, new j4({
                        type: "nonoptional",
                        innerType: b,
                        ...aU.normalizeParams(c)
                    })
                },
                array() {
                    return jI(this)
                },
                or(a) {
                    return jN([this, a])
                },
                and(a) {
                    var b;
                    return b = this, new jQ({
                        type: "intersection",
                        left: b,
                        right: a
                    })
                },
                transform(a) {
                    return j7(this, jY(a))
                },
                default (a) {
                    var b, c;
                    return b = this, c = a, new j2({
                        type: "default",
                        innerType: b,
                        get defaultValue() {
                            return "function" == typeof c ? c() : aU.shallowClone(c)
                        }
                    })
                },
                prefault(a) {
                    var b, c;
                    return b = this, c = a, new j3({
                        type: "prefault",
                        innerType: b,
                        get defaultValue() {
                            return "function" == typeof c ? c() : aU.shallowClone(c)
                        }
                    })
                },
                catch (a) {
                    var b, c;
                    return b = this, new j5({
                        type: "catch",
                        innerType: b,
                        catchValue: "function" == typeof(c = a) ? c : iI.constantCatch(c)
                    })
                },
                pipe(a) {
                    return j7(this, a)
                },
                readonly() {
                    var a;
                    return a = this, new j9({
                        type: "readonly",
                        innerType: a
                    })
                },
                describe(a) {
                    let b = this.clone();
                    return fb.add(b, {
                        description: a
                    }), b
                },
                meta() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    if (0 === b.length) return fb.get(this);
                    let d = this.clone();
                    return fb.add(d, b[0]), d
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
                    return aU.hide(this, "~standard", {
                        ...c3(this),
                        jsonSchema: {
                            input: hI(this, "input"),
                            output: hI(this, "output")
                        }
                    })
                },
                set "~standard"(a) {
                    aU.own(this, "~standard", a)
                },
                parse: function a(b, c) {
                    return iM(this, b, c, {
                        callee: a
                    })
                },
                parseAsync: async function a(b, c) {
                    return await iN(this, b, c, {
                        callee: a
                    })
                },
                safeParse(a, b) {
                    return iO(this, a, b)
                },
                async safeParseAsync(a, b) {
                    return iP(this, a, b)
                },
                get spa() {
                    return null === this || void 0 === this ? void 0 : this.safeParseAsync
                },
                set spa(a) {
                    aU.own(this, "spa", a)
                },
                validate(a, b) {
                    return ci(this, a, b)
                },
                validateAsync(a, b) {
                    return cj(this, a, b)
                },
                encode: function a(b, c) {
                    return iQ(this, b, c, {
                        callee: a
                    })
                },
                decode: function a(b, c) {
                    return iR(this, b, c, {
                        callee: a
                    })
                },
                encodeAsync: async function a(b, c) {
                    return await iS(this, b, c, {
                        callee: a
                    })
                },
                decodeAsync: async function a(b, c) {
                    return await iT(this, b, c, {
                        callee: a
                    })
                },
                safeEncode(a, b) {
                    return iU(this, a, b)
                },
                safeDecode(a, b) {
                    return iV(this, a, b)
                },
                async safeEncodeAsync(a, b) {
                    return iW(this, a, b)
                },
                async safeDecodeAsync(a, b) {
                    return iX(this, a, b)
                },
                toJSONSchema(a) {
                    return hH(this, {})(a)
                },
                get description() {
                    var a;
                    return null == (a = fb.get(this)) ? void 0 : a.description
                },
                get _def() {
                    return this._zod.def
                }
            }),
            i$ = g("_ZodString", (a, b) => {
                c4.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => hY(a, b, c, d)
            }, aU.derived({
                format: a => {
                    var b;
                    return null != (b = hU(a).format) ? b : null
                },
                minLength: a => {
                    var b;
                    return null != (b = hU(a).minimum) ? b : null
                },
                maxLength: a => {
                    var b;
                    return null != (b = hU(a).maximum) ? b : null
                }
            }, {
                regex() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gM(...b))
                },
                includes() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gP(...b))
                },
                startsWith() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gQ(...b))
                },
                endsWith() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gR(...b))
                },
                min() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gK(...b))
                },
                max() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gJ(...b))
                },
                length() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gL(...b))
                },
                nonempty() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gK(1, ...b))
                },
                lowercase(a) {
                    return this.check(gN(a))
                },
                uppercase(a) {
                    return this.check(gO(a))
                },
                trim() {
                    return this.check(gX())
                },
                normalize() {
                    for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                    return this.check(gW(...b))
                },
                toLowerCase() {
                    return this.check(gY())
                },
                toUpperCase() {
                    return this.check(gZ())
                },
                slugify() {
                    return this.check(g$())
                }
            })),
            i_ = g("ZodString", (a, b) => {
                c4.init(a, b), i$.init(a, b)
            }, {
                email(a) {
                    return this.check(fI(i6, a))
                },
                url(a) {
                    return this.check(fO(ja, a))
                },
                jwt(a) {
                    return this.check(f4(jp, a))
                },
                emoji(a) {
                    return this.check(fP(jb, a))
                },
                guid(a) {
                    return this.check(fJ(i7, a))
                },
                uuid(a) {
                    return this.check(fK(i8, a))
                },
                uuidv4(a) {
                    return this.check(fL(i8, a))
                },
                uuidv6(a) {
                    return this.check(fM(i8, a))
                },
                uuidv7(a) {
                    return this.check(fN(i8, a))
                },
                nanoid(a) {
                    return this.check(fQ(jc, a))
                },
                cuid(a) {
                    return this.check(fR(jd, a))
                },
                cuid2(a) {
                    return this.check(fS(je, a))
                },
                ulid(a) {
                    return this.check(fT(jf, a))
                },
                base64(a) {
                    return this.check(f_(jm, a))
                },
                base64url(a) {
                    return this.check(f0(jn, a))
                },
                xid(a) {
                    return this.check(fU(jg, a))
                },
                ksuid(a) {
                    return this.check(fV(jh, a))
                },
                ipv4(a) {
                    return this.check(fW(ji, a))
                },
                ipv6(a) {
                    return this.check(fX(jj, a))
                },
                cidrv4(a) {
                    return this.check(fZ(jk, a))
                },
                cidrv6(a) {
                    return this.check(f$(jl, a))
                },
                e164(a) {
                    return this.check(f1(jo, a))
                },
                datetime(a) {
                    return this.check(f6(i2, a))
                },
                date(a) {
                    return this.check(f7(i3, a))
                },
                time(a) {
                    return this.check(f8(i4, a))
                },
                duration(a) {
                    return this.check(f9(i5, a))
                }
            });

        function i0(a) {
            return fG(i_, a)
        }
        let i1 = g("ZodStringFormat", (a, b) => {
                c5.init(a, b), i$.init(a, b)
            }),
            i2 = g("ZodISODateTime", (a, b) => {
                dp.init(a, b), i1.init(a, b)
            }),
            i3 = g("ZodISODate", (a, b) => {
                dq.init(a, b), i1.init(a, b)
            }),
            i4 = g("ZodISOTime", (a, b) => {
                dr.init(a, b), i1.init(a, b)
            }),
            i5 = g("ZodISODuration", (a, b) => {
                ds.init(a, b), i1.init(a, b)
            }),
            i6 = g("ZodEmail", (a, b) => {
                c8.init(a, b), i1.init(a, b)
            }),
            i7 = g("ZodGUID", (a, b) => {
                c6.init(a, b), i1.init(a, b)
            }),
            i8 = g("ZodUUID", (a, b) => {
                c7.init(a, b), i1.init(a, b)
            });

        function i9(a) {
            return fK(i8, a)
        }
        let ja = g("ZodURL", (a, b) => {
                dg.init(a, b), i1.init(a, b)
            }),
            jb = g("ZodEmoji", (a, b) => {
                dh.init(a, b), i1.init(a, b)
            }),
            jc = g("ZodNanoID", (a, b) => {
                di.init(a, b), i1.init(a, b)
            }),
            jd = g("ZodCUID", (a, b) => {
                dj.init(a, b), i1.init(a, b)
            }),
            je = g("ZodCUID2", (a, b) => {
                dk.init(a, b), i1.init(a, b)
            }),
            jf = g("ZodULID", (a, b) => {
                dl.init(a, b), i1.init(a, b)
            }),
            jg = g("ZodXID", (a, b) => {
                dm.init(a, b), i1.init(a, b)
            }),
            jh = g("ZodKSUID", (a, b) => {
                dn.init(a, b), i1.init(a, b)
            }),
            ji = g("ZodIPv4", (a, b) => {
                dt.init(a, b), i1.init(a, b)
            }),
            jj = g("ZodIPv6", (a, b) => {
                dw.init(a, b), i1.init(a, b)
            }),
            jk = g("ZodCIDRv4", (a, b) => {
                dy.init(a, b), i1.init(a, b)
            }),
            jl = g("ZodCIDRv6", (a, b) => {
                dA.init(a, b), i1.init(a, b)
            }),
            jm = g("ZodBase64", (a, b) => {
                dD.init(a, b), i1.init(a, b)
            }),
            jn = g("ZodBase64URL", (a, b) => {
                dG.init(a, b), i1.init(a, b)
            }),
            jo = g("ZodE164", (a, b) => {
                dH.init(a, b), i1.init(a, b)
            }),
            jp = g("ZodJWT", (a, b) => {
                dO.init(a, b), i1.init(a, b)
            }),
            jq = g("ZodNumber", (a, b) => {
                dQ.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => hZ(a, b, c, d), a.isFinite = !0
            }, aU.derived({
                minValue: a => {
                    let {
                        minimum: b,
                        exclusiveMinimum: c
                    } = hU(a);
                    return Math.max(null != b ? b : -1 / 0, null != c ? c : -1 / 0)
                },
                maxValue: a => {
                    let {
                        maximum: b,
                        exclusiveMaximum: c
                    } = hU(a);
                    return Math.min(null != b ? b : 1 / 0, null != c ? c : 1 / 0)
                },
                isInt: a => {
                    let {
                        isInt: b,
                        multipleOf: c
                    } = hU(a);
                    return !!b || !!(null == c ? void 0 : c.some(Number.isSafeInteger))
                },
                format: a => {
                    var b;
                    return null != (b = hU(a).format) ? b : null
                }
            }, {
                gt(a, b) {
                    return this.check(gz(a, b))
                },
                gte(a, b) {
                    return this.check(gA(a, b))
                },
                min(a, b) {
                    return this.check(gA(a, b))
                },
                lt(a, b) {
                    return this.check(gx(a, b))
                },
                lte(a, b) {
                    return this.check(gy(a, b))
                },
                max(a, b) {
                    return this.check(gy(a, b))
                },
                int(a) {
                    return this.check(jt(a))
                },
                safe(a) {
                    return this.check(jt(a))
                },
                positive(a) {
                    return this.check(gz(0, a))
                },
                nonnegative(a) {
                    return this.check(gA(0, a))
                },
                negative(a) {
                    return this.check(gx(0, a))
                },
                nonpositive(a) {
                    return this.check(gy(0, a))
                },
                multipleOf(a, b) {
                    return this.check(gF(a, b))
                },
                step(a, b) {
                    return this.check(gF(a, b))
                },
                finite() {
                    return this
                }
            }));

        function jr(a) {
            return ga(jq, a)
        }
        let js = g("ZodNumberFormat", (a, b) => {
            dR.init(a, b), jq.init(a, b)
        });

        function jt(a) {
            return gc(js, a)
        }
        let ju = g("ZodBoolean", (a, b) => {
            dS.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h$(a, b, c, d)
        });

        function jv(a) {
            return gh(ju, a)
        }
        let jw = g("ZodBigInt", (a, b) => {
                dT.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h_(a, b, c, d)
            }, aU.derived({
                minValue: a => {
                    var b;
                    return null != (b = hU(a).minimum) ? b : null
                },
                maxValue: a => {
                    var b;
                    return null != (b = hU(a).maximum) ? b : null
                },
                format: a => {
                    var b;
                    return null != (b = hU(a).format) ? b : null
                }
            }, {
                gte(a, b) {
                    return this.check(gA(a, b))
                },
                min(a, b) {
                    return this.check(gA(a, b))
                },
                gt(a, b) {
                    return this.check(gz(a, b))
                },
                lt(a, b) {
                    return this.check(gx(a, b))
                },
                lte(a, b) {
                    return this.check(gy(a, b))
                },
                max(a, b) {
                    return this.check(gy(a, b))
                },
                positive(a) {
                    return this.check(gz(BigInt(0), a))
                },
                negative(a) {
                    return this.check(gx(BigInt(0), a))
                },
                nonpositive(a) {
                    return this.check(gy(BigInt(0), a))
                },
                nonnegative(a) {
                    return this.check(gA(BigInt(0), a))
                },
                multipleOf(a, b) {
                    return this.check(gF(a, b))
                }
            })),
            jx = g("ZodNull", (a, b) => {
                dX.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h1(a, b, c, d)
            });

        function jy(a) {
            return gp(jx, a)
        }
        let jz = g("ZodAny", (a, b) => {
            dY.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h5(a, b, c, d)
        });

        function jA() {
            return gq(jz)
        }
        let jB = g("ZodUnknown", (a, b) => {
            dZ.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h6(a, b, c, d)
        });

        function jC() {
            return gr(jB)
        }
        let jD = g("ZodNever", (a, b) => {
            d$.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h4(a, b, c, d)
        });

        function jE(a) {
            return gs(jD, a)
        }
        let jF = g("ZodDate", (a, b) => {
            d0.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h7(a, b, c, d), a.min = (b, c) => a.check(gA(b, c)), a.max = (b, c) => a.check(gy(b, c))
        }, aU.derived({
            minDate: a => {
                let {
                    minimum: b
                } = hU(a);
                return b ? new Date(b) : null
            },
            maxDate: a => {
                let {
                    maximum: b
                } = hU(a);
                return b ? new Date(b) : null
            }
        }, {}));

        function jG(a) {
            return gu(jF, a)
        }
        let jH = g("ZodArray", (a, b) => {
            iY(), d2.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => ik(a, b, c, d), a.element = b.element
        }, {
            min(a, b) {
                return this.check(gK(a, b))
            },
            nonempty(a) {
                return this.check(gK(1, a))
            },
            max(a, b) {
                return this.check(gJ(a, b))
            },
            length(a, b) {
                return this.check(gL(a, b))
            },
            unwrap() {
                return this.element
            }
        });

        function jI(a, b) {
            return g_(jH, a, b)
        }
        let jJ = g("ZodObject", (a, b) => {
            iY(), d8.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => im(a, b, c, d), aU.installLazyProp(a, "shape", a => a._zod.def.shape, !1)
        }, {
            keyof() {
                return jU(Object.keys(this._zod.def.shape))
            },
            catchall(a) {
                return this.clone(aU.mergeDefs(this._zod.def, {
                    catchall: a
                }))
            },
            passthrough() {
                return this.clone(aU.mergeDefs(this._zod.def, {
                    catchall: jC()
                }))
            },
            loose() {
                return this.clone(aU.mergeDefs(this._zod.def, {
                    catchall: jC()
                }))
            },
            strict() {
                return this.clone(aU.mergeDefs(this._zod.def, {
                    catchall: jE()
                }))
            },
            strip() {
                return this.clone(aU.mergeDefs(this._zod.def, {
                    catchall: void 0
                }))
            },
            extend(a) {
                return aU.extend(this, a)
            },
            safeExtend(a) {
                return aU.safeExtend(this, a)
            },
            merge(a) {
                return aU.merge(this, a)
            },
            pick(a) {
                return aU.pick(this, a)
            },
            omit(a) {
                return aU.omit(this, a)
            },
            partial() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return aU.partial(jZ, this, b[0])
            },
            exactPartial() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return aU.partial(j_, this, b[0], "exactPartial")
            },
            required() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                return aU.required(j4, this, b[0])
            }
        });

        function jK(a, b) {
            return new jJ({
                type: "object",
                shape: null != a ? a : {},
                ...aU.normalizeParams(b)
            })
        }

        function jL(a, b) {
            return new jJ({
                type: "object",
                shape: a,
                catchall: jE(),
                ...aU.normalizeParams(b)
            })
        }
        let jM = g("ZodUnion", (a, b) => {
            ea.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => io(a, b, c, d), a.options = b.options
        });

        function jN(a, b) {
            return new jM({
                type: "union",
                options: a,
                ...aU.normalizeParams(b)
            })
        }
        let jO = g("ZodDiscriminatedUnion", (a, b) => {
            jM.init(a, b), ef.init(a, b)
        });

        function jP(a, b, c) {
            return new jO({
                type: "union",
                options: b,
                discriminator: a,
                ...aU.normalizeParams(c)
            })
        }
        let jQ = g("ZodIntersection", (a, b) => {
                eg.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => ip(a, b, c, d)
            }),
            jR = g("ZodRecord", (a, b) => {
                iY(), en.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => is(a, b, c, d), a.keyType = b.keyType, a.valueType = b.valueType
            });

        function jS(a, b, c) {
            return new jR(b && b._zod ? {
                type: "record",
                keyType: a,
                valueType: b,
                ...aU.normalizeParams(c)
            } : {
                type: "record",
                keyType: i0(),
                valueType: a,
                ...aU.normalizeParams(b)
            })
        }
        let jT = g("ZodEnum", (a, b) => {
            es.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h8(a, b, c, d), a.enum = b.entries, a.options = [...a._zod.values];
            let c = new Set(Object.keys(b.entries));
            a.extract = (a, d) => {
                let e = {};
                for (let d of a)
                    if (c.has(d)) e[d] = b.entries[d];
                    else throw Error("Key ".concat(d, " not found in enum"));
                return new jT({
                    ...b,
                    checks: [],
                    ...aU.normalizeParams(d),
                    entries: e
                })
            }, a.exclude = (a, d) => {
                let e = {
                    ...b.entries
                };
                for (let b of a)
                    if (c.has(b)) delete e[b];
                    else throw Error("Key ".concat(b, " not found in enum"));
                return new jT({
                    ...b,
                    checks: [],
                    ...aU.normalizeParams(d),
                    entries: e
                })
            }
        });

        function jU(a, b) {
            return new jT({
                type: "enum",
                entries: Array.isArray(a) ? Object.fromEntries(a.map(a => [a, a])) : a,
                ...aU.normalizeParams(b)
            })
        }
        let jV = g("ZodLiteral", (a, b) => {
            et.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => h9(a, b, c, d), a.values = new Set(b.values), Object.defineProperty(a, "value", {
                get() {
                    if (b.values.length > 1) throw Error("This schema contains multiple valid literal values. Use `.values` instead.");
                    return b.values[0]
                }
            })
        });

        function jW(a, b) {
            return new jV({
                type: "literal",
                values: Array.isArray(a) ? a : [a],
                ...aU.normalizeParams(b)
            })
        }
        let jX = g("ZodTransform", (a, b) => {
            iY(), ev.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => ih(a, b, c, d), a._zod.parse = (c, d) => {
                if ("backward" === d.direction) throw new j(a.constructor.name);
                c.addIssue = d => {
                    if ("string" == typeof d) c.issues.push(aU.issue(d, c.value, b));
                    else d.fatal && (d.continue = !1), null != d.code || (d.code = "custom"), "input" in d || (d.input = c.value), null != d.inst || (d.inst = a), c.issues.push(aU.issue(d))
                };
                let e = b.transform(c.value, c);
                return e instanceof Promise ? e.then(a => (c.value = a, c)) : (c.value = e, c)
            }
        });

        function jY(a) {
            return new jX({
                type: "transform",
                transform: a
            })
        }
        let jZ = g("ZodOptional", (a, b) => {
            ex.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => iD(a, b, c, d), a.unwrap = () => a._zod.def.innerType
        });

        function j$(a) {
            return new jZ({
                type: "optional",
                innerType: a
            })
        }
        let j_ = g("ZodExactOptional", (a, b) => {
                ey.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => iD(a, b, c, d), a.unwrap = () => a._zod.def.innerType
            }),
            j0 = g("ZodNullable", (a, b) => {
                ez.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => it(a, b, c, d), a.unwrap = () => a._zod.def.innerType
            });

        function j1(a) {
            return new j0({
                type: "nullable",
                innerType: a
            })
        }
        let j2 = g("ZodDefault", (a, b) => {
                eA.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => ix(a, b, c, d), a.unwrap = () => a._zod.def.innerType, a.removeDefault = a.unwrap
            }),
            j3 = g("ZodPrefault", (a, b) => {
                eC.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => iy(a, b, c, d), a.unwrap = () => a._zod.def.innerType
            }),
            j4 = g("ZodNonOptional", (a, b) => {
                eD.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => iu(a, b, c, d), a.unwrap = () => a._zod.def.innerType
            }),
            j5 = g("ZodCatch", (a, b) => {
                eH.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => iz(a, b, c, d), a.unwrap = () => a._zod.def.innerType, a.removeCatch = a.unwrap
            }),
            j6 = g("ZodPipe", (a, b) => {
                eJ.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => iA(a, b, c, d), a.in = b.in, a.out = b.out
            });

        function j7(a, b) {
            return new j6({
                type: "pipe",
                in: a,
                out: b
            })
        }
        let j8 = g("ZodPreprocess", (a, b) => {
                j6.init(a, b), eO.init(a, b)
            }),
            j9 = g("ZodReadonly", (a, b) => {
                eP.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => iB(a, b, c, d), a.unwrap = () => a._zod.def.innerType
            }),
            ka = g("ZodLazy", (a, b) => {
                eU.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => iE(a, b, c, d), a.unwrap = () => a._zod.def.getter()
            });

        function kb(a) {
            return new ka({
                type: "lazy",
                getter: a
            })
        }
        let kc = g("ZodCustom", (a, b) => {
            eV.init(a, b), iZ.init(a, b), a._zod.processJSONSchema = (b, c, d) => ie(a, b, c, d)
        });

        function kd(a, b) {
            return ho(kc, null != a ? a : () => !0, b)
        }
        let ke = g("ZodInstanceOf", (a, b) => {
            kc.init(a, b)
        }, {
            properties(a, b) {
                return this.check(gT(a, b))
            }
        });

        function kf(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                c = new ke({
                    type: "custom",
                    check: "custom",
                    fn: b => b instanceof a,
                    abort: !0,
                    ...aU.normalizeParams(b)
                });
            return c._zod.bag.Class = a, c._zod.check = b => {
                if (!(b.value instanceof a)) {
                    var d;
                    b.issues.push({
                        code: "invalid_type",
                        expected: a.name,
                        input: b.value,
                        inst: c,
                        path: [...null != (d = c._zod.def.path) ? d : []]
                    })
                }
            }, c
        }

        function kg(a, b) {
            return new j8({
                type: "pipe",
                in: jY(a),
                out: b
            })
        }
        a.s(["ZodBigInt", 0, jw, "ZodBoolean", 0, ju, "ZodDate", 0, jF, "ZodISODate", 0, i3, "ZodISODateTime", 0, i2, "ZodISODuration", 0, i5, "ZodISOTime", 0, i4, "ZodNumber", 0, jq, "ZodString", 0, i_, "any", 0, jA, "array", 0, jI, "boolean", 0, jv, "custom", 0, kd, "date", 0, jG, "discriminatedUnion", 0, jP, "enum", 0, jU, "instanceof", 0, kf, "int", 0, jt, "lazy", 0, kb, "literal", 0, jW, "never", 0, jE, "null", 0, jy, "number", 0, jr, "object", 0, jK, "optional", 0, j$, "preprocess", 0, kg, "record", 0, jS, "strictObject", 0, jL, "string", 0, i0, "union", 0, jN, "unknown", 0, jC, "uuid", 0, i9], 677844), a.s(["ZodISODate", 0, i3, "ZodISODateTime", 0, i2, "ZodISODuration", 0, i5, "ZodISOTime", 0, i4, "date", 0, function(a) {
            return f7(i3, a)
        }, "datetime", 0, function(a) {
            return f6(i2, a)
        }, "duration", 0, function(a) {
            return f9(i5, a)
        }, "time", 0, function(a) {
            return f8(i4, a)
        }], 349441);
        var kh = a.i(349441);
        a.s(["bigint", 0, function(a) {
            return gk(jw, a)
        }, "boolean", 0, function(a) {
            return gi(ju, a)
        }, "date", 0, function(a) {
            return gv(jF, a)
        }, "number", 0, function(a) {
            return gb(jq, a)
        }, "string", 0, function(a) {
            return fH(i_, a)
        }], 645452), a.i(645452), a.i(677844), a.s([], 221295), a.i(221295), a.i(726411), a.s([], 495622), a.i(495622), a.s([], 652431), a.i(652431), a.s(["any", 0, jA, "array", 0, jI, "boolean", 0, jv, "custom", 0, kd, "date", 0, jG, "discriminatedUnion", 0, jP, "enum", 0, jU, "instanceof", 0, kf, "int", 0, jt, "iso", 0, kh, "lazy", 0, kb, "literal", 0, jW, "never", 0, jE, "null", 0, jy, "number", 0, jr, "object", 0, jK, "optional", 0, j$, "preprocess", 0, kg, "record", 0, jS, "strictObject", 0, jL, "string", 0, i0, "union", 0, jN, "unknown", 0, jC, "uuid", 0, i9], 913826)
    }, 576205, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }, 623054, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }, 132437, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }]);
})()

//# debugId=52b8125a-f434-ad3c-1b76-43e2bacdd2f1
//# sourceMappingURL=0km6x80ua46w7.js.map