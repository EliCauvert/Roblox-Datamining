! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "3d702414866676d96cf449ded9208e279b8ed64d"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "b2d9b2ac-4c0e-4c3e-9e91-7b6f46212d66", e._sentryDebugIdIdentifier = "sentry-dbid-b2d9b2ac-4c0e-4c3e-9e91-7b6f46212d66")
    } catch (e) {}
}(),
function() {
    var e = {
            784: function(e, t, n) {
                "use strict";

                function r(e, t) {
                    return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
                }
                n.r(t), n.d(t, {
                    _: function() {
                        return r
                    }
                })
            },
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
            347: function(e, t, n) {
                "use strict";
                var r = n(103),
                    o = {
                        childContextTypes: !0,
                        contextType: !0,
                        contextTypes: !0,
                        defaultProps: !0,
                        displayName: !0,
                        getDefaultProps: !0,
                        getDerivedStateFromError: !0,
                        getDerivedStateFromProps: !0,
                        mixins: !0,
                        propTypes: !0,
                        type: !0
                    },
                    i = {
                        name: !0,
                        length: !0,
                        prototype: !0,
                        caller: !0,
                        callee: !0,
                        arguments: !0,
                        arity: !0
                    },
                    a = {
                        $$typeof: !0,
                        compare: !0,
                        defaultProps: !0,
                        displayName: !0,
                        propTypes: !0,
                        type: !0
                    },
                    s = {};

                function l(e) {
                    return r.isMemo(e) ? a : s[e.$$typeof] || o
                }
                s[r.ForwardRef] = {
                    $$typeof: !0,
                    render: !0,
                    defaultProps: !0,
                    displayName: !0,
                    propTypes: !0
                }, s[r.Memo] = a;
                var c = Object.defineProperty,
                    u = Object.getOwnPropertyNames,
                    f = Object.getOwnPropertySymbols,
                    d = Object.getOwnPropertyDescriptor,
                    p = Object.getPrototypeOf,
                    h = Object.prototype;
                e.exports = function e(t, n, r) {
                    if ("string" != typeof n) {
                        if (h) {
                            var o = p(n);
                            o && o !== h && e(t, o, r)
                        }
                        var a = u(n);
                        f && (a = a.concat(f(n)));
                        for (var s = l(t), y = l(n), m = 0; m < a.length; ++m) {
                            var v = a[m];
                            if (!i[v] && !(r && r[v]) && !(y && y[v]) && !(s && s[v])) {
                                var g = d(n, v);
                                try {
                                    c(t, v, g)
                                } catch (e) {}
                            }
                        }
                    }
                    return t
                }
            },
            773: function(e, t) {
                "use strict";
                Object.defineProperty(t, "__esModule", {
                    value: !0
                });
                var n, r, o, i = {
                        exports: {}
                    },
                    a = i.exports = {};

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

                function c(e) {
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
                var u = [],
                    f = !1,
                    d = -1;

                function p() {
                    f && o && (f = !1, o.length ? u = o.concat(u) : d = -1, u.length && h())
                }

                function h() {
                    if (!f) {
                        var e = c(p);
                        f = !0;
                        for (var t = u.length; t;) {
                            for (o = u, u = []; ++d < t;) o && o[d].run();
                            d = -1, t = u.length
                        }
                        o = null, f = !1,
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

                function y(e, t) {
                    this.fun = e, this.array = t
                }

                function m() {}

                function v() {}
                a.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    u.push(new y(e, t)), 1 !== u.length || f || c(h)
                }, y.prototype.run = function() {
                    this.fun.apply(null, this.array)
                }, a.title = "browser", a.browser = !0, a.env = {}, a.argv = [], a.version = "", a.versions = {}, a.on = m, a.addListener = m, a.once = m, a.off = m, a.removeListener = m, a.removeAllListeners = m, a.emit = m, a.prependListener = m, a.prependOnceListener = m, a.listeners = function(e) {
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
                var g = i.exports.browser,
                    b = i.exports.binding,
                    x = {},
                    w = "browser",
                    E = "browser",
                    S = "browser",
                    P = [],
                    A = {
                        nextTick: i.exports.nextTick,
                        title: i.exports.title,
                        browser: g,
                        env: i.exports.env,
                        argv: i.exports.argv,
                        version: i.exports.version,
                        versions: i.exports.versions,
                        on: i.exports.on,
                        addListener: i.exports.addListener,
                        once: i.exports.once,
                        off: i.exports.off,
                        removeListener: i.exports.removeListener,
                        removeAllListeners: i.exports.removeAllListeners,
                        emit: i.exports.emit,
                        emitWarning: v,
                        prependListener: i.exports.prependListener,
                        prependOnceListener: i.exports.prependOnceListener,
                        listeners: i.exports.listeners,
                        binding: b,
                        cwd: i.exports.cwd,
                        chdir: i.exports.chdir,
                        umask: i.exports.umask,
                        exit: v,
                        pid: 1,
                        features: x,
                        kill: v,
                        dlopen: v,
                        uptime: v,
                        memoryUsage: v,
                        uvCounters: v,
                        platform: w,
                        arch: E,
                        execPath: S,
                        execArgv: P
                    };
                t.addListener = i.exports.addListener, t.arch = E, t.argv = i.exports.argv, t.binding = b, t.browser = g, t.chdir = i.exports.chdir, t.cwd = i.exports.cwd, t.default = A, t.dlopen = v, t.emit = i.exports.emit, t.emitWarning = v, t.env = i.exports.env, t.execArgv = P, t.execPath = S, t.exit = v, t.features = x, t.kill = v, t.listeners = i.exports.listeners, t.memoryUsage = v, t.nextTick = i.exports.nextTick, t.off = i.exports.off, t.on = i.exports.on, t.once = i.exports.once, t.pid = 1, t.platform = w, t.prependListener = i.exports.prependListener, t.prependOnceListener = i.exports.prependOnceListener, t.removeAllListeners = i.exports.removeAllListeners, t.removeListener = i.exports.removeListener, t.title = i.exports.title, t.umask = i.exports.umask, t.uptime = v, t.uvCounters = v, t.version = i.exports.version, t.versions = i.exports.versions, e.exports = A
            },
            855: function(e, t, n) {
                e = n.nmd(e);
                var r, o, i = n(784),
                    a = n(844);
                r = self, o = function() {
                    var e = {
                            7802: function(e, t, n) {
                                "use strict";
                                var r = n(5049),
                                    o = n(3036),
                                    i = n(78);
                                e.exports = n(1909) || r.call(i, o)
                            },
                            3036: function(e) {
                                "use strict";
                                e.exports = Function.prototype.apply
                            },
                            78: function(e) {
                                "use strict";
                                e.exports = Function.prototype.call
                            },
                            6688: function(e, t, n) {
                                "use strict";
                                var r = n(5049),
                                    o = n(6785),
                                    i = n(78),
                                    a = n(7802);
                                e.exports = function(e) {
                                    if (e.length < 1 || "function" != typeof e[0]) throw new o("a function is required");
                                    return a(r, i, e)
                                }
                            },
                            1909: function(e) {
                                "use strict";
                                e.exports = "u" > typeof Reflect && Reflect && Reflect.apply
                            },
                            2774: function(e, t, n) {
                                "use strict";
                                var r = n(8372),
                                    o = n(6688),
                                    i = o([r("%String.prototype.indexOf%")]);
                                e.exports = function(e, t) {
                                    var n = r(e, !!t);
                                    return "function" == typeof n && i(e, ".prototype.") > -1 ? o([n]) : n
                                }
                            },
                            7848: function(e) {
                                "use strict";
                                var t = Object.defineProperty || !1;
                                if (t) try {
                                    t({}, "a", {
                                        value: 1
                                    })
                                } catch (e) {
                                    t = !1
                                }
                                e.exports = t
                            },
                            8372: function(e, t, n) {
                                "use strict";
                                var r, o = n(5846),
                                    i = n(5293),
                                    s = n(9055),
                                    l = n(8888),
                                    c = n(7900),
                                    u = n(5389),
                                    f = n(6785),
                                    d = n(4055),
                                    p = n(716),
                                    h = n(7450),
                                    y = n(3774),
                                    m = n(7552),
                                    v = n(5874),
                                    g = n(9292),
                                    b = n(6071),
                                    x = Function,
                                    w = function(e) {
                                        try {
                                            return x('"use strict"; return (' + e + ").constructor;")()
                                        } catch (e) {}
                                    },
                                    E = n(6692),
                                    S = n(7848),
                                    P = function() {
                                        throw new f
                                    },
                                    A = E ? function() {
                                        try {
                                            return P
                                        } catch (e) {
                                            try {
                                                return E(arguments, "callee").get
                                            } catch (e) {
                                                return P
                                            }
                                        }
                                    }() : P,
                                    C = n(5634)(),
                                    k = n(7106),
                                    O = n(3766),
                                    N = n(6822),
                                    R = n(3036),
                                    _ = n(78),
                                    T = {},
                                    I = "u" > typeof Uint8Array && k ? k(Uint8Array) : r,
                                    M = {
                                        __proto__: null,
                                        "%AggregateError%": "u" < typeof AggregateError ? r : AggregateError,
                                        "%Array%": Array,
                                        "%ArrayBuffer%": "u" < typeof ArrayBuffer ? r : ArrayBuffer,
                                        "%ArrayIteratorPrototype%": C && k ? k([][Symbol.iterator]()) : r,
                                        "%AsyncFromSyncIteratorPrototype%": r,
                                        "%AsyncFunction%": T,
                                        "%AsyncGenerator%": T,
                                        "%AsyncGeneratorFunction%": T,
                                        "%AsyncIteratorPrototype%": T,
                                        "%Atomics%": "u" < typeof Atomics ? r : Atomics,
                                        "%BigInt%": "u" < typeof BigInt ? r : BigInt,
                                        "%BigInt64Array%": "u" < typeof BigInt64Array ? r : BigInt64Array,
                                        "%BigUint64Array%": "u" < typeof BigUint64Array ? r : BigUint64Array,
                                        "%Boolean%": Boolean,
                                        "%DataView%": "u" < typeof DataView ? r : DataView,
                                        "%Date%": Date,
                                        "%decodeURI%": decodeURI,
                                        "%decodeURIComponent%": decodeURIComponent,
                                        "%encodeURI%": encodeURI,
                                        "%encodeURIComponent%": encodeURIComponent,
                                        "%Error%": i,
                                        "%eval%": eval,
                                        "%EvalError%": s,
                                        "%Float32Array%": "u" < typeof Float32Array ? r : Float32Array,
                                        "%Float64Array%": "u" < typeof Float64Array ? r : Float64Array,
                                        "%FinalizationRegistry%": "u" < typeof FinalizationRegistry ? r : FinalizationRegistry,
                                        "%Function%": x,
                                        "%GeneratorFunction%": T,
                                        "%Int8Array%": "u" < typeof Int8Array ? r : Int8Array,
                                        "%Int16Array%": "u" < typeof Int16Array ? r : Int16Array,
                                        "%Int32Array%": "u" < typeof Int32Array ? r : Int32Array,
                                        "%isFinite%": isFinite,
                                        "%isNaN%": isNaN,
                                        "%IteratorPrototype%": C && k ? k(k([][Symbol.iterator]())) : r,
                                        "%JSON%": "object" == ("u" < typeof JSON ? "undefined" : a._(JSON)) ? JSON : r,
                                        "%Map%": "u" < typeof Map ? r : Map,
                                        "%MapIteratorPrototype%": "u" > typeof Map && C && k ? k((new Map)[Symbol.iterator]()) : r,
                                        "%Math%": Math,
                                        "%Number%": Number,
                                        "%Object%": o,
                                        "%Object.getOwnPropertyDescriptor%": E,
                                        "%parseFloat%": parseFloat,
                                        "%parseInt%": parseInt,
                                        "%Promise%": "u" < typeof Promise ? r : Promise,
                                        "%Proxy%": "u" < typeof Proxy ? r : Proxy,
                                        "%RangeError%": l,
                                        "%ReferenceError%": c,
                                        "%Reflect%": "u" < typeof Reflect ? r : Reflect,
                                        "%RegExp%": RegExp,
                                        "%Set%": "u" < typeof Set ? r : Set,
                                        "%SetIteratorPrototype%": "u" > typeof Set && C && k ? k((new Set)[Symbol.iterator]()) : r,
                                        "%SharedArrayBuffer%": "u" < typeof SharedArrayBuffer ? r : SharedArrayBuffer,
                                        "%String%": String,
                                        "%StringIteratorPrototype%": C && k ? k("" [Symbol.iterator]()) : r,
                                        "%Symbol%": C ? Symbol : r,
                                        "%SyntaxError%": u,
                                        "%ThrowTypeError%": A,
                                        "%TypedArray%": I,
                                        "%TypeError%": f,
                                        "%Uint8Array%": "u" < typeof Uint8Array ? r : Uint8Array,
                                        "%Uint8ClampedArray%": "u" < typeof Uint8ClampedArray ? r : Uint8ClampedArray,
                                        "%Uint16Array%": "u" < typeof Uint16Array ? r : Uint16Array,
                                        "%Uint32Array%": "u" < typeof Uint32Array ? r : Uint32Array,
                                        "%URIError%": d,
                                        "%WeakMap%": "u" < typeof WeakMap ? r : WeakMap,
                                        "%WeakRef%": "u" < typeof WeakRef ? r : WeakRef,
                                        "%WeakSet%": "u" < typeof WeakSet ? r : WeakSet,
                                        "%Function.prototype.call%": _,
                                        "%Function.prototype.apply%": R,
                                        "%Object.defineProperty%": S,
                                        "%Object.getPrototypeOf%": O,
                                        "%Math.abs%": p,
                                        "%Math.floor%": h,
                                        "%Math.max%": y,
                                        "%Math.min%": m,
                                        "%Math.pow%": v,
                                        "%Math.round%": g,
                                        "%Math.sign%": b,
                                        "%Reflect.getPrototypeOf%": N
                                    };
                                if (k) try {
                                    null.error
                                } catch (e) {
                                    var j = k(k(e));
                                    M["%Error.prototype%"] = j
                                }
                                var B = function e(t) {
                                        var n;
                                        if ("%AsyncFunction%" === t) n = w("async function () {}");
                                        else if ("%GeneratorFunction%" === t) n = w("function* () {}");
                                        else if ("%AsyncGeneratorFunction%" === t) n = w("async function* () {}");
                                        else if ("%AsyncGenerator%" === t) {
                                            var r = e("%AsyncGeneratorFunction%");
                                            r && (n = r.prototype)
                                        } else if ("%AsyncIteratorPrototype%" === t) {
                                            var o = e("%AsyncGenerator%");
                                            o && k && (n = k(o.prototype))
                                        }
                                        return M[t] = n, n
                                    },
                                    D = {
                                        __proto__: null,
                                        "%ArrayBufferPrototype%": ["ArrayBuffer", "prototype"],
                                        "%ArrayPrototype%": ["Array", "prototype"],
                                        "%ArrayProto_entries%": ["Array", "prototype", "entries"],
                                        "%ArrayProto_forEach%": ["Array", "prototype", "forEach"],
                                        "%ArrayProto_keys%": ["Array", "prototype", "keys"],
                                        "%ArrayProto_values%": ["Array", "prototype", "values"],
                                        "%AsyncFunctionPrototype%": ["AsyncFunction", "prototype"],
                                        "%AsyncGenerator%": ["AsyncGeneratorFunction", "prototype"],
                                        "%AsyncGeneratorPrototype%": ["AsyncGeneratorFunction", "prototype", "prototype"],
                                        "%BooleanPrototype%": ["Boolean", "prototype"],
                                        "%DataViewPrototype%": ["DataView", "prototype"],
                                        "%DatePrototype%": ["Date", "prototype"],
                                        "%ErrorPrototype%": ["Error", "prototype"],
                                        "%EvalErrorPrototype%": ["EvalError", "prototype"],
                                        "%Float32ArrayPrototype%": ["Float32Array", "prototype"],
                                        "%Float64ArrayPrototype%": ["Float64Array", "prototype"],
                                        "%FunctionPrototype%": ["Function", "prototype"],
                                        "%Generator%": ["GeneratorFunction", "prototype"],
                                        "%GeneratorPrototype%": ["GeneratorFunction", "prototype", "prototype"],
                                        "%Int8ArrayPrototype%": ["Int8Array", "prototype"],
                                        "%Int16ArrayPrototype%": ["Int16Array", "prototype"],
                                        "%Int32ArrayPrototype%": ["Int32Array", "prototype"],
                                        "%JSONParse%": ["JSON", "parse"],
                                        "%JSONStringify%": ["JSON", "stringify"],
                                        "%MapPrototype%": ["Map", "prototype"],
                                        "%NumberPrototype%": ["Number", "prototype"],
                                        "%ObjectPrototype%": ["Object", "prototype"],
                                        "%ObjProto_toString%": ["Object", "prototype", "toString"],
                                        "%ObjProto_valueOf%": ["Object", "prototype", "valueOf"],
                                        "%PromisePrototype%": ["Promise", "prototype"],
                                        "%PromiseProto_then%": ["Promise", "prototype", "then"],
                                        "%Promise_all%": ["Promise", "all"],
                                        "%Promise_reject%": ["Promise", "reject"],
                                        "%Promise_resolve%": ["Promise", "resolve"],
                                        "%RangeErrorPrototype%": ["RangeError", "prototype"],
                                        "%ReferenceErrorPrototype%": ["ReferenceError", "prototype"],
                                        "%RegExpPrototype%": ["RegExp", "prototype"],
                                        "%SetPrototype%": ["Set", "prototype"],
                                        "%SharedArrayBufferPrototype%": ["SharedArrayBuffer", "prototype"],
                                        "%StringPrototype%": ["String", "prototype"],
                                        "%SymbolPrototype%": ["Symbol", "prototype"],
                                        "%SyntaxErrorPrototype%": ["SyntaxError", "prototype"],
                                        "%TypedArrayPrototype%": ["TypedArray", "prototype"],
                                        "%TypeErrorPrototype%": ["TypeError", "prototype"],
                                        "%Uint8ArrayPrototype%": ["Uint8Array", "prototype"],
                                        "%Uint8ClampedArrayPrototype%": ["Uint8ClampedArray", "prototype"],
                                        "%Uint16ArrayPrototype%": ["Uint16Array", "prototype"],
                                        "%Uint32ArrayPrototype%": ["Uint32Array", "prototype"],
                                        "%URIErrorPrototype%": ["URIError", "prototype"],
                                        "%WeakMapPrototype%": ["WeakMap", "prototype"],
                                        "%WeakSetPrototype%": ["WeakSet", "prototype"]
                                    },
                                    L = n(5049),
                                    F = n(5215),
                                    H = L.call(_, Array.prototype.concat),
                                    U = L.call(R, Array.prototype.splice),
                                    V = L.call(_, String.prototype.replace),
                                    W = L.call(_, String.prototype.slice),
                                    G = L.call(_, RegExp.prototype.exec),
                                    z = /[^%.[\]]+|\[(?:(-?\d+(?:\.\d+)?)|(["'])((?:(?!\2)[^\\]|\\.)*?)\2)\]|(?=(?:\.|\[\])(?:\.|\[\]|%$))/g,
                                    K = /\\(\\)?/g,
                                    q = function(e, t) {
                                        var n, r = e;
                                        if (F(D, r) && (r = "%" + (n = D[r])[0] + "%"), F(M, r)) {
                                            var o = M[r];
                                            if (o === T && (o = B(r)), void 0 === o && !t) throw new f("intrinsic " + e + " exists, but is not available. Please file an issue!");
                                            return {
                                                alias: n,
                                                name: r,
                                                value: o
                                            }
                                        }
                                        throw new u("intrinsic " + e + " does not exist!")
                                    };
                                e.exports = function(e, t) {
                                    if ("string" != typeof e || 0 === e.length) throw new f("intrinsic name must be a non-empty string");
                                    if (arguments.length > 1 && "boolean" != typeof t) throw new f('"allowMissing" argument must be a boolean');
                                    if (null === G(/^%?[^%]*%?$/, e)) throw new u("`%` may not be present anywhere but at the beginning and end of the intrinsic name");
                                    var n = function(e) {
                                            var t = W(e, 0, 1),
                                                n = W(e, -1);
                                            if ("%" === t && "%" !== n) throw new u("invalid intrinsic syntax, expected closing `%`");
                                            if ("%" === n && "%" !== t) throw new u("invalid intrinsic syntax, expected opening `%`");
                                            var r = [];
                                            return V(e, z, function(e, t, n, o) {
                                                r[r.length] = n ? V(o, K, "$1") : t || e
                                            }), r
                                        }(e),
                                        r = n.length > 0 ? n[0] : "",
                                        o = q("%" + r + "%", t),
                                        i = o.name,
                                        a = o.value,
                                        s = !1,
                                        l = o.alias;
                                    l && (r = l[0], U(n, H([0, 1], l)));
                                    for (var c = 1, d = !0; c < n.length; c += 1) {
                                        var p = n[c],
                                            h = W(p, 0, 1),
                                            y = W(p, -1);
                                        if (('"' === h || "'" === h || "`" === h || '"' === y || "'" === y || "`" === y) && h !== y) throw new u("property names with quotes must have matching quotes");
                                        if ("constructor" !== p && d || (s = !0), F(M, i = "%" + (r += "." + p) + "%")) a = M[i];
                                        else if (null != a) {
                                            if (!(p in a)) {
                                                if (!t) throw new f("base intrinsic for " + e + " exists, but the property is not available.");
                                                return
                                            }
                                            if (E && c + 1 >= n.length) {
                                                var m = E(a, p);
                                                a = (d = !!m) && "get" in m && !("originalValue" in m.get) ? m.get : a[p]
                                            } else d = F(a, p), a = a[p];
                                            d && !s && (M[i] = a)
                                        }
                                    }
                                    return a
                                }
                            },
                            8160: function(e) {
                                "use strict";
                                e.exports = Object.getOwnPropertyDescriptor
                            },
                            6692: function(e, t, n) {
                                "use strict";
                                var r = n(8160);
                                if (r) try {
                                    r([], "length")
                                } catch (e) {
                                    r = null
                                }
                                e.exports = r
                            },
                            5634: function(e, t, n) {
                                "use strict";
                                var r = "u" > typeof Symbol && Symbol,
                                    o = n(9576);
                                e.exports = function() {
                                    return "function" == typeof r && "function" == typeof Symbol && "symbol" == a._(r("foo")) && "symbol" == a._(Symbol("bar")) && o()
                                }
                            },
                            9576: function(e) {
                                "use strict";
                                e.exports = function() {
                                    if ("function" != typeof Symbol || "function" != typeof Object.getOwnPropertySymbols) return !1;
                                    if ("symbol" == a._(Symbol.iterator)) return !0;
                                    var e = {},
                                        t = Symbol("test"),
                                        n = Object(t);
                                    if ("string" == typeof t || "[object Symbol]" !== Object.prototype.toString.call(t) || "[object Symbol]" !== Object.prototype.toString.call(n)) return !1;
                                    for (var r in e[t] = 42, e) return !1;
                                    if ("function" == typeof Object.keys && 0 !== Object.keys(e).length || "function" == typeof Object.getOwnPropertyNames && 0 !== Object.getOwnPropertyNames(e).length) return !1;
                                    var o = Object.getOwnPropertySymbols(e);
                                    if (1 !== o.length || o[0] !== t || !Object.prototype.propertyIsEnumerable.call(e, t)) return !1;
                                    if ("function" == typeof Object.getOwnPropertyDescriptor) {
                                        var i = Object.getOwnPropertyDescriptor(e, t);
                                        if (42 !== i.value || !0 !== i.enumerable) return !1
                                    }
                                    return !0
                                }
                            },
                            9302: function(e, t, n) {
                                "use strict";
                                var r, o = n(6688),
                                    i = n(8952);
                                try {
                                    r = [].__proto__ === Array.prototype
                                } catch (e) {
                                    if (!e || "object" != (void 0 === e ? "undefined" : a._(e)) || !("code" in e) || "ERR_PROTO_ACCESS" !== e.code) throw e
                                }
                                var s = !!r && i && i(Object.prototype, "__proto__"),
                                    l = Object,
                                    c = l.getPrototypeOf;
                                e.exports = s && "function" == typeof s.get ? o([s.get]) : "function" == typeof c && function(e) {
                                    return c(null == e ? e : l(e))
                                }
                            },
                            6332: function(e) {
                                "use strict";
                                e.exports = Object.getOwnPropertyDescriptor
                            },
                            8952: function(e, t, n) {
                                "use strict";
                                var r = n(6332);
                                if (r) try {
                                    r([], "length")
                                } catch (e) {
                                    r = null
                                }
                                e.exports = r
                            },
                            9055: function(e) {
                                "use strict";
                                e.exports = EvalError
                            },
                            5293: function(e) {
                                "use strict";
                                e.exports = Error
                            },
                            8888: function(e) {
                                "use strict";
                                e.exports = RangeError
                            },
                            7900: function(e) {
                                "use strict";
                                e.exports = ReferenceError
                            },
                            5389: function(e) {
                                "use strict";
                                e.exports = SyntaxError
                            },
                            6785: function(e) {
                                "use strict";
                                e.exports = TypeError
                            },
                            4055: function(e) {
                                "use strict";
                                e.exports = URIError
                            },
                            5846: function(e) {
                                "use strict";
                                e.exports = Object
                            },
                            2719: function(e) {
                                "use strict";
                                var t = Object.prototype.toString,
                                    n = Math.max,
                                    r = function(e, t) {
                                        for (var n = [], r = 0; r < e.length; r += 1) n[r] = e[r];
                                        for (var o = 0; o < t.length; o += 1) n[o + e.length] = t[o];
                                        return n
                                    };
                                e.exports = function(e) {
                                    var o = this;
                                    if ("function" != typeof o || "[object Function]" !== t.apply(o)) throw TypeError("Function.prototype.bind called on incompatible " + o);
                                    for (var a, s = function(e) {
                                            for (var t = [], n = 1, r = 0; n < e.length; n += 1, r += 1) t[r] = e[n];
                                            return t
                                        }(arguments), l = n(0, o.length - s.length), c = [], u = 0; u < l; u++) c[u] = "$" + u;
                                    if (a = Function("binder", "return function (" + function(e) {
                                            for (var t = "", n = 0; n < e.length; n += 1) t += e[n], n + 1 < e.length && (t += ",");
                                            return t
                                        }(c) + "){ return binder.apply(this,arguments); }")(function() {
                                            if (i._(this, a)) {
                                                var t = o.apply(this, r(s, arguments));
                                                return Object(t) === t ? t : this
                                            }
                                            return o.apply(e, r(s, arguments))
                                        }), o.prototype) {
                                        var f = function() {};
                                        f.prototype = o.prototype, a.prototype = new f, f.prototype = null
                                    }
                                    return a
                                }
                            },
                            5049: function(e, t, n) {
                                "use strict";
                                var r = n(2719);
                                e.exports = Function.prototype.bind || r
                            },
                            3766: function(e, t, n) {
                                "use strict";
                                e.exports = n(5846).getPrototypeOf || null
                            },
                            6822: function(e) {
                                "use strict";
                                e.exports = "u" > typeof Reflect && Reflect.getPrototypeOf || null
                            },
                            7106: function(e, t, n) {
                                "use strict";
                                var r = n(6822),
                                    o = n(3766),
                                    i = n(9302);
                                e.exports = r ? function(e) {
                                    return r(e)
                                } : o ? function(e) {
                                    if (!e || "object" != (void 0 === e ? "undefined" : a._(e)) && "function" != typeof e) throw TypeError("getProto: not an object");
                                    return o(e)
                                } : i ? function(e) {
                                    return i(e)
                                } : null
                            },
                            5215: function(e, t, n) {
                                "use strict";
                                var r = Function.prototype.call,
                                    o = Object.prototype.hasOwnProperty;
                                e.exports = n(5049).call(r, o)
                            },
                            2709: function(e, t, n) {
                                var r, o, i = function(e) {
                                        return null == e ? "" : function(e) {
                                            if ("string" == typeof e) return e;
                                            if ("symbol" == (void 0 === e ? "undefined" : a._(e)) || e && "object" == (void 0 === e ? "undefined" : a._(e)) && F.call(e) == l) return V ? V.call(e) : "";
                                            var t = e + "";
                                            return "0" == t && 1 / e == -s ? "-0" : t
                                        }(e)
                                    },
                                    s = 1 / 0,
                                    l = "[object Symbol]",
                                    c = /[^\x00-\x2f\x3a-\x40\x5b-\x60\x7b-\x7f]+/g,
                                    u = /[\xc0-\xd6\xd8-\xf6\xf8-\xff\u0100-\u017f]/g,
                                    f = "\\ud800-\\udfff",
                                    d = "\\u2700-\\u27bf",
                                    p = "a-z\\xdf-\\xf6\\xf8-\\xff",
                                    h = "A-Z\\xc0-\\xd6\\xd8-\\xde",
                                    y = "\\xac\\xb1\\xd7\\xf7\\x00-\\x2f\\x3a-\\x40\\x5b-\\x60\\x7b-\\xbf\\u2000-\\u206f \\t\\x0b\\f\\xa0\\ufeff\\n\\r\\u2028\\u2029\\u1680\\u180e\\u2000\\u2001\\u2002\\u2003\\u2004\\u2005\\u2006\\u2007\\u2008\\u2009\\u200a\\u202f\\u205f\\u3000",
                                    m = "[" + y + "]",
                                    v = "[\\u0300-\\u036f\\ufe20-\\ufe23\\u20d0-\\u20f0]",
                                    g = "[" + p + "]",
                                    b = "[^" + f + y + "\\d+" + d + p + h + "]",
                                    x = "(?:\\ud83c[\\udde6-\\uddff]){2}",
                                    w = "[\\ud800-\\udbff][\\udc00-\\udfff]",
                                    E = "[" + h + "]",
                                    S = "(?:" + g + "|" + b + ")",
                                    P = "(?:" + E + "|" + b + ")",
                                    A = "(?:['’](?:d|ll|m|re|s|t|ve))?",
                                    C = "(?:['’](?:D|LL|M|RE|S|T|VE))?",
                                    k = "(?:" + v + "|\\ud83c[\\udffb-\\udfff])?",
                                    O = "[\\ufe0e\\ufe0f]?",
                                    N = O + k + "(?:\\u200d(?:" + ["[^" + f + "]", x, w].join("|") + ")" + O + k + ")*",
                                    R = "(?:" + ["[" + d + "]", x, w].join("|") + ")" + N,
                                    _ = RegExp("['’]", "g"),
                                    T = RegExp(v, "g"),
                                    I = RegExp([E + "?" + g + "+" + A + "(?=" + [m, E, "$"].join("|") + ")", P + "+" + C + "(?=" + [m, E + S, "$"].join("|") + ")", E + "?" + S + "+" + A, E + "+" + C, "\\d+", R].join("|"), "g"),
                                    M = /[a-z][A-Z]|[A-Z]{2,}[a-z]|[0-9][a-zA-Z]|[a-zA-Z][0-9]|[^a-zA-Z0-9 ]/,
                                    j = "object" == a._(n.g) && n.g && n.g.Object === Object && n.g,
                                    B = "object" == ("u" < typeof self ? "undefined" : a._(self)) && self && self.Object === Object && self,
                                    D = j || B || Function("return this")(),
                                    L = (o = {
                                        À: "A",
                                        Á: "A",
                                        Â: "A",
                                        Ã: "A",
                                        Ä: "A",
                                        Å: "A",
                                        à: "a",
                                        á: "a",
                                        â: "a",
                                        ã: "a",
                                        ä: "a",
                                        å: "a",
                                        Ç: "C",
                                        ç: "c",
                                        Ð: "D",
                                        ð: "d",
                                        È: "E",
                                        É: "E",
                                        Ê: "E",
                                        Ë: "E",
                                        è: "e",
                                        é: "e",
                                        ê: "e",
                                        ë: "e",
                                        Ì: "I",
                                        Í: "I",
                                        Î: "I",
                                        Ï: "I",
                                        ì: "i",
                                        í: "i",
                                        î: "i",
                                        ï: "i",
                                        Ñ: "N",
                                        ñ: "n",
                                        Ò: "O",
                                        Ó: "O",
                                        Ô: "O",
                                        Õ: "O",
                                        Ö: "O",
                                        Ø: "O",
                                        ò: "o",
                                        ó: "o",
                                        ô: "o",
                                        õ: "o",
                                        ö: "o",
                                        ø: "o",
                                        Ù: "U",
                                        Ú: "U",
                                        Û: "U",
                                        Ü: "U",
                                        ù: "u",
                                        ú: "u",
                                        û: "u",
                                        ü: "u",
                                        Ý: "Y",
                                        ý: "y",
                                        ÿ: "y",
                                        Æ: "Ae",
                                        æ: "ae",
                                        Þ: "Th",
                                        þ: "th",
                                        ß: "ss",
                                        Ā: "A",
                                        Ă: "A",
                                        Ą: "A",
                                        ā: "a",
                                        ă: "a",
                                        ą: "a",
                                        Ć: "C",
                                        Ĉ: "C",
                                        Ċ: "C",
                                        Č: "C",
                                        ć: "c",
                                        ĉ: "c",
                                        ċ: "c",
                                        č: "c",
                                        Ď: "D",
                                        Đ: "D",
                                        ď: "d",
                                        đ: "d",
                                        Ē: "E",
                                        Ĕ: "E",
                                        Ė: "E",
                                        Ę: "E",
                                        Ě: "E",
                                        ē: "e",
                                        ĕ: "e",
                                        ė: "e",
                                        ę: "e",
                                        ě: "e",
                                        Ĝ: "G",
                                        Ğ: "G",
                                        Ġ: "G",
                                        Ģ: "G",
                                        ĝ: "g",
                                        ğ: "g",
                                        ġ: "g",
                                        ģ: "g",
                                        Ĥ: "H",
                                        Ħ: "H",
                                        ĥ: "h",
                                        ħ: "h",
                                        Ĩ: "I",
                                        Ī: "I",
                                        Ĭ: "I",
                                        Į: "I",
                                        İ: "I",
                                        ĩ: "i",
                                        ī: "i",
                                        ĭ: "i",
                                        į: "i",
                                        ı: "i",
                                        Ĵ: "J",
                                        ĵ: "j",
                                        Ķ: "K",
                                        ķ: "k",
                                        ĸ: "k",
                                        Ĺ: "L",
                                        Ļ: "L",
                                        Ľ: "L",
                                        Ŀ: "L",
                                        Ł: "L",
                                        ĺ: "l",
                                        ļ: "l",
                                        ľ: "l",
                                        ŀ: "l",
                                        ł: "l",
                                        Ń: "N",
                                        Ņ: "N",
                                        Ň: "N",
                                        Ŋ: "N",
                                        ń: "n",
                                        ņ: "n",
                                        ň: "n",
                                        ŋ: "n",
                                        Ō: "O",
                                        Ŏ: "O",
                                        Ő: "O",
                                        ō: "o",
                                        ŏ: "o",
                                        ő: "o",
                                        Ŕ: "R",
                                        Ŗ: "R",
                                        Ř: "R",
                                        ŕ: "r",
                                        ŗ: "r",
                                        ř: "r",
                                        Ś: "S",
                                        Ŝ: "S",
                                        Ş: "S",
                                        Š: "S",
                                        ś: "s",
                                        ŝ: "s",
                                        ş: "s",
                                        š: "s",
                                        Ţ: "T",
                                        Ť: "T",
                                        Ŧ: "T",
                                        ţ: "t",
                                        ť: "t",
                                        ŧ: "t",
                                        Ũ: "U",
                                        Ū: "U",
                                        Ŭ: "U",
                                        Ů: "U",
                                        Ű: "U",
                                        Ų: "U",
                                        ũ: "u",
                                        ū: "u",
                                        ŭ: "u",
                                        ů: "u",
                                        ű: "u",
                                        ų: "u",
                                        Ŵ: "W",
                                        ŵ: "w",
                                        Ŷ: "Y",
                                        ŷ: "y",
                                        Ÿ: "Y",
                                        Ź: "Z",
                                        Ż: "Z",
                                        Ž: "Z",
                                        ź: "z",
                                        ż: "z",
                                        ž: "z",
                                        Ĳ: "IJ",
                                        ĳ: "ij",
                                        Œ: "Oe",
                                        œ: "oe",
                                        ŉ: "'n",
                                        ſ: "ss"
                                    }, function(e) {
                                        return null == o ? void 0 : o[e]
                                    }),
                                    F = Object.prototype.toString,
                                    H = D.Symbol,
                                    U = H ? H.prototype : void 0,
                                    V = U ? U.toString : void 0;
                                r = function(e, t, n) {
                                    return e + (n ? "-" : "") + t.toLowerCase()
                                }, e.exports = function(e) {
                                    for (var t, n, o, a = (n = ((t = i(t = e)) && t.replace(u, L).replace(T, "")).replace(_, ""), (o = n = i(n), M.test(o)) ? n.match(I) || [] : n.match(c) || []), s = "", l = -1, f = a ? a.length : 0; ++l < f;) s = r(s, a[l], l, a);
                                    return s
                                }
                            },
                            716: function(e) {
                                "use strict";
                                e.exports = Math.abs
                            },
                            7450: function(e) {
                                "use strict";
                                e.exports = Math.floor
                            },
                            713: function(e) {
                                "use strict";
                                e.exports = Number.isNaN || function(e) {
                                    return e != e
                                }
                            },
                            3774: function(e) {
                                "use strict";
                                e.exports = Math.max
                            },
                            7552: function(e) {
                                "use strict";
                                e.exports = Math.min
                            },
                            5874: function(e) {
                                "use strict";
                                e.exports = Math.pow
                            },
                            9292: function(e) {
                                "use strict";
                                e.exports = Math.round
                            },
                            6071: function(e, t, n) {
                                "use strict";
                                var r = n(713);
                                e.exports = function(e) {
                                    return r(e) || 0 === e ? e : e < 0 ? -1 : 1
                                }
                            },
                            5937: function(e, t, n) {
                                var r = function(e, t) {
                                        if (e === 1 / 0 || e === -1 / 0 || e != e || e && e > -1e3 && e < 1e3 || F.call(/e/, t)) return t;
                                        var n = /[0-9](?=(?:[0-9]{3})+(?![0-9]))/g;
                                        if ("number" == typeof e) {
                                            var r = e < 0 ? -W(-e) : W(e);
                                            if (r !== e) {
                                                var o = String(r),
                                                    i = j.call(t, o.length + 1);
                                                return B.call(o, n, "$&_") + "." + B.call(B.call(i, /([0-9]{3})/g, "$&_"), /_$/, "")
                                            }
                                        }
                                        return B.call(t, n, "$&_")
                                    },
                                    o = function(e, t, n) {
                                        var r = ee[n.quoteStyle || t];
                                        return r + e + r
                                    },
                                    s = function(e) {
                                        return !$ || !("object" == (void 0 === e ? "undefined" : a._(e)) && ($ in e || void 0 !== e[$]))
                                    },
                                    l = function(e) {
                                        return "[object Array]" === d(e) && s(e)
                                    },
                                    c = function(e) {
                                        return "[object RegExp]" === d(e) && s(e)
                                    },
                                    u = function(e) {
                                        if (q) return e && "object" == (void 0 === e ? "undefined" : a._(e)) && i._(e, Symbol);
                                        if ("symbol" == (void 0 === e ? "undefined" : a._(e))) return !0;
                                        if (!e || "object" != (void 0 === e ? "undefined" : a._(e)) || !K) return !1;
                                        try {
                                            return K.call(e), !0
                                        } catch (e) {}
                                        return !1
                                    },
                                    f = function(e, t) {
                                        return en.call(e, t)
                                    },
                                    d = function(e) {
                                        return T.call(e)
                                    },
                                    p = function(e, t) {
                                        if (e.indexOf) return e.indexOf(t);
                                        for (var n = 0, r = e.length; n < r; n++)
                                            if (e[n] === t) return n;
                                        return -1
                                    },
                                    h = function(e) {
                                        var t = e.charCodeAt(0),
                                            n = {
                                                8: "b",
                                                9: "t",
                                                10: "n",
                                                12: "f",
                                                13: "r"
                                            } [t];
                                        return n ? "\\" + n : "\\x" + (t < 16 ? "0" : "") + D.call(t.toString(16))
                                    },
                                    y = function(e) {
                                        return "Object(" + e + ")"
                                    },
                                    m = function(e) {
                                        return e + " { ? }"
                                    },
                                    v = function(e, t, n, r) {
                                        return e + " (" + t + ") {" + (r ? g(n, r) : U.call(n, ", ")) + "}"
                                    },
                                    g = function(e, t) {
                                        if (0 === e.length) return "";
                                        var n = "\n" + t.prev + t.base;
                                        return n + U.call(e, "," + n) + "\n" + t.prev
                                    },
                                    b = function(e, t) {
                                        var n = l(e),
                                            r = [];
                                        if (n) {
                                            r.length = e.length;
                                            for (var o = 0; o < e.length; o++) r[o] = f(e, o) ? t(e[o], e) : ""
                                        }
                                        var a, s = "function" == typeof z ? z(e) : [];
                                        if (q) {
                                            a = {};
                                            for (var c = 0; c < s.length; c++) a["$" + s[c]] = s[c]
                                        }
                                        for (var u in e) f(e, u) && (n && String(Number(u)) === u && u < e.length || q && i._(a["$" + u], Symbol) || (F.call(/[^\w$]/, u) ? r.push(t(u, e) + ": " + t(e[u], e)) : r.push(u + ": " + t(e[u], e))));
                                        if ("function" == typeof z)
                                            for (var d = 0; d < s.length; d++) X.call(e, s[d]) && r.push("[" + t(s[d]) + "]: " + t(e[s[d]], e));
                                        return r
                                    },
                                    x = "function" == typeof Map && Map.prototype,
                                    w = Object.getOwnPropertyDescriptor && x ? Object.getOwnPropertyDescriptor(Map.prototype, "size") : null,
                                    E = x && w && "function" == typeof w.get ? w.get : null,
                                    S = x && Map.prototype.forEach,
                                    P = "function" == typeof Set && Set.prototype,
                                    A = Object.getOwnPropertyDescriptor && P ? Object.getOwnPropertyDescriptor(Set.prototype, "size") : null,
                                    C = P && A && "function" == typeof A.get ? A.get : null,
                                    k = P && Set.prototype.forEach,
                                    O = "function" == typeof WeakMap && WeakMap.prototype ? WeakMap.prototype.has : null,
                                    N = "function" == typeof WeakSet && WeakSet.prototype ? WeakSet.prototype.has : null,
                                    R = "function" == typeof WeakRef && WeakRef.prototype ? WeakRef.prototype.deref : null,
                                    _ = Boolean.prototype.valueOf,
                                    T = Object.prototype.toString,
                                    I = Function.prototype.toString,
                                    M = String.prototype.match,
                                    j = String.prototype.slice,
                                    B = String.prototype.replace,
                                    D = String.prototype.toUpperCase,
                                    L = String.prototype.toLowerCase,
                                    F = RegExp.prototype.test,
                                    H = Array.prototype.concat,
                                    U = Array.prototype.join,
                                    V = Array.prototype.slice,
                                    W = Math.floor,
                                    G = "function" == typeof BigInt ? BigInt.prototype.valueOf : null,
                                    z = Object.getOwnPropertySymbols,
                                    K = "function" == typeof Symbol && "symbol" == a._(Symbol.iterator) ? Symbol.prototype.toString : null,
                                    q = "function" == typeof Symbol && "object" == a._(Symbol.iterator),
                                    $ = "function" == typeof Symbol && Symbol.toStringTag && (Symbol.toStringTag, 1) ? Symbol.toStringTag : null,
                                    X = Object.prototype.propertyIsEnumerable,
                                    Z = ("function" == typeof Reflect ? Reflect.getPrototypeOf : Object.getPrototypeOf) || ([].__proto__ === Array.prototype ? function(e) {
                                        return e.__proto__
                                    } : null),
                                    Y = n(2634),
                                    J = Y.custom,
                                    Q = u(J) ? J : null,
                                    ee = {
                                        __proto__: null,
                                        double: '"',
                                        single: "'"
                                    },
                                    et = {
                                        __proto__: null,
                                        double: /(["\\])/g,
                                        single: /(['\\])/g
                                    };
                                e.exports = function e(t, x, w, P) {
                                    var A = x || {};
                                    if (f(A, "quoteStyle") && !f(ee, A.quoteStyle)) throw TypeError('option "quoteStyle" must be "single" or "double"');
                                    if (f(A, "maxStringLength") && ("number" == typeof A.maxStringLength ? A.maxStringLength < 0 && A.maxStringLength !== 1 / 0 : null !== A.maxStringLength)) throw TypeError('option "maxStringLength", if provided, must be a positive integer, Infinity, or `null`');
                                    var T = !f(A, "customInspect") || A.customInspect;
                                    if ("boolean" != typeof T && "symbol" !== T) throw TypeError("option \"customInspect\", if provided, must be `true`, `false`, or `'symbol'`");
                                    if (f(A, "indent") && null !== A.indent && "	" !== A.indent && !(parseInt(A.indent, 10) === A.indent && A.indent > 0)) throw TypeError('option "indent" must be "\\t", an integer > 0, or `null`');
                                    if (f(A, "numericSeparator") && "boolean" != typeof A.numericSeparator) throw TypeError('option "numericSeparator", if provided, must be `true` or `false`');
                                    var D = A.numericSeparator;
                                    if (void 0 === t) return "undefined";
                                    if (null === t) return "null";
                                    if ("boolean" == typeof t) return t ? "true" : "false";
                                    if ("string" == typeof t) return function e(t, n) {
                                        if (t.length > n.maxStringLength) {
                                            var r = t.length - n.maxStringLength;
                                            return e(j.call(t, 0, n.maxStringLength), n) + ("... " + r) + " more character" + (r > 1 ? "s" : "")
                                        }
                                        var i = et[n.quoteStyle || "single"];
                                        return i.lastIndex = 0, o(B.call(B.call(t, i, "\\$1"), /[\x00-\x1f]/g, h), "single", n)
                                    }(t, A);
                                    if ("number" == typeof t) {
                                        if (0 === t) return 1 / 0 / t > 0 ? "0" : "-0";
                                        var F = String(t);
                                        return D ? r(t, F) : F
                                    }
                                    if ("bigint" == (void 0 === t ? "undefined" : a._(t))) {
                                        var W = String(t) + "n";
                                        return D ? r(t, W) : W
                                    }
                                    var z = void 0 === A.depth ? 5 : A.depth;
                                    if (void 0 === w && (w = 0), w >= z && z > 0 && "object" == (void 0 === t ? "undefined" : a._(t))) return l(t) ? "[Array]" : "[Object]";
                                    var J = function(e, t) {
                                        var n;
                                        if ("	" === e.indent) n = "	";
                                        else {
                                            if (!("number" == typeof e.indent && e.indent > 0)) return null;
                                            n = U.call(Array(e.indent + 1), " ")
                                        }
                                        return {
                                            base: n,
                                            prev: U.call(Array(t + 1), n)
                                        }
                                    }(A, w);
                                    if (void 0 === P) P = [];
                                    else if (p(P, t) >= 0) return "[Circular]";

                                    function en(t, n, r) {
                                        if (n && (P = V.call(P)).push(n), r) {
                                            var o = {
                                                depth: A.depth
                                            };
                                            return f(A, "quoteStyle") && (o.quoteStyle = A.quoteStyle), e(t, o, w + 1, P)
                                        }
                                        return e(t, A, w + 1, P)
                                    }
                                    if ("function" == typeof t && !c(t)) {
                                        var er = function(e) {
                                                if (e.name) return e.name;
                                                var t = M.call(I.call(e), /^function\s*([\w$]+)/);
                                                return t ? t[1] : null
                                            }(t),
                                            eo = b(t, en);
                                        return "[Function" + (er ? ": " + er : " (anonymous)") + "]" + (eo.length > 0 ? " { " + U.call(eo, ", ") + " }" : "")
                                    }
                                    if (u(t)) {
                                        var ei = q ? B.call(String(t), /^(Symbol\(.*\))_[^)]*$/, "$1") : K.call(t);
                                        return "object" != (void 0 === t ? "undefined" : a._(t)) || q ? ei : y(ei)
                                    }
                                    if (t && "object" == (void 0 === t ? "undefined" : a._(t)) && ("u" > typeof HTMLElement && i._(t, HTMLElement) || "string" == typeof t.nodeName && "function" == typeof t.getAttribute)) {
                                        for (var ea, es = "<" + L.call(String(t.nodeName)), el = t.attributes || [], ec = 0; ec < el.length; ec++) es += " " + el[ec].name + "=" + o((ea = el[ec].value, B.call(String(ea), /"/g, "&quot;")), "double", A);
                                        return es += ">", t.childNodes && t.childNodes.length && (es += "..."), es + "</" + L.call(String(t.nodeName)) + ">"
                                    }
                                    if (l(t)) {
                                        if (0 === t.length) return "[]";
                                        var eu = b(t, en);
                                        return J && ! function(e) {
                                            for (var t = 0; t < e.length; t++)
                                                if (p(e[t], "\n") >= 0) return !1;
                                            return !0
                                        }(eu) ? "[" + g(eu, J) + "]" : "[ " + U.call(eu, ", ") + " ]"
                                    }
                                    if ("[object Error]" === d(t) && s(t)) {
                                        var ef = b(t, en);
                                        return "cause" in Error.prototype || !("cause" in t) || X.call(t, "cause") ? 0 === ef.length ? "[" + String(t) + "]" : "{ [" + String(t) + "] " + U.call(ef, ", ") + " }" : "{ [" + String(t) + "] " + U.call(H.call("[cause]: " + en(t.cause), ef), ", ") + " }"
                                    }
                                    if ("object" == (void 0 === t ? "undefined" : a._(t)) && T) {
                                        if (Q && "function" == typeof t[Q] && Y) return Y(t, {
                                            depth: z - w
                                        });
                                        if ("symbol" !== T && "function" == typeof t.inspect) return t.inspect()
                                    }
                                    if (function(e) {
                                            if (!E || !e || "object" != (void 0 === e ? "undefined" : a._(e))) return !1;
                                            try {
                                                E.call(e);
                                                try {
                                                    C.call(e)
                                                } catch (e) {
                                                    return !0
                                                }
                                                return i._(e, Map)
                                            } catch (e) {}
                                            return !1
                                        }(t)) {
                                        var ed = [];
                                        return S && S.call(t, function(e, n) {
                                            ed.push(en(n, t, !0) + " => " + en(e, t))
                                        }), v("Map", E.call(t), ed, J)
                                    }
                                    if (function(e) {
                                            if (!C || !e || "object" != (void 0 === e ? "undefined" : a._(e))) return !1;
                                            try {
                                                C.call(e);
                                                try {
                                                    E.call(e)
                                                } catch (e) {
                                                    return !0
                                                }
                                                return i._(e, Set)
                                            } catch (e) {}
                                            return !1
                                        }(t)) {
                                        var ep = [];
                                        return k && k.call(t, function(e) {
                                            ep.push(en(e, t))
                                        }), v("Set", C.call(t), ep, J)
                                    }
                                    if (function(e) {
                                            if (!O || !e || "object" != (void 0 === e ? "undefined" : a._(e))) return !1;
                                            try {
                                                O.call(e, O);
                                                try {
                                                    N.call(e, N)
                                                } catch (e) {
                                                    return !0
                                                }
                                                return i._(e, WeakMap)
                                            } catch (e) {}
                                            return !1
                                        }(t)) return m("WeakMap");
                                    if (function(e) {
                                            if (!N || !e || "object" != (void 0 === e ? "undefined" : a._(e))) return !1;
                                            try {
                                                N.call(e, N);
                                                try {
                                                    O.call(e, O)
                                                } catch (e) {
                                                    return !0
                                                }
                                                return i._(e, WeakSet)
                                            } catch (e) {}
                                            return !1
                                        }(t)) return m("WeakSet");
                                    if (function(e) {
                                            if (!R || !e || "object" != (void 0 === e ? "undefined" : a._(e))) return !1;
                                            try {
                                                return R.call(e), !0
                                            } catch (e) {}
                                            return !1
                                        }(t)) return m("WeakRef");
                                    if ("[object Number]" === d(t) && s(t)) return y(en(Number(t)));
                                    if (function(e) {
                                            if (!e || "object" != (void 0 === e ? "undefined" : a._(e)) || !G) return !1;
                                            try {
                                                return G.call(e), !0
                                            } catch (e) {}
                                            return !1
                                        }(t)) return y(en(G.call(t)));
                                    if ("[object Boolean]" === d(t) && s(t)) return y(_.call(t));
                                    if ("[object String]" === d(t) && s(t)) return y(en(String(t)));
                                    if ("u" > typeof window && t === window) return "{ [object Window] }";
                                    if ("u" > typeof globalThis && t === globalThis || void 0 !== n.g && t === n.g) return "{ [object globalThis] }";
                                    if (!("[object Date]" === d(t) && s(t)) && !c(t)) {
                                        var eh = b(t, en),
                                            ey = Z ? Z(t) === Object.prototype : i._(t, Object) || t.constructor === Object,
                                            em = i._(t, Object) ? "" : "null prototype",
                                            ev = !ey && $ && Object(t) === t && $ in t ? j.call(d(t), 8, -1) : em ? "Object" : "",
                                            eg = (ey || "function" != typeof t.constructor ? "" : t.constructor.name ? t.constructor.name + " " : "") + (ev || em ? "[" + U.call(H.call([], ev || [], em || []), ": ") + "] " : "");
                                        return 0 === eh.length ? eg + "{}" : J ? eg + "{" + g(eh, J) + "}" : eg + "{ " + U.call(eh, ", ") + " }"
                                    }
                                    return String(t)
                                };
                                var en = Object.prototype.hasOwnProperty || function(e) {
                                    return e in this
                                }
                            },
                            9647: function(e) {
                                "use strict";
                                var t = String.prototype.replace,
                                    n = /%20/g,
                                    r = "RFC3986";
                                e.exports = {
                                    default: r,
                                    formatters: {
                                        RFC1738: function(e) {
                                            return t.call(e, n, "+")
                                        },
                                        RFC3986: function(e) {
                                            return String(e)
                                        }
                                    },
                                    RFC1738: "RFC1738",
                                    RFC3986: r
                                }
                            },
                            5882: function(e, t, n) {
                                "use strict";
                                var r = n(6738),
                                    o = n(4662),
                                    s = n(9647),
                                    l = Object.prototype.hasOwnProperty,
                                    c = {
                                        brackets: function(e) {
                                            return e + "[]"
                                        },
                                        comma: "comma",
                                        indices: function(e, t) {
                                            return e + "[" + t + "]"
                                        },
                                        repeat: function(e) {
                                            return e
                                        }
                                    },
                                    u = Array.isArray,
                                    f = Array.prototype.push,
                                    d = function(e, t) {
                                        f.apply(e, u(t) ? t : [t])
                                    },
                                    p = Date.prototype.toISOString,
                                    h = s.default,
                                    y = {
                                        addQueryPrefix: !1,
                                        allowDots: !1,
                                        allowEmptyArrays: !1,
                                        arrayFormat: "indices",
                                        charset: "utf-8",
                                        charsetSentinel: !1,
                                        commaRoundTrip: !1,
                                        delimiter: "&",
                                        encode: !0,
                                        encodeDotInKeys: !1,
                                        encoder: o.encode,
                                        encodeValuesOnly: !1,
                                        filter: void 0,
                                        format: h,
                                        formatter: s.formatters[h],
                                        indices: !1,
                                        serializeDate: function(e) {
                                            return p.call(e)
                                        },
                                        skipNulls: !1,
                                        strictNullHandling: !1
                                    },
                                    m = {},
                                    v = function e(t, n, s, l, c, f, p, h, v, g, b, x, w, E, S, P, A, C) {
                                        for (var k, O = t, N = C, R = 0, _ = !1; void 0 !== (N = N.get(m)) && !_;) {
                                            var T = N.get(t);
                                            if (R += 1, void 0 !== T) {
                                                if (T === R) throw RangeError("Cyclic object value");
                                                _ = !0
                                            }
                                            void 0 === N.get(m) && (R = 0)
                                        }
                                        if ("function" == typeof g ? O = g(n, O) : i._(O, Date) ? O = w(O) : "comma" === s && u(O) && (O = o.maybeMap(O, function(e) {
                                                return i._(e, Date) ? w(e) : e
                                            })), null === O) {
                                            if (f) return v && !P ? v(n, y.encoder, A, "key", E) : n;
                                            O = ""
                                        }
                                        if ("string" == typeof(k = O) || "number" == typeof k || "boolean" == typeof k || "symbol" == (void 0 === k ? "undefined" : a._(k)) || "bigint" == (void 0 === k ? "undefined" : a._(k)) || o.isBuffer(O)) return v ? [S(P ? n : v(n, y.encoder, A, "key", E)) + "=" + S(v(O, y.encoder, A, "value", E))] : [S(n) + "=" + S(String(O))];
                                        var I, M = [];
                                        if (void 0 === O) return M;
                                        if ("comma" === s && u(O)) P && v && (O = o.maybeMap(O, v)), I = [{
                                            value: O.length > 0 ? O.join(",") || null : void 0
                                        }];
                                        else if (u(g)) I = g;
                                        else {
                                            var j = Object.keys(O);
                                            I = b ? j.sort(b) : j
                                        }
                                        var B = h ? String(n).replace(/\./g, "%2E") : String(n),
                                            D = l && u(O) && 1 === O.length ? B + "[]" : B;
                                        if (c && u(O) && 0 === O.length) return D + "[]";
                                        for (var L = 0; L < I.length; ++L) {
                                            var F = I[L],
                                                H = "object" == (void 0 === F ? "undefined" : a._(F)) && F && void 0 !== F.value ? F.value : O[F];
                                            if (!p || null !== H) {
                                                var U = x && h ? String(F).replace(/\./g, "%2E") : String(F),
                                                    V = u(O) ? "function" == typeof s ? s(D, U) : D : D + (x ? "." + U : "[" + U + "]");
                                                C.set(t, R);
                                                var W = r();
                                                W.set(m, C), d(M, e(H, V, s, l, c, f, p, h, "comma" === s && P && u(O) ? null : v, g, b, x, w, E, S, P, A, W))
                                            }
                                        }
                                        return M
                                    };
                                e.exports = function(e, t) {
                                    var n, o = e,
                                        i = function(e) {
                                            if (!e) return y;
                                            if (void 0 !== e.allowEmptyArrays && "boolean" != typeof e.allowEmptyArrays) throw TypeError("`allowEmptyArrays` option can only be `true` or `false`, when provided");
                                            if (void 0 !== e.encodeDotInKeys && "boolean" != typeof e.encodeDotInKeys) throw TypeError("`encodeDotInKeys` option can only be `true` or `false`, when provided");
                                            if (null !== e.encoder && void 0 !== e.encoder && "function" != typeof e.encoder) throw TypeError("Encoder has to be a function.");
                                            var t = e.charset || y.charset;
                                            if (void 0 !== e.charset && "utf-8" !== e.charset && "iso-8859-1" !== e.charset) throw TypeError("The charset option must be either utf-8, iso-8859-1, or undefined");
                                            var n = s.default;
                                            if (void 0 !== e.format) {
                                                if (!l.call(s.formatters, e.format)) throw TypeError("Unknown format option provided.");
                                                n = e.format
                                            }
                                            var r, o = s.formatters[n],
                                                i = y.filter;
                                            if (("function" == typeof e.filter || u(e.filter)) && (i = e.filter), r = e.arrayFormat in c ? e.arrayFormat : "indices" in e ? e.indices ? "indices" : "repeat" : y.arrayFormat, "commaRoundTrip" in e && "boolean" != typeof e.commaRoundTrip) throw TypeError("`commaRoundTrip` must be a boolean, or absent");
                                            var a = void 0 === e.allowDots ? !0 === e.encodeDotInKeys || y.allowDots : !!e.allowDots;
                                            return {
                                                addQueryPrefix: "boolean" == typeof e.addQueryPrefix ? e.addQueryPrefix : y.addQueryPrefix,
                                                allowDots: a,
                                                allowEmptyArrays: "boolean" == typeof e.allowEmptyArrays ? !!e.allowEmptyArrays : y.allowEmptyArrays,
                                                arrayFormat: r,
                                                charset: t,
                                                charsetSentinel: "boolean" == typeof e.charsetSentinel ? e.charsetSentinel : y.charsetSentinel,
                                                commaRoundTrip: !!e.commaRoundTrip,
                                                delimiter: void 0 === e.delimiter ? y.delimiter : e.delimiter,
                                                encode: "boolean" == typeof e.encode ? e.encode : y.encode,
                                                encodeDotInKeys: "boolean" == typeof e.encodeDotInKeys ? e.encodeDotInKeys : y.encodeDotInKeys,
                                                encoder: "function" == typeof e.encoder ? e.encoder : y.encoder,
                                                encodeValuesOnly: "boolean" == typeof e.encodeValuesOnly ? e.encodeValuesOnly : y.encodeValuesOnly,
                                                filter: i,
                                                format: n,
                                                formatter: o,
                                                serializeDate: "function" == typeof e.serializeDate ? e.serializeDate : y.serializeDate,
                                                skipNulls: "boolean" == typeof e.skipNulls ? e.skipNulls : y.skipNulls,
                                                sort: "function" == typeof e.sort ? e.sort : null,
                                                strictNullHandling: "boolean" == typeof e.strictNullHandling ? e.strictNullHandling : y.strictNullHandling
                                            }
                                        }(t);
                                    "function" == typeof i.filter ? o = (0, i.filter)("", o) : u(i.filter) && (n = i.filter);
                                    var f = [];
                                    if ("object" != (void 0 === o ? "undefined" : a._(o)) || null === o) return "";
                                    var p = c[i.arrayFormat],
                                        h = "comma" === p && i.commaRoundTrip;
                                    n || (n = Object.keys(o)), i.sort && n.sort(i.sort);
                                    for (var m = r(), g = 0; g < n.length; ++g) {
                                        var b = n[g],
                                            x = o[b];
                                        i.skipNulls && null === x || d(f, v(x, b, p, h, i.allowEmptyArrays, i.strictNullHandling, i.skipNulls, i.encodeDotInKeys, i.encode ? i.encoder : null, i.filter, i.sort, i.allowDots, i.serializeDate, i.format, i.formatter, i.encodeValuesOnly, i.charset, m))
                                    }
                                    var w = f.join(i.delimiter),
                                        E = !0 === i.addQueryPrefix ? "?" : "";
                                    return i.charsetSentinel && ("iso-8859-1" === i.charset ? E += "utf8=%26%2310003%3B&" : E += "utf8=%E2%9C%93&"), w.length > 0 ? E + w : ""
                                }
                            },
                            4662: function(e, t, n) {
                                "use strict";
                                var r = n(9647),
                                    o = Object.prototype.hasOwnProperty,
                                    i = Array.isArray,
                                    s = function() {
                                        for (var e = [], t = 0; t < 256; ++t) e.push("%" + ((t < 16 ? "0" : "") + t.toString(16)).toUpperCase());
                                        return e
                                    }(),
                                    l = function(e, t) {
                                        for (var n = t && t.plainObjects ? {
                                                __proto__: null
                                            } : {}, r = 0; r < e.length; ++r) void 0 !== e[r] && (n[r] = e[r]);
                                        return n
                                    };
                                e.exports = {
                                    arrayToObject: l,
                                    assign: function(e, t) {
                                        return Object.keys(t).reduce(function(e, n) {
                                            return e[n] = t[n], e
                                        }, e)
                                    },
                                    combine: function(e, t) {
                                        return [].concat(e, t)
                                    },
                                    compact: function(e) {
                                        for (var t = [{
                                                obj: {
                                                    o: e
                                                },
                                                prop: "o"
                                            }], n = [], r = 0; r < t.length; ++r)
                                            for (var o = t[r], s = o.obj[o.prop], l = Object.keys(s), c = 0; c < l.length; ++c) {
                                                var u = l[c],
                                                    f = s[u];
                                                "object" == (void 0 === f ? "undefined" : a._(f)) && null !== f && -1 === n.indexOf(f) && (t.push({
                                                    obj: s,
                                                    prop: u
                                                }), n.push(f))
                                            }
                                        return function(e) {
                                            for (; e.length > 1;) {
                                                var t = e.pop(),
                                                    n = t.obj[t.prop];
                                                if (i(n)) {
                                                    for (var r = [], o = 0; o < n.length; ++o) void 0 !== n[o] && r.push(n[o]);
                                                    t.obj[t.prop] = r
                                                }
                                            }
                                        }(t), e
                                    },
                                    decode: function(e, t, n) {
                                        var r = e.replace(/\+/g, " ");
                                        if ("iso-8859-1" === n) return r.replace(/%[0-9a-f]{2}/gi, unescape);
                                        try {
                                            return decodeURIComponent(r)
                                        } catch (e) {
                                            return r
                                        }
                                    },
                                    encode: function(e, t, n, o, i) {
                                        if (0 === e.length) return e;
                                        var l = e;
                                        if ("symbol" == (void 0 === e ? "undefined" : a._(e)) ? l = Symbol.prototype.toString.call(e) : "string" != typeof e && (l = String(e)), "iso-8859-1" === n) return escape(l).replace(/%u[0-9a-f]{4}/gi, function(e) {
                                            return "%26%23" + parseInt(e.slice(2), 16) + "%3B"
                                        });
                                        for (var c = "", u = 0; u < l.length; u += 1024) {
                                            for (var f = l.length >= 1024 ? l.slice(u, u + 1024) : l, d = [], p = 0; p < f.length; ++p) {
                                                var h = f.charCodeAt(p);
                                                45 === h || 46 === h || 95 === h || 126 === h || h >= 48 && h <= 57 || h >= 65 && h <= 90 || h >= 97 && h <= 122 || i === r.RFC1738 && (40 === h || 41 === h) ? d[d.length] = f.charAt(p) : h < 128 ? d[d.length] = s[h] : h < 2048 ? d[d.length] = s[192 | h >> 6] + s[128 | 63 & h] : h < 55296 || h >= 57344 ? d[d.length] = s[224 | h >> 12] + s[128 | h >> 6 & 63] + s[128 | 63 & h] : (p += 1, h = 65536 + ((1023 & h) << 10 | 1023 & f.charCodeAt(p)), d[d.length] = s[240 | h >> 18] + s[128 | h >> 12 & 63] + s[128 | h >> 6 & 63] + s[128 | 63 & h])
                                            }
                                            c += d.join("")
                                        }
                                        return c
                                    },
                                    isBuffer: function(e) {
                                        return !(!e || "object" != (void 0 === e ? "undefined" : a._(e)) || !(e.constructor && e.constructor.isBuffer && e.constructor.isBuffer(e)))
                                    },
                                    isRegExp: function(e) {
                                        return "[object RegExp]" === Object.prototype.toString.call(e)
                                    },
                                    maybeMap: function(e, t) {
                                        if (i(e)) {
                                            for (var n = [], r = 0; r < e.length; r += 1) n.push(t(e[r]));
                                            return n
                                        }
                                        return t(e)
                                    },
                                    merge: function e(t, n, r) {
                                        if (!n) return t;
                                        if ("object" != (void 0 === n ? "undefined" : a._(n)) && "function" != typeof n) {
                                            if (i(t)) t.push(n);
                                            else {
                                                if (!t || "object" != (void 0 === t ? "undefined" : a._(t))) return [t, n];
                                                (r && (r.plainObjects || r.allowPrototypes) || !o.call(Object.prototype, n)) && (t[n] = !0)
                                            }
                                            return t
                                        }
                                        if (!t || "object" != (void 0 === t ? "undefined" : a._(t))) return [t].concat(n);
                                        var s = t;
                                        return i(t) && !i(n) && (s = l(t, r)), i(t) && i(n) ? (n.forEach(function(n, i) {
                                            if (o.call(t, i)) {
                                                var s = t[i];
                                                s && "object" == (void 0 === s ? "undefined" : a._(s)) && n && "object" == (void 0 === n ? "undefined" : a._(n)) ? t[i] = e(s, n, r) : t.push(n)
                                            } else t[i] = n
                                        }), t) : Object.keys(n).reduce(function(t, i) {
                                            var a = n[i];
                                            return o.call(t, i) ? t[i] = e(t[i], a, r) : t[i] = a, t
                                        }, s)
                                    }
                                }
                            },
                            6738: function(e, t, n) {
                                "use strict";
                                var r = n(6785),
                                    o = n(5937),
                                    i = n(8709),
                                    a = n(885),
                                    s = n(8977) || a || i;
                                e.exports = function() {
                                    var e, t = {
                                        assert: function(e) {
                                            if (!t.has(e)) throw new r("Side channel does not contain " + o(e))
                                        },
                                        delete: function(t) {
                                            return !!e && e.delete(t)
                                        },
                                        get: function(t) {
                                            return e && e.get(t)
                                        },
                                        has: function(t) {
                                            return !!e && e.has(t)
                                        },
                                        set: function(t, n) {
                                            e || (e = s()), e.set(t, n)
                                        }
                                    };
                                    return t
                                }
                            },
                            8709: function(e, t, n) {
                                "use strict";
                                var r = n(5937),
                                    o = n(6785),
                                    i = function(e, t, n) {
                                        for (var r, o = e; null != (r = o.next); o = r)
                                            if (r.key === t) return o.next = r.next, n || (r.next = e.next, e.next = r), r
                                    };
                                e.exports = function() {
                                    var e, t = {
                                        assert: function(e) {
                                            if (!t.has(e)) throw new o("Side channel does not contain " + r(e))
                                        },
                                        delete: function(t) {
                                            var n = e && e.next,
                                                r = function(e, t) {
                                                    if (e) return i(e, t, !0)
                                                }(e, t);
                                            return r && n && n === r && (e = void 0), !!r
                                        },
                                        get: function(t) {
                                            var n = e;
                                            if (n) {
                                                var r = i(n, t);
                                                return r && r.value
                                            }
                                        },
                                        has: function(t) {
                                            var n;
                                            return !!(n = e) && !!i(n, t)
                                        },
                                        set: function(t, n) {
                                            var r, o;
                                            e || (e = {
                                                next: void 0
                                            }), (o = i(r = e, t)) ? o.value = n : r.next = {
                                                key: t,
                                                next: r.next,
                                                value: n
                                            }
                                        }
                                    };
                                    return t
                                }
                            },
                            885: function(e, t, n) {
                                "use strict";
                                var r = n(4885),
                                    o = n(2774),
                                    i = n(5937),
                                    a = n(6785),
                                    s = r("%Map%", !0),
                                    l = o("Map.prototype.get", !0),
                                    c = o("Map.prototype.set", !0),
                                    u = o("Map.prototype.has", !0),
                                    f = o("Map.prototype.delete", !0),
                                    d = o("Map.prototype.size", !0);
                                e.exports = !!s && function() {
                                    var e, t = {
                                        assert: function(e) {
                                            if (!t.has(e)) throw new a("Side channel does not contain " + i(e))
                                        },
                                        delete: function(t) {
                                            if (e) {
                                                var n = f(e, t);
                                                return 0 === d(e) && (e = void 0), n
                                            }
                                            return !1
                                        },
                                        get: function(t) {
                                            if (e) return l(e, t)
                                        },
                                        has: function(t) {
                                            return !!e && u(e, t)
                                        },
                                        set: function(t, n) {
                                            e || (e = new s), c(e, t, n)
                                        }
                                    };
                                    return t
                                }
                            },
                            1823: function(e) {
                                "use strict";
                                var t = Object.defineProperty || !1;
                                if (t) try {
                                    t({}, "a", {
                                        value: 1
                                    })
                                } catch (e) {
                                    t = !1
                                }
                                e.exports = t
                            },
                            4885: function(e, t, n) {
                                "use strict";
                                var r, o = n(5846),
                                    i = n(5293),
                                    s = n(9055),
                                    l = n(8888),
                                    c = n(7900),
                                    u = n(5389),
                                    f = n(6785),
                                    d = n(4055),
                                    p = n(716),
                                    h = n(7450),
                                    y = n(3774),
                                    m = n(7552),
                                    v = n(5874),
                                    g = n(9292),
                                    b = n(6071),
                                    x = Function,
                                    w = function(e) {
                                        try {
                                            return x('"use strict"; return (' + e + ").constructor;")()
                                        } catch (e) {}
                                    },
                                    E = n(5875),
                                    S = n(1823),
                                    P = function() {
                                        throw new f
                                    },
                                    A = E ? function() {
                                        try {
                                            return P
                                        } catch (e) {
                                            try {
                                                return E(arguments, "callee").get
                                            } catch (e) {
                                                return P
                                            }
                                        }
                                    }() : P,
                                    C = n(5639)(),
                                    k = n(7106),
                                    O = n(3766),
                                    N = n(6822),
                                    R = n(3036),
                                    _ = n(78),
                                    T = {},
                                    I = "u" > typeof Uint8Array && k ? k(Uint8Array) : r,
                                    M = {
                                        __proto__: null,
                                        "%AggregateError%": "u" < typeof AggregateError ? r : AggregateError,
                                        "%Array%": Array,
                                        "%ArrayBuffer%": "u" < typeof ArrayBuffer ? r : ArrayBuffer,
                                        "%ArrayIteratorPrototype%": C && k ? k([][Symbol.iterator]()) : r,
                                        "%AsyncFromSyncIteratorPrototype%": r,
                                        "%AsyncFunction%": T,
                                        "%AsyncGenerator%": T,
                                        "%AsyncGeneratorFunction%": T,
                                        "%AsyncIteratorPrototype%": T,
                                        "%Atomics%": "u" < typeof Atomics ? r : Atomics,
                                        "%BigInt%": "u" < typeof BigInt ? r : BigInt,
                                        "%BigInt64Array%": "u" < typeof BigInt64Array ? r : BigInt64Array,
                                        "%BigUint64Array%": "u" < typeof BigUint64Array ? r : BigUint64Array,
                                        "%Boolean%": Boolean,
                                        "%DataView%": "u" < typeof DataView ? r : DataView,
                                        "%Date%": Date,
                                        "%decodeURI%": decodeURI,
                                        "%decodeURIComponent%": decodeURIComponent,
                                        "%encodeURI%": encodeURI,
                                        "%encodeURIComponent%": encodeURIComponent,
                                        "%Error%": i,
                                        "%eval%": eval,
                                        "%EvalError%": s,
                                        "%Float32Array%": "u" < typeof Float32Array ? r : Float32Array,
                                        "%Float64Array%": "u" < typeof Float64Array ? r : Float64Array,
                                        "%FinalizationRegistry%": "u" < typeof FinalizationRegistry ? r : FinalizationRegistry,
                                        "%Function%": x,
                                        "%GeneratorFunction%": T,
                                        "%Int8Array%": "u" < typeof Int8Array ? r : Int8Array,
                                        "%Int16Array%": "u" < typeof Int16Array ? r : Int16Array,
                                        "%Int32Array%": "u" < typeof Int32Array ? r : Int32Array,
                                        "%isFinite%": isFinite,
                                        "%isNaN%": isNaN,
                                        "%IteratorPrototype%": C && k ? k(k([][Symbol.iterator]())) : r,
                                        "%JSON%": "object" == ("u" < typeof JSON ? "undefined" : a._(JSON)) ? JSON : r,
                                        "%Map%": "u" < typeof Map ? r : Map,
                                        "%MapIteratorPrototype%": "u" > typeof Map && C && k ? k((new Map)[Symbol.iterator]()) : r,
                                        "%Math%": Math,
                                        "%Number%": Number,
                                        "%Object%": o,
                                        "%Object.getOwnPropertyDescriptor%": E,
                                        "%parseFloat%": parseFloat,
                                        "%parseInt%": parseInt,
                                        "%Promise%": "u" < typeof Promise ? r : Promise,
                                        "%Proxy%": "u" < typeof Proxy ? r : Proxy,
                                        "%RangeError%": l,
                                        "%ReferenceError%": c,
                                        "%Reflect%": "u" < typeof Reflect ? r : Reflect,
                                        "%RegExp%": RegExp,
                                        "%Set%": "u" < typeof Set ? r : Set,
                                        "%SetIteratorPrototype%": "u" > typeof Set && C && k ? k((new Set)[Symbol.iterator]()) : r,
                                        "%SharedArrayBuffer%": "u" < typeof SharedArrayBuffer ? r : SharedArrayBuffer,
                                        "%String%": String,
                                        "%StringIteratorPrototype%": C && k ? k("" [Symbol.iterator]()) : r,
                                        "%Symbol%": C ? Symbol : r,
                                        "%SyntaxError%": u,
                                        "%ThrowTypeError%": A,
                                        "%TypedArray%": I,
                                        "%TypeError%": f,
                                        "%Uint8Array%": "u" < typeof Uint8Array ? r : Uint8Array,
                                        "%Uint8ClampedArray%": "u" < typeof Uint8ClampedArray ? r : Uint8ClampedArray,
                                        "%Uint16Array%": "u" < typeof Uint16Array ? r : Uint16Array,
                                        "%Uint32Array%": "u" < typeof Uint32Array ? r : Uint32Array,
                                        "%URIError%": d,
                                        "%WeakMap%": "u" < typeof WeakMap ? r : WeakMap,
                                        "%WeakRef%": "u" < typeof WeakRef ? r : WeakRef,
                                        "%WeakSet%": "u" < typeof WeakSet ? r : WeakSet,
                                        "%Function.prototype.call%": _,
                                        "%Function.prototype.apply%": R,
                                        "%Object.defineProperty%": S,
                                        "%Object.getPrototypeOf%": O,
                                        "%Math.abs%": p,
                                        "%Math.floor%": h,
                                        "%Math.max%": y,
                                        "%Math.min%": m,
                                        "%Math.pow%": v,
                                        "%Math.round%": g,
                                        "%Math.sign%": b,
                                        "%Reflect.getPrototypeOf%": N
                                    };
                                if (k) try {
                                    null.error
                                } catch (e) {
                                    var j = k(k(e));
                                    M["%Error.prototype%"] = j
                                }
                                var B = function e(t) {
                                        var n;
                                        if ("%AsyncFunction%" === t) n = w("async function () {}");
                                        else if ("%GeneratorFunction%" === t) n = w("function* () {}");
                                        else if ("%AsyncGeneratorFunction%" === t) n = w("async function* () {}");
                                        else if ("%AsyncGenerator%" === t) {
                                            var r = e("%AsyncGeneratorFunction%");
                                            r && (n = r.prototype)
                                        } else if ("%AsyncIteratorPrototype%" === t) {
                                            var o = e("%AsyncGenerator%");
                                            o && k && (n = k(o.prototype))
                                        }
                                        return M[t] = n, n
                                    },
                                    D = {
                                        __proto__: null,
                                        "%ArrayBufferPrototype%": ["ArrayBuffer", "prototype"],
                                        "%ArrayPrototype%": ["Array", "prototype"],
                                        "%ArrayProto_entries%": ["Array", "prototype", "entries"],
                                        "%ArrayProto_forEach%": ["Array", "prototype", "forEach"],
                                        "%ArrayProto_keys%": ["Array", "prototype", "keys"],
                                        "%ArrayProto_values%": ["Array", "prototype", "values"],
                                        "%AsyncFunctionPrototype%": ["AsyncFunction", "prototype"],
                                        "%AsyncGenerator%": ["AsyncGeneratorFunction", "prototype"],
                                        "%AsyncGeneratorPrototype%": ["AsyncGeneratorFunction", "prototype", "prototype"],
                                        "%BooleanPrototype%": ["Boolean", "prototype"],
                                        "%DataViewPrototype%": ["DataView", "prototype"],
                                        "%DatePrototype%": ["Date", "prototype"],
                                        "%ErrorPrototype%": ["Error", "prototype"],
                                        "%EvalErrorPrototype%": ["EvalError", "prototype"],
                                        "%Float32ArrayPrototype%": ["Float32Array", "prototype"],
                                        "%Float64ArrayPrototype%": ["Float64Array", "prototype"],
                                        "%FunctionPrototype%": ["Function", "prototype"],
                                        "%Generator%": ["GeneratorFunction", "prototype"],
                                        "%GeneratorPrototype%": ["GeneratorFunction", "prototype", "prototype"],
                                        "%Int8ArrayPrototype%": ["Int8Array", "prototype"],
                                        "%Int16ArrayPrototype%": ["Int16Array", "prototype"],
                                        "%Int32ArrayPrototype%": ["Int32Array", "prototype"],
                                        "%JSONParse%": ["JSON", "parse"],
                                        "%JSONStringify%": ["JSON", "stringify"],
                                        "%MapPrototype%": ["Map", "prototype"],
                                        "%NumberPrototype%": ["Number", "prototype"],
                                        "%ObjectPrototype%": ["Object", "prototype"],
                                        "%ObjProto_toString%": ["Object", "prototype", "toString"],
                                        "%ObjProto_valueOf%": ["Object", "prototype", "valueOf"],
                                        "%PromisePrototype%": ["Promise", "prototype"],
                                        "%PromiseProto_then%": ["Promise", "prototype", "then"],
                                        "%Promise_all%": ["Promise", "all"],
                                        "%Promise_reject%": ["Promise", "reject"],
                                        "%Promise_resolve%": ["Promise", "resolve"],
                                        "%RangeErrorPrototype%": ["RangeError", "prototype"],
                                        "%ReferenceErrorPrototype%": ["ReferenceError", "prototype"],
                                        "%RegExpPrototype%": ["RegExp", "prototype"],
                                        "%SetPrototype%": ["Set", "prototype"],
                                        "%SharedArrayBufferPrototype%": ["SharedArrayBuffer", "prototype"],
                                        "%StringPrototype%": ["String", "prototype"],
                                        "%SymbolPrototype%": ["Symbol", "prototype"],
                                        "%SyntaxErrorPrototype%": ["SyntaxError", "prototype"],
                                        "%TypedArrayPrototype%": ["TypedArray", "prototype"],
                                        "%TypeErrorPrototype%": ["TypeError", "prototype"],
                                        "%Uint8ArrayPrototype%": ["Uint8Array", "prototype"],
                                        "%Uint8ClampedArrayPrototype%": ["Uint8ClampedArray", "prototype"],
                                        "%Uint16ArrayPrototype%": ["Uint16Array", "prototype"],
                                        "%Uint32ArrayPrototype%": ["Uint32Array", "prototype"],
                                        "%URIErrorPrototype%": ["URIError", "prototype"],
                                        "%WeakMapPrototype%": ["WeakMap", "prototype"],
                                        "%WeakSetPrototype%": ["WeakSet", "prototype"]
                                    },
                                    L = n(5049),
                                    F = n(5215),
                                    H = L.call(_, Array.prototype.concat),
                                    U = L.call(R, Array.prototype.splice),
                                    V = L.call(_, String.prototype.replace),
                                    W = L.call(_, String.prototype.slice),
                                    G = L.call(_, RegExp.prototype.exec),
                                    z = /[^%.[\]]+|\[(?:(-?\d+(?:\.\d+)?)|(["'])((?:(?!\2)[^\\]|\\.)*?)\2)\]|(?=(?:\.|\[\])(?:\.|\[\]|%$))/g,
                                    K = /\\(\\)?/g,
                                    q = function(e, t) {
                                        var n, r = e;
                                        if (F(D, r) && (r = "%" + (n = D[r])[0] + "%"), F(M, r)) {
                                            var o = M[r];
                                            if (o === T && (o = B(r)), void 0 === o && !t) throw new f("intrinsic " + e + " exists, but is not available. Please file an issue!");
                                            return {
                                                alias: n,
                                                name: r,
                                                value: o
                                            }
                                        }
                                        throw new u("intrinsic " + e + " does not exist!")
                                    };
                                e.exports = function(e, t) {
                                    if ("string" != typeof e || 0 === e.length) throw new f("intrinsic name must be a non-empty string");
                                    if (arguments.length > 1 && "boolean" != typeof t) throw new f('"allowMissing" argument must be a boolean');
                                    if (null === G(/^%?[^%]*%?$/, e)) throw new u("`%` may not be present anywhere but at the beginning and end of the intrinsic name");
                                    var n = function(e) {
                                            var t = W(e, 0, 1),
                                                n = W(e, -1);
                                            if ("%" === t && "%" !== n) throw new u("invalid intrinsic syntax, expected closing `%`");
                                            if ("%" === n && "%" !== t) throw new u("invalid intrinsic syntax, expected opening `%`");
                                            var r = [];
                                            return V(e, z, function(e, t, n, o) {
                                                r[r.length] = n ? V(o, K, "$1") : t || e
                                            }), r
                                        }(e),
                                        r = n.length > 0 ? n[0] : "",
                                        o = q("%" + r + "%", t),
                                        i = o.name,
                                        a = o.value,
                                        s = !1,
                                        l = o.alias;
                                    l && (r = l[0], U(n, H([0, 1], l)));
                                    for (var c = 1, d = !0; c < n.length; c += 1) {
                                        var p = n[c],
                                            h = W(p, 0, 1),
                                            y = W(p, -1);
                                        if (('"' === h || "'" === h || "`" === h || '"' === y || "'" === y || "`" === y) && h !== y) throw new u("property names with quotes must have matching quotes");
                                        if ("constructor" !== p && d || (s = !0), F(M, i = "%" + (r += "." + p) + "%")) a = M[i];
                                        else if (null != a) {
                                            if (!(p in a)) {
                                                if (!t) throw new f("base intrinsic for " + e + " exists, but the property is not available.");
                                                return
                                            }
                                            if (E && c + 1 >= n.length) {
                                                var m = E(a, p);
                                                a = (d = !!m) && "get" in m && !("originalValue" in m.get) ? m.get : a[p]
                                            } else d = F(a, p), a = a[p];
                                            d && !s && (M[i] = a)
                                        }
                                    }
                                    return a
                                }
                            },
                            7189: function(e) {
                                "use strict";
                                e.exports = Object.getOwnPropertyDescriptor
                            },
                            5875: function(e, t, n) {
                                "use strict";
                                var r = n(7189);
                                if (r) try {
                                    r([], "length")
                                } catch (e) {
                                    r = null
                                }
                                e.exports = r
                            },
                            5639: function(e, t, n) {
                                "use strict";
                                var r = "u" > typeof Symbol && Symbol,
                                    o = n(9570);
                                e.exports = function() {
                                    return "function" == typeof r && "function" == typeof Symbol && "symbol" == a._(r("foo")) && "symbol" == a._(Symbol("bar")) && o()
                                }
                            },
                            9570: function(e) {
                                "use strict";
                                e.exports = function() {
                                    if ("function" != typeof Symbol || "function" != typeof Object.getOwnPropertySymbols) return !1;
                                    if ("symbol" == a._(Symbol.iterator)) return !0;
                                    var e = {},
                                        t = Symbol("test"),
                                        n = Object(t);
                                    if ("string" == typeof t || "[object Symbol]" !== Object.prototype.toString.call(t) || "[object Symbol]" !== Object.prototype.toString.call(n)) return !1;
                                    for (var r in e[t] = 42, e) return !1;
                                    if ("function" == typeof Object.keys && 0 !== Object.keys(e).length || "function" == typeof Object.getOwnPropertyNames && 0 !== Object.getOwnPropertyNames(e).length) return !1;
                                    var o = Object.getOwnPropertySymbols(e);
                                    if (1 !== o.length || o[0] !== t || !Object.prototype.propertyIsEnumerable.call(e, t)) return !1;
                                    if ("function" == typeof Object.getOwnPropertyDescriptor) {
                                        var i = Object.getOwnPropertyDescriptor(e, t);
                                        if (42 !== i.value || !0 !== i.enumerable) return !1
                                    }
                                    return !0
                                }
                            },
                            8977: function(e, t, n) {
                                "use strict";
                                var r = n(8297),
                                    o = n(2774),
                                    i = n(5937),
                                    s = n(885),
                                    l = n(6785),
                                    c = r("%WeakMap%", !0),
                                    u = o("WeakMap.prototype.get", !0),
                                    f = o("WeakMap.prototype.set", !0),
                                    d = o("WeakMap.prototype.has", !0),
                                    p = o("WeakMap.prototype.delete", !0);
                                e.exports = c ? function() {
                                    var e, t, n = {
                                        assert: function(e) {
                                            if (!n.has(e)) throw new l("Side channel does not contain " + i(e))
                                        },
                                        delete: function(n) {
                                            if (c && n && ("object" == (void 0 === n ? "undefined" : a._(n)) || "function" == typeof n)) {
                                                if (e) return p(e, n)
                                            } else if (s && t) return t.delete(n);
                                            return !1
                                        },
                                        get: function(n) {
                                            return c && n && ("object" == (void 0 === n ? "undefined" : a._(n)) || "function" == typeof n) && e ? u(e, n) : t && t.get(n)
                                        },
                                        has: function(n) {
                                            return c && n && ("object" == (void 0 === n ? "undefined" : a._(n)) || "function" == typeof n) && e ? d(e, n) : !!t && t.has(n)
                                        },
                                        set: function(n, r) {
                                            c && n && ("object" == (void 0 === n ? "undefined" : a._(n)) || "function" == typeof n) ? (e || (e = new c), f(e, n, r)) : s && (t || (t = s()), t.set(n, r))
                                        }
                                    };
                                    return n
                                } : s
                            },
                            315: function(e) {
                                "use strict";
                                var t = Object.defineProperty || !1;
                                if (t) try {
                                    t({}, "a", {
                                        value: 1
                                    })
                                } catch (e) {
                                    t = !1
                                }
                                e.exports = t
                            },
                            8297: function(e, t, n) {
                                "use strict";
                                var r, o = n(5846),
                                    i = n(5293),
                                    s = n(9055),
                                    l = n(8888),
                                    c = n(7900),
                                    u = n(5389),
                                    f = n(6785),
                                    d = n(4055),
                                    p = n(716),
                                    h = n(7450),
                                    y = n(3774),
                                    m = n(7552),
                                    v = n(5874),
                                    g = n(9292),
                                    b = n(6071),
                                    x = Function,
                                    w = function(e) {
                                        try {
                                            return x('"use strict"; return (' + e + ").constructor;")()
                                        } catch (e) {}
                                    },
                                    E = n(4415),
                                    S = n(315),
                                    P = function() {
                                        throw new f
                                    },
                                    A = E ? function() {
                                        try {
                                            return P
                                        } catch (e) {
                                            try {
                                                return E(arguments, "callee").get
                                            } catch (e) {
                                                return P
                                            }
                                        }
                                    }() : P,
                                    C = n(9715)(),
                                    k = n(7106),
                                    O = n(3766),
                                    N = n(6822),
                                    R = n(3036),
                                    _ = n(78),
                                    T = {},
                                    I = "u" > typeof Uint8Array && k ? k(Uint8Array) : r,
                                    M = {
                                        __proto__: null,
                                        "%AggregateError%": "u" < typeof AggregateError ? r : AggregateError,
                                        "%Array%": Array,
                                        "%ArrayBuffer%": "u" < typeof ArrayBuffer ? r : ArrayBuffer,
                                        "%ArrayIteratorPrototype%": C && k ? k([][Symbol.iterator]()) : r,
                                        "%AsyncFromSyncIteratorPrototype%": r,
                                        "%AsyncFunction%": T,
                                        "%AsyncGenerator%": T,
                                        "%AsyncGeneratorFunction%": T,
                                        "%AsyncIteratorPrototype%": T,
                                        "%Atomics%": "u" < typeof Atomics ? r : Atomics,
                                        "%BigInt%": "u" < typeof BigInt ? r : BigInt,
                                        "%BigInt64Array%": "u" < typeof BigInt64Array ? r : BigInt64Array,
                                        "%BigUint64Array%": "u" < typeof BigUint64Array ? r : BigUint64Array,
                                        "%Boolean%": Boolean,
                                        "%DataView%": "u" < typeof DataView ? r : DataView,
                                        "%Date%": Date,
                                        "%decodeURI%": decodeURI,
                                        "%decodeURIComponent%": decodeURIComponent,
                                        "%encodeURI%": encodeURI,
                                        "%encodeURIComponent%": encodeURIComponent,
                                        "%Error%": i,
                                        "%eval%": eval,
                                        "%EvalError%": s,
                                        "%Float32Array%": "u" < typeof Float32Array ? r : Float32Array,
                                        "%Float64Array%": "u" < typeof Float64Array ? r : Float64Array,
                                        "%FinalizationRegistry%": "u" < typeof FinalizationRegistry ? r : FinalizationRegistry,
                                        "%Function%": x,
                                        "%GeneratorFunction%": T,
                                        "%Int8Array%": "u" < typeof Int8Array ? r : Int8Array,
                                        "%Int16Array%": "u" < typeof Int16Array ? r : Int16Array,
                                        "%Int32Array%": "u" < typeof Int32Array ? r : Int32Array,
                                        "%isFinite%": isFinite,
                                        "%isNaN%": isNaN,
                                        "%IteratorPrototype%": C && k ? k(k([][Symbol.iterator]())) : r,
                                        "%JSON%": "object" == ("u" < typeof JSON ? "undefined" : a._(JSON)) ? JSON : r,
                                        "%Map%": "u" < typeof Map ? r : Map,
                                        "%MapIteratorPrototype%": "u" > typeof Map && C && k ? k((new Map)[Symbol.iterator]()) : r,
                                        "%Math%": Math,
                                        "%Number%": Number,
                                        "%Object%": o,
                                        "%Object.getOwnPropertyDescriptor%": E,
                                        "%parseFloat%": parseFloat,
                                        "%parseInt%": parseInt,
                                        "%Promise%": "u" < typeof Promise ? r : Promise,
                                        "%Proxy%": "u" < typeof Proxy ? r : Proxy,
                                        "%RangeError%": l,
                                        "%ReferenceError%": c,
                                        "%Reflect%": "u" < typeof Reflect ? r : Reflect,
                                        "%RegExp%": RegExp,
                                        "%Set%": "u" < typeof Set ? r : Set,
                                        "%SetIteratorPrototype%": "u" > typeof Set && C && k ? k((new Set)[Symbol.iterator]()) : r,
                                        "%SharedArrayBuffer%": "u" < typeof SharedArrayBuffer ? r : SharedArrayBuffer,
                                        "%String%": String,
                                        "%StringIteratorPrototype%": C && k ? k("" [Symbol.iterator]()) : r,
                                        "%Symbol%": C ? Symbol : r,
                                        "%SyntaxError%": u,
                                        "%ThrowTypeError%": A,
                                        "%TypedArray%": I,
                                        "%TypeError%": f,
                                        "%Uint8Array%": "u" < typeof Uint8Array ? r : Uint8Array,
                                        "%Uint8ClampedArray%": "u" < typeof Uint8ClampedArray ? r : Uint8ClampedArray,
                                        "%Uint16Array%": "u" < typeof Uint16Array ? r : Uint16Array,
                                        "%Uint32Array%": "u" < typeof Uint32Array ? r : Uint32Array,
                                        "%URIError%": d,
                                        "%WeakMap%": "u" < typeof WeakMap ? r : WeakMap,
                                        "%WeakRef%": "u" < typeof WeakRef ? r : WeakRef,
                                        "%WeakSet%": "u" < typeof WeakSet ? r : WeakSet,
                                        "%Function.prototype.call%": _,
                                        "%Function.prototype.apply%": R,
                                        "%Object.defineProperty%": S,
                                        "%Object.getPrototypeOf%": O,
                                        "%Math.abs%": p,
                                        "%Math.floor%": h,
                                        "%Math.max%": y,
                                        "%Math.min%": m,
                                        "%Math.pow%": v,
                                        "%Math.round%": g,
                                        "%Math.sign%": b,
                                        "%Reflect.getPrototypeOf%": N
                                    };
                                if (k) try {
                                    null.error
                                } catch (e) {
                                    var j = k(k(e));
                                    M["%Error.prototype%"] = j
                                }
                                var B = function e(t) {
                                        var n;
                                        if ("%AsyncFunction%" === t) n = w("async function () {}");
                                        else if ("%GeneratorFunction%" === t) n = w("function* () {}");
                                        else if ("%AsyncGeneratorFunction%" === t) n = w("async function* () {}");
                                        else if ("%AsyncGenerator%" === t) {
                                            var r = e("%AsyncGeneratorFunction%");
                                            r && (n = r.prototype)
                                        } else if ("%AsyncIteratorPrototype%" === t) {
                                            var o = e("%AsyncGenerator%");
                                            o && k && (n = k(o.prototype))
                                        }
                                        return M[t] = n, n
                                    },
                                    D = {
                                        __proto__: null,
                                        "%ArrayBufferPrototype%": ["ArrayBuffer", "prototype"],
                                        "%ArrayPrototype%": ["Array", "prototype"],
                                        "%ArrayProto_entries%": ["Array", "prototype", "entries"],
                                        "%ArrayProto_forEach%": ["Array", "prototype", "forEach"],
                                        "%ArrayProto_keys%": ["Array", "prototype", "keys"],
                                        "%ArrayProto_values%": ["Array", "prototype", "values"],
                                        "%AsyncFunctionPrototype%": ["AsyncFunction", "prototype"],
                                        "%AsyncGenerator%": ["AsyncGeneratorFunction", "prototype"],
                                        "%AsyncGeneratorPrototype%": ["AsyncGeneratorFunction", "prototype", "prototype"],
                                        "%BooleanPrototype%": ["Boolean", "prototype"],
                                        "%DataViewPrototype%": ["DataView", "prototype"],
                                        "%DatePrototype%": ["Date", "prototype"],
                                        "%ErrorPrototype%": ["Error", "prototype"],
                                        "%EvalErrorPrototype%": ["EvalError", "prototype"],
                                        "%Float32ArrayPrototype%": ["Float32Array", "prototype"],
                                        "%Float64ArrayPrototype%": ["Float64Array", "prototype"],
                                        "%FunctionPrototype%": ["Function", "prototype"],
                                        "%Generator%": ["GeneratorFunction", "prototype"],
                                        "%GeneratorPrototype%": ["GeneratorFunction", "prototype", "prototype"],
                                        "%Int8ArrayPrototype%": ["Int8Array", "prototype"],
                                        "%Int16ArrayPrototype%": ["Int16Array", "prototype"],
                                        "%Int32ArrayPrototype%": ["Int32Array", "prototype"],
                                        "%JSONParse%": ["JSON", "parse"],
                                        "%JSONStringify%": ["JSON", "stringify"],
                                        "%MapPrototype%": ["Map", "prototype"],
                                        "%NumberPrototype%": ["Number", "prototype"],
                                        "%ObjectPrototype%": ["Object", "prototype"],
                                        "%ObjProto_toString%": ["Object", "prototype", "toString"],
                                        "%ObjProto_valueOf%": ["Object", "prototype", "valueOf"],
                                        "%PromisePrototype%": ["Promise", "prototype"],
                                        "%PromiseProto_then%": ["Promise", "prototype", "then"],
                                        "%Promise_all%": ["Promise", "all"],
                                        "%Promise_reject%": ["Promise", "reject"],
                                        "%Promise_resolve%": ["Promise", "resolve"],
                                        "%RangeErrorPrototype%": ["RangeError", "prototype"],
                                        "%ReferenceErrorPrototype%": ["ReferenceError", "prototype"],
                                        "%RegExpPrototype%": ["RegExp", "prototype"],
                                        "%SetPrototype%": ["Set", "prototype"],
                                        "%SharedArrayBufferPrototype%": ["SharedArrayBuffer", "prototype"],
                                        "%StringPrototype%": ["String", "prototype"],
                                        "%SymbolPrototype%": ["Symbol", "prototype"],
                                        "%SyntaxErrorPrototype%": ["SyntaxError", "prototype"],
                                        "%TypedArrayPrototype%": ["TypedArray", "prototype"],
                                        "%TypeErrorPrototype%": ["TypeError", "prototype"],
                                        "%Uint8ArrayPrototype%": ["Uint8Array", "prototype"],
                                        "%Uint8ClampedArrayPrototype%": ["Uint8ClampedArray", "prototype"],
                                        "%Uint16ArrayPrototype%": ["Uint16Array", "prototype"],
                                        "%Uint32ArrayPrototype%": ["Uint32Array", "prototype"],
                                        "%URIErrorPrototype%": ["URIError", "prototype"],
                                        "%WeakMapPrototype%": ["WeakMap", "prototype"],
                                        "%WeakSetPrototype%": ["WeakSet", "prototype"]
                                    },
                                    L = n(5049),
                                    F = n(5215),
                                    H = L.call(_, Array.prototype.concat),
                                    U = L.call(R, Array.prototype.splice),
                                    V = L.call(_, String.prototype.replace),
                                    W = L.call(_, String.prototype.slice),
                                    G = L.call(_, RegExp.prototype.exec),
                                    z = /[^%.[\]]+|\[(?:(-?\d+(?:\.\d+)?)|(["'])((?:(?!\2)[^\\]|\\.)*?)\2)\]|(?=(?:\.|\[\])(?:\.|\[\]|%$))/g,
                                    K = /\\(\\)?/g,
                                    q = function(e, t) {
                                        var n, r = e;
                                        if (F(D, r) && (r = "%" + (n = D[r])[0] + "%"), F(M, r)) {
                                            var o = M[r];
                                            if (o === T && (o = B(r)), void 0 === o && !t) throw new f("intrinsic " + e + " exists, but is not available. Please file an issue!");
                                            return {
                                                alias: n,
                                                name: r,
                                                value: o
                                            }
                                        }
                                        throw new u("intrinsic " + e + " does not exist!")
                                    };
                                e.exports = function(e, t) {
                                    if ("string" != typeof e || 0 === e.length) throw new f("intrinsic name must be a non-empty string");
                                    if (arguments.length > 1 && "boolean" != typeof t) throw new f('"allowMissing" argument must be a boolean');
                                    if (null === G(/^%?[^%]*%?$/, e)) throw new u("`%` may not be present anywhere but at the beginning and end of the intrinsic name");
                                    var n = function(e) {
                                            var t = W(e, 0, 1),
                                                n = W(e, -1);
                                            if ("%" === t && "%" !== n) throw new u("invalid intrinsic syntax, expected closing `%`");
                                            if ("%" === n && "%" !== t) throw new u("invalid intrinsic syntax, expected opening `%`");
                                            var r = [];
                                            return V(e, z, function(e, t, n, o) {
                                                r[r.length] = n ? V(o, K, "$1") : t || e
                                            }), r
                                        }(e),
                                        r = n.length > 0 ? n[0] : "",
                                        o = q("%" + r + "%", t),
                                        i = o.name,
                                        a = o.value,
                                        s = !1,
                                        l = o.alias;
                                    l && (r = l[0], U(n, H([0, 1], l)));
                                    for (var c = 1, d = !0; c < n.length; c += 1) {
                                        var p = n[c],
                                            h = W(p, 0, 1),
                                            y = W(p, -1);
                                        if (('"' === h || "'" === h || "`" === h || '"' === y || "'" === y || "`" === y) && h !== y) throw new u("property names with quotes must have matching quotes");
                                        if ("constructor" !== p && d || (s = !0), F(M, i = "%" + (r += "." + p) + "%")) a = M[i];
                                        else if (null != a) {
                                            if (!(p in a)) {
                                                if (!t) throw new f("base intrinsic for " + e + " exists, but the property is not available.");
                                                return
                                            }
                                            if (E && c + 1 >= n.length) {
                                                var m = E(a, p);
                                                a = (d = !!m) && "get" in m && !("originalValue" in m.get) ? m.get : a[p]
                                            } else d = F(a, p), a = a[p];
                                            d && !s && (M[i] = a)
                                        }
                                    }
                                    return a
                                }
                            },
                            8153: function(e) {
                                "use strict";
                                e.exports = Object.getOwnPropertyDescriptor
                            },
                            4415: function(e, t, n) {
                                "use strict";
                                var r = n(8153);
                                if (r) try {
                                    r([], "length")
                                } catch (e) {
                                    r = null
                                }
                                e.exports = r
                            },
                            9715: function(e, t, n) {
                                "use strict";
                                var r = "u" > typeof Symbol && Symbol,
                                    o = n(3793);
                                e.exports = function() {
                                    return "function" == typeof r && "function" == typeof Symbol && "symbol" == a._(r("foo")) && "symbol" == a._(Symbol("bar")) && o()
                                }
                            },
                            3793: function(e) {
                                "use strict";
                                e.exports = function() {
                                    if ("function" != typeof Symbol || "function" != typeof Object.getOwnPropertySymbols) return !1;
                                    if ("symbol" == a._(Symbol.iterator)) return !0;
                                    var e = {},
                                        t = Symbol("test"),
                                        n = Object(t);
                                    if ("string" == typeof t || "[object Symbol]" !== Object.prototype.toString.call(t) || "[object Symbol]" !== Object.prototype.toString.call(n)) return !1;
                                    for (var r in e[t] = 42, e) return !1;
                                    if ("function" == typeof Object.keys && 0 !== Object.keys(e).length || "function" == typeof Object.getOwnPropertyNames && 0 !== Object.getOwnPropertyNames(e).length) return !1;
                                    var o = Object.getOwnPropertySymbols(e);
                                    if (1 !== o.length || o[0] !== t || !Object.prototype.propertyIsEnumerable.call(e, t)) return !1;
                                    if ("function" == typeof Object.getOwnPropertyDescriptor) {
                                        var i = Object.getOwnPropertyDescriptor(e, t);
                                        if (42 !== i.value || !0 !== i.enumerable) return !1
                                    }
                                    return !0
                                }
                            },
                            2634: function() {}
                        },
                        t = {};

                    function n(r) {
                        var o = t[r];
                        if (void 0 !== o) return o.exports;
                        var i = t[r] = {
                            exports: {}
                        };
                        return e[r](i, i.exports, n), i.exports
                    }
                    n.n = function(e) {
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
                    }, n.g = function() {
                        if ("object" == ("u" < typeof globalThis ? "undefined" : a._(globalThis))) return globalThis;
                        try {
                            return this || Function("return this")()
                        } catch (e) {
                            if ("object" == ("u" < typeof window ? "undefined" : a._(window))) return window
                        }
                    }(), n.o = function(e, t) {
                        return Object.prototype.hasOwnProperty.call(e, t)
                    };
                    var r = {};
                    return function() {
                        "use strict";
                        var e, t, o, i, a, s, l = function(e) {
                                switch (e) {
                                    case "development":
                                        return s.Development;
                                    case "staging":
                                        return s.Staging;
                                    case "canary":
                                        return s.Canary;
                                    case "production":
                                    case void 0:
                                    case null:
                                        return s.Production;
                                    default:
                                        if ("string" == typeof e) {
                                            var t = e.startsWith("localhost") ? "http://".concat(e) : "https://".concat(e);
                                            if (function(e) {
                                                    try {
                                                        var t = new URL(e);
                                                        return !("https:" !== t.protocol && "localhost" !== t.hostname || !t.hostname || 0 === t.hostname.length || "localhost" !== t.hostname && !t.hostname.includes("."))
                                                    } catch (e) {
                                                        return !1
                                                    }
                                                }(t)) return t.replace(/\/$/, "")
                                        }
                                        return m.log('Invalid host: "'.concat(e, "\". Expected 'development', 'staging', 'canary', 'production', or a valid hostname/URL. Falling back to 'production'."), "error"), s.Production
                                }
                            },
                            c = function(e, t, n) {
                                void 0 === n && (n = []);
                                var r, o, i, a, s = document.createElementNS("http://www.w3.org/2000/svg", e);
                                try {
                                    for (var l = x(Object.entries(t)), c = l.next(); !c.done; c = l.next()) {
                                        var u = w(c.value, 2),
                                            f = u[0],
                                            d = u[1];
                                        "className" === f && (f = "class"), s.setAttribute(f, d)
                                    }
                                } catch (e) {
                                    r = {
                                        error: e
                                    }
                                } finally {
                                    try {
                                        c && !c.done && (o = l.return) && o.call(l)
                                    } finally {
                                        if (r) throw r.error
                                    }
                                }
                                try {
                                    for (var p = x(n), h = p.next(); !h.done; h = p.next()) {
                                        var y = h.value;
                                        !1 !== y && s.appendChild(y)
                                    }
                                } catch (e) {
                                    i = {
                                        error: e
                                    }
                                } finally {
                                    try {
                                        h && !h.done && (a = p.return) && a.call(p)
                                    } finally {
                                        if (i) throw i.error
                                    }
                                }
                                return s
                            },
                            u = function(e, t, n) {
                                void 0 === n && (n = []);
                                var r, o, i, a, s = document.createElement(e);
                                try {
                                    for (var l = x(Object.entries(t)), c = l.next(); !c.done; c = l.next()) {
                                        var u = w(c.value, 2),
                                            f = u[0],
                                            d = u[1];
                                        "className" === f && (f = "class"), s.setAttribute(f, d)
                                    }
                                } catch (e) {
                                    r = {
                                        error: e
                                    }
                                } finally {
                                    try {
                                        c && !c.done && (o = l.return) && o.call(l)
                                    } finally {
                                        if (r) throw r.error
                                    }
                                }
                                try {
                                    for (var p = x(n), h = p.next(); !h.done; h = p.next()) {
                                        var y = h.value;
                                        !1 !== y && ("string" == typeof y ? s.appendChild(document.createTextNode(y)) : s.appendChild(y))
                                    }
                                } catch (e) {
                                    i = {
                                        error: e
                                    }
                                } finally {
                                    try {
                                        h && !h.done && (a = p.return) && a.call(p)
                                    } finally {
                                        if (i) throw i.error
                                    }
                                }
                                return s
                            },
                            f = function(e) {
                                return "string" == typeof e ? e : "number" == typeof e ? "".concat(e, "px") : ""
                            },
                            d = function(e, t, n, r) {
                                var o = r.accountId,
                                    i = r.accountTypeId,
                                    a = r.environment,
                                    s = r.environmentId,
                                    c = r.fields,
                                    u = r.frameAncestors,
                                    d = r.frameHeight,
                                    p = r.frameWidth,
                                    h = r.host,
                                    m = r.iframeTitle,
                                    v = r.inquiryId,
                                    x = r.language,
                                    w = r.messageTargetOrigin,
                                    E = r.referenceId,
                                    A = r.routingCountry,
                                    C = r.sandboxAttributes,
                                    k = r.sessionToken,
                                    O = r.styleVariant,
                                    N = r.templateId,
                                    R = r.templateVersionId,
                                    _ = r.themeSetId,
                                    T = r.widgetPadding,
                                    I = !(!N && !R),
                                    M = null == N ? void 0 : N.startsWith("itmpl_");
                                if (!I && !v) throw Error("Either templateId/templateVersionId or inquiryId must be specified to start a flow");
                                if (I && v) throw Error("Only one of templateId/templateVersionId or inquiryId should be specified to start a flow");
                                if (o) {
                                    if (E) throw Error("Cannot pass both accountId and referenceId");
                                    if (i) throw Error("Cannot pass both accountId and accountTypeId")
                                }
                                var j = l(h),
                                    B = y()({
                                        "client-version": "5.3.1",
                                        "container-id": t,
                                        "flow-type": n,
                                        "routing-country": A,
                                        "template-id": (M ? null : N) || null,
                                        "inquiry-template-id": (M ? N : null) || null,
                                        "inquiry-template-version-id": R || null,
                                        environment: a,
                                        "environment-id": s,
                                        "iframe-origin": window.location.origin,
                                        "frame-ancestors": null != u ? u : null,
                                        "message-target-origin": w || null,
                                        "inquiry-id": v || null,
                                        language: x,
                                        "session-token": k,
                                        "reference-id": E,
                                        "account-id": o,
                                        "account-type-id": i,
                                        fields: function e(t) {
                                            return Array.isArray(t) ? t.map(e) : null != t && t.constructor === Object ? Object.keys(t).reduce(function(n, r) {
                                                var o;
                                                return b(b({}, n), ((o = {})[g()(r)] = e(t[r]), o))
                                            }, {}) : t
                                        }(null != c ? c : {}),
                                        "style-variant": O || null,
                                        "theme-set-id": _,
                                        "widget-padding": T
                                    }, {
                                        addQueryPrefix: !0,
                                        skipNulls: !0
                                    });
                                return e.style.maxHeight = f(d), e.style.maxWidth = f(p), e.setAttribute("data-testid", "persona-widget__iframe"), "embedded" === n && e.setAttribute("aria-modal", "true"), e.title = null != m ? m : "Verify your identity", e.className = "persona-widget__iframe", e.allow = "camera;microphone;clipboard-write", e.setAttribute("sandbox", S.concat(void 0 === C ? P : C).join(" ")), e.frameBorder = "0", e.src = j + "/widget" + B, e.onload = function() {}, e
                            },
                            p = function(e, t) {
                                var n = t.onLoad,
                                    r = t.onReady,
                                    o = t.onComplete,
                                    a = t.onEvent,
                                    s = t.onCancel,
                                    c = t.onError,
                                    u = t.templateId,
                                    f = t.templateVersionId,
                                    d = t.host,
                                    p = function(t) {
                                        var p, h, y = l(null != d ? d : "production");
                                        if ("" !== t.origin) try {
                                            if (A(new URL(t.origin).host) !== A(new URL(y).host)) return
                                        } catch (e) {
                                            return
                                        }
                                        if (!(u && u !== t.data.templateId || f && f !== t.data.templateVersionId || t.data.containerId && e !== t.data.containerId)) switch (null == a || a(t.data.name, t.data.metadata), t.data.name) {
                                            case i.Load:
                                                null == n || n();
                                                break;
                                            case i.Ready:
                                                null == r || r({
                                                    preferredDimensions: null == (p = t.data.metadata) ? void 0 : p.preferredDimensions
                                                });
                                                break;
                                            case i.Complete:
                                            case i.Fail:
                                                null == o || o({
                                                    inquiryId: t.data.metadata.inquiryId,
                                                    status: t.data.metadata.status,
                                                    fields: null != (h = t.data.metadata.fields) ? h : t.data.metadata.scopes
                                                });
                                                break;
                                            case i.Cancel:
                                                null == s || s({
                                                    inquiryId: t.data.metadata.inquiryId,
                                                    sessionToken: t.data.metadata.sessionToken
                                                });
                                                break;
                                            case i.Error:
                                                null == c || c(t.data.error)
                                        }
                                    };
                                return window.addEventListener("message", p),
                                    function() {
                                        window.removeEventListener("message", p)
                                    }
                            };
                        n.d(r, {
                            default: function() {
                                return C
                            }
                        });
                        var h = n(5882),
                            y = n.n(h);
                        (e = i || (i = {})).Cancel = "exit", e.Complete = "complete", e.Error = "error", e.Fail = "fail", e.Load = "load", e.Ready = "ready", e.Start = "start", e.Success = "success", e.DocumentCameraSelect = "document-camera-select", e.DocumentCameraCapture = "document-camera-capture", e.DocumentUpload = "document-upload", e.OneTimeLinkSent = "one-time-link-sent", e.OneTimeLinkStart = "one-time-link-start", e.OneTimeLinkExit = "one-time-link-exit", e.SelfieCameraSelect = "selfie-camera-select", e.SelfieCameraCapture = "selfie-camera-capture", e.SelfieRecordUpload = "selfie-record-upload", e.LoadCameraFailed = "load-camera-failed", e.PageChange = "page-change", e.InquiryLoad = "inquiry-load", e.CountrySelect = "country-select", e.VerificationChange = "verification-change", (t = a || (a = {})).Open = "open", t.Exit = "exit", t.Destroy = "destroy", (o = s || (s = {})).Development = "http://localhost:3000", o.Staging = "https://inquiry.withpersona-staging.com", o.Canary = "https://canary.withpersona.com", o.Production = "https://inquiry.withpersona.com";
                        var m = function() {
                                function e() {}
                                return e.log = function(e, t) {
                                    void 0 === t && (t = "info")
                                }, e
                            }(),
                            v = n(2709),
                            g = n.n(v),
                            b = function() {
                                return (b = Object.assign || function(e) {
                                    for (var t, n = 1, r = arguments.length; n < r; n++)
                                        for (var o in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, o) && (e[o] = t[o]);
                                    return e
                                }).apply(this, arguments)
                            },
                            x = function(e) {
                                var t = "function" == typeof Symbol && Symbol.iterator,
                                    n = t && e[t],
                                    r = 0;
                                if (n) return n.call(e);
                                if (e && "number" == typeof e.length) return {
                                    next: function() {
                                        return e && r >= e.length && (e = void 0), {
                                            value: e && e[r++],
                                            done: !e
                                        }
                                    }
                                };
                                throw TypeError(t ? "Object is not iterable." : "Symbol.iterator is not defined.")
                            },
                            w = function(e, t) {
                                var n = "function" == typeof Symbol && e[Symbol.iterator];
                                if (!n) return e;
                                var r, o, i = n.call(e),
                                    a = [];
                                try {
                                    for (;
                                        (void 0 === t || t-- > 0) && !(r = i.next()).done;) a.push(r.value)
                                } catch (e) {
                                    o = {
                                        error: e
                                    }
                                } finally {
                                    try {
                                        r && !r.done && (n = i.return) && n.call(i)
                                    } finally {
                                        if (o) throw o.error
                                    }
                                }
                                return a
                            },
                            E = function() {
                                function e(e) {
                                    this.id = e
                                }
                                return e.prototype.isMounted = function() {
                                    return null != document.getElementById(this.id)
                                }, e.prototype.mount = function(e) {
                                    if (document.getElementById(this.id)) console.warn("persona: stylesheet ".concat(this.id, " already appended. skipping."));
                                    else {
                                        var t = u("style", {
                                            id: this.id
                                        }, [document.createTextNode(e)]);
                                        document.head.appendChild(t)
                                    }
                                }, e.prototype.unmount = function() {
                                    var e, t = document.getElementById(this.id);
                                    null != t ? null == (e = t.parentNode) || e.removeChild(t) : console.warn("persona: no stylesheet ".concat(this.id, " to remove. skipping."))
                                }, e
                            }(),
                            S = ["allow-scripts", "allow-same-origin", "allow-popups"],
                            P = ["allow-forms", "allow-modals", "allow-top-navigation-by-user-activation"],
                            A = function(e) {
                                if ("localhost" === e || /^\d+\.\d+\.\d+\.\d+$/.test(e)) return e;
                                var t = e.split(".");
                                return t.length <= 1 ? e : t.slice(-2).join(".")
                            },
                            C = {
                                Client: function() {
                                    function e(e) {
                                        var t, n, r, o, i, a, s, l, f, h, y, m = this;
                                        this._isLoading = !0, this._isOpen = !1, this.personaCSS = new E("persona-widget-styles"), this.globalCSS = new E("persona-global-styles"), this.preferredDimensions = null, this.onLoad = function() {
                                            var e, t;
                                            m._isLoading = !1, m.render(), null == (t = (e = m.options).onLoad) || t.call(e)
                                        }, this.onReady = function(e) {
                                            var t, n, r;
                                            m.preferredDimensions = null != (t = null == e ? void 0 : e.preferredDimensions) ? t : null, m.handleResize(), null == (r = (n = m.options).onReady) || r.call(n)
                                        }, this.onComplete = function(e) {
                                            var t, n, r = e.inquiryId,
                                                o = e.status,
                                                i = e.fields;
                                            m._isOpen = !1, m.render(), null == (n = (t = m.options).onComplete) || n.call(t, {
                                                inquiryId: r,
                                                status: o,
                                                fields: i
                                            })
                                        }, this.onCancel = function(e) {
                                            var t, n, r = e.inquiryId,
                                                o = e.sessionToken;
                                            m._isOpen = !1, m.render(), null == (n = (t = m.options).onCancel) || n.call(t, {
                                                inquiryId: r,
                                                sessionToken: o
                                            })
                                        }, this.handleResize = function() {
                                            var e, t = null != (e = m.preferredDimensions) ? e : {},
                                                n = t.minimumWidth,
                                                r = t.maximumWidth,
                                                o = t.minimumHeight,
                                                i = t.maximumHeight;
                                            window.matchMedia("only screen and (min-width: 600.02px) and (min-height: 600.02px)").matches ? (n && (m.iframeElement.style.minWidth = n), r && (m.iframeElement.style.maxWidth = r), o && (m.iframeElement.style.minHeight = o), i && (m.iframeElement.style.maxHeight = i)) : (m.iframeElement.style.minWidth = "", m.iframeElement.style.maxWidth = "", m.iframeElement.style.minHeight = "", m.iframeElement.style.maxHeight = "")
                                        }, this.options = e, this.containerParent = null != (n = null != (t = e.parent) ? t : document.body) ? n : document.children[0], this.containerElement = u("div", {
                                            class: "persona-widget__overlay",
                                            style: "display: ".concat(this._isOpen ? "block" : "none")
                                        }), this.containerId = "persona-widget-" + Array(16).fill(void 0).map(function() {
                                            return Math.floor(35 * Math.random()).toString(35)
                                        }).join(""), this.containerElement.setAttribute("id", this.containerId), this.loadingElement = u("div", {
                                            class: "persona-widget__centered-frame"
                                        }, [c("svg", {
                                            xmlns: "http://www.w3.org/2000/svg",
                                            width: "114",
                                            height: "114",
                                            class: "persona-widget__loading-spinner"
                                        }, [c("path", {
                                            fill: "none",
                                            stroke: "#0F2B72",
                                            strokeLinecap: "round",
                                            strokeLinejoin: "round",
                                            strokeWidth: "2",
                                            d: "M25.887 10.432a56.275 56.275 0 0 0-15.455 15.455 55.86 55.86 0 0 0-5.183 9.678A55.576 55.576 0 0 0 2.066 46.07m-.8 5.438A56.678 56.678 0 0 0 1 57m4.249 21.435a55.86 55.86 0 0 0 5.183 9.678 56.275 56.275 0 0 0 6.97 8.485m8.485 6.97a55.86 55.86 0 0 0 9.678 5.183 55.576 55.576 0 0 0 10.506 3.183c3.535.7 7.19 1.066 10.929 1.066 3.74 0 7.394-.367 10.929-1.066a55.576 55.576 0 0 0 10.506-3.183 55.86 55.86 0 0 0 9.678-5.183 56.275 56.275 0 0 0 15.455-15.455 55.86 55.86 0 0 0 5.183-9.678 55.576 55.576 0 0 0 3.183-10.506A56.274 56.274 0 0 0 113 57c0-3.74-.367-7.394-1.066-10.929a55.576 55.576 0 0 0-3.183-10.506M96.598 17.402a56.275 56.275 0 0 0-8.485-6.97 55.86 55.86 0 0 0-9.678-5.183A55.576 55.576 0 0 0 67.93 2.066 56.274 56.274 0 0 0 57 1c-3.74 0-7.394.367-10.929 1.066m-34.94 30.418A51.76 51.76 0 0 0 7.225 41.9a51.633 51.633 0 0 0-1.98 10 52.63 52.63 0 0 0 .744 15.247 51.633 51.633 0 0 0 7.768 18.743 52.188 52.188 0 0 0 10.254 11.308 52.188 52.188 0 0 0 8.472 5.67m9.417 3.905a51.633 51.633 0 0 0 10 1.98 52.63 52.63 0 0 0 10.197 0 51.939 51.939 0 0 0 10-1.98 51.61 51.61 0 0 0 9.418-3.904 51.984 51.984 0 0 0 8.472-5.671m3.782-3.43a52.308 52.308 0 0 0 3.429-3.78m9.575-17.89a51.633 51.633 0 0 0 1.98-10 52.63 52.63 0 0 0-.744-15.247 51.633 51.633 0 0 0-7.768-18.743 52.188 52.188 0 0 0-10.254-11.308m-4.097-3.043a51.984 51.984 0 0 0-4.375-2.628M67.148 5.99a51.939 51.939 0 0 0-5.05-.743 52.63 52.63 0 0 0-15.246.743 51.633 51.633 0 0 0-18.743 7.768M24.012 16.8a52.308 52.308 0 0 0-3.782 3.43"
                                        })])]), this.containerElement.append(this.loadingElement), this.isLoading ? this.loadingElement.style.display = "block" : this.loadingElement.style.display = "none", this.iframeElement = document.createElement("iframe"), this.unsubscribeFromEvents = p(this.containerId, {
                                            onLoad: null != (r = this.onLoad) ? r : null,
                                            onReady: null != (o = this.onReady) ? o : null,
                                            onComplete: null != (i = this.onComplete) ? i : null,
                                            onCancel: null != (a = this.onCancel) ? a : null,
                                            onEvent: null != (s = this.options.onEvent) ? s : null,
                                            onError: null != (l = this.options.onError) ? l : null,
                                            templateId: null != (f = this.options.templateId) ? f : null,
                                            templateVersionId: null != (h = this.options.templateVersionId) ? h : null,
                                            host: null != (y = this.options.host) ? y : null
                                        }), window.addEventListener("resize", this.handleResize), this.containerElement.appendChild(this.iframeElement), this.containerParent.appendChild(this.containerElement), this.personaCSS.mount("@keyframes persona-widget__fadeIn {\n  from {\n    background-color: rgba(0, 0, 0, 0);\n    opacity: 0;\n  }\n  to {\n    /* persona-widget__overlay opacity = 0.7 */\n    background-color: rgba(0, 0, 0, 0.7);\n    opacity: 1;\n  }\n}\n\n@keyframes persona-widget__genieSlideIn {\n  from {\n    transform: translate(-50%, -40%) scale(0.8);\n  }\n  90% {\n    transform: translate(-50%, -51%) scale(1.01);\n  }\n  to {\n    transform: translate(-50%, -50%);\n  }\n}\n\n@keyframes persona-widget__slideDown {\n  from {\n    transform: translate(-50%, -55%);\n  }\n  to {\n    transform: translate(-50%, -50%);\n  }\n}\n\n.persona-widget__overlay {\n  position: fixed;\n  left: 0;\n  top: 0;\n  right: 0;\n  bottom: 0;\n  z-index: 9999;\n  animation: persona-widget__fadeIn 0.3s;\n  background-color: rgba(0, 0, 0, 0.7);\n}\n\n.persona-widget__overlay .persona-widget__centered-frame {\n  width: 120px;\n  height: 120px;\n  position: absolute;\n  left: calc(50% - 60px);\n  top: calc(50% - 60px);\n  z-index: 9999;\n}\n\n.persona-widget__overlay .persona-widget__loading-spinner {\n  position: absolute;\n  top: 50%;\n  left: 50%;\n  transform: translate(-50%, -50%);\n}\n\n.persona-widget__overlay .persona-widget__iframe {\n  animation: persona-widget__genieSlideIn 0.3s, persona-widget__slideDown ease-out 0.3s;\n\n  width: 100%;\n  height: 100%;\n\n  margin-left: auto;\n  margin-right: auto;\n  position: absolute;\n  left: 50%;\n  top: 50%;\n  transform: translate(-50%, -50%);\n\n  background-color: #ffffff;\n  border: none;\n  border-radius: 4px;\n  box-shadow: 0px 12px 40px 2px rgba(0, 0, 0, 0.4);\n\n  @media only screen and (min-width: 600.02px) and (min-height: 600.02px) {\n    max-width: 400px;\n    max-height: 650px;\n  }\n}\n");
                                        try {
                                            this.iframeElement = d(this.iframeElement, this.containerId, "embedded", this.options)
                                        } catch (e) {
                                            throw console.error("Persona", e), this.destroy(), e
                                        }
                                        this.render()
                                    }
                                    return e.preload = function(e) {
                                        return void 0 === e && (e = "production"), new Promise(function(t) {
                                            var n = l(e),
                                                r = document.createElement("iframe");
                                            r.frameBorder = "0", r.style.height = "0px", r.style.width = "0px", r.style.display = "none", r.src = n + "/preload", document.body.appendChild(r), r.onload = function() {
                                                document.body.removeChild(r), t()
                                            }
                                        })
                                    }, e.prototype.render = function() {
                                        var e;
                                        null != this.containerElement ? (this.loadingElement.style.display = this.isLoading ? "block" : "none", this.containerElement.style.display = this.isOpen ? "block" : "none", this.isOpen && !this.globalCSS.isMounted() ? this.globalCSS.mount((e = this.containerId, "\n  /* Don't allow scrolling when widget is open */\n  html body {\n    overflow: hidden !important;\n  }\n\n  /* When the widget takes the full screen, hide everything else to prevent iOS scroll issues. */\n  @media ".concat("(max-width: 600px), (max-height: 420px)", " {\n    html body > *:not(#").concat(e, ") {\n      display: none !important;\n    }\n  }\n"))) : !this.isOpen && this.globalCSS.isMounted() && this.globalCSS.unmount()) : m.log("Cannot render client that has been destroyed", "error")
                                    }, e.prototype.open = function() {
                                        var e;
                                        null == (e = this.iframeElement.contentWindow) || e.postMessage({
                                            action: a.Open,
                                            metadata: {}
                                        }, this.baseUrl), this._isOpen = !0, this.render()
                                    }, e.prototype.cancel = function(e) {
                                        var t;
                                        null == (t = this.iframeElement.contentWindow) || t.postMessage({
                                            action: a.Exit,
                                            metadata: {
                                                force: e
                                            }
                                        }, this.baseUrl), this.render()
                                    }, e.prototype.destroy = function() {
                                        var e;
                                        null == (e = this.iframeElement.contentWindow) || e.postMessage({
                                            action: a.Destroy,
                                            metadata: {}
                                        }, this.baseUrl), this.personaCSS.unmount(), this.globalCSS.unmount(), this.containerParent.removeChild(this.containerElement), this.unsubscribeFromEvents(), window.removeEventListener("resize", this.handleResize)
                                    }, Object.defineProperty(e.prototype, "isLoading", {
                                        get: function() {
                                            return this._isLoading
                                        },
                                        enumerable: !1,
                                        configurable: !0
                                    }), Object.defineProperty(e.prototype, "isOpen", {
                                        get: function() {
                                            return this._isOpen
                                        },
                                        enumerable: !1,
                                        configurable: !0
                                    }), Object.defineProperty(e.prototype, "baseUrl", {
                                        get: function() {
                                            return l(this.options.host)
                                        },
                                        enumerable: !1,
                                        configurable: !0
                                    }), e
                                }(),
                                setupIframe: d,
                                setupEvents: p
                            }
                    }(), r.default
                }, "object" == a._(t) && "object" == a._(e) ? e.exports = o() : "function" == typeof define && define.amd ? define([], o) : "object" == a._(t) ? t.Persona = o() : r.Persona = o()
            },
            995: function(e, t, n) {
                "use strict";
                /** @license React v16.13.1
                 * react-is.production.min.js
                 *
                 * Copyright (c) Facebook, Inc. and its affiliates.
                 *
                 * This source code is licensed under the MIT license found in the
                 * LICENSE file in the root directory of this source tree.
                 */
                var r = n(844),
                    o = "function" == typeof Symbol && Symbol.for,
                    i = o ? Symbol.for("react.element") : 60103,
                    a = o ? Symbol.for("react.portal") : 60106,
                    s = o ? Symbol.for("react.fragment") : 60107,
                    l = o ? Symbol.for("react.strict_mode") : 60108,
                    c = o ? Symbol.for("react.profiler") : 60114,
                    u = o ? Symbol.for("react.provider") : 60109,
                    f = o ? Symbol.for("react.context") : 60110,
                    d = o ? Symbol.for("react.async_mode") : 60111,
                    p = o ? Symbol.for("react.concurrent_mode") : 60111,
                    h = o ? Symbol.for("react.forward_ref") : 60112,
                    y = o ? Symbol.for("react.suspense") : 60113,
                    m = o ? Symbol.for("react.suspense_list") : 60120,
                    v = o ? Symbol.for("react.memo") : 60115,
                    g = o ? Symbol.for("react.lazy") : 60116,
                    b = o ? Symbol.for("react.block") : 60121,
                    x = o ? Symbol.for("react.fundamental") : 60117,
                    w = o ? Symbol.for("react.responder") : 60118,
                    E = o ? Symbol.for("react.scope") : 60119;

                function S(e) {
                    if ("object" === (void 0 === e ? "undefined" : r._(e)) && null !== e) {
                        var t = e.$$typeof;
                        switch (t) {
                            case i:
                                switch (e = e.type) {
                                    case d:
                                    case p:
                                    case s:
                                    case c:
                                    case l:
                                    case y:
                                        return e;
                                    default:
                                        switch (e = e && e.$$typeof) {
                                            case f:
                                            case h:
                                            case g:
                                            case v:
                                            case u:
                                                return e;
                                            default:
                                                return t
                                        }
                                }
                            case a:
                                return t
                        }
                    }
                }

                function P(e) {
                    return S(e) === p
                }
                t.AsyncMode = d, t.ConcurrentMode = p, t.ContextConsumer = f, t.ContextProvider = u, t.Element = i, t.ForwardRef = h, t.Fragment = s, t.Lazy = g, t.Memo = v, t.Portal = a, t.Profiler = c, t.StrictMode = l, t.Suspense = y, t.isAsyncMode = function(e) {
                    return P(e) || S(e) === d
                }, t.isConcurrentMode = P, t.isContextConsumer = function(e) {
                    return S(e) === f
                }, t.isContextProvider = function(e) {
                    return S(e) === u
                }, t.isElement = function(e) {
                    return "object" === (void 0 === e ? "undefined" : r._(e)) && null !== e && e.$$typeof === i
                }, t.isForwardRef = function(e) {
                    return S(e) === h
                }, t.isFragment = function(e) {
                    return S(e) === s
                }, t.isLazy = function(e) {
                    return S(e) === g
                }, t.isMemo = function(e) {
                    return S(e) === v
                }, t.isPortal = function(e) {
                    return S(e) === a
                }, t.isProfiler = function(e) {
                    return S(e) === c
                }, t.isStrictMode = function(e) {
                    return S(e) === l
                }, t.isSuspense = function(e) {
                    return S(e) === y
                }, t.isValidElementType = function(e) {
                    return "string" == typeof e || "function" == typeof e || e === s || e === p || e === c || e === l || e === y || e === m || "object" === (void 0 === e ? "undefined" : r._(e)) && null !== e && (e.$$typeof === g || e.$$typeof === v || e.$$typeof === u || e.$$typeof === f || e.$$typeof === h || e.$$typeof === x || e.$$typeof === w || e.$$typeof === E || e.$$typeof === b)
                }, t.typeOf = S
            },
            103: function(e, t, n) {
                "use strict";
                e.exports = n(995)
            }
        },
        t = {};

    function n(r) {
        var o = t[r];
        if (void 0 !== o) return o.exports;
        var i = t[r] = {
            id: r,
            loaded: !1,
            exports: {}
        };
        return e[r](i, i.exports, n), i.loaded = !0, i.exports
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
        }, n.nmd = function(e) {
            return e.paths = [], e.children || (e.children = []), e
        }, n.nc = void 0, n.rv = function() {
            return "1.7.12"
        }, n.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";
            var e, t, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P, A, C, k, O, N = window.ReactJSX,
                R = window.React,
                _ = n.n(R),
                T = window.ReactDOM,
                I = n.n(T),
                M = window.Roblox,
                j = n.n(M),
                B = window.Roblox["core-scripts"].react,
                D = window.CoreUtilities;

            function L(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function F(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        L(e, t, n[t])
                    })
                }
                return e
            }

            function H(e) {
                if (Array.isArray(e)) return e
            }

            function U() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function V(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function W(e, t) {
                if (e) {
                    if ("string" == typeof e) return V(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return V(e, t)
                }
            }

            function G(e, t) {
                return H(e) || function(e, t) {
                    var n, r, o = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != o) {
                        var i = [],
                            a = !0,
                            s = !1;
                        try {
                            for (o = o.call(e); !(a = (n = o.next()).done) && (i.push(n.value), !t || i.length !== t); a = !0);
                        } catch (e) {
                            s = !0, r = e
                        } finally {
                            try {
                                a || null == o.return || o.return()
                            } finally {
                                if (s) throw r
                            }
                        }
                        return i
                    }
                }(e, t) || W(e, t) || U()
            }

            function z(e, t) {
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

            function K(e) {
                return (K = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function q() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (q = function() {
                    return !!e
                })()
            }
            var $ = n(844);

            function X(e, t, n) {
                t = K(t);
                var r = q() ? Reflect.construct(t, n || [], K(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, $._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }
            var Z = n(784);

            function Y(e, t) {
                if (!(0, Z._)(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function J(e, t) {
                return (J = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function Q(e, t, n) {
                return (Q = q() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var o = new(Function.bind.apply(e, r));
                    return n && J(o, n.prototype), o
                }).apply(null, arguments)
            }

            function ee(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && J(e, t)
            }

            function et(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function en(e) {
                return function(e) {
                    if (Array.isArray(e)) return V(e)
                }(e) || et(e) || W(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function er(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (er = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return Q(e, arguments, K(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), J(n, e)
                })(e)
            }

            function eo(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function ei(e, t, n) {
                return t && eo(e.prototype, t), n && eo(e, n), e
            }

            function ea(e, t) {
                var n = t && t.cache ? t.cache : ef,
                    r = t && t.serializer ? t.serializer : ec;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, o = 1 === e.length ? es : el;
                    return n = t.cache.create(), r = t.serializer, o.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function es(e, t, n, r) {
                var o = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    i = t.get(o);
                return void 0 === i && (i = e.call(this, r), t.set(o, i)), i
            }

            function el(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    o = n(r),
                    i = t.get(o);
                return void 0 === i && (i = e.apply(this, r), t.set(o, i)), i
            }
            var ec = function() {
                    return JSON.stringify(arguments)
                },
                eu = function() {
                    function e() {
                        Y(this, e), this.cache = Object.create(null)
                    }
                    return ei(e, [{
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
                ef = {
                    create: function() {
                        return new eu
                    }
                },
                ed = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, el.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, es.bind(this, e, n, r)
                    }
                },
                ep = function(e) {
                    function t(e, n) {
                        Y(this, t);
                        var r, o = e;
                        return n && (o += ": " + n), (r = X(this, t, [o])).code = e, n && (r.originalMessage = n), r
                    }
                    return ee(t, e), t
                }(er(Error)),
                eh = ((i = eh || {}).MISSING_MESSAGE = "MISSING_MESSAGE", i.MISSING_FORMAT = "MISSING_FORMAT", i.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", i.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", i.INVALID_MESSAGE = "INVALID_MESSAGE", i.INVALID_KEY = "INVALID_KEY", i.FORMATTING_ERROR = "FORMATTING_ERROR", i);

            function ey(e, t) {
                return ea(e, {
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
                    strategy: ed.variadic
                })
            }

            function em(e, t) {
                return ey(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return Q(e, en(n))
                }, t)
            }

            function ev(e, t) {
                if (null == e) return {};
                var n, r, o, i = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (o = 0, n = Reflect.ownKeys(Object(e)); o < n.length; o++) r = n[o], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (i[r] = e[r]);
                    return i
                }
                if (i = function(e, t) {
                        if (null == e) return {};
                        var n, r, o = {},
                            i = Object.getOwnPropertyNames(e);
                        for (r = 0; r < i.length; r++) n = i[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (o[n] = e[n]);
                        return o
                    }(e, t), Object.getOwnPropertySymbols)
                    for (o = 0, n = Object.getOwnPropertySymbols(e); o < n.length; o++) r = n[o], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (i[r] = e[r]);
                return i
            }

            function eg() {
                return (eg = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }

            function eb(e) {
                return H(e) || et(e) || W(e) || U()
            }
            var ex = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                ew = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                eE = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                eS = /^(@+)?(\+|#+)?[rs]?$/g,
                eP = /(\*)(0+)|(#+)(0+)|(0+)/g,
                eA = /^(0+)$/;

            function eC(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(eS, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function ek(e) {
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

            function eO(e) {
                var t = ek(e);
                return t || {}
            }
            var eN = ((a = {})[a.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", a[a.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", a[a.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", a[a.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", a[a.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", a[a.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", a[a.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", a[a.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", a[a.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", a[a.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", a[a.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", a[a.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", a[a.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", a[a.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", a[a.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", a[a.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", a[a.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", a[a.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", a[a.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", a[a.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", a[a.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", a[a.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", a[a.INVALID_TAG = 23] = "INVALID_TAG", a[a.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", a[a.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", a[a.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", a);

            function eR(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, $._)(e)) === "object" && 0 === e.type)
            }

            function e_(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, $._)(e)) === "object" && 1 === e.type)
            }
            var eT = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                eI = {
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
                eM = new RegExp("^".concat(eT.source, "*")),
                ej = new RegExp("".concat(eT.source, "*$"));

            function eB(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var eD = !!Object.fromEntries,
                eL = !!String.prototype.trimStart,
                eF = !!String.prototype.trimEnd,
                eH = eD ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        o = void 0;
                    try {
                        for (var i, a = e[Symbol.iterator](); !(n = (i = a.next()).done); n = !0) {
                            var s = G(i.value, 2),
                                l = s[0],
                                c = s[1];
                            t[l] = c
                        }
                    } catch (e) {
                        r = !0, o = e
                    } finally {
                        try {
                            n || null == a.return || a.return()
                        } finally {
                            if (r) throw o
                        }
                    }
                    return t
                },
                eU = eL ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(eM, "")
                },
                eV = eF ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(ej, "")
                },
                eW = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                eG = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        Y(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return ei(e, [{
                        key: "parse",
                        value: function() {
                            if (0 !== this.offset()) throw Error("parser can only be used once");
                            if (this.message.length > 0) {
                                var e = this.message.charCodeAt(0);
                                if (35 !== e && 39 !== e && 60 !== e && 123 !== e && 125 !== e) {
                                    var t = function(e) {
                                        if (0 === e.length) return null;
                                        for (var t = 1, n = 1, r = 0; r < e.length;) {
                                            var o = e.charCodeAt(r);
                                            switch (o) {
                                                case 35:
                                                case 39:
                                                case 60:
                                                case 123:
                                                case 125:
                                                    return null
                                            }
                                            if (10 === o) t++, n = 1, r++;
                                            else if (n++, o >= 55296 && o <= 56319 && r + 1 < e.length) {
                                                var i = e.charCodeAt(r + 1);
                                                r += i >= 56320 && i <= 57343 ? 2 : 1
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
                                                location: eB(n, this.clonePosition())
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
                                var o = this.char();
                                if (123 === o) {
                                    var i = this.parseArgument(e, n);
                                    if (i.err) return i;
                                    r.push(i.val)
                                } else if (125 === o && e > 0) break;
                                else if (35 === o && ("plural" === t || "selectordinal" === t)) {
                                    var a = this.clonePosition();
                                    this.bump(), r.push({
                                        type: 7,
                                        location: eB(a, this.clonePosition())
                                    })
                                } else if (60 !== o || this.ignoreTag || 47 !== this.peek())
                                    if (60 === o && !this.ignoreTag && ez(this.peek() || 0)) {
                                        var s = this.parseTag(e, t);
                                        if (s.err) return s;
                                        r.push(s.val)
                                    } else {
                                        var l = this.parseLiteral(e, t);
                                        if (l.err) return l;
                                        r.push(l.val)
                                    }
                                else if (!n) return this.error(26, eB(this.clonePosition(), this.clonePosition()));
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
                                    location: eB(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, eB(n, this.clonePosition()));
                            var o = this.parseMessage(e + 1, t, !0);
                            if (o.err) return o;
                            var i = o.val,
                                a = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, eB(n, this.clonePosition()));
                            if (this.isEOF() || !ez(this.char())) return this.error(23, eB(a, this.clonePosition()));
                            var s = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, eB(s, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: i,
                                    location: eB(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, eB(a, this.clonePosition()))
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
                                var o = this.tryParseQuote(t);
                                if (o) {
                                    r += o;
                                    continue
                                }
                                var i = this.tryParseUnquoted(e, t);
                                if (i) {
                                    r += i;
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
                                    location: eB(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (ez(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                            return (t = String).fromCodePoint.apply(t, en(n))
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
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, eB(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, eB(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, eB(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, eB(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: eB(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, eB(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, eB(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                o = (e = this.message, eW.lastIndex = r, null != (t = eW.exec(e)[1]) ? t : ""),
                                i = r + o.length;
                            return this.bumpTo(i), {
                                value: o,
                                location: eB(n, this.clonePosition())
                            }
                        }
                    }, {
                        key: "parseArgumentOptions",
                        value: function(e, t, n, r) {
                            var o = this.clonePosition(),
                                i = this.parseIdentifierIfPossible().value,
                                a = this.clonePosition();
                            switch (i) {
                                case "":
                                    return this.error(4, eB(o, a));
                                case "number":
                                case "date":
                                case "time":
                                    this.bumpSpace();
                                    var s, l = null;
                                    if (this.bumpIf(",")) {
                                        this.bumpSpace();
                                        var c = this.clonePosition(),
                                            u = this.parseSimpleArgStyleIfPossible();
                                        if (u.err) return u;
                                        var f = eV(u.val);
                                        if (0 === f.length) return this.error(6, eB(this.clonePosition(), this.clonePosition()));
                                        l = {
                                            style: f,
                                            styleLocation: eB(c, this.clonePosition())
                                        }
                                    }
                                    var d = this.tryParseArgumentClose(r);
                                    if (d.err) return d;
                                    var p = eB(r, this.clonePosition());
                                    if (l && l.style.startsWith("::")) {
                                        var h = eU(l.style.slice(2));
                                        if ("number" === i) {
                                            var y = this.parseNumberSkeletonFromString(h, l.styleLocation);
                                            if (y.err) return y;
                                            return {
                                                val: {
                                                    type: 2,
                                                    value: n,
                                                    location: p,
                                                    style: y.val
                                                },
                                                err: null
                                            }
                                        }
                                        if (0 === h.length) return this.error(10, p);
                                        var m, v = h;
                                        return this.locale && (v = function(e, t) {
                                            for (var n = "", r = 0; r < e.length; r++) {
                                                var o = e.charAt(r);
                                                if ("j" === o) {
                                                    for (var i = 0; r + 1 < e.length && e.charAt(r + 1) === o;) i++, r++;
                                                    var a = 1 + (1 & i),
                                                        s = i < 2 ? 1 : 3 + (i >> 1),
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
                                                            return "root" !== r && (t = e.maximize().region), (eI[t || ""] || eI[r || ""] || eI["".concat(r, "-001")] || eI["001"])[0]
                                                        }(t);
                                                    for (("H" == l || "k" == l) && (s = 0); s-- > 0;) n += "a";
                                                    for (; a-- > 0;) n = l + n
                                                } else "J" === o ? n += "H" : n += o
                                            }
                                            return n
                                        }(h, this.locale)), {
                                            val: {
                                                type: "date" === i ? 3 : 4,
                                                value: n,
                                                location: p,
                                                style: {
                                                    type: 1,
                                                    pattern: v,
                                                    location: l.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (m = {}, v.replace(ex, function(e) {
                                                        var t = e.length;
                                                        switch (e[0]) {
                                                            case "G":
                                                                m.era = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                                break;
                                                            case "y":
                                                                m.year = 2 === t ? "2-digit" : "numeric";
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
                                                                m.month = ["numeric", "2-digit", "short", "long", "narrow"][t - 1];
                                                                break;
                                                            case "w":
                                                            case "W":
                                                                throw RangeError("`w/W` (week) patterns are not supported");
                                                            case "d":
                                                                m.day = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "D":
                                                            case "F":
                                                            case "g":
                                                                throw RangeError("`D/F/g` (day) patterns are not supported, use `d` instead");
                                                            case "E":
                                                                m.weekday = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                                break;
                                                            case "e":
                                                                if (t < 4) throw RangeError("`e..eee` (weekday) patterns are not supported");
                                                                m.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                                break;
                                                            case "c":
                                                                if (t < 4) throw RangeError("`c..ccc` (weekday) patterns are not supported");
                                                                m.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                                break;
                                                            case "a":
                                                                m.hour12 = !0;
                                                                break;
                                                            case "b":
                                                            case "B":
                                                                throw RangeError("`b/B` (period) patterns are not supported, use `a` instead");
                                                            case "h":
                                                                m.hourCycle = "h12", m.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "H":
                                                                m.hourCycle = "h23", m.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "K":
                                                                m.hourCycle = "h11", m.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "k":
                                                                m.hourCycle = "h24", m.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "j":
                                                            case "J":
                                                            case "C":
                                                                throw RangeError("`j/J/C` (hour) patterns are not supported, use `h/H/K/k` instead");
                                                            case "m":
                                                                m.minute = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "s":
                                                                m.second = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "S":
                                                            case "A":
                                                                throw RangeError("`S/A` (second) patterns are not supported, use `s` instead");
                                                            case "z":
                                                                m.timeZoneName = t < 4 ? "short" : "long";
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
                                                    }), m) : {}
                                                }
                                            },
                                            err: null
                                        }
                                    }
                                    return {
                                        val: {
                                            type: "number" === i ? 2 : "date" === i ? 3 : 4,
                                            value: n,
                                            location: p,
                                            style: null != (s = null == l ? void 0 : l.style) ? s : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var g = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, eB(g, F({}, g)));
                                    this.bumpSpace();
                                    var b = this.parseIdentifierIfPossible(),
                                        x = 0;
                                    if ("select" !== i && "offset" === b.value) {
                                        if (!this.bumpIf(":")) return this.error(13, eB(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var w = this.tryParseDecimalInteger(13, 14);
                                        if (w.err) return w;
                                        this.bumpSpace(), b = this.parseIdentifierIfPossible(), x = w.val
                                    }
                                    var E = this.tryParsePluralOrSelectOptions(e, i, t, b);
                                    if (E.err) return E;
                                    var S = this.tryParseArgumentClose(r);
                                    if (S.err) return S;
                                    var P = eB(r, this.clonePosition());
                                    if ("select" === i) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: eH(E.val),
                                            location: P
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: eH(E.val),
                                            offset: x,
                                            pluralType: "plural" === i ? "cardinal" : "ordinal",
                                            location: P
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, eB(o, a))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, eB(e, this.clonePosition())) : (this.bump(), {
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
                                    if (!this.bumpUntil("'")) return this.error(11, eB(n, this.clonePosition()));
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
                                    var t = e.split(ew).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        o = !1,
                                        i = void 0;
                                    try {
                                        for (var a, s = t[Symbol.iterator](); !(r = (a = s.next()).done); r = !0) {
                                            var l = a.value.split("/");
                                            if (0 === l.length) throw Error("Invalid number skeleton");
                                            var c = eb(l),
                                                u = c[0],
                                                f = c.slice(1),
                                                d = !0,
                                                p = !1,
                                                h = void 0;
                                            try {
                                                for (var y, m = f[Symbol.iterator](); !(d = (y = m.next()).done); d = !0) {
                                                    var v = y.value;
                                                    if (0 === v.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                p = !0, h = e
                                            } finally {
                                                try {
                                                    d || null == m.return || m.return()
                                                } finally {
                                                    if (p) throw h
                                                }
                                            }
                                            n.push({
                                                stem: u,
                                                options: f
                                            })
                                        }
                                    } catch (e) {
                                        o = !0, i = e
                                    } finally {
                                        try {
                                            r || null == s.return || s.return()
                                        } finally {
                                            if (o) throw i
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
                                            o = void 0;
                                        try {
                                            for (var i, a = e[Symbol.iterator](); !(n = (i = a.next()).done); n = !0) {
                                                var s = i.value;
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
                                                        t = F(z(F({}, t), {
                                                            notation: "scientific"
                                                        }), s.options.reduce(function(e, t) {
                                                            return F({}, e, eO(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = F(z(F({}, t), {
                                                            notation: "engineering"
                                                        }), s.options.reduce(function(e, t) {
                                                            return F({}, e, eO(t))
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
                                                        s.options[0].replace(eP, function(e, n, r, o, i, a) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (o && i) throw Error("We currently do not support maximum integer digits");
                                                            else if (a) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (eA.test(s.stem)) {
                                                    t.minimumIntegerDigits = s.stem.length;
                                                    continue
                                                }
                                                if (eE.test(s.stem)) {
                                                    if (s.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    s.stem.replace(eE, function(e, n, r, o, i, a) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : o && "#" === o[0] ? t.maximumFractionDigits = o.length : i && a ? (t.minimumFractionDigits = i.length, t.maximumFractionDigits = i.length + a.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var l = s.options[0];
                                                    "w" === l ? t = z(F({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : l && (t = F({}, t, eC(l)));
                                                    continue
                                                }
                                                if (eS.test(s.stem)) {
                                                    t = F({}, t, eC(s.stem));
                                                    continue
                                                }
                                                var c = ek(s.stem);
                                                c && (t = F({}, t, c));
                                                var u = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !eA.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(s.stem);
                                                u && (t = F({}, t, u))
                                            }
                                        } catch (e) {
                                            r = !0, o = e
                                        } finally {
                                            try {
                                                n || null == a.return || a.return()
                                            } finally {
                                                if (r) throw o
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
                            for (var o = !1, i = [], a = new Set, s = r.value, l = r.location;;) {
                                if (0 === s.length) {
                                    var c, u = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var f = this.tryParseDecimalInteger(16, 19);
                                        if (f.err) return f;
                                        l = eB(u, this.clonePosition()), s = this.message.slice(u.offset, this.offset())
                                    } else break
                                }
                                if (a.has(s)) return this.error("select" === t ? 21 : 20, l);
                                "other" === s && (o = !0), this.bumpSpace();
                                var d = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, eB(this.clonePosition(), this.clonePosition()));
                                var p = this.parseMessage(e + 1, t, n);
                                if (p.err) return p;
                                var h = this.tryParseArgumentClose(d);
                                if (h.err) return h;
                                i.push([s, {
                                    value: p.val,
                                    location: eB(d, this.clonePosition())
                                }]), a.add(s), this.bumpSpace(), s = (c = this.parseIdentifierIfPossible()).value, l = c.location
                            }
                            return 0 === i.length ? this.error("select" === t ? 15 : 16, eB(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !o ? this.error(22, eB(this.clonePosition(), this.clonePosition())) : {
                                val: i,
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseDecimalInteger",
                        value: function(e, t) {
                            var n = 1,
                                r = this.clonePosition();
                            this.bumpIf("+") || this.bumpIf("-") && (n = -1);
                            for (var o = !1, i = 0; !this.isEOF();) {
                                var a = this.char();
                                if (a >= 48 && a <= 57) o = !0, i = 10 * i + (a - 48), this.bump();
                                else break
                            }
                            var s = eB(r, this.clonePosition());
                            return o ? Number.isSafeInteger(i *= n) ? {
                                val: i,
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

            function ez(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var eK = function(e) {
                    function t(e, n, r) {
                        var o;
                        return Y(this, t), (o = X(this, t, [e])).code = n, o.originalMessage = r, o
                    }
                    return ee(t, e), ei(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(er(Error)),
                eq = function(e) {
                    function t(e, n, r, o) {
                        return Y(this, t), X(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", o])
                    }
                    return ee(t, e), t
                }(eK),
                e$ = function(e) {
                    function t(e, n, r) {
                        return Y(this, t), X(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return ee(t, e), t
                }(eK),
                eX = function(e) {
                    function t(e, n) {
                        return Y(this, t), X(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return ee(t, e), t
                }(eK);

            function eZ(e) {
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
            var eY = ((x = function() {
                function e(t) {
                    var n, r = this,
                        o = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        i = arguments.length > 2 ? arguments[2] : void 0,
                        a = arguments.length > 3 ? arguments[3] : void 0;
                    if (Y(this, e), this.formatterCache = {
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
                            return function e(t, n, r, o, i, a, s) {
                                if (1 === t.length && 0 === t[0].type) return [{
                                    type: 0,
                                    value: t[0].value
                                }];
                                var l = [],
                                    c = !0,
                                    u = !1,
                                    f = void 0;
                                try {
                                    for (var d, p = t[Symbol.iterator](); !(c = (d = p.next()).done); c = !0) {
                                        var h = d.value;
                                        if (0 === h.type) {
                                            l.push({
                                                type: 0,
                                                value: h.value
                                            });
                                            continue
                                        }
                                        if (7 === h.type) {
                                            "number" == typeof a && l.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(a)
                                            });
                                            continue
                                        }
                                        var y = h.value;
                                        if (!(i && y in i)) throw new eX(y, s);
                                        var m = i[y];
                                        if (1 === h.type) {
                                            m && "string" != typeof m && "number" != typeof m && (void 0 === m ? "undefined" : (0, $._)(m)) !== "bigint" || (m = "string" == typeof m || "number" == typeof m || (void 0 === m ? "undefined" : (0, $._)(m)) === "bigint" ? String(m) : ""), l.push({
                                                type: +("string" != typeof m),
                                                value: m
                                            });
                                            continue
                                        }
                                        if (3 === h.type) {
                                            var v = "string" == typeof h.style ? o.date[h.style] : e_(h.style) ? h.style.parsedOptions : void 0;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, v).format(m)
                                            });
                                            continue
                                        }
                                        if (4 === h.type) {
                                            var g = "string" == typeof h.style ? o.time[h.style] : e_(h.style) ? h.style.parsedOptions : o.time.medium;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(m)
                                            });
                                            continue
                                        }
                                        if (2 === h.type) {
                                            var b = "string" == typeof h.style ? o.number[h.style] : eR(h.style) ? h.style.parsedOptions : void 0;
                                            if (b && b.scale) {
                                                var x = b.scale || 1;
                                                if ((void 0 === m ? "undefined" : (0, $._)(m)) === "bigint") {
                                                    if (!Number.isInteger(x)) throw TypeError("Cannot apply fractional scale ".concat(x, " to bigint value. Scale must be an integer when formatting bigint."));
                                                    m *= BigInt(x)
                                                } else m *= x
                                            }
                                            l.push({
                                                type: 0,
                                                value: r.getNumberFormat(n, b).format(m)
                                            });
                                            continue
                                        }
                                        if (8 === h.type) {
                                            var w = h.children,
                                                E = h.value,
                                                S = i[E];
                                            if ("function" != typeof S) throw new e$(E, "function", s);
                                            var P = S(e(w, n, r, o, i, a).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(P) || (P = [P]), l.push.apply(l, en(P.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === h.type) {
                                            var A = m,
                                                C = (Object.prototype.hasOwnProperty.call(h.options, A) ? h.options[A] : void 0) || h.options.other;
                                            if (!C) throw new eq(h.value, m, Object.keys(h.options), s);
                                            l.push.apply(l, en(e(C.value, n, r, o, i)));
                                            continue
                                        }
                                        if (6 === h.type) {
                                            var k = "=".concat(m),
                                                O = Object.prototype.hasOwnProperty.call(h.options, k) ? h.options[k] : void 0;
                                            if (!O) {
                                                if (!Intl.PluralRules) throw new eK('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", s);
                                                var N = (void 0 === m ? "undefined" : (0, $._)(m)) === "bigint" ? Number(m) : m,
                                                    R = r.getPluralRules(n, {
                                                        type: h.pluralType
                                                    }).select(N - (h.offset || 0));
                                                O = (Object.prototype.hasOwnProperty.call(h.options, R) ? h.options[R] : void 0) || h.options.other
                                            }
                                            if (!O) throw new eq(h.value, m, Object.keys(h.options), s);
                                            var _ = (void 0 === m ? "undefined" : (0, $._)(m)) === "bigint" ? Number(m) : m;
                                            l.push.apply(l, en(e(O.value, n, r, o, i, _ - (h.offset || 0))));
                                            continue
                                        }
                                    }
                                } catch (e) {
                                    u = !0, f = e
                                } finally {
                                    try {
                                        c || null == p.return || p.return()
                                    } finally {
                                        if (u) throw f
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
                        }, this.locales = o, this.resolvedLocale = e.resolveLocale(o), "string" == typeof t) {
                        if (this.message = t, !e.__parse) throw TypeError("IntlMessageFormat.__parse must be set to process `message` of type `string`");
                        var s = a || {},
                            l = (function(e) {
                                if (null == e) throw TypeError("Cannot destructure " + e)
                            }(s), eg({}, s));
                        this.ast = e.__parse(t, z(F({}, l), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, i ? Object.keys(n).reduce(function(e, t) {
                        var r, o;
                        return e[t] = (r = n[t], (o = i[t]) ? F({}, r, o, Object.keys(r).reduce(function(e, t) {
                            return e[t] = F({}, r[t], o[t]), e
                        }, {})) : r), e
                    }, F({}, n)) : n), this.formatters = a && a.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: ea(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return Q(Intl.NumberFormat, en(t))
                            }, {
                                cache: eZ(e.number),
                                strategy: ed.variadic
                            }),
                            getDateTimeFormat: ea(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return Q(Intl.DateTimeFormat, en(t))
                            }, {
                                cache: eZ(e.dateTime),
                                strategy: ed.variadic
                            }),
                            getPluralRules: ea(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return Q(Intl.PluralRules, en(t))
                            }, {
                                cache: eZ(e.pluralRules),
                                strategy: ed.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return ei(e, null, [{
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
                    n = new eG(e, t = F({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(eN[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && eR(t.style) || (3 === t.type || 4 === t.type) && e_(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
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

            function eJ() {
                for (var e, t, n, r, o, i = arguments.length, a = Array(i), s = 0; s < i; s++) a[s] = arguments[s];
                var l = G(a, 4),
                    c = (l[0], l[1]),
                    u = l[2],
                    f = l[3];
                if (Array.isArray(c)) throw new ep(eh.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === c ? "undefined" : (0, $._)(c))) throw new ep(eh.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof c) {
                    var d = u || /'[{}<#|']/.test(c) ? void 0 : c;
                    if (d) return d
                }
                var p = f.cache,
                    h = f.formats,
                    y = f.formatters,
                    m = f.globalFormats,
                    v = f.locale,
                    g = f.timeZone;
                y.getMessageFormat || (y.getMessageFormat = ey(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new eY(t[0], t[1], t[2], F({
                        formatters: y
                    }, t[3]))
                }, p.message));
                try {
                    o = y.getMessageFormat(c, v, (e = eY.formats.date, t = eY.formats.time, n = F({}, null == m ? void 0 : m.dateTime, null == h ? void 0 : h.dateTime), r = {
                        date: F({}, e, n),
                        time: F({}, t, n),
                        number: F({}, null == m ? void 0 : m.number, null == h ? void 0 : h.number)
                    }, g && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            o = !1,
                            i = void 0;
                        try {
                            for (var a, s = Object.entries(t)[Symbol.iterator](); !(n = (a = s.next()).done); n = !0) {
                                var l = G(a.value, 2),
                                    c = l[0],
                                    u = l[1];
                                t[c] = F({
                                    timeZone: g
                                }, u)
                            }
                        } catch (e) {
                            o = !0, i = e
                        } finally {
                            try {
                                n || null == s.return || s.return()
                            } finally {
                                if (o) throw i
                            }
                        }
                    }), r), {
                        formatters: z(F({}, y), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return y.getDateTimeFormat(e, z(F({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : g
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new ep(eh.INVALID_MESSAGE, void 0)
                }
                var b = o.format(u);
                return (0, R.isValidElement)(b) || Array.isArray(b) || "string" == typeof b ? b : String(b)
            }

            function eQ() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function e0(e) {
                return eQ(e.namespace, e.key)
            }

            function e1(e) {
                console.error(e)
            }

            function e2(e, t, n, r) {
                var o = eQ(r, n);
                if (!t) throw Error(o);
                var i = t;
                return n.split(".").forEach(function(t) {
                    var n = i[t];
                    if (null == t || null == n) throw Error(o + " (".concat(e, ")"));
                    i = n
                }), i
            }
            eJ.raw = !0;
            var e5 = (0, R.createContext)(void 0);

            function e3(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    o = e.locale,
                    i = e.messages,
                    a = e.now,
                    s = e.onError,
                    l = e.timeZone,
                    c = (0, R.useContext)(e5),
                    u = (0, R.useMemo)(function() {
                        return (null == c ? void 0 : c.cache) || {
                            dateTime: {},
                            number: {},
                            message: {},
                            relativeTime: {},
                            pluralRules: {},
                            list: {},
                            displayNames: {}
                        }
                    }, [o, null == c ? void 0 : c.cache]),
                    f = (0, R.useMemo)(function() {
                        return (null == c ? void 0 : c.formatters) || {
                            getDateTimeFormat: em(Intl.DateTimeFormat, u.dateTime),
                            getNumberFormat: em(Intl.NumberFormat, u.number),
                            getPluralRules: em(Intl.PluralRules, u.pluralRules),
                            getRelativeTimeFormat: em(Intl.RelativeTimeFormat, u.relativeTime),
                            getListFormat: em(Intl.ListFormat, u.list),
                            getDisplayNames: em(Intl.DisplayNames, u.displayNames)
                        }
                    }, [u, null == c ? void 0 : c.formatters]),
                    d = (0, R.useMemo)(function() {
                        var e, t, d, p, h;
                        return z(F({}, (t = (e = {
                            locale: o,
                            formats: void 0 === n ? null == c ? void 0 : c.formats : n,
                            getMessageFallback: r || (null == c ? void 0 : c.getMessageFallback),
                            messages: void 0 === i ? null == c ? void 0 : c.messages : i,
                            now: a || (null == c ? void 0 : c.now),
                            onError: s || (null == c ? void 0 : c.onError),
                            timeZone: l || (null == c ? void 0 : c.timeZone)
                        }).formats, d = e.getMessageFallback, p = e.messages, h = e.onError, z(F({}, ev(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: p || void 0,
                            onError: h || e1,
                            getMessageFallback: d || e0
                        }))), {
                            formatters: f,
                            cache: u
                        })
                    }, [u, n, f, r, o, i, a, s, c, l]);
                return (0, N.jsx)(e5.Provider, {
                    value: d,
                    children: t
                })
            }

            function e6() {
                var e = (0, R.useContext)(e5);
                if (!e) throw Error(void 0);
                return e
            }
            var e8 = !1,
                e4 = "u" < typeof window,
                e7 = window.Roblox["core-lib"].index;
            en(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(en(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var e9 = en(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(en(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                te = en(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(en(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            en(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(en(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var tt = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                tn = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                tr = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                to = function(e) {
                    return e >= "0" && e <= "9"
                },
                ti = /^[0-9a-f]{4}$/i,
                ta = ["number", "date", "time"],
                ts = ["plural", "selectordinal"],
                tl = function() {
                    function e(t) {
                        Y(this, e), L(this, "source", void 0), L(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return ei(e, [{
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
                                    r = ti.test(n) ? tn(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return tr(e) ? (this.position += 1, e) : null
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
                                for (; to(this.peek());) this.position += 1;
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
                                    var o = this.number();
                                    null == o ? this.position = n : r = "=".concat(o)
                                }
                                if ("" === r && (r = this.chars()), "" === r) return this.position = t, 0 === e.length ? null : e;
                                if (this.whitespace(), !this.consume("{")) return null;
                                this.whitespace();
                                var i = this.pattern();
                                if (this.whitespace(), null == i || !this.consume("}")) return null;
                                e.push({
                                    selector: r,
                                    elements: i
                                })
                            }
                        }
                    }, {
                        key: "format",
                        value: function(e) {
                            var t, n = this,
                                r = ta.find(function(e) {
                                    return n.consume(e)
                                });
                            if (null != r) {
                                if (this.whitespace(), !this.consume(",")) return {
                                    type: "argument",
                                    id: e,
                                    format: r
                                };
                                this.whitespace();
                                var o = this.chars();
                                return "" === o ? null : {
                                    type: "argument",
                                    id: e,
                                    format: "".concat(r, ", ").concat(o)
                                }
                            }
                            var i = ts.find(function(e) {
                                    return n.consume(e)
                                }),
                                a = null != i ? i : this.consume("select") ? "select" : null;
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
                            if (this.consume("{"), this.whitespace(), to(this.peek())) t = this.number();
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
                                        o = this.whitespace(),
                                        i = this.chars();
                                    if ("" === i) {
                                        this.position = r;
                                        break
                                    }
                                    n += o + i + this.whitespace()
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
                tc = function(e, t) {
                    var n = "",
                        r = !1,
                        o = !0,
                        i = !1,
                        a = void 0;
                    try {
                        for (var s, l = e[Symbol.iterator](); !(o = (s = l.next()).done); o = !0) {
                            var c = s.value;
                            "'" === c ? n += "''" : (("{}<".includes(c) || t && "#" === c) && (r || (n += "'", r = !0)), n += c)
                        }
                    } catch (e) {
                        i = !0, a = e
                    } finally {
                        try {
                            o || null == l.return || l.return()
                        } finally {
                            if (i) throw a
                        }
                    }
                    return r ? "".concat(n, "'") : n
                },
                tu = function(e, t) {
                    return (t ? e.flatMap(function(e) {
                        if ("text" !== e.type) return [e];
                        for (var t = [], n = "", r = -2, o = 0; o < e.value.length; o += 1) {
                            var i = e.value.charAt(o);
                            "#" === i && (0 === o || "\\" !== e.value[o - 1] && r !== o - 1) ? (r = o, "" !== n && t.push({
                                type: "text",
                                value: n
                            }), t.push({
                                type: "pound"
                            }), n = "") : n += i
                        }
                        return "" !== n && t.push({
                            type: "text",
                            value: n
                        }), t
                    }) : e).map(function(e) {
                        if ("text" === e.type) return tc(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = G(e, 2),
                                    r = t[0],
                                    o = t[1];
                                return "".concat(r, " {").concat(tu(o, n), "}")
                            }).join(" "),
                            o = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(o).concat(r, "}")
                    }).join("")
                },
                tf = function(e) {
                    var t = new tl(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? tc(e, !1) : tu(t, !1)
                },
                td = function(e) {
                    return e.replaceAll(".", ":")
                },
                tp = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                th = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = G(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [td(n), tf(r)]
                        ]
                    }))
                },
                ty = function(e) {
                    var t = tp(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        o = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [td(e), F({}, th(null == o ? void 0 : o[e]), th(null == n ? void 0 : n[e]), th(null == r ? void 0 : r[e]))]
                    }))
                },
                tm = function(e) {
                    var t, n, r = e.namespaces,
                        o = e.locale,
                        i = e.children,
                        a = r.join(","),
                        s = (0, R.useMemo)(function() {
                            return ty(r)
                        }, [a]);
                    return (0, N.jsx)(e3, {
                        locale: null != o ? o : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, e7.arrayIncludes)(te, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if ((0, Z._)(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = tt.get(n)) ? e : n;
                                    if ((0, e7.arrayIncludes)(e9, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: s,
                        children: i
                    })
                };

            function tv() {
                return (tv = Object.assign ? Object.assign.bind() : function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n)({}).hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(null, arguments)
            }

            function tg(e, t) {
                if (null == e) return {};
                var n = {};
                for (var r in e)
                    if (({}).hasOwnProperty.call(e, r)) {
                        if (-1 !== t.indexOf(r)) continue;
                        n[r] = e[r]
                    } return n
            }

            function tb(e, t) {
                if (null == e) return {};
                var n, r, o = tg(e, t);
                if (Object.getOwnPropertySymbols) {
                    var i = Object.getOwnPropertySymbols(e);
                    for (r = 0; r < i.length; r++) n = i[r], -1 === t.indexOf(n) && ({}).propertyIsEnumerable.call(e, n) && (o[n] = e[n])
                }
                return o
            }
            window.PropTypes;
            var tx = function() {
                    for (var e, t, n = 0, r = ""; n < arguments.length;)(e = arguments[n++]) && (t = function e(t) {
                        var n, r, o = "";
                        if ("string" == typeof t || "number" == typeof t) o += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, $._)(t)))
                            if (Array.isArray(t))
                                for (n = 0; n < t.length; n++) t[n] && (r = e(t[n])) && (o && (o += " "), o += r);
                            else
                                for (n in t) t[n] && (o && (o += " "), o += n);
                        return o
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                tw = n(347),
                tE = n.n(tw),
                tS = "function" == typeof Symbol && "symbol" === (0, $._)(Symbol.iterator) ? function(e) {
                    return void 0 === e ? "undefined" : (0, $._)(e)
                } : function(e) {
                    return e && "function" == typeof Symbol && e.constructor === Symbol && e !== Symbol.prototype ? "symbol" : void 0 === e ? "undefined" : (0, $._)(e)
                },
                tP = ("u" < typeof window ? "undefined" : tS(window)) === "object" && ("u" < typeof document ? "undefined" : tS(document)) === "object" && 9 === document.nodeType;

            function tA(e) {
                return (tA = "function" == typeof Symbol && "symbol" == typeof Symbol.iterator ? function(e) {
                    return typeof e
                } : function(e) {
                    return e && "function" == typeof Symbol && e.constructor === Symbol && e !== Symbol.prototype ? "symbol" : typeof e
                })(e)
            }

            function tC(e) {
                var t = function(e, t) {
                    if ("object" != tA(e) || !e) return e;
                    var n = e[Symbol.toPrimitive];
                    if (void 0 !== n) {
                        var r = n.call(e, t || "default");
                        if ("object" != tA(r)) return r;
                        throw TypeError("@@toPrimitive must return a primitive value.")
                    }
                    return ("string" === t ? String : Number)(e)
                }(e, "string");
                return "symbol" == tA(t) ? t : t + ""
            }

            function tk(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, tC(r.key), r)
                }
            }

            function tO(e, t, n) {
                return t && tk(e.prototype, t), n && tk(e, n), Object.defineProperty(e, "prototype", {
                    writable: !1
                }), e
            }

            function tN(e, t) {
                return (tN = Object.setPrototypeOf ? Object.setPrototypeOf.bind() : function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function tR(e, t) {
                e.prototype = Object.create(t.prototype), e.prototype.constructor = e, tN(e, t)
            }

            function t_(e) {
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }
            var tT = {}.constructor;

            function tI(e, t, n) {
                void 0 === e && (e = "unnamed");
                var r = n.jss,
                    o = function e(t) {
                        if (null == t || (void 0 === t ? "undefined" : (0, $._)(t)) !== "object") return t;
                        if (Array.isArray(t)) return t.map(e);
                        if (t.constructor !== tT) return t;
                        var n = {};
                        for (var r in t) n[r] = e(t[r]);
                        return n
                    }(t),
                    i = r.plugins.onCreateRule(e, o, n);
                return i || (e[0], null)
            }
            var tM = function(e, t) {
                    for (var n = "", r = 0; r < e.length && "!important" !== e[r]; r++) n && (n += t), n += e[r];
                    return n
                },
                tj = function(e) {
                    if (!Array.isArray(e)) return e;
                    var t = "";
                    if (Array.isArray(e[0]))
                        for (var n = 0; n < e.length && "!important" !== e[n]; n++) t && (t += ", "), t += tM(e[n], " ");
                    else t = tM(e, ", ");
                    return "!important" === e[e.length - 1] && (t += " !important"), t
                };

            function tB(e) {
                return e && !1 === e.format ? {
                    linebreak: "",
                    space: ""
                } : {
                    linebreak: "\n",
                    space: " "
                }
            }

            function tD(e, t) {
                for (var n = "", r = 0; r < t; r++) n += "  ";
                return n + e
            }

            function tL(e, t, n) {
                void 0 === n && (n = {});
                var r = "";
                if (!t) return r;
                var o = n.indent,
                    i = void 0 === o ? 0 : o,
                    a = t.fallbacks;
                !1 === n.format && (i = -1 / 0);
                var s = tB(n),
                    l = s.linebreak,
                    c = s.space;
                if (e && i++, a)
                    if (Array.isArray(a))
                        for (var u = 0; u < a.length; u++) {
                            var f = a[u];
                            for (var d in f) {
                                var p = f[d];
                                null != p && (r && (r += l), r += tD(d + ":" + c + tj(p) + ";", i))
                            }
                        } else
                            for (var h in a) {
                                var y = a[h];
                                null != y && (r && (r += l), r += tD(h + ":" + c + tj(y) + ";", i))
                            }
                for (var m in t) {
                    var v = t[m];
                    null != v && "fallbacks" !== m && (r && (r += l), r += tD(m + ":" + c + tj(v) + ";", i))
                }
                return (r || n.allowEmpty) && e ? (i--, r && (r = "" + l + r + l), tD("" + e + c + "{" + r, i) + tD("}", i)) : r
            }
            var tF = /([[\].#*$><+~=|^:(),"'`\s])/g,
                tH = "u" > typeof CSS && CSS.escape,
                tU = function(e) {
                    return tH ? tH(e) : e.replace(tF, "\\$1")
                },
                tV = function() {
                    function e(e, t, n) {
                        this.type = "style", this.isProcessed = !1;
                        var r = n.sheet,
                            o = n.Renderer;
                        this.key = e, this.options = n, this.style = t, r ? this.renderer = r.renderer : o && (this.renderer = new o)
                    }
                    return e.prototype.prop = function(e, t, n) {
                        if (void 0 === t) return this.style[e];
                        var r = !!n && n.force;
                        if (!r && this.style[e] === t) return this;
                        var o = t;
                        n && !1 === n.process || (o = this.options.jss.plugins.onChangeValue(t, e, this));
                        var i = null == o || !1 === o,
                            a = e in this.style;
                        if (i && !a && !r) return this;
                        var s = i && a;
                        if (s ? delete this.style[e] : this.style[e] = o, this.renderable && this.renderer) return s ? this.renderer.removeProperty(this.renderable, e) : this.renderer.setProperty(this.renderable, e, o), this;
                        var l = this.options.sheet;
                        return l && l.attached, this
                    }, e
                }(),
                tW = function(e) {
                    function t(t, n, r) {
                        var o = e.call(this, t, n, r) || this,
                            i = r.selector,
                            a = r.scoped,
                            s = r.sheet,
                            l = r.generateId;
                        return i ? o.selectorText = i : !1 !== a && (o.id = l(t_(t_(o)), s), o.selectorText = "." + tU(o.id)), o
                    }
                    tR(t, e);
                    var n = t.prototype;
                    return n.applyTo = function(e) {
                        var t = this.renderer;
                        if (t) {
                            var n = this.toJSON();
                            for (var r in n) t.setProperty(e, r, n[r])
                        }
                        return this
                    }, n.toJSON = function() {
                        var e = {};
                        for (var t in this.style) {
                            var n = this.style[t];
                            (void 0 === n ? "undefined" : (0, $._)(n)) !== "object" ? e[t] = n: Array.isArray(n) && (e[t] = tj(n))
                        }
                        return e
                    }, n.toString = function(e) {
                        var t = this.options.sheet,
                            n = t && t.options.link ? tv({}, e, {
                                allowEmpty: !0
                            }) : e;
                        return tL(this.selectorText, this.style, n)
                    }, tO(t, [{
                        key: "selector",
                        set: function(e) {
                            if (e !== this.selectorText) {
                                this.selectorText = e;
                                var t = this.renderer,
                                    n = this.renderable;
                                n && t && (t.setSelector(n, e) || t.replaceRule(n, this))
                            }
                        },
                        get: function() {
                            return this.selectorText
                        }
                    }]), t
                }(tV),
                tG = {
                    indent: 1,
                    children: !0
                },
                tz = /@([\w-]+)/,
                tK = function() {
                    function e(e, t, n) {
                        this.type = "conditional", this.isProcessed = !1, this.key = e;
                        var r = e.match(tz);
                        for (var o in this.at = r ? r[1] : "unknown", this.query = n.name || "@" + this.at, this.options = n, this.rules = new ne(tv({}, n, {
                                parent: this
                            })), t) this.rules.add(o, t[o]);
                        this.rules.process()
                    }
                    var t = e.prototype;
                    return t.getRule = function(e) {
                        return this.rules.get(e)
                    }, t.indexOf = function(e) {
                        return this.rules.indexOf(e)
                    }, t.addRule = function(e, t, n) {
                        var r = this.rules.add(e, t, n);
                        return r ? (this.options.jss.plugins.onProcessRule(r), r) : null
                    }, t.replaceRule = function(e, t, n) {
                        var r = this.rules.replace(e, t, n);
                        return r && this.options.jss.plugins.onProcessRule(r), r
                    }, t.toString = function(e) {
                        void 0 === e && (e = tG);
                        var t = tB(e).linebreak;
                        if (null == e.indent && (e.indent = tG.indent), null == e.children && (e.children = tG.children), !1 === e.children) return this.query + " {}";
                        var n = this.rules.toString(e);
                        return n ? this.query + " {" + t + n + t + "}" : ""
                    }, e
                }(),
                tq = /@container|@media|@supports\s+/,
                t$ = {
                    indent: 1,
                    children: !0
                },
                tX = /@keyframes\s+([\w-]+)/,
                tZ = function() {
                    function e(e, t, n) {
                        this.type = "keyframes", this.at = "@keyframes", this.isProcessed = !1;
                        var r = e.match(tX);
                        r && r[1] ? this.name = r[1] : this.name = "noname", this.key = this.type + "-" + this.name, this.options = n;
                        var o = n.scoped,
                            i = n.sheet,
                            a = n.generateId;
                        for (var s in this.id = !1 === o ? this.name : tU(a(this, i)), this.rules = new ne(tv({}, n, {
                                parent: this
                            })), t) this.rules.add(s, t[s], tv({}, n, {
                            parent: this
                        }));
                        this.rules.process()
                    }
                    return e.prototype.toString = function(e) {
                        void 0 === e && (e = t$);
                        var t = tB(e).linebreak;
                        if (null == e.indent && (e.indent = t$.indent), null == e.children && (e.children = t$.children), !1 === e.children) return this.at + " " + this.id + " {}";
                        var n = this.rules.toString(e);
                        return n && (n = "" + t + n + t), this.at + " " + this.id + " {" + n + "}"
                    }, e
                }(),
                tY = /@keyframes\s+/,
                tJ = /\$([\w-]+)/g,
                tQ = function(e, t) {
                    return "string" == typeof e ? e.replace(tJ, function(e, n) {
                        return n in t ? t[n] : e
                    }) : e
                },
                t0 = function(e, t, n) {
                    var r = e[t],
                        o = tQ(r, n);
                    o !== r && (e[t] = o)
                },
                t1 = function(e) {
                    function t() {
                        return e.apply(this, arguments) || this
                    }
                    return tR(t, e), t.prototype.toString = function(e) {
                        var t = this.options.sheet,
                            n = t && t.options.link ? tv({}, e, {
                                allowEmpty: !0
                            }) : e;
                        return tL(this.key, this.style, n)
                    }, t
                }(tV),
                t2 = function() {
                    function e(e, t, n) {
                        this.type = "font-face", this.at = "@font-face", this.isProcessed = !1, this.key = e, this.style = t, this.options = n
                    }
                    return e.prototype.toString = function(e) {
                        var t = tB(e).linebreak;
                        if (Array.isArray(this.style)) {
                            for (var n = "", r = 0; r < this.style.length; r++) n += tL(this.at, this.style[r]), this.style[r + 1] && (n += t);
                            return n
                        }
                        return tL(this.at, this.style, e)
                    }, e
                }(),
                t5 = /@font-face/,
                t3 = function() {
                    function e(e, t, n) {
                        this.type = "viewport", this.at = "@viewport", this.isProcessed = !1, this.key = e, this.style = t, this.options = n
                    }
                    return e.prototype.toString = function(e) {
                        return tL(this.key, this.style, e)
                    }, e
                }(),
                t6 = function() {
                    function e(e, t, n) {
                        this.type = "simple", this.isProcessed = !1, this.key = e, this.value = t, this.options = n
                    }
                    return e.prototype.toString = function(e) {
                        if (Array.isArray(this.value)) {
                            for (var t = "", n = 0; n < this.value.length; n++) t += this.key + " " + this.value[n] + ";", this.value[n + 1] && (t += "\n");
                            return t
                        }
                        return this.key + " " + this.value + ";"
                    }, e
                }(),
                t8 = {
                    "@charset": !0,
                    "@import": !0,
                    "@namespace": !0
                },
                t4 = [{
                    onCreateRule: function(e, t, n) {
                        return "@" === e[0] || n.parent && "keyframes" === n.parent.type ? null : new tW(e, t, n)
                    }
                }, {
                    onCreateRule: function(e, t, n) {
                        return tq.test(e) ? new tK(e, t, n) : null
                    }
                }, {
                    onCreateRule: function(e, t, n) {
                        return "string" == typeof e && tY.test(e) ? new tZ(e, t, n) : null
                    },
                    onProcessStyle: function(e, t, n) {
                        return "style" === t.type && n && ("animation-name" in e && t0(e, "animation-name", n.keyframes), "animation" in e && t0(e, "animation", n.keyframes)), e
                    },
                    onChangeValue: function(e, t, n) {
                        var r = n.options.sheet;
                        if (!r) return e;
                        switch (t) {
                            case "animation":
                            case "animation-name":
                                return tQ(e, r.keyframes);
                            default:
                                return e
                        }
                    }
                }, {
                    onCreateRule: function(e, t, n) {
                        return n.parent && "keyframes" === n.parent.type ? new t1(e, t, n) : null
                    }
                }, {
                    onCreateRule: function(e, t, n) {
                        return t5.test(e) ? new t2(e, t, n) : null
                    }
                }, {
                    onCreateRule: function(e, t, n) {
                        return "@viewport" === e || "@-ms-viewport" === e ? new t3(e, t, n) : null
                    }
                }, {
                    onCreateRule: function(e, t, n) {
                        return e in t8 ? new t6(e, t, n) : null
                    }
                }],
                t7 = {
                    process: !0
                },
                t9 = {
                    force: !0,
                    process: !0
                },
                ne = function() {
                    function e(e) {
                        this.map = {}, this.raw = {}, this.index = [], this.counter = 0, this.options = e, this.classes = e.classes, this.keyframes = e.keyframes
                    }
                    var t = e.prototype;
                    return t.add = function(e, t, n) {
                        var r = this.options,
                            o = r.parent,
                            i = r.sheet,
                            a = r.jss,
                            s = r.Renderer,
                            l = r.generateId,
                            c = r.scoped,
                            u = tv({
                                classes: this.classes,
                                parent: o,
                                sheet: i,
                                jss: a,
                                Renderer: s,
                                generateId: l,
                                scoped: c,
                                name: e,
                                keyframes: this.keyframes,
                                selector: void 0
                            }, n),
                            f = e;
                        e in this.raw && (f = e + "-d" + this.counter++), this.raw[f] = t, f in this.classes && (u.selector = "." + tU(this.classes[f]));
                        var d = tI(f, t, u);
                        if (!d) return null;
                        this.register(d);
                        var p = void 0 === u.index ? this.index.length : u.index;
                        return this.index.splice(p, 0, d), d
                    }, t.replace = function(e, t, n) {
                        var r = this.get(e),
                            o = this.index.indexOf(r);
                        r && this.remove(r);
                        var i = n;
                        return -1 !== o && (i = tv({}, n, {
                            index: o
                        })), this.add(e, t, i)
                    }, t.get = function(e) {
                        return this.map[e]
                    }, t.remove = function(e) {
                        this.unregister(e), delete this.raw[e.key], this.index.splice(this.index.indexOf(e), 1)
                    }, t.indexOf = function(e) {
                        return this.index.indexOf(e)
                    }, t.process = function() {
                        var e = this.options.jss.plugins;
                        this.index.slice(0).forEach(e.onProcessRule, e)
                    }, t.register = function(e) {
                        this.map[e.key] = e, (0, Z._)(e, tW) ? (this.map[e.selector] = e, e.id && (this.classes[e.key] = e.id)) : (0, Z._)(e, tZ) && this.keyframes && (this.keyframes[e.name] = e.id)
                    }, t.unregister = function(e) {
                        delete this.map[e.key], (0, Z._)(e, tW) ? (delete this.map[e.selector], delete this.classes[e.key]) : (0, Z._)(e, tZ) && delete this.keyframes[e.name]
                    }, t.update = function() {
                        if ("string" == typeof(arguments.length <= 0 ? void 0 : arguments[0]) ? (e = arguments.length <= 0 ? void 0 : arguments[0], t = arguments.length <= 1 ? void 0 : arguments[1], n = arguments.length <= 2 ? void 0 : arguments[2]) : (t = arguments.length <= 0 ? void 0 : arguments[0], n = arguments.length <= 1 ? void 0 : arguments[1], e = null), e) this.updateOne(this.get(e), t, n);
                        else
                            for (var e, t, n, r = 0; r < this.index.length; r++) this.updateOne(this.index[r], t, n)
                    }, t.updateOne = function(t, n, r) {
                        void 0 === r && (r = t7);
                        var o = this.options,
                            i = o.jss.plugins,
                            a = o.sheet;
                        if ((0, Z._)(t.rules, e)) return void t.rules.update(n, r);
                        var s = t.style;
                        if (i.onUpdate(n, t, a, r), r.process && s && s !== t.style) {
                            for (var l in i.onProcessStyle(t.style, t, a), t.style) {
                                var c = t.style[l];
                                c !== s[l] && t.prop(l, c, t9)
                            }
                            for (var u in s) {
                                var f = t.style[u],
                                    d = s[u];
                                null == f && f !== d && t.prop(u, null, t9)
                            }
                        }
                    }, t.toString = function(e) {
                        for (var t = "", n = this.options.sheet, r = !!n && n.options.link, o = tB(e).linebreak, i = 0; i < this.index.length; i++) {
                            var a = this.index[i].toString(e);
                            (a || r) && (t && (t += o), t += a)
                        }
                        return t
                    }, e
                }(),
                nt = function() {
                    function e(e, t) {
                        for (var n in this.attached = !1, this.deployed = !1, this.classes = {}, this.keyframes = {}, this.options = tv({}, t, {
                                sheet: this,
                                parent: this,
                                classes: this.classes,
                                keyframes: this.keyframes
                            }), t.Renderer && (this.renderer = new t.Renderer(this)), this.rules = new ne(this.options), e) this.rules.add(n, e[n]);
                        this.rules.process()
                    }
                    var t = e.prototype;
                    return t.attach = function() {
                        return this.attached || (this.renderer && this.renderer.attach(), this.attached = !0, this.deployed || this.deploy()), this
                    }, t.detach = function() {
                        return this.attached && (this.renderer && this.renderer.detach(), this.attached = !1), this
                    }, t.addRule = function(e, t, n) {
                        var r = this.queue;
                        this.attached && !r && (this.queue = []);
                        var o = this.rules.add(e, t, n);
                        return o ? (this.options.jss.plugins.onProcessRule(o), this.attached) ? (this.deployed && (r ? r.push(o) : (this.insertRule(o), this.queue && (this.queue.forEach(this.insertRule, this), this.queue = void 0))), o) : (this.deployed = !1, o) : null
                    }, t.replaceRule = function(e, t, n) {
                        var r = this.rules.get(e);
                        if (!r) return this.addRule(e, t, n);
                        var o = this.rules.replace(e, t, n);
                        return (o && this.options.jss.plugins.onProcessRule(o), this.attached) ? (this.deployed && this.renderer && (o ? r.renderable && this.renderer.replaceRule(r.renderable, o) : this.renderer.deleteRule(r)), o) : (this.deployed = !1, o)
                    }, t.insertRule = function(e) {
                        this.renderer && this.renderer.insertRule(e)
                    }, t.addRules = function(e, t) {
                        var n = [];
                        for (var r in e) {
                            var o = this.addRule(r, e[r], t);
                            o && n.push(o)
                        }
                        return n
                    }, t.getRule = function(e) {
                        return this.rules.get(e)
                    }, t.deleteRule = function(e) {
                        var t = (void 0 === e ? "undefined" : (0, $._)(e)) === "object" ? e : this.rules.get(e);
                        return !!t && (!this.attached || !!t.renderable) && (this.rules.remove(t), !this.attached || !t.renderable || !this.renderer || this.renderer.deleteRule(t.renderable))
                    }, t.indexOf = function(e) {
                        return this.rules.indexOf(e)
                    }, t.deploy = function() {
                        return this.renderer && this.renderer.deploy(), this.deployed = !0, this
                    }, t.update = function() {
                        var e;
                        return (e = this.rules).update.apply(e, arguments), this
                    }, t.updateOne = function(e, t, n) {
                        return this.rules.updateOne(e, t, n), this
                    }, t.toString = function(e) {
                        return this.rules.toString(e)
                    }, e
                }(),
                nn = function() {
                    function e() {
                        this.plugins = {
                            internal: [],
                            external: []
                        }, this.registry = {}
                    }
                    var t = e.prototype;
                    return t.onCreateRule = function(e, t, n) {
                        for (var r = 0; r < this.registry.onCreateRule.length; r++) {
                            var o = this.registry.onCreateRule[r](e, t, n);
                            if (o) return o
                        }
                        return null
                    }, t.onProcessRule = function(e) {
                        if (!e.isProcessed) {
                            for (var t = e.options.sheet, n = 0; n < this.registry.onProcessRule.length; n++) this.registry.onProcessRule[n](e, t);
                            e.style && this.onProcessStyle(e.style, e, t), e.isProcessed = !0
                        }
                    }, t.onProcessStyle = function(e, t, n) {
                        for (var r = 0; r < this.registry.onProcessStyle.length; r++) t.style = this.registry.onProcessStyle[r](t.style, t, n)
                    }, t.onProcessSheet = function(e) {
                        for (var t = 0; t < this.registry.onProcessSheet.length; t++) this.registry.onProcessSheet[t](e)
                    }, t.onUpdate = function(e, t, n, r) {
                        for (var o = 0; o < this.registry.onUpdate.length; o++) this.registry.onUpdate[o](e, t, n, r)
                    }, t.onChangeValue = function(e, t, n) {
                        for (var r = e, o = 0; o < this.registry.onChangeValue.length; o++) r = this.registry.onChangeValue[o](r, t, n);
                        return r
                    }, t.use = function(e, t) {
                        void 0 === t && (t = {
                            queue: "external"
                        });
                        var n = this.plugins[t.queue]; - 1 === n.indexOf(e) && (n.push(e), this.registry = [].concat(this.plugins.external, this.plugins.internal).reduce(function(e, t) {
                            for (var n in t) n in e && e[n].push(t[n]);
                            return e
                        }, {
                            onCreateRule: [],
                            onProcessRule: [],
                            onProcessStyle: [],
                            onProcessSheet: [],
                            onChangeValue: [],
                            onUpdate: []
                        }))
                    }, e
                }(),
                nr = new(function() {
                    function e() {
                        this.registry = []
                    }
                    var t = e.prototype;
                    return t.add = function(e) {
                        var t = this.registry,
                            n = e.options.index;
                        if (-1 === t.indexOf(e)) {
                            if (0 === t.length || n >= this.index) return void t.push(e);
                            for (var r = 0; r < t.length; r++)
                                if (t[r].options.index > n) return void t.splice(r, 0, e)
                        }
                    }, t.reset = function() {
                        this.registry = []
                    }, t.remove = function(e) {
                        var t = this.registry.indexOf(e);
                        this.registry.splice(t, 1)
                    }, t.toString = function(e) {
                        for (var t = void 0 === e ? {} : e, n = t.attached, r = tg(t, ["attached"]), o = tB(r).linebreak, i = "", a = 0; a < this.registry.length; a++) {
                            var s = this.registry[a];
                            (null == n || s.attached === n) && (i && (i += o), i += s.toString(r))
                        }
                        return i
                    }, tO(e, [{
                        key: "index",
                        get: function() {
                            return 0 === this.registry.length ? 0 : this.registry[this.registry.length - 1].options.index
                        }
                    }]), e
                }()),
                no = "u" > typeof globalThis ? globalThis : "u" > typeof window && window.Math === Math ? window : "u" > typeof self && self.Math === Math ? self : Function("return this")(),
                ni = "2f1acc6c3a606b082e5eef5e54414ffb";
            null == no[ni] && (no[ni] = 0);
            var na = no[ni]++,
                ns = function(e) {
                    void 0 === e && (e = {});
                    var t = 0;
                    return function(n, r) {
                        t += 1;
                        var o = "",
                            i = "";
                        return (r && (r.options.classNamePrefix && (i = r.options.classNamePrefix), null != r.options.jss.id && (o = String(r.options.jss.id))), e.minify) ? "" + (i || "c") + na + o + t : i + n.key + "-" + na + (o ? "-" + o : "") + "-" + t
                    }
                },
                nl = function(e) {
                    var t;
                    return function() {
                        return t || (t = e()), t
                    }
                },
                nc = function(e, t) {
                    try {
                        if (e.attributeStyleMap) return e.attributeStyleMap.get(t);
                        return e.style.getPropertyValue(t)
                    } catch (e) {
                        return ""
                    }
                },
                nu = function(e, t, n) {
                    try {
                        var r = n;
                        if (Array.isArray(n) && (r = tj(n)), e.attributeStyleMap) e.attributeStyleMap.set(t, r);
                        else {
                            var o = r ? r.indexOf("!important") : -1,
                                i = o > -1 ? r.substr(0, o - 1) : r;
                            e.style.setProperty(t, i, o > -1 ? "important" : "")
                        }
                    } catch (e) {
                        return !1
                    }
                    return !0
                },
                nf = function(e, t) {
                    try {
                        e.attributeStyleMap ? e.attributeStyleMap.delete(t) : e.style.removeProperty(t)
                    } catch (e) {}
                },
                nd = function(e, t) {
                    return e.selectorText = t, e.selectorText === t
                },
                np = nl(function() {
                    return document.querySelector("head")
                }),
                nh = nl(function() {
                    var e = document.querySelector('meta[property="csp-nonce"]');
                    return e ? e.getAttribute("content") : null
                }),
                ny = function(e, t, n) {
                    try {
                        "insertRule" in e ? e.insertRule(t, n) : "appendRule" in e && e.appendRule(t)
                    } catch (e) {
                        return !1
                    }
                    return e.cssRules[n]
                },
                nm = function(e, t) {
                    var n = e.cssRules.length;
                    return void 0 === t || t > n ? n : t
                },
                nv = function() {
                    var e = document.createElement("style");
                    return e.textContent = "\n", e
                },
                ng = function() {
                    function e(e) {
                        this.getPropertyValue = nc, this.setProperty = nu, this.removeProperty = nf, this.setSelector = nd, this.hasInsertedRules = !1, this.cssRules = [], e && nr.add(e), this.sheet = e;
                        var t = this.sheet ? this.sheet.options : {},
                            n = t.media,
                            r = t.meta,
                            o = t.element;
                        this.element = o || nv(), this.element.setAttribute("data-jss", ""), n && this.element.setAttribute("media", n), r && this.element.setAttribute("data-meta", r);
                        var i = nh();
                        i && this.element.setAttribute("nonce", i)
                    }
                    var t = e.prototype;
                    return t.attach = function() {
                        if (!this.element.parentNode && this.sheet) {
                            ! function(e, t) {
                                var n = t.insertionPoint,
                                    r = function(e) {
                                        var t = nr.registry;
                                        if (t.length > 0) {
                                            var n = function(e, t) {
                                                for (var n = 0; n < e.length; n++) {
                                                    var r = e[n];
                                                    if (r.attached && r.options.index > t.index && r.options.insertionPoint === t.insertionPoint) return r
                                                }
                                                return null
                                            }(t, e);
                                            if (n && n.renderer) return {
                                                parent: n.renderer.element.parentNode,
                                                node: n.renderer.element
                                            };
                                            if ((n = function(e, t) {
                                                    for (var n = e.length - 1; n >= 0; n--) {
                                                        var r = e[n];
                                                        if (r.attached && r.options.insertionPoint === t.insertionPoint) return r
                                                    }
                                                    return null
                                                }(t, e)) && n.renderer) return {
                                                parent: n.renderer.element.parentNode,
                                                node: n.renderer.element.nextSibling
                                            }
                                        }
                                        var r = e.insertionPoint;
                                        if (r && "string" == typeof r) {
                                            var o = function(e) {
                                                for (var t = np(), n = 0; n < t.childNodes.length; n++) {
                                                    var r = t.childNodes[n];
                                                    if (8 === r.nodeType && r.nodeValue.trim() === e) return r
                                                }
                                                return null
                                            }(r);
                                            if (o) return {
                                                parent: o.parentNode,
                                                node: o.nextSibling
                                            }
                                        }
                                        return !1
                                    }(t);
                                if (!1 !== r && r.parent) return r.parent.insertBefore(e, r.node);
                                if (n && "number" == typeof n.nodeType) {
                                    var o = n.parentNode;
                                    o && o.insertBefore(e, n.nextSibling);
                                    return
                                }
                                np().appendChild(e)
                            }(this.element, this.sheet.options);
                            var e = !!(this.sheet && this.sheet.deployed);
                            this.hasInsertedRules && e && (this.hasInsertedRules = !1, this.deploy())
                        }
                    }, t.detach = function() {
                        if (this.sheet) {
                            var e = this.element.parentNode;
                            e && e.removeChild(this.element), this.sheet.options.link && (this.cssRules = [], this.element.textContent = "\n")
                        }
                    }, t.deploy = function() {
                        var e = this.sheet;
                        if (e) {
                            if (e.options.link) return void this.insertRules(e.rules);
                            this.element.textContent = "\n" + e.toString() + "\n"
                        }
                    }, t.insertRules = function(e, t) {
                        for (var n = 0; n < e.index.length; n++) this.insertRule(e.index[n], n, t)
                    }, t.insertRule = function(e, t, n) {
                        if (void 0 === n && (n = this.element.sheet), e.rules) {
                            var r = n;
                            if ("conditional" === e.type || "keyframes" === e.type) {
                                var o = nm(n, t);
                                if (!1 === (r = ny(n, e.toString({
                                        children: !1
                                    }), o))) return !1;
                                this.refCssRule(e, o, r)
                            }
                            return this.insertRules(e.rules, r), r
                        }
                        var i = e.toString();
                        if (!i) return !1;
                        var a = nm(n, t),
                            s = ny(n, i, a);
                        return !1 !== s && (this.hasInsertedRules = !0, this.refCssRule(e, a, s), s)
                    }, t.refCssRule = function(e, t, n) {
                        e.renderable = n, (0, Z._)(e.options.parent, nt) && this.cssRules.splice(t, 0, n)
                    }, t.deleteRule = function(e) {
                        var t = this.element.sheet,
                            n = this.indexOf(e);
                        return -1 !== n && (t.deleteRule(n), this.cssRules.splice(n, 1), !0)
                    }, t.indexOf = function(e) {
                        return this.cssRules.indexOf(e)
                    }, t.replaceRule = function(e, t) {
                        var n = this.indexOf(e);
                        return -1 !== n && (this.element.sheet.deleteRule(n), this.cssRules.splice(n, 1), this.insertRule(t, n))
                    }, t.getRules = function() {
                        return this.element.sheet.cssRules
                    }, e
                }(),
                nb = 0,
                nx = function() {
                    function e(e) {
                        this.id = nb++, this.version = "10.10.0", this.plugins = new nn, this.options = {
                            id: {
                                minify: !1
                            },
                            createGenerateId: ns,
                            Renderer: tP ? ng : null,
                            plugins: []
                        }, this.generateId = ns({
                            minify: !1
                        });
                        for (var t = 0; t < t4.length; t++) this.plugins.use(t4[t], {
                            queue: "internal"
                        });
                        this.setup(e)
                    }
                    var t = e.prototype;
                    return t.setup = function(e) {
                        return void 0 === e && (e = {}), e.createGenerateId && (this.options.createGenerateId = e.createGenerateId), e.id && (this.options.id = tv({}, this.options.id, e.id)), (e.createGenerateId || e.id) && (this.generateId = this.options.createGenerateId(this.options.id)), null != e.insertionPoint && (this.options.insertionPoint = e.insertionPoint), "Renderer" in e && (this.options.Renderer = e.Renderer), e.plugins && this.use.apply(this, e.plugins), this
                    }, t.createStyleSheet = function(e, t) {
                        void 0 === t && (t = {});
                        var n = t.index;
                        "number" != typeof n && (n = 0 === nr.index ? 0 : nr.index + 1);
                        var r = new nt(e, tv({}, t, {
                            jss: this,
                            generateId: t.generateId || this.generateId,
                            insertionPoint: this.options.insertionPoint,
                            Renderer: this.options.Renderer,
                            index: n
                        }));
                        return this.plugins.onProcessSheet(r), r
                    }, t.removeStyleSheet = function(e) {
                        return e.detach(), nr.remove(e), this
                    }, t.createRule = function(e, t, n) {
                        if (void 0 === t && (t = {}), void 0 === n && (n = {}), (void 0 === e ? "undefined" : (0, $._)(e)) === "object") return this.createRule(void 0, e, t);
                        var r = tv({}, n, {
                            name: e,
                            jss: this,
                            Renderer: this.options.Renderer
                        });
                        r.generateId || (r.generateId = this.generateId), r.classes || (r.classes = {}), r.keyframes || (r.keyframes = {});
                        var o = tI(e, t, r);
                        return o && this.plugins.onProcessRule(o), o
                    }, t.use = function() {
                        for (var e = this, t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                        return n.forEach(function(t) {
                            e.plugins.use(t)
                        }), this
                    }, e
                }(),
                nw = function(e) {
                    return new nx(e)
                },
                nE = ("u" < typeof CSS ? "undefined" : (0, $._)(CSS)) === "object" && null != CSS && "number" in CSS;

            function nS() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    t = e.baseClasses,
                    n = e.newClasses;
                if (e.Component, !n) return t;
                var r = tv({}, t);
                return Object.keys(n).forEach(function(e) {
                    n[e] && (r[e] = "".concat(t[e], " ").concat(n[e]))
                }), r
            }
            nw();
            var nP = function(e, t, n, r) {
                    var o = e.get(t);
                    o || (o = new Map, e.set(t, o)), o.set(n, r)
                },
                nA = function(e, t, n) {
                    var r = e.get(t);
                    return r ? r.get(n) : void 0
                },
                nC = function(e, t, n) {
                    e.get(t).delete(n)
                },
                nk = _().createContext(null);

            function nO() {
                return _().useContext(nk)
            }
            var nN = "function" == typeof Symbol && Symbol.for ? Symbol.for("mui.nested") : "__THEME_NESTED__",
                nR = ["checked", "disabled", "error", "focused", "focusVisible", "required", "expanded", "selected"],
                n_ = Date.now(),
                nT = "fnValues" + n_,
                nI = "fnStyle" + ++n_,
                nM = "@global",
                nj = "@global ",
                nB = function() {
                    function e(e, t, n) {
                        for (var r in this.type = "global", this.at = nM, this.isProcessed = !1, this.key = e, this.options = n, this.rules = new ne(tv({}, n, {
                                parent: this
                            })), t) this.rules.add(r, t[r]);
                        this.rules.process()
                    }
                    var t = e.prototype;
                    return t.getRule = function(e) {
                        return this.rules.get(e)
                    }, t.addRule = function(e, t, n) {
                        var r = this.rules.add(e, t, n);
                        return r && this.options.jss.plugins.onProcessRule(r), r
                    }, t.replaceRule = function(e, t, n) {
                        var r = this.rules.replace(e, t, n);
                        return r && this.options.jss.plugins.onProcessRule(r), r
                    }, t.indexOf = function(e) {
                        return this.rules.indexOf(e)
                    }, t.toString = function(e) {
                        return this.rules.toString(e)
                    }, e
                }(),
                nD = function() {
                    function e(e, t, n) {
                        this.type = "global", this.at = nM, this.isProcessed = !1, this.key = e, this.options = n;
                        var r = e.substr(nj.length);
                        this.rule = n.jss.createRule(r, t, tv({}, n, {
                            parent: this
                        }))
                    }
                    return e.prototype.toString = function(e) {
                        return this.rule ? this.rule.toString(e) : ""
                    }, e
                }(),
                nL = /\s*,\s*/g;

            function nF(e, t) {
                for (var n = e.split(nL), r = "", o = 0; o < n.length; o++) r += t + " " + n[o].trim(), n[o + 1] && (r += ", ");
                return r
            }
            var nH = /\s*,\s*/g,
                nU = /&/g,
                nV = /\$([\w-]+)/g,
                nW = /[A-Z]/g,
                nG = /^ms-/,
                nz = {};

            function nK(e) {
                return "-" + e.toLowerCase()
            }
            var nq = function(e) {
                if (nz.hasOwnProperty(e)) return nz[e];
                var t = e.replace(nW, nK);
                return nz[e] = nG.test(t) ? "-" + t : t
            };

            function n$(e) {
                var t = {};
                for (var n in e) t[0 === n.indexOf("--") ? n : nq(n)] = e[n];
                return e.fallbacks && (Array.isArray(e.fallbacks) ? t.fallbacks = e.fallbacks.map(n$) : t.fallbacks = n$(e.fallbacks)), t
            }
            var nX = nE && CSS ? CSS.px : "px",
                nZ = nE && CSS ? CSS.ms : "ms",
                nY = nE && CSS ? CSS.percent : "%";

            function nJ(e) {
                var t = /(-[a-z])/g,
                    n = function(e) {
                        return e[1].toUpperCase()
                    },
                    r = {};
                for (var o in e) r[o] = e[o], r[o.replace(t, n)] = e[o];
                return r
            }
            var nQ = nJ({
                "animation-delay": nZ,
                "animation-duration": nZ,
                "background-position": nX,
                "background-position-x": nX,
                "background-position-y": nX,
                "background-size": nX,
                border: nX,
                "border-bottom": nX,
                "border-bottom-left-radius": nX,
                "border-bottom-right-radius": nX,
                "border-bottom-width": nX,
                "border-left": nX,
                "border-left-width": nX,
                "border-radius": nX,
                "border-right": nX,
                "border-right-width": nX,
                "border-top": nX,
                "border-top-left-radius": nX,
                "border-top-right-radius": nX,
                "border-top-width": nX,
                "border-width": nX,
                "border-block": nX,
                "border-block-end": nX,
                "border-block-end-width": nX,
                "border-block-start": nX,
                "border-block-start-width": nX,
                "border-block-width": nX,
                "border-inline": nX,
                "border-inline-end": nX,
                "border-inline-end-width": nX,
                "border-inline-start": nX,
                "border-inline-start-width": nX,
                "border-inline-width": nX,
                "border-start-start-radius": nX,
                "border-start-end-radius": nX,
                "border-end-start-radius": nX,
                "border-end-end-radius": nX,
                margin: nX,
                "margin-bottom": nX,
                "margin-left": nX,
                "margin-right": nX,
                "margin-top": nX,
                "margin-block": nX,
                "margin-block-end": nX,
                "margin-block-start": nX,
                "margin-inline": nX,
                "margin-inline-end": nX,
                "margin-inline-start": nX,
                padding: nX,
                "padding-bottom": nX,
                "padding-left": nX,
                "padding-right": nX,
                "padding-top": nX,
                "padding-block": nX,
                "padding-block-end": nX,
                "padding-block-start": nX,
                "padding-inline": nX,
                "padding-inline-end": nX,
                "padding-inline-start": nX,
                "mask-position-x": nX,
                "mask-position-y": nX,
                "mask-size": nX,
                height: nX,
                width: nX,
                "min-height": nX,
                "max-height": nX,
                "min-width": nX,
                "max-width": nX,
                bottom: nX,
                left: nX,
                top: nX,
                right: nX,
                inset: nX,
                "inset-block": nX,
                "inset-block-end": nX,
                "inset-block-start": nX,
                "inset-inline": nX,
                "inset-inline-end": nX,
                "inset-inline-start": nX,
                "box-shadow": nX,
                "text-shadow": nX,
                "column-gap": nX,
                "column-rule": nX,
                "column-rule-width": nX,
                "column-width": nX,
                "font-size": nX,
                "font-size-delta": nX,
                "letter-spacing": nX,
                "text-decoration-thickness": nX,
                "text-indent": nX,
                "text-stroke": nX,
                "text-stroke-width": nX,
                "word-spacing": nX,
                motion: nX,
                "motion-offset": nX,
                outline: nX,
                "outline-offset": nX,
                "outline-width": nX,
                perspective: nX,
                "perspective-origin-x": nY,
                "perspective-origin-y": nY,
                "transform-origin": nY,
                "transform-origin-x": nY,
                "transform-origin-y": nY,
                "transform-origin-z": nY,
                "transition-delay": nZ,
                "transition-duration": nZ,
                "vertical-align": nX,
                "flex-basis": nX,
                "shape-margin": nX,
                size: nX,
                gap: nX,
                grid: nX,
                "grid-gap": nX,
                "row-gap": nX,
                "grid-row-gap": nX,
                "grid-column-gap": nX,
                "grid-template-rows": nX,
                "grid-template-columns": nX,
                "grid-auto-rows": nX,
                "grid-auto-columns": nX,
                "box-shadow-x": nX,
                "box-shadow-y": nX,
                "box-shadow-blur": nX,
                "box-shadow-spread": nX,
                "font-line-height": nX,
                "text-shadow-x": nX,
                "text-shadow-y": nX,
                "text-shadow-blur": nX
            });

            function n0(e, t, n) {
                if (null == t) return t;
                if (Array.isArray(t))
                    for (var r = 0; r < t.length; r++) t[r] = n0(e, t[r], n);
                else if ((void 0 === t ? "undefined" : (0, $._)(t)) === "object")
                    if ("fallbacks" === e)
                        for (var o in t) t[o] = n0(o, t[o], n);
                    else
                        for (var i in t) t[i] = n0(e + "-" + i, t[i], n);
                else if ("number" == typeof t && !1 === isNaN(t)) {
                    var a = n[e] || nQ[e];
                    return a && (0 !== t || a !== nX) ? "function" == typeof a ? a(t).toString() : "" + t + a : t.toString()
                }
                return t
            }

            function n1(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function n2(e, t) {
                if (e) {
                    if ("string" == typeof e) return n1(e, t);
                    var n = ({}).toString.call(e).slice(8, -1);
                    return "Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n ? Array.from(e) : "Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n) ? n1(e, t) : void 0
                }
            }
            var n5 = "",
                n3 = "",
                n6 = "",
                n8 = "",
                n4 = tP && "ontouchstart" in document.documentElement;
            if (tP) {
                var n7 = {
                        Moz: "-moz-",
                        ms: "-ms-",
                        O: "-o-",
                        Webkit: "-webkit-"
                    },
                    n9 = document.createElement("p").style;
                for (var re in n7)
                    if (re + "Transform" in n9) {
                        n5 = re, n3 = n7[re];
                        break
                    }
                "Webkit" === n5 && "msHyphens" in n9 && (n5 = "ms", n3 = n7.ms, n8 = "edge"), "Webkit" === n5 && "-apple-trailing-word" in n9 && (n6 = "apple")
            }
            var rt = n5,
                rn = n3,
                rr = n6,
                ro = n8,
                ri = /[-\s]+(.)?/g;

            function ra(e, t) {
                return t ? t.toUpperCase() : ""
            }

            function rs(e) {
                return e.replace(ri, ra)
            }

            function rl(e) {
                return rs("-" + e)
            }
            var rc = {
                    "flex-grow": "flex-positive",
                    "flex-shrink": "flex-negative",
                    "flex-basis": "flex-preferred-size",
                    "justify-content": "flex-pack",
                    order: "flex-order",
                    "align-items": "flex-align",
                    "align-content": "flex-line-pack"
                },
                ru = {
                    flex: "box-flex",
                    "flex-grow": "box-flex",
                    "flex-direction": ["box-orient", "box-direction"],
                    order: "box-ordinal-group",
                    "align-items": "box-align",
                    "flex-flow": ["box-orient", "box-direction"],
                    "justify-content": "box-pack"
                },
                rf = Object.keys(ru),
                rd = function(e) {
                    return rn + e
                },
                rp = [{
                    noPrefill: ["appearance"],
                    supportedProperty: function(e) {
                        return "appearance" === e && ("ms" === rt ? "-webkit-" + e : rn + e)
                    }
                }, {
                    noPrefill: ["color-adjust"],
                    supportedProperty: function(e) {
                        return "color-adjust" === e && ("Webkit" === rt ? rn + "print-" + e : e)
                    }
                }, {
                    noPrefill: ["mask"],
                    supportedProperty: function(e, t) {
                        if (!/^mask/.test(e)) return !1;
                        if ("Webkit" === rt) {
                            var n = "mask-image";
                            if (rs(n) in t) return e;
                            if (rt + rl(n) in t) return rn + e
                        }
                        return e
                    }
                }, {
                    noPrefill: ["text-orientation"],
                    supportedProperty: function(e) {
                        return "text-orientation" === e && ("apple" !== rr || n4 ? e : rn + e)
                    }
                }, {
                    noPrefill: ["transform"],
                    supportedProperty: function(e, t, n) {
                        return "transform" === e && (n.transform ? e : rn + e)
                    }
                }, {
                    noPrefill: ["transition"],
                    supportedProperty: function(e, t, n) {
                        return "transition" === e && (n.transition ? e : rn + e)
                    }
                }, {
                    noPrefill: ["writing-mode"],
                    supportedProperty: function(e) {
                        return "writing-mode" === e && ("Webkit" === rt || "ms" === rt && "edge" !== ro ? rn + e : e)
                    }
                }, {
                    noPrefill: ["user-select"],
                    supportedProperty: function(e) {
                        return "user-select" === e && ("Moz" === rt || "ms" === rt || "apple" === rr ? rn + e : e)
                    }
                }, {
                    supportedProperty: function(e, t) {
                        return !!/^break-/.test(e) && ("Webkit" === rt ? "WebkitColumn" + rl(e) in t && rn + "column-" + e : "Moz" === rt && "page" + rl(e) in t && "page-" + e)
                    }
                }, {
                    supportedProperty: function(e, t) {
                        if (!/^(border|margin|padding)-inline/.test(e)) return !1;
                        if ("Moz" === rt) return e;
                        var n = e.replace("-inline", "");
                        return rt + rl(n) in t && rn + n
                    }
                }, {
                    supportedProperty: function(e, t) {
                        return rs(e) in t && e
                    }
                }, {
                    supportedProperty: function(e, t) {
                        var n = rl(e);
                        return "-" === e[0] || "-" === e[0] && "-" === e[1] ? e : rt + n in t ? rn + e : "Webkit" !== rt && "Webkit" + n in t && "-webkit-" + e
                    }
                }, {
                    supportedProperty: function(e) {
                        return "scroll-snap" === e.substring(0, 11) && ("ms" === rt ? "" + rn + e : e)
                    }
                }, {
                    supportedProperty: function(e) {
                        return "overscroll-behavior" === e && ("ms" === rt ? rn + "scroll-chaining" : e)
                    }
                }, {
                    supportedProperty: function(e, t) {
                        var n = rc[e];
                        return !!n && rt + rl(n) in t && rn + n
                    }
                }, {
                    supportedProperty: function(e, t, n) {
                        var r = n.multiple;
                        if (rf.indexOf(e) > -1) {
                            var o = ru[e];
                            if (!Array.isArray(o)) return rt + rl(o) in t && rn + o;
                            if (!r) return !1;
                            for (var i = 0; i < o.length; i++)
                                if (!(rt + rl(o[0]) in t)) return !1;
                            return o.map(rd)
                        }
                        return !1
                    }
                }],
                rh = rp.filter(function(e) {
                    return e.supportedProperty
                }).map(function(e) {
                    return e.supportedProperty
                }),
                ry = rp.filter(function(e) {
                    return e.noPrefill
                }).reduce(function(e, t) {
                    var n;
                    return e.push.apply(e, function(e) {
                        if (Array.isArray(e)) return n1(e)
                    }(n = t.noPrefill) || function(e) {
                        if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
                    }(n) || n2(n) || function() {
                        throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                    }()), e
                }, []),
                rm = {};
            if (tP) {
                w = document.createElement("p");
                var rv = window.getComputedStyle(document.documentElement, "");
                for (var rg in rv) isNaN(rg) || (rm[rv[rg]] = rv[rg]);
                ry.forEach(function(e) {
                    return delete rm[e]
                })
            }

            function rb(e, t) {
                if (void 0 === t && (t = {}), !w) return e;
                if (null != rm[e]) return rm[e];
                ("transition" === e || "transform" === e) && (t[e] = e in w.style);
                for (var n = 0; n < rh.length && (rm[e] = rh[n](e, w.style, t), !rm[e]); n++);
                try {
                    w.style[e] = ""
                } catch (e) {
                    return !1
                }
                return rm[e]
            }
            var rx = {},
                rw = {
                    transition: 1,
                    "transition-property": 1,
                    "-webkit-transition": 1,
                    "-webkit-transition-property": 1
                },
                rE = /(^\s*[\w-]+)|, (\s*[\w-]+)(?![^()]*\))/g;

            function rS(e, t, n) {
                if ("var" === t) return "var";
                if ("all" === t) return "all";
                if ("all" === n) return ", all";
                var r = t ? rb(t) : ", " + rb(n);
                return r || t || n
            }

            function rP(e, t) {
                var n = t;
                if (!E || "content" === e) return t;
                if ("string" != typeof n || !isNaN(parseInt(n, 10))) return n;
                var r = e + n;
                if (null != rx[r]) return rx[r];
                try {
                    E.style[e] = n
                } catch (e) {
                    return rx[r] = !1, !1
                }
                if (rw[e]) n = n.replace(rE, rS);
                else if ("" === E.style[e] && ("-ms-flex" === (n = rn + n) && (E.style[e] = "-ms-flexbox"), E.style[e] = n, "" === E.style[e])) return rx[r] = !1, !1;
                return E.style[e] = "", rx[r] = n, rx[r]
            }
            tP && (E = document.createElement("p"));
            var rA = nw({
                    plugins: [{
                        onCreateRule: function(e, t, n) {
                            if ("function" != typeof t) return null;
                            var r = tI(e, {}, n);
                            return r[nI] = t, r
                        },
                        onProcessStyle: function(e, t) {
                            if (nT in t || nI in t) return e;
                            var n = {};
                            for (var r in e) {
                                var o = e[r];
                                "function" == typeof o && (delete e[r], n[r] = o)
                            }
                            return t[nT] = n, e
                        },
                        onUpdate: function(e, t, n, r) {
                            var o = t[nI];
                            o && (t.style = o(e) || {});
                            var i = t[nT];
                            if (i)
                                for (var a in i) t.prop(a, i[a](e), r)
                        }
                    }, {
                        onCreateRule: function(e, t, n) {
                            if (!e) return null;
                            if (e === nM) return new nB(e, t, n);
                            if ("@" === e[0] && e.substr(0, nj.length) === nj) return new nD(e, t, n);
                            var r = n.parent;
                            return r && ("global" === r.type || r.options.parent && "global" === r.options.parent.type) && (n.scoped = !1), n.selector || !1 !== n.scoped || (n.selector = e), null
                        },
                        onProcessRule: function(e, t) {
                            if ("style" === e.type && t) {
                                var n = e.options,
                                    r = e.style,
                                    o = r ? r[nM] : null;
                                if (o) {
                                    for (var i in o) t.addRule(i, o[i], tv({}, n, {
                                        selector: nF(i, e.selector)
                                    }));
                                    delete r[nM]
                                }
                                var a = e.options,
                                    s = e.style;
                                for (var l in s)
                                    if ("@" === l[0] && l.substr(0, nM.length) === nM) {
                                        var c = nF(l.substr(nM.length), e.selector);
                                        t.addRule(c, s[l], tv({}, a, {
                                            selector: c
                                        })), delete s[l]
                                    }
                            }
                        }
                    }, {
                        onProcessStyle: function(e, t, n) {
                            if ("style" !== t.type) return e;
                            var r, o, i = t.options.parent;
                            for (var a in e) {
                                var s = -1 !== a.indexOf("&"),
                                    l = "@" === a[0];
                                if (s || l) {
                                    if (r = function(e, t, n) {
                                            if (n) return tv({}, n, {
                                                index: n.index + 1
                                            });
                                            var r = e.options.nestingLevel;
                                            r = void 0 === r ? 1 : r + 1;
                                            var o = tv({}, e.options, {
                                                nestingLevel: r,
                                                index: t.indexOf(e) + 1
                                            });
                                            return delete o.name, o
                                        }(t, i, r), s) {
                                        var c = function(e, t) {
                                            for (var n = t.split(nH), r = e.split(nH), o = "", i = 0; i < n.length; i++)
                                                for (var a = n[i], s = 0; s < r.length; s++) {
                                                    var l = r[s];
                                                    o && (o += ", "), o += -1 !== l.indexOf("&") ? l.replace(nU, a) : a + " " + l
                                                }
                                            return o
                                        }(a, t.selector);
                                        o || (o = function(e, t) {
                                            return function(n, r) {
                                                var o = e.getRule(r) || t && t.getRule(r);
                                                return o ? o.selector : r
                                            }
                                        }(i, n)), c = c.replace(nV, o);
                                        var u = t.key + "-" + a;
                                        "replaceRule" in i ? i.replaceRule(u, e[a], tv({}, r, {
                                            selector: c
                                        })) : i.addRule(u, e[a], tv({}, r, {
                                            selector: c
                                        }))
                                    } else l && i.addRule(a, {}, r).addRule(t.key, e[a], {
                                        selector: t.selector
                                    });
                                    delete e[a]
                                }
                            }
                            return e
                        }
                    }, {
                        onProcessStyle: function(e) {
                            if (Array.isArray(e)) {
                                for (var t = 0; t < e.length; t++) e[t] = n$(e[t]);
                                return e
                            }
                            return n$(e)
                        },
                        onChangeValue: function(e, t, n) {
                            if (0 === t.indexOf("--")) return e;
                            var r = nq(t);
                            return t === r ? e : (n.prop(r, e), null)
                        }
                    }, (void 0 === e && (e = {}), t = nJ(e), {
                        onProcessStyle: function(e, n) {
                            if ("style" !== n.type) return e;
                            for (var r in e) e[r] = n0(r, e[r], t);
                            return e
                        },
                        onChangeValue: function(e, n) {
                            return n0(n, e, t)
                        }
                    }), "u" < typeof window ? null : {
                        onProcessRule: function(e) {
                            if ("keyframes" === e.type) {
                                var t;
                                e.at = "-" === (t = e.at)[1] || "ms" === rt ? t : "@" + rn + "keyframes" + t.substr(10)
                            }
                        },
                        onProcessStyle: function(e, t) {
                            return "style" !== t.type ? e : function e(t) {
                                for (var n in t) {
                                    var r = t[n];
                                    if ("fallbacks" === n && Array.isArray(r)) {
                                        t[n] = r.map(e);
                                        continue
                                    }
                                    var o = !1,
                                        i = rb(n);
                                    i && i !== n && (o = !0);
                                    var a = !1,
                                        s = rP(i, tj(r));
                                    s && s !== r && (a = !0), (o || a) && (o && delete t[n], t[i || n] = s || r)
                                }
                                return t
                            }(e)
                        },
                        onChangeValue: function(e, t) {
                            return rP(t, tj(e)) || e
                        }
                    }, (r = function(e, t) {
                        return e.length === t.length ? e > t ? 1 : -1 : e.length - t.length
                    }, {
                        onProcessStyle: function(e, t) {
                            if ("style" !== t.type) return e;
                            for (var n = {}, o = Object.keys(e).sort(r), i = 0; i < o.length; i++) n[o[i]] = e[o[i]];
                            return n
                        }
                    })]
                }),
                rC = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        t = e.disableGlobal,
                        n = void 0 !== t && t,
                        r = e.productionPrefix,
                        o = void 0 === r ? "jss" : r,
                        i = e.seed,
                        a = void 0 === i ? "" : i,
                        s = "" === a ? "" : "".concat(a, "-"),
                        l = 0,
                        c = function() {
                            return l += 1
                        };
                    return function(e, t) {
                        var r = t.options.name;
                        if (r && 0 === r.indexOf("Mui") && !t.options.link && !n) {
                            if (-1 !== nR.indexOf(e.key)) return "Mui-".concat(e.key);
                            var i = "".concat(s).concat(r, "-").concat(e.key);
                            return t.options.theme[nN] && "" === a ? "".concat(i, "-").concat(c()) : i
                        }
                        return "".concat(s).concat(o).concat(c())
                    }
                }(),
                rk = new Map,
                rO = _().createContext({
                    disableGeneration: !1,
                    generateClassName: rC,
                    jss: rA,
                    sheetsCache: null,
                    sheetsManager: rk,
                    sheetsRegistry: null
                }),
                rN = -1e9;

            function rR(e) {
                return e && "object" === tA(e) && e.constructor === Object
            }

            function r_(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {
                        clone: !0
                    },
                    r = n.clone ? tv({}, e) : e;
                return rR(e) && rR(t) && Object.keys(t).forEach(function(o) {
                    "__proto__" !== o && (rR(t[o]) && o in e ? r[o] = r_(e[o], t[o], n) : r[o] = t[o])
                }), r
            }
            var rT = {},
                rI = ["xs", "sm", "md", "lg", "xl"];

            function rM(e, t, n) {
                return (t = tC(t)) in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function rj(e) {
                for (var t = "https://mui.com/production-error/?code=" + e, n = 1; n < arguments.length; n += 1) t += "&args[]=" + encodeURIComponent(arguments[n]);
                return "Minified Material-UI error #" + e + "; visit " + t + " for the full message."
            }
            var rB = {
                    black: "#000",
                    white: "#fff"
                },
                rD = {
                    50: "#fafafa",
                    100: "#f5f5f5",
                    200: "#eeeeee",
                    300: "#e0e0e0",
                    400: "#bdbdbd",
                    500: "#9e9e9e",
                    600: "#757575",
                    700: "#616161",
                    800: "#424242",
                    900: "#212121",
                    A100: "#d5d5d5",
                    A200: "#aaaaaa",
                    A400: "#303030",
                    A700: "#616161"
                },
                rL = {
                    50: "#e8eaf6",
                    100: "#c5cae9",
                    200: "#9fa8da",
                    300: "#7986cb",
                    400: "#5c6bc0",
                    500: "#3f51b5",
                    600: "#3949ab",
                    700: "#303f9f",
                    800: "#283593",
                    900: "#1a237e",
                    A100: "#8c9eff",
                    A200: "#536dfe",
                    A400: "#3d5afe",
                    A700: "#304ffe"
                },
                rF = {
                    50: "#fce4ec",
                    100: "#f8bbd0",
                    200: "#f48fb1",
                    300: "#f06292",
                    400: "#ec407a",
                    500: "#e91e63",
                    600: "#d81b60",
                    700: "#c2185b",
                    800: "#ad1457",
                    900: "#880e4f",
                    A100: "#ff80ab",
                    A200: "#ff4081",
                    A400: "#f50057",
                    A700: "#c51162"
                },
                rH = {
                    50: "#ffebee",
                    100: "#ffcdd2",
                    200: "#ef9a9a",
                    300: "#e57373",
                    400: "#ef5350",
                    500: "#f44336",
                    600: "#e53935",
                    700: "#d32f2f",
                    800: "#c62828",
                    900: "#b71c1c",
                    A100: "#ff8a80",
                    A200: "#ff5252",
                    A400: "#ff1744",
                    A700: "#d50000"
                },
                rU = {
                    50: "#fff3e0",
                    100: "#ffe0b2",
                    200: "#ffcc80",
                    300: "#ffb74d",
                    400: "#ffa726",
                    500: "#ff9800",
                    600: "#fb8c00",
                    700: "#f57c00",
                    800: "#ef6c00",
                    900: "#e65100",
                    A100: "#ffd180",
                    A200: "#ffab40",
                    A400: "#ff9100",
                    A700: "#ff6d00"
                },
                rV = {
                    50: "#e3f2fd",
                    100: "#bbdefb",
                    200: "#90caf9",
                    300: "#64b5f6",
                    400: "#42a5f5",
                    500: "#2196f3",
                    600: "#1e88e5",
                    700: "#1976d2",
                    800: "#1565c0",
                    900: "#0d47a1",
                    A100: "#82b1ff",
                    A200: "#448aff",
                    A400: "#2979ff",
                    A700: "#2962ff"
                },
                rW = {
                    50: "#e8f5e9",
                    100: "#c8e6c9",
                    200: "#a5d6a7",
                    300: "#81c784",
                    400: "#66bb6a",
                    500: "#4caf50",
                    600: "#43a047",
                    700: "#388e3c",
                    800: "#2e7d32",
                    900: "#1b5e20",
                    A100: "#b9f6ca",
                    A200: "#69f0ae",
                    A400: "#00e676",
                    A700: "#00c853"
                };

            function rG(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0,
                    n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 1;
                return Math.min(Math.max(t, e), n)
            }

            function rz(e) {
                if (e.type) return e;
                if ("#" === e.charAt(0)) {
                    var t, n, r;
                    return rz((t = (t = e).substr(1), n = RegExp(".{1,".concat(t.length >= 6 ? 2 : 1, "}"), "g"), (r = t.match(n)) && 1 === r[0].length && (r = r.map(function(e) {
                        return e + e
                    })), r ? "rgb".concat(4 === r.length ? "a" : "", "(").concat(r.map(function(e, t) {
                        return t < 3 ? parseInt(e, 16) : Math.round(parseInt(e, 16) / 255 * 1e3) / 1e3
                    }).join(", "), ")") : ""))
                }
                var o = e.indexOf("("),
                    i = e.substring(0, o);
                if (-1 === ["rgb", "rgba", "hsl", "hsla"].indexOf(i)) throw Error(rj(3, e));
                var a = e.substring(o + 1, e.length - 1).split(",");
                return {
                    type: i,
                    values: a = a.map(function(e) {
                        return parseFloat(e)
                    })
                }
            }

            function rK(e) {
                var t = e.type,
                    n = e.values;
                return -1 !== t.indexOf("rgb") ? n = n.map(function(e, t) {
                    return t < 3 ? parseInt(e, 10) : e
                }) : -1 !== t.indexOf("hsl") && (n[1] = "".concat(n[1], "%"), n[2] = "".concat(n[2], "%")), "".concat(t, "(").concat(n.join(", "), ")")
            }

            function rq(e) {
                var t, n, r, o, i, a, s, l, c = "hsl" === (e = rz(e)).type ? rz((r = (n = (t = rz(t = e)).values)[0], i = n[1] / 100 * Math.min(o = n[2] / 100, 1 - o), s = "rgb", l = [Math.round(255 * (a = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : (e + r / 30) % 12;
                    return o - i * Math.max(Math.min(t - 3, 9 - t, 1), -1)
                })(0)), Math.round(255 * a(8)), Math.round(255 * a(4))], "hsla" === t.type && (s += "a", l.push(n[3])), rK({
                    type: s,
                    values: l
                }))).values : e.values;
                return Number((.2126 * (c = c.map(function(e) {
                    return (e /= 255) <= .03928 ? e / 12.92 : Math.pow((e + .055) / 1.055, 2.4)
                }))[0] + .7152 * c[1] + .0722 * c[2]).toFixed(3))
            }
            var r$ = {
                    text: {
                        primary: "rgba(0, 0, 0, 0.87)",
                        secondary: "rgba(0, 0, 0, 0.54)",
                        disabled: "rgba(0, 0, 0, 0.38)",
                        hint: "rgba(0, 0, 0, 0.38)"
                    },
                    divider: "rgba(0, 0, 0, 0.12)",
                    background: {
                        paper: rB.white,
                        default: rD["50"]
                    },
                    action: {
                        active: "rgba(0, 0, 0, 0.54)",
                        hover: "rgba(0, 0, 0, 0.04)",
                        hoverOpacity: .04,
                        selected: "rgba(0, 0, 0, 0.08)",
                        selectedOpacity: .08,
                        disabled: "rgba(0, 0, 0, 0.26)",
                        disabledBackground: "rgba(0, 0, 0, 0.12)",
                        disabledOpacity: .38,
                        focus: "rgba(0, 0, 0, 0.12)",
                        focusOpacity: .12,
                        activatedOpacity: .12
                    }
                },
                rX = {
                    text: {
                        primary: rB.white,
                        secondary: "rgba(255, 255, 255, 0.7)",
                        disabled: "rgba(255, 255, 255, 0.5)",
                        hint: "rgba(255, 255, 255, 0.5)",
                        icon: "rgba(255, 255, 255, 0.5)"
                    },
                    divider: "rgba(255, 255, 255, 0.12)",
                    background: {
                        paper: rD["800"],
                        default: "#303030"
                    },
                    action: {
                        active: rB.white,
                        hover: "rgba(255, 255, 255, 0.08)",
                        hoverOpacity: .08,
                        selected: "rgba(255, 255, 255, 0.16)",
                        selectedOpacity: .16,
                        disabled: "rgba(255, 255, 255, 0.3)",
                        disabledBackground: "rgba(255, 255, 255, 0.12)",
                        disabledOpacity: .38,
                        focus: "rgba(255, 255, 255, 0.12)",
                        focusOpacity: .12,
                        activatedOpacity: .24
                    }
                };

            function rZ(e, t, n, r) {
                var o = r.light || r,
                    i = r.dark || 1.5 * r;
                e[t] || (e.hasOwnProperty(n) ? e[t] = e[n] : "light" === t ? e.light = function(e, t) {
                    if (e = rz(e), t = rG(t), -1 !== e.type.indexOf("hsl")) e.values[2] += (100 - e.values[2]) * t;
                    else if (-1 !== e.type.indexOf("rgb"))
                        for (var n = 0; n < 3; n += 1) e.values[n] += (255 - e.values[n]) * t;
                    return rK(e)
                }(e.main, o) : "dark" === t && (e.dark = function(e, t) {
                    if (e = rz(e), t = rG(t), -1 !== e.type.indexOf("hsl")) e.values[2] *= 1 - t;
                    else if (-1 !== e.type.indexOf("rgb"))
                        for (var n = 0; n < 3; n += 1) e.values[n] *= 1 - t;
                    return rK(e)
                }(e.main, i)))
            }

            function rY(e) {
                return Math.round(1e5 * e) / 1e5
            }

            function rJ(e) {
                return rY(e)
            }
            var rQ = {
                    textTransform: "uppercase"
                },
                r0 = '"Roboto", "Helvetica", "Arial", sans-serif';

            function r1() {
                return ["".concat(arguments.length <= 0 ? void 0 : arguments[0], "px ").concat(arguments.length <= 1 ? void 0 : arguments[1], "px ").concat(arguments.length <= 2 ? void 0 : arguments[2], "px ").concat(arguments.length <= 3 ? void 0 : arguments[3], "px rgba(0,0,0,").concat(.2, ")"), "".concat(arguments.length <= 4 ? void 0 : arguments[4], "px ").concat(arguments.length <= 5 ? void 0 : arguments[5], "px ").concat(arguments.length <= 6 ? void 0 : arguments[6], "px ").concat(arguments.length <= 7 ? void 0 : arguments[7], "px rgba(0,0,0,").concat(.14, ")"), "".concat(arguments.length <= 8 ? void 0 : arguments[8], "px ").concat(arguments.length <= 9 ? void 0 : arguments[9], "px ").concat(arguments.length <= 10 ? void 0 : arguments[10], "px ").concat(arguments.length <= 11 ? void 0 : arguments[11], "px rgba(0,0,0,").concat(.12, ")")].join(",")
            }
            var r2 = ["none", r1(0, 2, 1, -1, 0, 1, 1, 0, 0, 1, 3, 0), r1(0, 3, 1, -2, 0, 2, 2, 0, 0, 1, 5, 0), r1(0, 3, 3, -2, 0, 3, 4, 0, 0, 1, 8, 0), r1(0, 2, 4, -1, 0, 4, 5, 0, 0, 1, 10, 0), r1(0, 3, 5, -1, 0, 5, 8, 0, 0, 1, 14, 0), r1(0, 3, 5, -1, 0, 6, 10, 0, 0, 1, 18, 0), r1(0, 4, 5, -2, 0, 7, 10, 1, 0, 2, 16, 1), r1(0, 5, 5, -3, 0, 8, 10, 1, 0, 3, 14, 2), r1(0, 5, 6, -3, 0, 9, 12, 1, 0, 3, 16, 2), r1(0, 6, 6, -3, 0, 10, 14, 1, 0, 4, 18, 3), r1(0, 6, 7, -4, 0, 11, 15, 1, 0, 4, 20, 3), r1(0, 7, 8, -4, 0, 12, 17, 2, 0, 5, 22, 4), r1(0, 7, 8, -4, 0, 13, 19, 2, 0, 5, 24, 4), r1(0, 7, 9, -4, 0, 14, 21, 2, 0, 5, 26, 4), r1(0, 8, 9, -5, 0, 15, 22, 2, 0, 6, 28, 5), r1(0, 8, 10, -5, 0, 16, 24, 2, 0, 6, 30, 5), r1(0, 8, 11, -5, 0, 17, 26, 2, 0, 6, 32, 5), r1(0, 9, 11, -5, 0, 18, 28, 2, 0, 7, 34, 6), r1(0, 9, 12, -6, 0, 19, 29, 2, 0, 7, 36, 6), r1(0, 10, 13, -6, 0, 20, 31, 3, 0, 8, 38, 7), r1(0, 10, 13, -6, 0, 21, 33, 3, 0, 8, 40, 7), r1(0, 10, 14, -6, 0, 22, 35, 3, 0, 8, 42, 7), r1(0, 11, 14, -7, 0, 23, 36, 3, 0, 9, 44, 8), r1(0, 11, 15, -7, 0, 24, 38, 3, 0, 9, 46, 8)],
                r5 = {
                    borderRadius: 4
                },
                r3 = {
                    xs: 0,
                    sm: 600,
                    md: 960,
                    lg: 1280,
                    xl: 1920
                },
                r6 = {
                    keys: ["xs", "sm", "md", "lg", "xl"],
                    up: function(e) {
                        return "@media (min-width:".concat(r3[e], "px)")
                    }
                },
                r8 = function(e, t) {
                    return t ? r_(e, t, {
                        clone: !1
                    }) : e
                },
                r4 = {
                    m: "margin",
                    p: "padding"
                },
                r7 = {
                    t: "Top",
                    r: "Right",
                    b: "Bottom",
                    l: "Left",
                    x: ["Left", "Right"],
                    y: ["Top", "Bottom"]
                },
                r9 = {
                    marginX: "mx",
                    marginY: "my",
                    paddingX: "px",
                    paddingY: "py"
                },
                oe = (s = function(e) {
                    if (e.length > 2)
                        if (!r9[e]) return [e];
                        else e = r9[e];
                    var t, n = function(e) {
                            if (Array.isArray(e)) return e
                        }(t = e.split("")) || function(e) {
                            var t = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                            if (null != t) {
                                var n, r, o, i, a = [],
                                    s = !0,
                                    l = !1;
                                try {
                                    o = (t = t.call(e)).next, !1;
                                    for (; !(s = (n = o.call(t)).done) && (a.push(n.value), 2 !== a.length); s = !0);
                                } catch (e) {
                                    l = !0, r = e
                                } finally {
                                    try {
                                        if (!s && null != t.return && (i = t.return(), Object(i) !== i)) return
                                    } finally {
                                        if (l) throw r
                                    }
                                }
                                return a
                            }
                        }(t) || n2(t, 2) || function() {
                            throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                        }(),
                        r = n[0],
                        o = n[1],
                        i = r4[r],
                        a = r7[o] || "";
                    return Array.isArray(a) ? a.map(function(e) {
                        return i + e
                    }) : [i + a]
                }, l = {}, function(e) {
                    return void 0 === l[e] && (l[e] = s(e)), l[e]
                }),
                ot = ["m", "mt", "mr", "mb", "ml", "mx", "my", "p", "pt", "pr", "pb", "pl", "px", "py", "margin", "marginTop", "marginRight", "marginBottom", "marginLeft", "marginX", "marginY", "padding", "paddingTop", "paddingRight", "paddingBottom", "paddingLeft", "paddingX", "paddingY"];

            function on(e) {
                var t = e.spacing || 8;
                return "number" == typeof t ? function(e) {
                    return t * e
                } : Array.isArray(t) ? function(e) {
                    return t[e]
                } : "function" == typeof t ? t : function() {}
            }

            function or(e) {
                var t = on(e.theme);
                return Object.keys(e).map(function(n) {
                    if (-1 === ot.indexOf(n)) return null;
                    var r, o = (r = oe(n), function(e) {
                            return r.reduce(function(n, r) {
                                return n[r] = function(e, t) {
                                    if ("string" == typeof t || null == t) return t;
                                    var n = e(Math.abs(t));
                                    return t >= 0 ? n : "number" == typeof n ? -n : "-".concat(n)
                                }(t, e), n
                            }, {})
                        }),
                        i = e[n];
                    if (Array.isArray(i)) {
                        var a = e.theme.breakpoints || r6;
                        return i.reduce(function(e, t, n) {
                            return e[a.up(a.keys[n])] = o(i[n]), e
                        }, {})
                    }
                    if ("object" === tA(i)) {
                        var s = e.theme.breakpoints || r6;
                        return Object.keys(i).reduce(function(e, t) {
                            return e[s.up(t)] = o(i[t]), e
                        }, {})
                    }
                    return o(i)
                }).reduce(r8, {})
            }
            or.propTypes = {}, or.filterProps = ot;
            var oo = {
                    easeInOut: "cubic-bezier(0.4, 0, 0.2, 1)",
                    easeOut: "cubic-bezier(0.0, 0, 0.2, 1)",
                    easeIn: "cubic-bezier(0.4, 0, 1, 1)",
                    sharp: "cubic-bezier(0.4, 0, 0.6, 1)"
                },
                oi = {
                    shortest: 150,
                    shorter: 200,
                    short: 250,
                    standard: 300,
                    complex: 375,
                    enteringScreen: 225,
                    leavingScreen: 195
                };

            function oa(e) {
                return "".concat(Math.round(e), "ms")
            }
            var os = {
                    easing: oo,
                    duration: oi,
                    create: function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : ["all"],
                            t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                            n = t.duration,
                            r = void 0 === n ? oi.standard : n,
                            o = t.easing,
                            i = void 0 === o ? oo.easeInOut : o,
                            a = t.delay,
                            s = void 0 === a ? 0 : a;
                        return tb(t, ["duration", "easing", "delay"]), (Array.isArray(e) ? e : [e]).map(function(e) {
                            return "".concat(e, " ").concat("string" == typeof r ? r : oa(r), " ").concat(i, " ").concat("string" == typeof s ? s : oa(s))
                        }).join(",")
                    },
                    getAutoHeightDuration: function(e) {
                        if (!e) return 0;
                        var t = e / 36;
                        return Math.round((4 + 15 * Math.pow(t, .25) + t / 5) * 10)
                    }
                },
                ol = {
                    mobileStepper: 1e3,
                    speedDial: 1050,
                    appBar: 1100,
                    drawer: 1200,
                    modal: 1300,
                    snackbar: 1400,
                    tooltip: 1500
                },
                oc = function() {
                    for (var e, t, n, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {}, A = P.breakpoints, C = P.mixins, k = P.palette, O = P.spacing, N = P.typography, R = tb(P, ["breakpoints", "mixins", "palette", "spacing", "typography"]), _ = function(e) {
                            var t = e.primary,
                                n = void 0 === t ? {
                                    light: rL["300"],
                                    main: rL["500"],
                                    dark: rL["700"]
                                } : t,
                                r = e.secondary,
                                o = void 0 === r ? {
                                    light: rF.A200,
                                    main: rF.A400,
                                    dark: rF.A700
                                } : r,
                                i = e.error,
                                a = void 0 === i ? {
                                    light: rH["300"],
                                    main: rH["500"],
                                    dark: rH["700"]
                                } : i,
                                s = e.warning,
                                l = void 0 === s ? {
                                    light: rU["300"],
                                    main: rU["500"],
                                    dark: rU["700"]
                                } : s,
                                c = e.info,
                                u = void 0 === c ? {
                                    light: rV["300"],
                                    main: rV["500"],
                                    dark: rV["700"]
                                } : c,
                                f = e.success,
                                d = void 0 === f ? {
                                    light: rW["300"],
                                    main: rW["500"],
                                    dark: rW["700"]
                                } : f,
                                p = e.type,
                                h = void 0 === p ? "light" : p,
                                y = e.contrastThreshold,
                                m = void 0 === y ? 3 : y,
                                v = e.tonalOffset,
                                g = void 0 === v ? .2 : v,
                                b = tb(e, ["primary", "secondary", "error", "warning", "info", "success", "type", "contrastThreshold", "tonalOffset"]);

                            function x(e) {
                                var t, n, r;
                                return (t = rX.text.primary, (Math.max(n = rq(e), r = rq(t)) + .05) / (Math.min(n, r) + .05) >= m) ? rX.text.primary : r$.text.primary
                            }
                            var w = function(e) {
                                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 500,
                                    n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 300,
                                    r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : 700;
                                if (!(e = tv({}, e)).main && e[t] && (e.main = e[t]), !e.main) throw Error(rj(4, t));
                                if ("string" != typeof e.main) throw Error(rj(5, JSON.stringify(e.main)));
                                return rZ(e, "light", n, g), rZ(e, "dark", r, g), e.contrastText || (e.contrastText = x(e.main)), e
                            };
                            return r_(tv({
                                common: rB,
                                type: h,
                                primary: w(n),
                                secondary: w(o, "A400", "A200", "A700"),
                                error: w(a),
                                warning: w(l),
                                info: w(u),
                                success: w(d),
                                grey: rD,
                                contrastThreshold: m,
                                getContrastText: x,
                                augmentColor: w,
                                tonalOffset: g
                            }, {
                                dark: rX,
                                light: r$
                            } [h]), b)
                        }(void 0 === k ? {} : k), T = function(e) {
                            var t = e.values,
                                n = void 0 === t ? {
                                    xs: 0,
                                    sm: 600,
                                    md: 960,
                                    lg: 1280,
                                    xl: 1920
                                } : t,
                                r = e.unit,
                                o = void 0 === r ? "px" : r,
                                i = e.step,
                                a = void 0 === i ? 5 : i,
                                s = tb(e, ["values", "unit", "step"]);

                            function l(e) {
                                var t = "number" == typeof n[e] ? n[e] : e;
                                return "@media (min-width:".concat(t).concat(o, ")")
                            }

                            function c(e, t) {
                                var r = rI.indexOf(t);
                                return r === rI.length - 1 ? l(e) : "@media (min-width:".concat("number" == typeof n[e] ? n[e] : e).concat(o, ") and ") + "(max-width:".concat((-1 !== r && "number" == typeof n[rI[r + 1]] ? n[rI[r + 1]] : t) - a / 100).concat(o, ")")
                            }
                            return tv({
                                keys: rI,
                                values: n,
                                up: l,
                                down: function(e) {
                                    var t = rI.indexOf(e) + 1,
                                        r = n[rI[t]];
                                    if (t === rI.length) return l("xs");
                                    var i = "number" == typeof r && t > 0 ? r : e;
                                    return "@media (max-width:".concat(i - a / 100).concat(o, ")")
                                },
                                between: c,
                                only: function(e) {
                                    return c(e, e)
                                },
                                width: function(e) {
                                    return n[e]
                                }
                            }, s)
                        }(void 0 === A ? {} : A), I = function() {
                            var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 8;
                            if (e.mui) return e;
                            var t = on({
                                    spacing: e
                                }),
                                n = function() {
                                    for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                                    return 0 === n.length ? t(1) : 1 === n.length ? t(n[0]) : n.map(function(e) {
                                        if ("string" == typeof e) return e;
                                        var n = t(e);
                                        return "number" == typeof n ? "".concat(n, "px") : n
                                    }).join(" ")
                                };
                            return Object.defineProperty(n, "unit", {
                                get: function() {
                                    return e
                                }
                            }), n.mui = !0, n
                        }(O), M = r_({
                            breakpoints: T,
                            direction: "ltr",
                            mixins: (e = void 0 === C ? {} : C, tv({
                                gutters: function() {
                                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                                    return console.warn("Material-UI: theme.mixins.gutters() is deprecated.\nYou can use the source of the mixin directly:\n\n      paddingLeft: theme.spacing(2),\n      paddingRight: theme.spacing(2),\n      [theme.breakpoints.up('sm')]: {\n        paddingLeft: theme.spacing(3),\n        paddingRight: theme.spacing(3),\n      },\n      "), tv({
                                        paddingLeft: I(2),
                                        paddingRight: I(2)
                                    }, e, rM({}, T.up("sm"), tv({
                                        paddingLeft: I(3),
                                        paddingRight: I(3)
                                    }, e[T.up("sm")])))
                                },
                                toolbar: (rM(t = {
                                    minHeight: 56
                                }, "".concat(T.up("xs"), " and (orientation: landscape)"), {
                                    minHeight: 48
                                }), rM(t, T.up("sm"), {
                                    minHeight: 64
                                }), t)
                            }, e)),
                            overrides: {},
                            palette: _,
                            props: {},
                            shadows: r2,
                            typography: (i = void 0 === (o = (r = "function" == typeof(n = void 0 === N ? {} : N) ? n(_) : n).fontFamily) ? r0 : o, s = void 0 === (a = r.fontSize) ? 14 : a, c = void 0 === (l = r.fontWeightLight) ? 300 : l, f = void 0 === (u = r.fontWeightRegular) ? 400 : u, p = void 0 === (d = r.fontWeightMedium) ? 500 : d, h = r.fontWeightBold, m = void 0 === (y = r.htmlFontSize) ? 16 : y, v = r.allVariants, g = r.pxToRem, b = tb(r, ["fontFamily", "fontSize", "fontWeightLight", "fontWeightRegular", "fontWeightMedium", "fontWeightBold", "htmlFontSize", "allVariants", "pxToRem"]), x = s / 14, w = g || function(e) {
                                return "".concat(e / m * x, "rem")
                            }, S = {
                                h1: (E = function(e, t, n, r, o) {
                                    return tv({
                                        fontFamily: i,
                                        fontWeight: e,
                                        fontSize: w(t),
                                        lineHeight: n
                                    }, i === r0 ? {
                                        letterSpacing: "".concat(rY(r / t), "em")
                                    } : {}, o, v)
                                })(c, 96, 1.167, -1.5),
                                h2: E(c, 60, 1.2, -.5),
                                h3: E(f, 48, 1.167, 0),
                                h4: E(f, 34, 1.235, .25),
                                h5: E(f, 24, 1.334, 0),
                                h6: E(p, 20, 1.6, .15),
                                subtitle1: E(f, 16, 1.75, .15),
                                subtitle2: E(p, 14, 1.57, .1),
                                body1: E(f, 16, 1.5, .15),
                                body2: E(f, 14, 1.43, .15),
                                button: E(p, 14, 1.75, .4, rQ),
                                caption: E(f, 12, 1.66, .4),
                                overline: E(f, 12, 2.66, 1, rQ)
                            }, r_(tv({
                                htmlFontSize: m,
                                pxToRem: w,
                                round: rJ,
                                fontFamily: i,
                                fontSize: s,
                                fontWeightLight: c,
                                fontWeightRegular: f,
                                fontWeightMedium: p,
                                fontWeightBold: void 0 === h ? 700 : h
                            }, S), b, {
                                clone: !1
                            })),
                            spacing: I,
                            shape: r5,
                            transitions: os,
                            zIndex: ol
                        }, R), j = arguments.length, B = Array(j > 1 ? j - 1 : 0), D = 1; D < j; D++) B[D - 1] = arguments[D];
                    return B.reduce(function(e, t) {
                        return r_(e, t)
                    }, M)
                }(),
                ou = R.forwardRef(function(e, t) {
                    var n = e.classes,
                        r = e.className,
                        o = e.color,
                        i = void 0 === o ? "primary" : o,
                        a = e.disableShrink,
                        s = e.size,
                        l = void 0 === s ? 40 : s,
                        c = e.style,
                        u = e.thickness,
                        f = void 0 === u ? 3.6 : u,
                        d = e.value,
                        p = void 0 === d ? 0 : d,
                        h = e.variant,
                        y = void 0 === h ? "indeterminate" : h,
                        m = tb(e, ["classes", "className", "color", "disableShrink", "size", "style", "thickness", "value", "variant"]),
                        v = {},
                        g = {},
                        b = {};
                    if ("determinate" === y || "static" === y) {
                        var x = 2 * Math.PI * ((44 - f) / 2);
                        v.strokeDasharray = x.toFixed(3), b["aria-valuenow"] = Math.round(p), v.strokeDashoffset = "".concat(((100 - p) / 100 * x).toFixed(3), "px"), g.transform = "rotate(-90deg)"
                    }
                    return R.createElement("div", tv({
                        className: tx(n.root, r, "inherit" !== i && n["color".concat(function(e) {
                            if ("string" != typeof e) throw Error(rj(7));
                            return e.charAt(0).toUpperCase() + e.slice(1)
                        }(i))], {
                            determinate: n.determinate,
                            indeterminate: n.indeterminate,
                            static: n.static
                        } [y]),
                        style: tv({
                            width: l,
                            height: l
                        }, g, c),
                        ref: t,
                        role: "progressbar"
                    }, b, m), R.createElement("svg", {
                        className: n.svg,
                        viewBox: "".concat(22, " ").concat(22, " ").concat(44, " ").concat(44)
                    }, R.createElement("circle", {
                        className: tx(n.circle, void 0 !== a && a && n.circleDisableShrink, {
                            determinate: n.circleDeterminate,
                            indeterminate: n.circleIndeterminate,
                            static: n.circleStatic
                        } [y]),
                        style: v,
                        cx: 44,
                        cy: 44,
                        r: (44 - f) / 2,
                        fill: "none",
                        strokeWidth: f
                    })))
                }),
                of = (function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    return function(n) {
                        var r = t.defaultTheme,
                            o = t.withTheme,
                            i = void 0 !== o && o,
                            a = t.name,
                            s = tb(t, ["defaultTheme", "withTheme", "name"]),
                            l = function(e) {
                                var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                                    r = n.name,
                                    o = n.classNamePrefix,
                                    i = n.Component,
                                    a = n.defaultTheme,
                                    s = void 0 === a ? rT : a,
                                    l = tb(n, ["name", "classNamePrefix", "Component", "defaultTheme"]),
                                    c = (t = "function" == typeof e, {
                                        create: function(n, r) {
                                            try {
                                                o = t ? e(n) : e
                                            } catch (e) {
                                                throw e
                                            }
                                            if (!r || !n.overrides || !n.overrides[r]) return o;
                                            var o, i = n.overrides[r],
                                                a = tv({}, o);
                                            return Object.keys(i).forEach(function(e) {
                                                a[e] = r_(a[e], i[e])
                                            }), a
                                        },
                                        options: {}
                                    }),
                                    u = r || o || "makeStyles";
                                return c.options = {
                                        index: rN += 1,
                                        name: r,
                                        meta: u,
                                        classNamePrefix: u
                                    },
                                    function() {
                                        var e, t, n, o, a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                                            u = nO() || s,
                                            f = tv({}, _().useContext(rO), l),
                                            d = _().useRef(),
                                            p = _().useRef();
                                        return e = [u, c], n = _().useRef([]), o = _().useMemo(function() {
                                                return {}
                                            }, e), n.current !== o && (n.current = o, t = function() {
                                                var e = {
                                                    name: r,
                                                    state: {},
                                                    stylesCreator: c,
                                                    stylesOptions: f,
                                                    theme: u
                                                };
                                                return ! function(e, t) {
                                                        var n = e.state,
                                                            r = e.theme,
                                                            o = e.stylesOptions,
                                                            i = e.stylesCreator,
                                                            a = e.name;
                                                        if (!o.disableGeneration) {
                                                            var s = nA(o.sheetsManager, i, r);
                                                            s || (s = {
                                                                refs: 0,
                                                                staticSheet: null,
                                                                dynamicStyles: null
                                                            }, nP(o.sheetsManager, i, r, s));
                                                            var l = tv({}, i.options, o, {
                                                                theme: r,
                                                                flip: "boolean" == typeof o.flip ? o.flip : "rtl" === r.direction
                                                            });
                                                            l.generateId = l.serverGenerateClassName || l.generateClassName;
                                                            var c = o.sheetsRegistry;
                                                            if (0 === s.refs) {
                                                                o.sheetsCache && (u = nA(o.sheetsCache, i, r));
                                                                var u, f = i.create(r, a);
                                                                !u && ((u = o.jss.createStyleSheet(f, tv({
                                                                    link: !1
                                                                }, l))).attach(), o.sheetsCache && nP(o.sheetsCache, i, r, u)), c && c.add(u), s.staticSheet = u, s.dynamicStyles = function e(t) {
                                                                    var n = null;
                                                                    for (var r in t) {
                                                                        var o = t[r],
                                                                            i = void 0 === o ? "undefined" : (0, $._)(o);
                                                                        if ("function" === i) n || (n = {}), n[r] = o;
                                                                        else if ("object" === i && null !== o && !Array.isArray(o)) {
                                                                            var a = e(o);
                                                                            a && (n || (n = {}), n[r] = a)
                                                                        }
                                                                    }
                                                                    return n
                                                                }(f)
                                                            }
                                                            if (s.dynamicStyles) {
                                                                var d = o.jss.createStyleSheet(s.dynamicStyles, tv({
                                                                    link: !0
                                                                }, l));
                                                                d.update(t), d.attach(), n.dynamicSheet = d, n.classes = nS({
                                                                    baseClasses: s.staticSheet.classes,
                                                                    newClasses: d.classes
                                                                }), c && c.add(d)
                                                            } else n.classes = s.staticSheet.classes;
                                                            s.refs += 1
                                                        }
                                                    }(e, a), p.current = !1, d.current = e,
                                                    function() {
                                                        ! function(e) {
                                                            var t = e.state,
                                                                n = e.theme,
                                                                r = e.stylesOptions,
                                                                o = e.stylesCreator;
                                                            if (!r.disableGeneration) {
                                                                var i = nA(r.sheetsManager, o, n);
                                                                i.refs -= 1;
                                                                var a = r.sheetsRegistry;
                                                                0 === i.refs && (nC(r.sheetsManager, o, n), r.jss.removeStyleSheet(i.staticSheet), a && a.remove(i.staticSheet)), t.dynamicSheet && (r.jss.removeStyleSheet(t.dynamicSheet), a && a.remove(t.dynamicSheet))
                                                            }
                                                        }(e)
                                                    }
                                            }()), _().useEffect(function() {
                                                return function() {
                                                    t && t()
                                                }
                                            }, [o]), _().useEffect(function() {
                                                var e, t;
                                                p.current && (e = d.current, (t = e.state).dynamicSheet && t.dynamicSheet.update(a)), p.current = !0
                                            }),
                                            function(e, t, n) {
                                                var r = e.state;
                                                if (e.stylesOptions.disableGeneration) return t || {};
                                                r.cacheClasses || (r.cacheClasses = {
                                                    value: null,
                                                    lastProp: null,
                                                    lastJSS: {}
                                                });
                                                var o = !1;
                                                return r.classes !== r.cacheClasses.lastJSS && (r.cacheClasses.lastJSS = r.classes, o = !0), t !== r.cacheClasses.lastProp && (r.cacheClasses.lastProp = t, o = !0), o && (r.cacheClasses.value = nS({
                                                    baseClasses: r.cacheClasses.lastJSS,
                                                    newClasses: t,
                                                    Component: n
                                                })), r.cacheClasses.value
                                            }(d.current, a.classes, i)
                                    }
                            }(e, tv({
                                defaultTheme: r,
                                Component: n,
                                name: a || n.displayName,
                                classNamePrefix: a
                            }, s)),
                            c = _().forwardRef(function(e, t) {
                                e.classes;
                                var o, s = e.innerRef,
                                    c = tb(e, ["classes", "innerRef"]),
                                    u = l(tv({}, n.defaultProps, e)),
                                    f = c;
                                return ("string" == typeof a || i) && (o = nO() || r, a && (f = function(e) {
                                    var t, n = e.theme,
                                        r = e.name,
                                        o = e.props;
                                    if (!n || !n.props || !n.props[r]) return o;
                                    var i = n.props[r];
                                    for (t in i) void 0 === o[t] && (o[t] = i[t]);
                                    return o
                                }({
                                    theme: o,
                                    name: a,
                                    props: c
                                })), i && !f.theme && (f.theme = o)), _().createElement(n, tv({
                                    ref: s || t,
                                    classes: u
                                }, f))
                            });
                        return tE()(c, n), c
                    }
                })(function(e) {
                    return {
                        root: {
                            display: "inline-block"
                        },
                        static: {
                            transition: e.transitions.create("transform")
                        },
                        indeterminate: {
                            animation: "$circular-rotate 1.4s linear infinite"
                        },
                        determinate: {
                            transition: e.transitions.create("transform")
                        },
                        colorPrimary: {
                            color: e.palette.primary.main
                        },
                        colorSecondary: {
                            color: e.palette.secondary.main
                        },
                        svg: {
                            display: "block"
                        },
                        circle: {
                            stroke: "currentColor"
                        },
                        circleStatic: {
                            transition: e.transitions.create("stroke-dashoffset")
                        },
                        circleIndeterminate: {
                            animation: "$circular-dash 1.4s ease-in-out infinite",
                            strokeDasharray: "80px, 200px",
                            strokeDashoffset: "0px"
                        },
                        circleDeterminate: {
                            transition: e.transitions.create("stroke-dashoffset")
                        },
                        "@keyframes circular-rotate": {
                            "0%": {
                                transformOrigin: "50% 50%"
                            },
                            "100%": {
                                transform: "rotate(360deg)"
                            }
                        },
                        "@keyframes circular-dash": {
                            "0%": {
                                strokeDasharray: "1px, 200px",
                                strokeDashoffset: "0px"
                            },
                            "50%": {
                                strokeDasharray: "100px, 200px",
                                strokeDashoffset: "-15px"
                            },
                            "100%": {
                                strokeDasharray: "100px, 200px",
                                strokeDashoffset: "-125px"
                            }
                        },
                        circleDisableShrink: {
                            animation: "none"
                        }
                    }
                }, tv({
                    defaultTheme: oc
                }, {
                    name: "MuiCircularProgress",
                    flip: !1
                }))(ou),
                od = window.ReactStyleGuide,
                op = n(855),
                oh = n.n(op),
                oy = "CLOSE_AGE_ESTIMATION_PROMPT_MODAL",
                om = {
                    isOpen: !0
                },
                ov = (0, R.createContext)({
                    ageEstimationPromptModalState: om,
                    dispatch: function() {}
                }),
                og = function(e, t) {
                    return t.type === oy ? z(F({}, e), {
                        isOpen: !1
                    }) : om
                },
                ob = function(e) {
                    var t = e.children,
                        n = G((0, R.useReducer)(og, om), 2),
                        r = n[0],
                        o = n[1];
                    return (0, N.jsx)(ov.Provider, {
                        value: {
                            ageEstimationPromptModalState: r,
                            dispatch: o
                        },
                        children: t
                    })
                };

            function ox(e, t, n, r, o, i, a) {
                try {
                    var s = e[i](a),
                        l = s.value
                } catch (e) {
                    n(e);
                    return
                }
                s.done ? t(l) : Promise.resolve(l).then(r, o)
            }

            function ow(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, o) {
                        var i = e.apply(t, n);

                        function a(e) {
                            ox(i, r, o, a, s, "next", e)
                        }

                        function s(e) {
                            ox(i, r, o, a, s, "throw", e)
                        }
                        a(void 0)
                    })
                }
            }

            function oE(e, t) {
                var n, r, o, i = {
                        label: 0,
                        sent: function() {
                            if (1 & o[0]) throw o[1];
                            return o[1]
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
                        var c = [s, l];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; a && (a = 0, c[0] && (i = 0)), i;) try {
                            if (n = 1, r && (o = 2 & c[0] ? r.return : c[0] ? r.throw || ((o = r.return) && o.call(r), 0) : r.next) && !(o = o.call(r, c[1])).done) return o;
                            switch (r = 0, o && (c = [2 & c[0], o.value]), c[0]) {
                                case 0:
                                case 1:
                                    o = c;
                                    break;
                                case 4:
                                    return i.label++, {
                                        value: c[1],
                                        done: !1
                                    };
                                case 5:
                                    i.label++, r = c[1], c = [0];
                                    continue;
                                case 7:
                                    c = i.ops.pop(), i.trys.pop();
                                    continue;
                                default:
                                    if (!(o = (o = i.trys).length > 0 && o[o.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        i = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!o || c[1] > o[0] && c[1] < o[3])) {
                                        i.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && i.label < o[1]) {
                                        i.label = o[1], o = c;
                                        break
                                    }
                                    if (o && i.label < o[2]) {
                                        i.label = o[2], i.ops.push(c);
                                        break
                                    }
                                    o[2] && i.ops.pop(), i.trys.pop();
                                    continue
                            }
                            c = t.call(e, i)
                        } catch (e) {
                            c = [6, e], r = 0
                        } finally {
                            n = o = 0
                        }
                        if (5 & c[0]) throw c[1];
                        return {
                            value: c[0] ? c[1] : void 0,
                            done: !0
                        }
                    }
                }
            }
            var oS = window.Roblox["core-scripts"].http.http,
                oP = window.Roblox["core-scripts"].environmentUrls,
                oA = n.n(oP),
                oC = oA().apiGatewayUrl,
                ok = function(e) {
                    e.translate;
                    var t = (0, R.useContext)(ov).dispatch,
                        n = G((0, R.useState)(!0), 2),
                        r = n[0],
                        o = n[1];
                    return (0, R.useEffect)(function() {
                        ow(function() {
                            var e, t, n;
                            return oE(this, function(r) {
                                switch (r.label) {
                                    case 0:
                                        e = {
                                            retryable: !0,
                                            withCredentials: !0,
                                            url: "".concat(oC, "/age-verification-service/v1/persona-id-verification/start-verification")
                                        }, t = {
                                            generateLink: !0,
                                            ageEstimation: !0
                                        }, r.label = 1;
                                    case 1:
                                        return r.trys.push([1, 3, , 4]), [4, (0, oS.post)(e, t)];
                                    case 2:
                                        return [2, r.sent().data];
                                    case 3:
                                        throw n = r.sent(), Error("Error to start ID verification: ".concat(String(null != n ? n : "unknown")));
                                    case 4:
                                        return [2]
                                }
                            })
                        })().then(function(e) {
                            if (null == e ? void 0 : e.sessionIdentifier) var n = new(oh()).Client({
                                inquiryId: e.sessionIdentifier,
                                onReady: function() {
                                    n.open(), o(!1)
                                },
                                onComplete: function(e) {
                                    e.inquiryId, e.status, e.fields, t({
                                        type: oy
                                    })
                                },
                                onCancel: function(e) {
                                    e.inquiryId, e.sessionToken, t({
                                        type: oy
                                    })
                                },
                                onError: function(e) {
                                    console.error(e), t({
                                        type: oy
                                    })
                                }
                            });
                            else o(!1)
                        }).catch(function(e) {
                            console.error("Error starting session: ".concat(e)), o(!1)
                        })
                    }, []), (0, N.jsx)(od.Modal, {
                        className: "age-estimation-upsell-modal",
                        show: r,
                        keyboard: !1,
                        backdrop: "static",
                        size: "lg",
                        "aria-labelledby": "contained-modal-title-vcenter",
                        scrollable: "true",
                        centered: "true",
                        children: (0, N.jsx)(of, {
                            className: "spinner"
                        })
                    })
                },
                oO = function() {
                    var e = (0, B.useTranslation)().translate;
                    return (0, N.jsx)(ob, {
                        children: (0, N.jsx)(ok, {
                            translate: e
                        })
                    })
                },
                oN = window.Roblox["core-scripts"].meta.user,
                oR = "SET_USER_EMAIL_STATES",
                o_ = "SET_MODAL_STATES",
                oT = "SET_PAGENAME_STATE",
                oI = "SET_INPUT_STATE",
                oM = "SET_ERROR_STATE",
                oj = "SET_EMAIL_SENT_STATE",
                oB = "SET_RESEND_EMAIL_STATE",
                oD = "SET_EMAIL_UPDATING_STATE",
                oL = "SET_TRIGGER_ORIGIN",
                oF = "SET_INPUT_CLEAR",
                oH = "SET_EMAIL_ADDED_STATE",
                oU = "Verification",
                oV = "UpdateEmail",
                oW = "logout",
                oG = "homepage",
                oz = "notApprovedPage",
                oK = "Message.InvalidEmailAddress",
                oq = "Action.ResendConfirmationEmail",
                o$ = "Action.ChangeEmail",
                oX = "Description.VerifyEmailBody",
                oZ = "Heading.VerifyEmail",
                oY = "Label.EmailInputPlaceholderOver13",
                oJ = {
                    pageName: "",
                    isModalOpen: !1,
                    isEmailVerified: !1,
                    isEmailSent: !1,
                    isEmailUpdating: !1,
                    isEmailAdded: !1,
                    origin: "",
                    userEmail: "",
                    userEmailInput: "",
                    userEmailInputPlaceholder: oY,
                    errorMsg: "",
                    titleText: oZ,
                    bodyText: oX,
                    primaryButtonText: oq,
                    secondaryButtonText: o$,
                    skipCallback: null,
                    closeCallback: null
                },
                oQ = (0, R.createContext)({
                    emailUpsellState: oJ,
                    dispatch: function() {}
                }),
                o0 = function(e, t) {
                    switch (t.type) {
                        case oF:
                            return z(F({}, e), {
                                userEmailInput: ""
                            });
                        case oL:
                            return z(F({}, e), {
                                origin: t.origin,
                                skipCallback: t.skipCallback,
                                closeCallback: t.closeCallback
                            });
                        case oR:
                            return z(F({}, e), {
                                isEmailVerified: t.isEmailVerified,
                                userEmail: t.userEmail
                            });
                        case oT:
                            return z(F({}, e), {
                                pageName: t.pageName
                            });
                        case oM:
                            return z(F({}, e), {
                                errorMsg: t.errorMsg
                            });
                        case oD:
                            return z(F({}, e), {
                                isEmailUpdating: t.isEmailUpdating
                            });
                        case oj:
                            return z(F({}, e), {
                                isEmailSent: !0
                            });
                        case oH:
                            return z(F({}, e), {
                                isEmailAdded: !0
                            });
                        case oB:
                            return z(F({}, e), {
                                isEmailSent: !1
                            });
                        case oI:
                            if (e.pageName === oV) return z(F({}, e), {
                                userEmailInput: t.value,
                                errorMsg: ""
                            });
                            return e;
                        case o_:
                            if (e.pageName === oV) {
                                var n, r, o = (0, oN.authenticatedUser)(),
                                    i = null != o && !o.isUnder13,
                                    a = "Action.SendConfirmationEmail",
                                    s = "";
                                switch (e.skipCallback && (s = "Action.GenericSkip"), e.origin) {
                                    case oW:
                                        r = "Heading.CompleteSetupOnLogout", n = i ? "Description.AddEmailTextStrongMessaging" : "Description.AddEmailTextStrongMessagingU13", a = "Action.FinishSetup", s = "Action.LogoutWithRisk";
                                        break;
                                    case oG:
                                    case oz:
                                        r = "Heading.PleaseAddEmail", n = i ? "Description.PleaseEnterEmail" : "Description.PleaseEnterParentEmail", a = "Action.Continue";
                                        break;
                                    default:
                                        r = "Heading.AddEmail", n = i ? "Description.AddEmailTextOver13" : "Description.AddEmailTextUnder13"
                                }
                                return z(F({}, e), {
                                    pageName: oV,
                                    titleText: r,
                                    bodyText: n,
                                    primaryButtonText: a,
                                    secondaryButtonText: s,
                                    errorMsg: "",
                                    userEmailInputPlaceholder: i ? oY : "Label.EmailInputPlaceholderUnder13V2"
                                })
                            }
                            return z(F({}, e), {
                                pageName: oU,
                                titleText: oZ,
                                bodyText: oX,
                                primaryButtonText: oq,
                                secondaryButtonText: o$,
                                errorMsg: ""
                            });
                        default:
                            return e
                    }
                },
                o1 = function(e) {
                    var t = e.children,
                        n = G((0, R.useReducer)(o0, oJ), 2),
                        r = n[0],
                        o = n[1];
                    return (0, N.jsx)(oQ.Provider, {
                        value: {
                            emailUpsellState: r,
                            dispatch: o
                        },
                        children: t
                    })
                };

            function o2() {
                return (0, R.useContext)(oQ)
            }
            var o5 = null != (S = null == (P = (0, window.Roblox["core-scripts"].meta.device.getDeviceMeta)()) ? void 0 : P.isAndroidApp) && S,
                o3 = function(e) {
                    var t, n = e.translate,
                        r = e.onHide,
                        o = e.show,
                        i = e.onPrimaryAction,
                        a = e.onSecondaryAction,
                        s = e.onInputChange,
                        l = e.onKeyDown,
                        c = e.onBackAction,
                        u = e.onInputFocus,
                        f = o2().emailUpsellState,
                        d = f.pageName,
                        p = f.titleText,
                        h = f.bodyText,
                        y = f.primaryButtonText,
                        m = f.secondaryButtonText,
                        v = f.userEmailInput,
                        g = f.userEmailInputPlaceholder,
                        b = f.userEmail,
                        x = f.errorMsg,
                        w = f.isEmailSent,
                        E = f.isEmailUpdating,
                        S = null == (t = (0, oN.authenticatedUser)()) ? void 0 : t.isUnder13;
                    return (0, N.jsxs)(od.Modal, {
                        show: o,
                        onHide: r,
                        className: "".concat(o5 ? "verification-android-modal" : "", " verification-modal"),
                        size: "lg",
                        "aria-labelledby": "verification-upsell-modal-title",
                        scrollable: "true",
                        centered: "true",
                        children: [(0, N.jsxs)(od.Modal.Header, {
                            useBaseBootstrapComponent: !0,
                            children: [(0, N.jsx)("div", {
                                className: "verification-upsell-title-container",
                                children: (0, N.jsx)(od.Modal.Title, {
                                    id: "verification-upsell-modal-title",
                                    children: n(p)
                                })
                            }), "UpdatePassword" === d ? (0, N.jsx)("button", {
                                type: "button",
                                className: "close close-button",
                                onClick: c,
                                children: (0, N.jsx)("span", {
                                    className: "icon-back"
                                })
                            }) : (0, N.jsx)("button", {
                                type: "button",
                                className: "close close-button",
                                onClick: r,
                                children: (0, N.jsx)("span", {
                                    className: "icon-close"
                                })
                            })]
                        }), (0, N.jsxs)(od.Modal.Body, {
                            children: [(0, N.jsx)("div", {
                                className: "email-verification-upsell-image"
                            }), (0, N.jsx)("p", {
                                className: "verification-upsell-text-body",
                                children: n(h, {
                                    emailAddress: b
                                })
                            }), d === oV && (0, N.jsx)("input", {
                                type: "email",
                                autoFocus: !0,
                                className: "".concat(x ? "input-field-error" : "", " form-control input-field verification-upsell-modal-input"),
                                placeholder: n(g),
                                autoComplete: "email",
                                value: v,
                                onChange: function(e) {
                                    return s(e.target.value)
                                },
                                onFocus: function() {
                                    return u()
                                },
                                onKeyDown: function(e) {
                                    return l(e.key)
                                }
                            }), x && (0, N.jsx)("p", {
                                className: "text-error modal-error-message sms-code-error",
                                children: n(x)
                            }), d === oV && S && (0, N.jsx)("div", {
                                className: "privacy-policy-button",
                                children: (0, N.jsx)("a", {
                                    href: "https://en.help.roblox.com/hc/articles/115004630823-Roblox-Privacy-and-Cookie-Policy",
                                    target: "_blank",
                                    rel: "noreferrer",
                                    children: n("Action.PrivacyPolicy")
                                })
                            })]
                        }), (0, N.jsx)(od.Modal.Footer, {
                            children: (0, N.jsxs)("div", {
                                className: "verification-upsell-footer-container",
                                children: [d !== oU && (0, N.jsx)(od.Button, {
                                    className: "modal-button verification-upsell-btn",
                                    variant: od.Button.variants.cta,
                                    size: od.Button.sizes.medium,
                                    isDisabled: E,
                                    onClick: i,
                                    children: n(y)
                                }), d === oU && (0, N.jsx)("button", {
                                    type: "button",
                                    className: "".concat(w ? "resend-button-disabled" : "", " resend-verification-email-button"),
                                    disabled: w || "" !== x,
                                    onClick: i,
                                    children: n(y)
                                }), m && (0, N.jsx)("button", {
                                    type: "button",
                                    className: "change-email-button",
                                    onClick: a,
                                    children: n(m)
                                })]
                            })
                        })]
                    })
                },
                o6 = oA().accountSettingsApi,
                o8 = oA().authApi,
                o4 = oA().apiGatewayUrl,
                o7 = oA().accountInformationApi,
                o9 = function() {
                    return {
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(o6, "/v1/email")
                    }
                },
                ie = function(e) {
                    var t, n = null == e || null == (t = e.data) ? void 0 : t.errors;
                    return n && n[0] && n[0].code
                },
                it = window.Roblox["core-lib"].http.index,
                ir = window.Roblox["core-lib"].url.index,
                io = function(e) {
                    return F({
                        includeBodyOnError: !0
                    }, e.withCredentials ? {
                        credentials: "include"
                    } : {})
                },
                ii = function(e) {
                    function t(e, n, r) {
                        var o;
                        return Y(this, t), L(o = X(this, t, ["Request failed with status ".concat(e), r]), "status", void 0), L(o, "data", void 0), o.status = e, o.data = n, o
                    }
                    return ee(t, e), t
                }(er(Error)),
                ia = function(e) {
                    if ((0, Z._)(e, it.HttpError)) {
                        var t = e.response,
                            n = t.status,
                            r = t.body,
                            o = r;
                        if ("string" == typeof r) try {
                            o = JSON.parse(r)
                        } catch (e) {
                            o = r
                        }
                        return new ii(n, o, {
                            cause: e
                        })
                    }
                    return (0, Z._)(e, Error) ? e : Error(String(e), {
                        cause: e
                    })
                },
                is = "true" === n(773).env.NEXT_PUBLIC_IS_NEXTJS ? {
                    get: function(e) {
                        return Promise.resolve().then(function() {
                            return it.getUntyped(ir.Url.parse(e.url).getOrThrow(), io(e)).getOrThrow()
                        }).catch(function(e) {
                            throw ia(e)
                        })
                    },
                    post: function(e, t) {
                        var n = null != t ? t : {};
                        return Promise.resolve().then(function() {
                            return it.postUntyped(ir.Url.parse(e.url).getOrThrow(), n, io(e)).getOrThrow()
                        }).catch(function(e) {
                            throw ia(e)
                        })
                    }
                } : {
                    get: function(e) {
                        return oS.get(e).then(function(e) {
                            return e.data
                        })
                    },
                    post: function(e, t) {
                        return oS.post(e, t).then(function(e) {
                            return e.data
                        })
                    }
                };

            function il() {
                return is.get({
                    url: "".concat(oA().apiGatewayUrl, "/guac-v2/v1/bundles/account-settings-ui"),
                    withCredentials: !0
                }).catch(function() {
                    return {}
                })
            }
            var ic = function(e) {
                    var t = o9();
                    return (0, oS.post)(t, e).then(function() {
                        return !0
                    }, function(e) {
                        return ie(e)
                    })
                },
                iu = function(e) {
                    return ow(function() {
                        var t, n;
                        return oE(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    return [4, il()];
                                case 1:
                                    return t = r.sent(), n = o9(), [2, (0, oS.get)(n).then(function(n) {
                                        var r = n.data;
                                        if (!(null == r ? void 0 : r.emailAddress) || e.requireVerification && !r.verified) {
                                            var o = new CustomEvent("OpenVerificationModal", {
                                                detail: {
                                                    isEmailVerified: r.verified,
                                                    email: null == r ? void 0 : r.emailAddress,
                                                    skipCallback: e.skipCallback,
                                                    origin: e.origin,
                                                    requireVerification: e.requireVerification,
                                                    closeCallback: e.closeCallback,
                                                    settingsUiPolicy: t
                                                }
                                            });
                                            window.dispatchEvent(o)
                                        }
                                        return r
                                    }, function(e) {
                                        return console.log(e), !1
                                    })]
                            }
                        })
                    })()
                },
                id = function(e) {
                    return iu({
                        origin: oG,
                        closeCallback: e
                    })
                },
                ip = function(e) {
                    var t = e.indexOf("@"),
                        n = e.substring(0, 1);
                    return "".concat(n, "*****").concat(e.substring(t))
                },
                ih = "unset",
                iy = "homepage",
                im = function(e) {
                    switch (e) {
                        case oU:
                            return "verifyEmail";
                        case oV:
                            return "addEmail";
                        default:
                            return ""
                    }
                },
                iv = function(e) {
                    switch (e) {
                        case 6:
                            return "Response.TooManyAttemptsTryAgainLater";
                        case 9:
                            return oK;
                        default:
                            return "Response.ErrorTryAgain"
                    }
                },
                ig = window.Roblox["core-scripts"].eventStream,
                ib = function(e, t) {
                    (0, ig.sendEventWithTarget)(e.type, e.context, z(F({}, e.params), {
                        origin: t.origin,
                        section: t.section
                    }))
                },
                ix = function(e, t) {
                    var n = F({}, e);
                    return n.params = z(F({}, n.params), {
                        errorCode: t
                    }), n
                },
                iw = "verificationUpsell",
                iE = {
                    showModal: {
                        name: "showModal",
                        type: ig.eventTypes.modalAction,
                        context: iw,
                        params: {
                            aType: "shown"
                        }
                    },
                    dismissModal: {
                        name: "dismissModal",
                        type: ig.eventTypes.modalAction,
                        context: iw,
                        params: {
                            aType: "dismissed"
                        }
                    },
                    touchEmail: {
                        name: "touchEmail",
                        type: ig.eventTypes.formInteraction,
                        context: iw,
                        params: {
                            aType: "focus",
                            field: "email"
                        }
                    },
                    showError: {
                        name: "showError",
                        type: ig.eventTypes.formInteraction,
                        context: iw,
                        params: {
                            aType: "shown",
                            field: "errorMessage"
                        }
                    },
                    clickContinue: {
                        name: "clickContinue",
                        type: ig.eventTypes.formInteraction,
                        context: iw,
                        params: {
                            btn: "continue"
                        }
                    },
                    clickSendConfirmationEmail: {
                        name: "clickSendConfirmationEmail",
                        type: ig.eventTypes.formInteraction,
                        context: iw,
                        params: {
                            aType: "click",
                            btn: "sendConfirmation"
                        }
                    },
                    clickResendConfirmationEmail: {
                        name: "clickResendConfirmationEmail",
                        type: ig.eventTypes.formInteraction,
                        context: iw,
                        params: {
                            aType: "click",
                            btn: "resendConfirmation"
                        }
                    },
                    clickChangeEmail: {
                        name: "clickChangeEmail",
                        type: ig.eventTypes.formInteraction,
                        context: iw,
                        params: {
                            aType: "click",
                            btn: "changeEmail"
                        }
                    },
                    skipLogoutAnyway: {
                        name: "skipLogoutAnyway",
                        type: ig.eventTypes.formInteraction,
                        context: iw,
                        params: {
                            aType: "click",
                            btn: "skipLogoutAnyway"
                        }
                    },
                    skipPrepurchaseVerification: {
                        name: "skipPrepurchaseVerification",
                        type: ig.eventTypes.formInteraction,
                        context: iw,
                        params: {
                            aType: "click",
                            btn: "skipPrepurchaseVerification"
                        }
                    }
                },
                iS = function(e) {
                    var t = e.translate,
                        n = G((0, R.useState)(!1), 2),
                        r = n[0],
                        o = n[1],
                        i = o2(),
                        a = i.emailUpsellState,
                        s = i.dispatch;

                    function l() {
                        var e, t = im(a.pageName);
                        switch (a.pageName) {
                            case oU:
                                ib(iE.clickResendConfirmationEmail, {
                                    origin: a.origin,
                                    section: t
                                }), (0, oS.post)({
                                    retryable: !0,
                                    withCredentials: !0,
                                    url: "".concat(o6, "/v1/email/verify")
                                }).then(function() {
                                    return !0
                                }, function(e) {
                                    return ie(e)
                                }).then(function(e) {
                                    !0 !== e ? (s({
                                        type: oM,
                                        errorMsg: "Message.ConfirmationEmailNotSent"
                                    }), ib(ix(iE.showError, e), {
                                        origin: a.origin,
                                        section: t
                                    })) : (s({
                                        type: oj
                                    }), setTimeout(function() {
                                        s({
                                            type: oB
                                        })
                                    }, 15e3))
                                });
                                break;
                            case oV:
                                (ib(iE.clickContinue, {
                                    origin: a.origin,
                                    section: t
                                }), e = a.userEmailInput, /\S+@\S+\.\S+/.test(e)) ? (ib(iE.clickSendConfirmationEmail, {
                                    origin: a.origin,
                                    section: t
                                }), s({
                                    type: oD,
                                    isEmailUpdating: !0
                                }), ic({
                                    emailAddress: a.userEmailInput
                                }).then(function(e) {
                                    if (!0 !== e) {
                                        var n = iv(e);
                                        ib(ix(iE.showError, e), {
                                            origin: a.origin,
                                            section: t
                                        }), s({
                                            type: oM,
                                            errorMsg: n
                                        }), s({
                                            type: oD,
                                            isEmailUpdating: !1
                                        })
                                    } else s({
                                        type: oR,
                                        isEmailVerified: !1,
                                        userEmail: ip(a.userEmailInput)
                                    }), s({
                                        type: oF
                                    }), s({
                                        type: oT,
                                        pageName: oU
                                    }), s({
                                        type: o_
                                    }), s({
                                        type: oD,
                                        isEmailUpdating: !1
                                    }), s({
                                        type: oH
                                    })
                                }), s({
                                    type: o_
                                })) : (ib(ix(iE.showError, 9), {
                                    origin: a.origin,
                                    section: t
                                }), s({
                                    type: oM,
                                    errorMsg: oK
                                }))
                        }
                    }
                    return (0, R.useEffect)(function() {
                        a.pageName && ib(iE.showModal, {
                            origin: a.origin,
                            section: im(a.pageName)
                        })
                    }, [a.pageName]), (0, R.useEffect)(function() {
                        window.addEventListener("OpenVerificationModal", function(e) {
                            o(!0), s({
                                type: oL,
                                origin: e.detail.origin,
                                skipCallback: e.detail.skipCallback,
                                closeCallback: e.detail.closeCallback
                            }), s({
                                type: oR,
                                isEmailVerified: e.detail.isEmailVerified,
                                userEmail: e.detail.email
                            }), s({
                                type: oT,
                                pageName: e.detail.requireVerification && e.detail.email ? oU : oV
                            }), s({
                                type: o_
                            })
                        }, !1)
                    }, []), (0, N.jsx)("div", {
                        children: (0, N.jsx)(o3, {
                            show: r,
                            onHide: function() {
                                ib(iE.dismissModal, {
                                    origin: a.origin,
                                    section: im(a.pageName)
                                }), s({
                                    type: oF
                                }), a.closeCallback && a.closeCallback(a.isEmailAdded), o(!1)
                            },
                            onPrimaryAction: function() {
                                return l()
                            },
                            onSecondaryAction: function() {
                                var e = im(a.pageName);
                                switch (a.pageName) {
                                    case oU:
                                        ib(iE.clickChangeEmail, {
                                            origin: a.origin,
                                            section: e
                                        }), s({
                                            type: oT,
                                            pageName: oV
                                        }), s({
                                            type: o_
                                        });
                                        break;
                                    case oV:
                                        a.skipCallback && (ib(a.origin === oW ? iE.skipLogoutAnyway : iE.skipPrepurchaseVerification, {
                                            origin: a.origin,
                                            section: e
                                        }), a.skipCallback()), s({
                                            type: oF
                                        }), o(!1)
                                }
                            },
                            onInputFocus: function() {
                                ib(iE.touchEmail, {
                                    origin: a.origin,
                                    section: im(a.pageName)
                                })
                            },
                            onInputChange: function(e) {
                                s({
                                    type: oI,
                                    value: e
                                })
                            },
                            onKeyDown: function(e) {
                                return "Enter" === e && l()
                            },
                            onBackAction: function() {
                                s({
                                    type: oT,
                                    pageName: oV
                                }), s({
                                    type: o_
                                })
                            },
                            translate: t
                        })
                    })
                },
                iP = function() {
                    var e = (0, B.useTranslation)().translate;
                    return (0, N.jsx)(o1, {
                        children: (0, N.jsx)(iS, {
                            translate: e
                        })
                    })
                },
                iA = "verificationUpsell-container",
                iC = {
                    common: ["Feature.AccountSettings"],
                    feature: "Feature.VerificationUpsell"
                },
                ik = ["Feature.VerificationUpsell", "Feature.AccountSettings", "CommonUI.Controls"],
                iO = "CLOSE_CONTACT_METHOD_PROMPT_MODAL",
                iN = "SET_LOGGING_VALUES",
                iR = {
                    isOpen: !0,
                    origin: "",
                    section: ""
                },
                i_ = (0, R.createContext)({
                    contactMethodPromptModalState: iR,
                    dispatch: function() {}
                }),
                iT = function(e, t) {
                    switch (t.type) {
                        case iO:
                            return z(F({}, e), {
                                isOpen: !1
                            });
                        case iN:
                            return z(F({}, e), {
                                origin: t.origin,
                                section: t.section
                            });
                        default:
                            return iR
                    }
                },
                iI = function(e) {
                    var t = e.children,
                        n = G((0, R.useReducer)(iT, iR), 2),
                        r = n[0],
                        o = n[1];
                    return (0, N.jsx)(i_.Provider, {
                        value: {
                            contactMethodPromptModalState: r,
                            dispatch: o
                        },
                        children: t
                    })
                },
                iM = "Label.PhoneNumber",
                ij = "contactMethodModal",
                iB = {
                    contactMethodPromptShown: {
                        name: "contactMethodPromptShown",
                        type: ig.eventTypes.modalAction,
                        context: ij,
                        params: {
                            aType: "shown"
                        }
                    },
                    contactMethodPromptDismissed: {
                        name: "contactMethodPromptDismissed",
                        type: ig.eventTypes.modalAction,
                        context: ij,
                        params: {
                            aType: "dismissed"
                        }
                    },
                    contactMethodPromptEmailClicked: {
                        name: "contactMethodPromptEmailClicked",
                        type: ig.eventTypes.buttonClick,
                        context: ij,
                        params: {
                            btn: "email"
                        }
                    },
                    contactMethodPromptPhoneClicked: {
                        name: "contactMethodPromptPhoneClicked",
                        type: ig.eventTypes.buttonClick,
                        context: ij,
                        params: {
                            btn: "phone"
                        }
                    },
                    contactMethodPromptSupportClicked: {
                        name: "contactMethodPromptSupportClicked",
                        type: ig.eventTypes.buttonClick,
                        context: ij,
                        params: {
                            btn: "support"
                        }
                    },
                    contactMethodPromptLogoutClicked: {
                        name: "contactMethodPromptLogoutClicked",
                        type: ig.eventTypes.buttonClick,
                        context: ij,
                        params: {
                            btn: "logout"
                        }
                    }
                };

            function iD() {
                return (0, R.useContext)(i_)
            }
            var iL = function(e) {
                    var t = e.translate,
                        n = e.onHide,
                        r = iD().contactMethodPromptModalState,
                        o = function(e) {
                            e || null === M.UpsellService || void 0 === M.UpsellService || M.UpsellService.renderContactMethodPromptModal({
                                origin: r.origin,
                                section: r.section
                            })
                        };
                    return (0, N.jsxs)("div", {
                        children: [(0, N.jsx)(od.Modal.Header, {
                            useBaseBootstrapComponent: !0,
                            children: (0, N.jsx)("div", {
                                className: "verification-upsell-title-container",
                                children: (0, N.jsx)(od.Modal.Title, {
                                    id: "verification-upsell-modal-title",
                                    children: t("Heading.VerificationRequired")
                                })
                            })
                        }), (0, N.jsxs)(od.Modal.Body, {
                            className: "verification-grid",
                            children: [(0, N.jsx)("span", {
                                className: "icon-spot-passcode-xl verification-grid-icon"
                            }), (0, N.jsxs)("div", {
                                children: [(0, N.jsx)("div", {
                                    className: "verification-upsell-title-container page-title ",
                                    children: (0, N.jsx)("div", {
                                        className: "font-header-2",
                                        children: t("Heading.DontGetLockedOut")
                                    })
                                }), (0, N.jsx)("div", {
                                    className: "text-description",
                                    children: t("Label.RecoverIfPasswordLost")
                                })]
                            }), (0, N.jsx)("span", {
                                className: "icon-spot-success-xl verification-grid-icon"
                            }), (0, N.jsxs)("div", {
                                children: [(0, N.jsx)("div", {
                                    className: "verification-upsell-title-container page-title",
                                    children: (0, N.jsx)("div", {
                                        className: "font-header-2",
                                        children: t("Heading.ImproveAccountSecurity")
                                    })
                                }), (0, N.jsx)("div", {
                                    className: "text-description",
                                    children: t("Label.KeepBadActorsOut")
                                })]
                            })]
                        }), (0, N.jsxs)(od.Modal.Footer, {
                            children: [(0, N.jsx)("button", {
                                type: "button",
                                className: "btn-cta-md btn-max-width phone-number-verify-button",
                                onClick: function() {
                                    n(), ib(iB.contactMethodPromptPhoneClicked, {
                                        origin: r.origin,
                                        section: r.section
                                    }), null === M.UpsellService || void 0 === M.UpsellService || M.UpsellService.renderPhoneUpsell({
                                        onClose: o
                                    })
                                },
                                children: t("Action.AddPhoneNumber")
                            }), (0, N.jsx)("button", {
                                type: "button",
                                className: " btn-secondary-md btn-max-width phone-number-resent-button",
                                onClick: function() {
                                    n(), ib(iB.contactMethodPromptEmailClicked, {
                                        origin: r.origin,
                                        section: r.section
                                    }), null === M.UpsellService || void 0 === M.UpsellService || M.UpsellService.renderEmailUpsell(o)
                                },
                                children: t("Action.AddEmailAddress")
                            }), (0, N.jsx)("div", {
                                children: (0, N.jsxs)("div", {
                                    className: "contact-method-prompt-links",
                                    children: [(0, N.jsx)(od.Link, {
                                        className: "text-default contact-method-link-button",
                                        href: "https://en.help.roblox.com/hc/articles/203313350",
                                        target: "_blank",
                                        onClick: function() {
                                            ib(iB.contactMethodPromptSupportClicked, {
                                                origin: r.origin,
                                                section: r.section
                                            })
                                        },
                                        children: t("Action.Support")
                                    }), (0, N.jsx)("button", {
                                        type: "button",
                                        className: "text-default contact-method-link-button",
                                        onClick: function() {
                                            ib(iB.contactMethodPromptLogoutClicked, {
                                                origin: r.origin,
                                                section: r.section
                                            }), M.NavigationService.logoutAndRedirect()
                                        },
                                        children: t("Action.LogOutText")
                                    })]
                                })
                            })]
                        })]
                    })
                },
                iF = function(e) {
                    var t = e.translate,
                        n = e.section,
                        r = e.origin,
                        o = iD(),
                        i = o.contactMethodPromptModalState,
                        a = o.dispatch,
                        s = function() {
                            ib(iB.contactMethodPromptDismissed, {
                                origin: i.origin,
                                section: i.section
                            }), a({
                                type: iO
                            })
                        };
                    return (0, R.useEffect)(function() {
                        a({
                            type: iN,
                            origin: r,
                            section: n
                        })
                    }, []), (0, R.useEffect)(function() {
                        i.origin && i.section && ib(iB.contactMethodPromptShown, {
                            origin: i.origin,
                            section: i.section
                        })
                    }, [i.origin, i.section]), (0, N.jsx)(od.Modal, {
                        show: i.isOpen,
                        onHide: s,
                        keyboard: !1,
                        className: "verification-modal",
                        backdrop: "static",
                        size: "lg",
                        "aria-labelledby": "verification-upsell-modal-title",
                        scrollable: "true",
                        centered: "true",
                        children: (0, N.jsx)(iL, {
                            translate: t,
                            onHide: s
                        })
                    })
                },
                iH = function(e) {
                    var t = e.origin,
                        n = e.section,
                        r = (0, B.useTranslation)().translate;
                    return (0, N.jsx)(iI, {
                        children: (0, N.jsx)(iF, {
                            translate: r,
                            origin: t,
                            section: n
                        })
                    })
                },
                iU = "__FN_nvfToKPAOuiV__",
                iV = "__FN_END_nvfToKPAOuiV__",
                iW = new RegExp("".concat(iU, "(\\d+)\\|")),
                iG = new RegExp("".concat(iV, "(\\d+)\\|")),
                iz = function(e, t, n) {
                    var r = F({}, n),
                        o = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            i = "".concat(iU).concat(n, "|"),
                            a = "".concat(iV).concat(n, "|");
                        r[e.opening] = i, r[e.closing] = a, o[n] = {
                            start: i,
                            end: a,
                            render: e.render
                        }
                    });
                    var i = function(e) {
                            var t = [],
                                n = iW.exec(e),
                                r = iG.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var a = null == n[1] ? void 0 : o[n[1]];
                            if (null == a) return null;
                            var s = e.indexOf(a.end);
                            if (s < n.index + n[0].length) return null;
                            var l = i(e.slice(n.index + n[0].length, s));
                            if (null == l) return null;
                            t.push(a.render(l));
                            var c = e.slice(s + a.end.length);
                            if (c.length > 0) {
                                var u = i(c);
                                if (null == u) return null;
                                t.push.apply(t, en(u))
                            }
                            return t
                        },
                        a = i(e(r));
                    return null == a ? null : a.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, N.jsx)(R.Fragment, {
                            children: e
                        }, t)
                    })
                };

            function iK(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }

            function iq() {
                return null != A || (A = "".concat(oA().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), A
            }
            var i$ = function() {},
                iX = function(e, t) {
                    return e << 3 | t
                },
                iZ = iX(1, 2),
                iY = iX(2, 2),
                iJ = iX(5, 2),
                iQ = iX(6, 2),
                i0 = iX(8, 2),
                i1 = iX(1, 2),
                i2 = iX(2, 1),
                i5 = iX(3, 0),
                i3 = iX(5, 2);
            iX(1, 2), iX(2, 1), iX(3, 0), iX(4, 2), iX(5, 2), iX(6, 0), iX(8, 2);
            var i6 = iX(4, 0),
                i8 = iX(6, 2),
                i4 = iX(7, 2);
            iX(1, 0), iX(2, 2);
            var i7 = iX(1, 2),
                i9 = iX(2, 2),
                ae = iX(1, 2);
            iX(1, 2), iX(2, 2), iX(1, 2);
            var at = new TextEncoder,
                an = function() {
                    function e() {
                        Y(this, e), L(this, "buf", [])
                    }
                    return ei(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            if ("number" == typeof e && Number.isInteger(t = Math.trunc(e)) && t >= -0x8000000000000000 && t < 0xffffffffffffffff) return void this.writeNumberVarint(Math.trunc(e));
                            var t, n = (void 0 === e ? "undefined" : (0, $._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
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
                            var t = at.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                o = void 0;
                            try {
                                for (var i, a = t[Symbol.iterator](); !(n = (i = a.next()).done); n = !0) {
                                    var s = i.value;
                                    this.buf.push(s)
                                }
                            } catch (e) {
                                r = !0, o = e
                            } finally {
                                try {
                                    n || null == a.return || a.return()
                                } finally {
                                    if (r) throw o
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
                                for (var o, i = e[Symbol.iterator](); !(t = (o = i.next()).done); t = !0) {
                                    var a = o.value;
                                    this.buf.push(a)
                                }
                            } catch (e) {
                                n = !0, r = e
                            } finally {
                                try {
                                    t || null == i.return || i.return()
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

            function ar(e, t, n) {
                var r = new an;
                return r.writeVarint(iX(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function ao(e) {
                var t = new an;
                if (t.writeVarint(i1), t.writeString(e.name), t.writeVarint(i2), t.writeDouble(e.value), t.writeVarint(i5), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new an,
                            n = !0,
                            r = !1,
                            o = void 0;
                        try {
                            for (var i, a = Object.entries(e)[Symbol.iterator](); !(n = (i = a.next()).done); n = !0) ! function() {
                                var e = G(i.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var o = ar(n, iX(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(iJ), t.writeBytes(o)
                                } else if ("boolean" == typeof r) {
                                    var a = ar(n, iX(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(iQ), t.writeBytes(a)
                                } else if ((void 0 === r ? "undefined" : (0, $._)(r)) === "bigint") {
                                    var s = ar(n, iX(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(iY), t.writeBytes(s)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var l = ar(n, iX(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(iZ), t.writeBytes(l)
                                        } else if (Number.isInteger(r) && r >= -0x8000000000000000 && r < 0x8000000000000000) {
                                    var c = ar(n, iX(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(iY), t.writeBytes(c)
                                } else {
                                    var u = ar(n, iX(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(i0), t.writeBytes(u)
                                } else {
                                    var f = ar(n, iX(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(iJ), t.writeBytes(f)
                                }
                            }()
                        } catch (e) {
                            r = !0, o = e
                        } finally {
                            try {
                                n || null == a.return || a.return()
                            } finally {
                                if (r) throw o
                            }
                        }
                        return t.toBytes()
                    }(e.attributes);
                    t.writeVarint(i3), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function ai(e, t, n) {
                var r = new an;
                r.writeVarint(i6), r.writeVarint(n);
                var o = !0,
                    i = !1,
                    a = void 0;
                try {
                    for (var s, l = e[Symbol.iterator](); !(o = (s = l.next()).done); o = !0) {
                        var c = s.value;
                        r.writeVarint(i8), r.writeBytes(c)
                    }
                } catch (e) {
                    i = !0, a = e
                } finally {
                    try {
                        o || null == l.return || l.return()
                    } finally {
                        if (i) throw a
                    }
                }
                var u = !0,
                    f = !1,
                    d = void 0;
                try {
                    for (var p, h = t[Symbol.iterator](); !(u = (p = h.next()).done); u = !0) {
                        var y = p.value;
                        r.writeVarint(i4), r.writeBytes(y)
                    }
                } catch (e) {
                    f = !0, d = e
                } finally {
                    try {
                        u || null == h.return || h.return()
                    } finally {
                        if (f) throw d
                    }
                }
                return r.toBytes()
            }

            function aa(e) {
                var t = new an;
                t.writeVarint(i7), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(i9), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new an;
                return r.writeVarint(ae), r.writeBytes(n), r.toBytes()
            }
            var as = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function al(e) {
                return as.test(e)
            }
            var ac = [],
                au = !1,
                af = !1;

            function ad(e, t, n) {
                try {
                    ! function(e, t) {
                        var n, r, o = e.map(function(e) {
                                return {
                                    name: e.name,
                                    value: e.value,
                                    timestampMs: e.timestampMs,
                                    attributes: e.attributes
                                }
                            }),
                            i = Date.now();
                        !0 === t || af || "u" > typeof document && "hidden" === document.visibilityState ? (n = aa(ai(o.map(ao), [], i)).buffer, fetch("".concat(iq()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(i$)) : (r = aa(ai(o.map(ao), [], i)), ow(function() {
                            var e, t, n, o, i, a, s, l, c, u, f, d, p;
                            return oE(this, function(h) {
                                switch (h.label) {
                                    case 0:
                                        if ("u" < typeof CompressionStream) return [2, {
                                            body: r.buffer,
                                            compressed: !1
                                        }];
                                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(i$), t.close().catch(i$), n = [], [4, (o = e.readable.getReader()).read()];
                                    case 1:
                                        i = h.sent(), h.label = 2;
                                    case 2:
                                        if (i.done) return [3, 4];
                                        return n.push(i.value), [4, o.read()];
                                    case 3:
                                        return i = h.sent(), [3, 2];
                                    case 4:
                                        a = new Uint8Array(n.reduce(function(e, t) {
                                            return e + t.length
                                        }, 0)), s = 0, l = !0, c = !1, u = void 0;
                                        try {
                                            for (f = n[Symbol.iterator](); !(l = (d = f.next()).done); l = !0) p = d.value, a.set(p, s), s += p.length
                                        } catch (e) {
                                            c = !0, u = e
                                        } finally {
                                            try {
                                                l || null == f.return || f.return()
                                            } finally {
                                                if (c) throw u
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
                            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(iq()).concat("/v1/events/single"), {
                                method: "POST",
                                headers: r,
                                body: t,
                                credentials: "include",
                                keepalive: !0
                            })
                        }).catch(i$)
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function ap() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, o = ac[Symbol.iterator](); !(e = (r = o.next()).done); e = !0) {
                        var i = r.value,
                            a = i.items,
                            s = i.onFlushError,
                            l = a.splice(0);
                        0 !== l.length && ad(l, s, !0)
                    }
                } catch (e) {
                    t = !0, n = e
                } finally {
                    try {
                        e || null == o.return || o.return()
                    } finally {
                        if (t) throw n
                    }
                }
            }
            var ah = "WwwCommon",
                ay = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function o(e, t, o) {
                        if (null != o) {
                            var i = (0, Z._)(o, Error) ? o.name || "Error" : "UnknownError",
                                a = r ? "".concat(r, "_").concat(e) : e;
                            return iK("captureException", function() {
                                null == n || n(o, {
                                    error_counter: a
                                })
                            }), z(F({}, t), {
                                errorType: i
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = G(n, 2),
                                i = o[0],
                                a = o[1];
                            iK("publish", function() {
                                t(i, a)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = G(n, 3),
                                a = i[0],
                                s = i[1],
                                l = i[2],
                                c = o(a, z(F({}, null != s ? s : {}), {
                                    severity: "error"
                                }), l);
                            iK("publish", function() {
                                t(a, c)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = G(n, 3),
                                a = i[0],
                                s = i[1],
                                l = i[2],
                                c = o(a, z(F({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), l);
                            iK("publish", function() {
                                t(a, c)
                            })
                        }
                    }
                }({
                    publish: function(e) {
                        var t, n = Math.max(1, 10),
                            r = 250;

                        function o(e, t) {
                            console.error(e, t)
                        }
                        if (!al(e)) return o('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                                name: e
                            }),
                            function() {};

                        function i(t) {
                            o("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                                name: e
                            })
                        }
                        var a = [];
                        return ac.push({
                                items: a,
                                onFlushError: i
                            }), au || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                                "hidden" === document.visibilityState && ap()
                            }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                                af = !0, ap()
                            }), au = !0),
                            function(s, l, c) {
                                var u = "".concat(e, "_").concat(s);
                                if (! function(e, t) {
                                        if (!al(e)) return !1;
                                        if (t) {
                                            var n = !0,
                                                r = !1,
                                                o = void 0;
                                            try {
                                                for (var i, a = Object.keys(t)[Symbol.iterator](); !(n = (i = a.next()).done); n = !0) {
                                                    var s = i.value;
                                                    if (!al(s)) return !1
                                                }
                                            } catch (e) {
                                                r = !0, o = e
                                            } finally {
                                                try {
                                                    n || null == a.return || a.return()
                                                } finally {
                                                    if (r) throw o
                                                }
                                            }
                                        }
                                        return !0
                                    }(u, l)) return void o("@rbx/web-telemetry: invalid event name or attribute key", {
                                    name: s,
                                    attributes: l
                                });
                                var f = null != c ? c : 1;
                                if (!Number.isFinite(f)) return void o("@rbx/web-telemetry: value must be a finite number", {
                                    name: s,
                                    attributes: l
                                });
                                var d = l && Object.keys(l).length > 0 ? l : void 0;
                                a.push({
                                    name: u,
                                    attributes: d,
                                    value: f,
                                    timestampMs: Date.now()
                                }), a.length >= n ? (void 0 !== t && (clearTimeout(t), t = void 0), ad(a.splice(0, n), i)) : void 0 === t && (t = setTimeout(function() {
                                    for (t = void 0; a.length > 0;) ad(a.splice(0, n), i)
                                }, r))
                            }
                    }(ah)
                });
            ay.trackCounter;
            var am = ay.trackError;
            ay.trackCriticalError;
            var av = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                ag = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                ab = function(e, t, n) {
                    var r;
                    "u" > typeof window && am(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = av()) ? r : "unknown"
                    })
                },
                ax = function(e) {
                    var t, n, r, o, i, a, s, l, c, u, f, d, p, h = (t = td(e), n = {
                        "!": e6().messages
                    }, r = t ? "!.".concat(t) : "!", i = (o = e6()).cache, a = o.formats, s = o.formatters, l = o.getMessageFallback, c = o.locale, u = o.onError, f = o.timeZone, d = n["!"], p = "!" === r ? void 0 : r.slice(2), f || e8 || !e4 || (e8 = !0, u(new ep(eh.ENVIRONMENT_FALLBACK, void 0))), (0, R.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? e2(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new ep(eh.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: i,
                                formatters: s,
                                getMessageFallback: l,
                                messages: d,
                                namespace: p,
                                onError: u,
                                formats: a,
                                locale: c,
                                timeZone: f
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    o = e.getMessageFallback,
                                    i = void 0 === o ? e0 : o,
                                    a = e.locale,
                                    s = e.messagesOrError,
                                    l = e.namespace,
                                    c = e.onError,
                                    u = e.timeZone,
                                    f = (0, Z._)(s, ep);

                                function d(e, t, n, r) {
                                    var o = new ep(t, n);
                                    return c(o), null != r ? r : i({
                                        error: o,
                                        key: e,
                                        namespace: l
                                    })
                                }

                                function p(e, o, p, h) {
                                    var y, m, v;
                                    if (f) {
                                        if (!h) return c(s), i({
                                            error: s,
                                            key: e,
                                            namespace: l
                                        });
                                        y = h
                                    } else try {
                                        y = e2(a, s, e, l)
                                    } catch (t) {
                                        if (!h) return d(e, eh.MISSING_MESSAGE, t.message, h);
                                        y = h
                                    }
                                    try {
                                        var g, b = eQ(l, e);
                                        return eJ(b, y, o ? (g = {}, Object.keys(o).forEach(function(e) {
                                            var t, n = 0,
                                                r = o[e];
                                            t = "function" == typeof r ? function(t) {
                                                var o = r(t);
                                                return (0, R.isValidElement)(o) ? (0, R.cloneElement)(o, {
                                                    key: e + n++
                                                }) : o
                                            } : r, g[e] = t
                                        }), g) : o, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: p,
                                            locale: a,
                                            timeZone: u
                                        })
                                    } catch (t) {
                                        return (0, Z._)(t, ep) ? (m = t.code, v = t.originalMessage) : (m = eh.FORMATTING_ERROR, v = t.message), d(e, m, v, h)
                                    }
                                }

                                function h(e, t, n, r) {
                                    var o = p(e, t, n, r);
                                    return "string" != typeof o ? d(e, eh.INVALID_MESSAGE, void 0) : o
                                }
                                return h.rich = p, h.markup = function(e, t, n, r) {
                                    return p(e, t, n, r)
                                }, h.raw = function(e) {
                                    if (f) return c(s), i({
                                        error: s,
                                        key: e,
                                        namespace: l
                                    });
                                    try {
                                        return e2(a, s, e, l)
                                    } catch (t) {
                                        return d(e, eh.MISSING_MESSAGE, t.message)
                                    }
                                }, h.has = function(e) {
                                    if (f) return !1;
                                    try {
                                        return e2(a, s, e, l), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, h
                            }(z(F({}, e), {
                                messagesOrError: t
                            }))
                    }, [i, s, l, d, p, u, a, c, f]));
                    return (0, R.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var o = td(t);
                            return void 0 === r || h.has(o) ? h(o, n) : (ab("TranslationKeyNotFound", e, o), r)
                        }, {
                            rich: function(e, t) {
                                return h.rich(td(e), t)
                            },
                            has: function(e) {
                                return ag(e) && h.has(td(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!ag(t)) return ab("TranslationKeyNotFound", e, String(t)), r;
                                var o = td(t),
                                    i = h.has(o);
                                return i || ab("TranslationKeyNotFound", e, o), i ? h(o, n) : r
                            },
                            html: function(t, n, r) {
                                if (!ag(t)) return ab("TranslationKeyNotFound", e, String(t)), null;
                                var o = td(t);
                                if (!h.has(o)) return ab("TranslationKeyNotFound", e, o), null;
                                var i = iz(function(e) {
                                    return h(o, e)
                                }, n, r);
                                return null == i && ab("TranslationMalformed", e, o), i
                            }
                        })
                    }, [h, e])
                },
                aw = function() {
                    for (var e, t, n = 0, r = "", o = arguments.length; n < o; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, o = "";
                        if ("string" == typeof t || "number" == typeof t) o += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, $._)(t)))
                            if (Array.isArray(t)) {
                                var i = t.length;
                                for (n = 0; n < i; n++) t[n] && (r = e(t[n])) && (o && (o += " "), o += r)
                            } else
                                for (r in t) t[r] && (o && (o += " "), o += r);
                        return o
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                aE = (0, R.createContext)(null);
            (0, R.forwardRef)(function(e, t) {
                var n = eb([e, t]),
                    r = n[0],
                    o = n.slice(1),
                    i = r.size,
                    a = void 0 === i ? "Medium" : i,
                    s = r.orientation,
                    l = r.fillBehavior,
                    c = void 0 === l ? "Hug" : l,
                    u = r.className,
                    f = r.children,
                    d = ev(r, ["size", "orientation", "fillBehavior", "className", "children"]),
                    p = G(o, 1)[0],
                    h = "Vertical" === (void 0 === s ? "Horizontal" : s),
                    y = !h && "Fill" === c,
                    m = (0, R.useMemo)(function() {
                        return {
                            size: a,
                            fill: y
                        }
                    }, [a, y]);
                return _().createElement("div", z(F({}, d), {
                    ref: p,
                    role: "group",
                    className: aw("foundation-web-button-group flex gap-small min-width-0 max-width-full", h || "Fill" === c ? "width-full" : null, h ? "flex-col items-stretch" : null, u)
                }), _().createElement(aE.Provider, {
                    value: m
                }, f))
            }).displayName = "ButtonGroup";
            var aS = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                aP = function(e) {
                    var t = e.className;
                    return _().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: aw("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                aA = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                aC = _().forwardRef(function(e, t) {
                    var n = eb([e, t]),
                        r = n[0],
                        o = n.slice(1),
                        i = r.name,
                        a = r.size,
                        s = r.className,
                        l = (r.children, ev(r, ["name", "size", "className", "children"])),
                        c = G(o, 1)[0];
                    return _().createElement("span", F({
                        ref: c,
                        "aria-hidden": "true",
                        "data-testid": "foundation-web-icon",
                        className: aw("grow-0 shrink-0 basis-auto icon", i, aA[void 0 === a ? "Medium" : a], s)
                    }, l))
                });
            aC.displayName = "Icon";
            var ak = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                aO = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                aN = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        o = e.className,
                        i = ev(e, ["variant", "size", "isCircular", "className"]);
                    return _().createElement("button", F({
                        type: "button",
                        className: aw("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", aS, aO[t], ak[n], r && "radius-circle", o)
                    }, i), _().createElement(aP, null), _().createElement(aC, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function aR(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    o = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === o || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function a_(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function aT() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = a_(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : a_(t[e], null)
                        }
                    }
                }
            }

            function aI() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return R.useCallback(aT.apply(void 0, en(t)), t)
            }

            function aM() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var o = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                o = n.scopeName;
                            return F({}, e, r(t)["__scope".concat(o)])
                        }, {});
                        return R.useMemo(function() {
                            return L({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return o.scopeName = r.scopeName, o
            }
            var aj = (null == (C = globalThis) ? void 0 : C.document) ? R.useLayoutEffect : function() {},
                aB = R[" useId ".trim().toString()] || function() {},
                aD = 0;

            function aL(e) {
                var t = G(R.useState(aB()), 2),
                    n = t[0],
                    r = t[1];
                return aj(function() {
                    e || r(function(e) {
                        return null != e ? e : String(aD++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function aF(e) {
                var t = R.useRef(e);
                return R.useEffect(function() {
                    t.current = e
                }), R.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(en(r)))
                    }
                }, [])
            }
            var aH = window.RadixUI["react-dismissable-layer"],
                aU = window.RadixUI["react-focus-scope"];

            function aV(e) {
                var t, n, r = (t = e, (n = R.forwardRef(function(e, t) {
                        var n = e.children,
                            r = ev(e, ["children"]);
                        if (R.isValidElement(n)) {
                            var o, i, a, s, l, c = (l = (s = null == (i = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in s && s.isReactWarning) ? o.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                                u = function(e, t) {
                                    var n = F({}, t);
                                    for (var r in t) ! function(r) {
                                        var o = e[r],
                                            i = t[r];
                                        /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            i.apply(void 0, en(t)), o.apply(void 0, en(t))
                                        } : o && (n[r] = o) : "style" === r ? n[r] = F({}, o, i) : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                                    }(r);
                                    return F({}, e, n)
                                }(r, n.props);
                            return n.type !== R.Fragment && (u.ref = t ? aT(t, c) : c), R.cloneElement(n, u)
                        }
                        return R.Children.count(n) > 1 ? R.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    o = R.forwardRef(function(e, t) {
                        var n = e.children,
                            o = ev(e, ["children"]),
                            i = R.Children.toArray(n),
                            a = i.find(aG);
                        if (a) {
                            var s = a.props.children,
                                l = i.map(function(e) {
                                    return e !== a ? e : R.Children.count(s) > 1 ? R.Children.only(null) : R.isValidElement(s) ? s.props.children : null
                                });
                            return (0, N.jsx)(r, z(F({}, o), {
                                ref: t,
                                children: R.isValidElement(s) ? R.cloneElement(s, void 0, l) : null
                            }))
                        }
                        return (0, N.jsx)(r, z(F({}, o), {
                            ref: t,
                            children: n
                        }))
                    });
                return o.displayName = "".concat(e, ".Slot"), o
            }
            var aW = Symbol("radix.slottable");

            function aG(e) {
                return R.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === aW
            }
            var az = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = aV("Primitive.".concat(t)),
                        r = R.forwardRef(function(e, r) {
                            var o = e.asChild,
                                i = ev(e, ["asChild"]),
                                a = o ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, N.jsx)(a, z(F({}, i), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), z(F({}, e), L({}, t, r))
                }, {}),
                aK = R.forwardRef(function(e, t) {
                    var n, r, o = e.container,
                        i = ev(e, ["container"]),
                        a = G(R.useState(!1), 2),
                        s = a[0],
                        l = a[1];
                    aj(function() {
                        return l(!0)
                    }, []);
                    var c = o || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return c ? I().createPortal((0, N.jsx)(az.div, z(F({}, i), {
                        ref: t
                    })), c) : null
                });
            aK.displayName = "Portal";
            var aq = function(e) {
                var t, n, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g = e.present,
                    b = e.children,
                    x = (t = g, i = (o = G(R.useState(), 2))[0], a = o[1], s = R.useRef({}), l = R.useRef(t), c = R.useRef("none"), f = (u = G((n = t ? "mounted" : "unmounted", r = {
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
                    }, R.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], d = u[1], R.useEffect(function() {
                        var e = a$(s.current);
                        c.current = "mounted" === f ? e : "none"
                    }, [f]), aj(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = c.current,
                                o = a$(e);
                            t ? d("MOUNT") : "none" === o || (null == e ? void 0 : e.display) === "none" ? d("UNMOUNT") : n && r !== o ? d("ANIMATION_OUT") : d("UNMOUNT"), l.current = t
                        }
                    }, [t, d]), aj(function() {
                        if (i) {
                            var e, t, n = null != (e = i.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = a$(s.current).includes(e.animationName);
                                    if (e.target === i && r && (d("ANIMATION_END"), !l.current)) {
                                        var o = i.style.animationFillMode;
                                        i.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === i.style.animationFillMode && (i.style.animationFillMode = o)
                                        })
                                    }
                                },
                                o = function(e) {
                                    e.target === i && (c.current = a$(s.current))
                                };
                            return i.addEventListener("animationstart", o), i.addEventListener("animationcancel", r), i.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), i.removeEventListener("animationstart", o), i.removeEventListener("animationcancel", r), i.removeEventListener("animationend", r)
                                }
                        }
                        d("ANIMATION_END")
                    }, [i, d]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(f),
                        ref: R.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    w = "function" == typeof b ? b({
                        present: x.isPresent
                    }) : R.Children.only(b),
                    E = aI(x.ref, (v = (m = null == (h = Object.getOwnPropertyDescriptor((p = w).props, "ref")) ? void 0 : h.get) && "isReactWarning" in m && m.isReactWarning) ? p.ref : (v = (m = null == (y = Object.getOwnPropertyDescriptor(p, "ref")) ? void 0 : y.get) && "isReactWarning" in m && m.isReactWarning) ? p.props.ref : p.props.ref || p.ref);
                return "function" == typeof b || x.isPresent ? R.cloneElement(w, {
                    ref: E
                }) : null
            };

            function a$(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            aq.displayName = "Presence";
            var aX = window.RadixUI["react-focus-guards"],
                aZ = function() {
                    return (aZ = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var o in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, o) && (e[o] = t[o]);
                        return e
                    }).apply(this, arguments)
                };

            function aY(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var o = 0, r = Object.getOwnPropertySymbols(e); o < r.length; o++) 0 > t.indexOf(r[o]) && Object.prototype.propertyIsEnumerable.call(e, r[o]) && (n[r[o]] = e[r[o]]);
                return n
            }
            var aJ = "right-scroll-bar-position",
                aQ = "width-before-scroll-bar";

            function a0(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var a1 = "u" > typeof window ? R.useLayoutEffect : R.useEffect,
                a2 = new WeakMap,
                a5 = (void 0 === c && (c = {}), (void 0 === u && (u = function(e) {
                    return e
                }), f = [], d = !1, p = {
                    read: function() {
                        if (d) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return f.length ? f[f.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = u(e, d);
                        return f.push(t),
                            function() {
                                f = f.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (d = !0; f.length;) {
                            var t = f;
                            f = [], t.forEach(e)
                        }
                        f = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return f
                            }
                        }
                    },
                    assignMedium: function(e) {
                        d = !0;
                        var t = [];
                        if (f.length) {
                            var n = f;
                            f = [], n.forEach(e), t = f
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            o = function() {
                                return Promise.resolve().then(r)
                            };
                        o(), f = {
                            push: function(e) {
                                t.push(e), o()
                            },
                            filter: function(e) {
                                return t = t.filter(e), f
                            }
                        }
                    }
                }).options = aZ({
                    async: !0,
                    ssr: !1
                }, c), p),
                a3 = function() {},
                a6 = R.forwardRef(function(e, t) {
                    var n, r, o, i, a = R.useRef(null),
                        s = R.useState({
                            onScrollCapture: a3,
                            onWheelCapture: a3,
                            onTouchMoveCapture: a3
                        }),
                        l = s[0],
                        c = s[1],
                        u = e.forwardProps,
                        f = e.children,
                        d = e.className,
                        p = e.removeScrollBar,
                        h = e.enabled,
                        y = e.shards,
                        m = e.sideCar,
                        v = e.noRelative,
                        g = e.noIsolation,
                        b = e.inert,
                        x = e.allowPinchZoom,
                        w = e.as,
                        E = e.gapMode,
                        S = aY(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        P = (n = [a, t], r = function(e) {
                            return n.forEach(function(t) {
                                return a0(t, e)
                            })
                        }, (o = (0, R.useState)(function() {
                            return {
                                value: null,
                                callback: r,
                                facade: {
                                    get current() {
                                        return o.value
                                    },
                                    set current(value) {
                                        var e = o.value;
                                        e !== value && (o.value = value, o.callback(value, e))
                                    }
                                }
                            }
                        })[0]).callback = r, i = o.facade, a1(function() {
                            var e = a2.get(i);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    o = i.current;
                                t.forEach(function(e) {
                                    r.has(e) || a0(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || a0(e, o)
                                })
                            }
                            a2.set(i, n)
                        }, [n]), i),
                        A = aZ(aZ({}, S), l);
                    return R.createElement(R.Fragment, null, h && R.createElement(m, {
                        sideCar: a5,
                        removeScrollBar: p,
                        shards: y,
                        noRelative: v,
                        noIsolation: g,
                        inert: b,
                        setCallbacks: c,
                        allowPinchZoom: !!x,
                        lockRef: a,
                        gapMode: E
                    }), u ? R.cloneElement(R.Children.only(f), aZ(aZ({}, A), {
                        ref: P
                    })) : R.createElement(void 0 === w ? "div" : w, aZ({}, A, {
                        className: d,
                        ref: P
                    }), f))
                });
            a6.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, a6.classNames = {
                fullWidth: aQ,
                zeroRight: aJ
            };
            var a8 = function(e) {
                var t = e.sideCar,
                    n = aY(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return R.createElement(r, aZ({}, n))
            };
            a8.isSideCarExport = !0;
            var a4 = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = k || n.nc;
                                    return t && e.setAttribute("nonce", t), e
                                }())) {
                                var o, i;
                                (o = t).styleSheet ? o.styleSheet.cssText = r : o.appendChild(document.createTextNode(r)), i = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(i)
                            }
                            e++
                        },
                        remove: function() {
                            --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                        }
                    }
                },
                a7 = function() {
                    var e = a4();
                    return function(t, n) {
                        R.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                a9 = function() {
                    var e = a7();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                se = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                st = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                sn = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        o = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [st(n), st(r), st(o)]
                },
                sr = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return se;
                    var t = sn(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                so = a9(),
                si = "data-scroll-locked",
                sa = function(e, t, n, r) {
                    var o = e.left,
                        i = e.top,
                        a = e.right,
                        s = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(s, "px ").concat(r, ";\n  }\n  body[").concat(si, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(o, "px;\n    padding-top: ").concat(i, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(s, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(s, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(aJ, " {\n    right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(aQ, " {\n    margin-right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(aJ, " .").concat(aJ, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(aQ, " .").concat(aQ, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(si, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(s, "px;\n  }\n")
                },
                ss = function() {
                    var e = parseInt(document.body.getAttribute(si) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                sl = function() {
                    R.useEffect(function() {
                        return document.body.setAttribute(si, (ss() + 1).toString()),
                            function() {
                                var e = ss() - 1;
                                e <= 0 ? document.body.removeAttribute(si) : document.body.setAttribute(si, e.toString())
                            }
                    }, [])
                },
                sc = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        o = void 0 === r ? "margin" : r;
                    sl();
                    var i = R.useMemo(function() {
                        return sr(o)
                    }, [o]);
                    return R.createElement(so, {
                        styles: sa(i, !t, o, n ? "" : "!important")
                    })
                },
                su = !1;
            if ("u" > typeof window) try {
                var sf = Object.defineProperty({}, "passive", {
                    get: function() {
                        return su = !0, !0
                    }
                });
                window.addEventListener("test", sf, sf), window.removeEventListener("test", sf, sf)
            } catch (e) {
                su = !1
            }
            var sd = !!su && {
                    passive: !1
                },
                sp = function(e, t) {
                    if (!(0, Z._)(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                sh = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && (0, Z._)(r, ShadowRoot) && (r = r.host), sy(e, r)) {
                            var o = sm(e, r);
                            if (o[1] > o[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                sy = function(e, t) {
                    return "v" === e ? sp(t, "overflowY") : sp(t, "overflowX")
                },
                sm = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                sv = function(e, t, n, r, o) {
                    var i, a = (i = window.getComputedStyle(t).direction, "h" === e && "rtl" === i ? -1 : 1),
                        s = a * r,
                        l = n.target,
                        c = t.contains(l),
                        u = !1,
                        f = s > 0,
                        d = 0,
                        p = 0;
                    do {
                        if (!l) break;
                        var h = sm(e, l),
                            y = h[0],
                            m = h[1] - h[2] - a * y;
                        (y || m) && sy(e, l) && (d += m, p += y);
                        var v = l.parentNode;
                        l = v && v.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? v.host : v
                    } while (!c && l !== document.body || c && (t.contains(l) || t === l));
                    return f && (o && 1 > Math.abs(d) || !o && s > d) ? u = !0 : !f && (o && 1 > Math.abs(p) || !o && -s > p) && (u = !0), u
                },
                sg = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                sb = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                sx = function(e) {
                    return e && "current" in e ? e.current : e
                },
                sw = 0,
                sE = [],
                sS = (h = function(e) {
                    var t = R.useRef([]),
                        n = R.useRef([0, 0]),
                        r = R.useRef(),
                        o = R.useState(sw++)[0],
                        i = R.useState(a9)[0],
                        a = R.useRef(e);
                    R.useEffect(function() {
                        a.current = e
                    }, [e]), R.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(o));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, o = 0, i = t.length; o < i; o++) !r && o in t || (r || (r = Array.prototype.slice.call(t, 0, o)), r[o] = t[o]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(sx), !0).filter(Boolean);
                            return t.forEach(function(e) {
                                    return e.classList.add("allow-interactivity-".concat(o))
                                }),
                                function() {
                                    document.body.classList.remove("block-interactivity-".concat(o)), t.forEach(function(e) {
                                        return e.classList.remove("allow-interactivity-".concat(o))
                                    })
                                }
                        }
                    }, [e.inert, e.lockRef.current, e.shards]);
                    var s = R.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                            var o, i = sg(e),
                                s = n.current,
                                l = "deltaX" in e ? e.deltaX : s[0] - i[0],
                                c = "deltaY" in e ? e.deltaY : s[1] - i[1],
                                u = e.target,
                                f = Math.abs(l) > Math.abs(c) ? "h" : "v";
                            if ("touches" in e && "h" === f && "range" === u.type) return !1;
                            var d = sh(f, u);
                            if (!d) return !0;
                            if (d ? o = f : (o = "v" === f ? "h" : "v", d = sh(f, u)), !d) return !1;
                            if (!r.current && "changedTouches" in e && (l || c) && (r.current = o), !o) return !0;
                            var p = r.current || o;
                            return sv(p, t, e, "h" === p ? l : c, !0)
                        }, []),
                        l = R.useCallback(function(e) {
                            if (sE.length && sE[sE.length - 1] === i) {
                                var n = "deltaY" in e ? sb(e) : sg(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var o = (a.current.shards || []).map(sx).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (o.length > 0 ? s(e, o[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        c = R.useCallback(function(e, n, r, o) {
                            var i = {
                                name: e,
                                delta: n,
                                target: r,
                                should: o,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;)(0, Z._)(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(i), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== i
                                })
                            }, 1)
                        }, []),
                        u = R.useCallback(function(e) {
                            n.current = sg(e), r.current = void 0
                        }, []),
                        f = R.useCallback(function(t) {
                            c(t.type, sb(t), t.target, s(t, e.lockRef.current))
                        }, []),
                        d = R.useCallback(function(t) {
                            c(t.type, sg(t), t.target, s(t, e.lockRef.current))
                        }, []);
                    R.useEffect(function() {
                        return sE.push(i), e.setCallbacks({
                                onScrollCapture: f,
                                onWheelCapture: f,
                                onTouchMoveCapture: d
                            }), document.addEventListener("wheel", l, sd), document.addEventListener("touchmove", l, sd), document.addEventListener("touchstart", u, sd),
                            function() {
                                sE = sE.filter(function(e) {
                                    return e !== i
                                }), document.removeEventListener("wheel", l, sd), document.removeEventListener("touchmove", l, sd), document.removeEventListener("touchstart", u, sd)
                            }
                    }, []);
                    var p = e.removeScrollBar,
                        h = e.inert;
                    return R.createElement(R.Fragment, null, h ? R.createElement(i, {
                        styles: "\n  .block-interactivity-".concat(o, " {pointer-events: none;}\n  .allow-interactivity-").concat(o, " {pointer-events: all;}\n")
                    }) : null, p ? R.createElement(sc, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, a5.useMedium(h), a8),
                sP = R.forwardRef(function(e, t) {
                    return R.createElement(a6, aZ({}, e, {
                        ref: t,
                        sideCar: sS
                    }))
                });
            sP.classNames = a6.classNames;
            var sA = new WeakMap,
                sC = new WeakMap,
                sk = {},
                sO = 0,
                sN = function(e) {
                    return e && (e.host || sN(e.parentNode))
                },
                sR = function(e, t, n, r) {
                    var o = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = sN(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    sk[n] || (sk[n] = new WeakMap);
                    var i = sk[n],
                        a = [],
                        s = new Set,
                        l = new Set(o),
                        c = function(e) {
                            !e || s.has(e) || (s.add(e), c(e.parentNode))
                        };
                    o.forEach(c);
                    var u = function(e) {
                        !e || l.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (s.has(e)) u(e);
                            else try {
                                var t = e.getAttribute(r),
                                    o = null !== t && "false" !== t,
                                    l = (sA.get(e) || 0) + 1,
                                    c = (i.get(e) || 0) + 1;
                                sA.set(e, l), i.set(e, c), a.push(e), 1 === l && o && sC.set(e, !0), 1 === c && e.setAttribute(n, "true"), o || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return u(t), s.clear(), sO++,
                        function() {
                            a.forEach(function(e) {
                                var t = sA.get(e) - 1,
                                    o = i.get(e) - 1;
                                sA.set(e, t), i.set(e, o), t || (sC.has(e) || e.removeAttribute(r), sC.delete(e)), o || e.removeAttribute(n)
                            }), --sO || (sA = new WeakMap, sA = new WeakMap, sC = new WeakMap, sk = {})
                        }
                },
                s_ = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        o = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return o ? (r.push.apply(r, Array.from(o.querySelectorAll("[aria-live], script"))), sR(r, o, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                sT = "Dialog",
                sI = G(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return R.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return R.useMemo(function() {
                                    return L({}, "__scope".concat(e), z(F({}, n), L({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var o = R.createContext(r),
                            i = n.length;
                        n = en(n).concat([r]);
                        var a = function(t) {
                            var n, r = t.scope,
                                a = t.children,
                                s = ev(t, ["scope", "children"]),
                                l = (null == r || null == (n = r[e]) ? void 0 : n[i]) || o,
                                c = R.useMemo(function() {
                                    return s
                                }, Object.values(s));
                            return (0, N.jsx)(l.Provider, {
                                value: c,
                                children: a
                            })
                        };
                        return a.displayName = t + "Provider", [a, function(n, a) {
                            var s, l = (null == a || null == (s = a[e]) ? void 0 : s[i]) || o,
                                c = R.useContext(l);
                            if (c) return c;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, aM.apply(void 0, [r].concat(en(t)))]
                }(sT), 2),
                sM = sI[0];
            sI[1];
            var sj = G(sM(sT), 2),
                sB = sj[0],
                sD = sj[1],
                sL = function(e) {
                    var t, n, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g = e.__scopeDialog,
                        b = e.children,
                        x = e.open,
                        w = e.defaultOpen,
                        E = e.onOpenChange,
                        S = e.modal,
                        P = R.useRef(null),
                        A = R.useRef(null),
                        C = G((c = (l = {
                            prop: x,
                            defaultProp: w,
                            onChange: E
                        }).prop, p = (d = G((n = (t = {
                            defaultProp: l.defaultProp,
                            onChange: f = void 0 === (u = l.onChange) ? function() {} : u
                        }).defaultProp, r = t.onChange, i = G(o = R.useState(n), 1)[0], a = R.useRef(i), s = aF(r), R.useEffect(function() {
                            a.current !== i && (s(i), a.current = i)
                        }, [i, a, s]), o), 2))[0], h = d[1], m = (y = void 0 !== c) ? c : p, v = aF(f), [m, R.useCallback(function(e) {
                            if (y) {
                                var t = "function" == typeof e ? e(c) : e;
                                t !== c && v(t)
                            } else h(e)
                        }, [y, c, h, v])]), 2),
                        k = C[0],
                        O = C[1];
                    return (0, N.jsx)(sB, {
                        scope: g,
                        triggerRef: P,
                        contentRef: A,
                        contentId: aL(),
                        titleId: aL(),
                        descriptionId: aL(),
                        open: void 0 !== k && k,
                        onOpenChange: O,
                        onOpenToggle: R.useCallback(function() {
                            return O(function(e) {
                                return !e
                            })
                        }, [O]),
                        modal: void 0 === S || S,
                        children: b
                    })
                };
            sL.displayName = sT;
            var sF = "DialogTrigger";
            R.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = ev(e, ["__scopeDialog"]),
                    o = sD(sF, n),
                    i = aI(t, o.triggerRef);
                return (0, N.jsx)(az.button, z(F({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": o.open,
                    "aria-controls": o.contentId,
                    "data-state": s6(o.open)
                }, r), {
                    ref: i,
                    onClick: aR(e.onClick, o.onOpenToggle)
                }))
            }).displayName = sF;
            var sH = "DialogPortal",
                sU = G(sM(sH, {
                    forceMount: void 0
                }), 2),
                sV = sU[0],
                sW = sU[1],
                sG = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        o = e.container,
                        i = sD(sH, t);
                    return (0, N.jsx)(sV, {
                        scope: t,
                        forceMount: n,
                        children: R.Children.map(r, function(e) {
                            return (0, N.jsx)(aq, {
                                present: n || i.open,
                                children: (0, N.jsx)(aK, {
                                    asChild: !0,
                                    container: o,
                                    children: e
                                })
                            })
                        })
                    })
                };
            sG.displayName = sH;
            var sz = "DialogOverlay",
                sK = R.forwardRef(function(e, t) {
                    var n = sW(sz, e.__scopeDialog),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        i = ev(e, ["forceMount"]),
                        a = sD(sz, e.__scopeDialog);
                    return a.modal ? (0, N.jsx)(aq, {
                        present: o || a.open,
                        children: (0, N.jsx)(s$, z(F({}, i), {
                            ref: t
                        }))
                    }) : null
                });
            sK.displayName = sz;
            var sq = aV("DialogOverlay.RemoveScroll"),
                s$ = R.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ev(e, ["__scopeDialog"]),
                        o = sD(sz, n);
                    return (0, N.jsx)(sP, {
                        as: sq,
                        allowPinchZoom: !0,
                        shards: [o.contentRef],
                        children: (0, N.jsx)(az.div, z(F({
                            "data-state": s6(o.open)
                        }, r), {
                            ref: t,
                            style: F({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                sX = "DialogContent",
                sZ = R.forwardRef(function(e, t) {
                    var n = sW(sX, e.__scopeDialog),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        i = ev(e, ["forceMount"]),
                        a = sD(sX, e.__scopeDialog);
                    return (0, N.jsx)(aq, {
                        present: o || a.open,
                        children: a.modal ? (0, N.jsx)(sY, z(F({}, i), {
                            ref: t
                        })) : (0, N.jsx)(sJ, z(F({}, i), {
                            ref: t
                        }))
                    })
                });
            sZ.displayName = sX;
            var sY = R.forwardRef(function(e, t) {
                    var n = sD(sX, e.__scopeDialog),
                        r = R.useRef(null),
                        o = aI(t, n.contentRef, r);
                    return R.useEffect(function() {
                        var e = r.current;
                        if (e) return s_(e)
                    }, []), (0, N.jsx)(sQ, z(F({}, e), {
                        ref: o,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: aR(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: aR(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: aR(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                sJ = R.forwardRef(function(e, t) {
                    var n = sD(sX, e.__scopeDialog),
                        r = R.useRef(!1),
                        o = R.useRef(!1);
                    return (0, N.jsx)(sQ, z(F({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var i, a;
                            null == (i = e.onCloseAutoFocus) || i.call(e, t), t.defaultPrevented || (r.current || null == (a = n.triggerRef.current) || a.focus(), t.preventDefault()), r.current = !1, o.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (i = e.onInteractOutside) || i.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (o.current = !0));
                            var i, a, s = t.target;
                            (null == (a = n.triggerRef.current) ? void 0 : a.contains(s)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && o.current && t.preventDefault()
                        }
                    }))
                }),
                sQ = R.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        o = e.onOpenAutoFocus,
                        i = e.onCloseAutoFocus,
                        a = ev(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        s = sD(sX, n),
                        l = R.useRef(null),
                        c = aI(t, l);
                    return (0, aX.useFocusGuards)(), (0, N.jsxs)(N.Fragment, {
                        children: [(0, N.jsx)(aU.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: o,
                            onUnmountAutoFocus: i,
                            children: (0, N.jsx)(aH.DismissableLayer, z(F({
                                role: "dialog",
                                id: s.contentId,
                                "aria-describedby": s.descriptionId,
                                "aria-labelledby": s.titleId,
                                "data-state": s6(s.open)
                            }, a), {
                                ref: c,
                                onDismiss: function() {
                                    return s.onOpenChange(!1)
                                }
                            }))
                        }), (0, N.jsxs)(N.Fragment, {
                            children: [(0, N.jsx)(s9, {
                                titleId: s.titleId
                            }), (0, N.jsx)(le, {
                                contentRef: l,
                                descriptionId: s.descriptionId
                            })]
                        })]
                    })
                }),
                s0 = "DialogTitle",
                s1 = R.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ev(e, ["__scopeDialog"]),
                        o = sD(s0, n);
                    return (0, N.jsx)(az.h2, z(F({
                        id: o.titleId
                    }, r), {
                        ref: t
                    }))
                });
            s1.displayName = s0;
            var s2 = "DialogDescription";
            R.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = ev(e, ["__scopeDialog"]),
                    o = sD(s2, n);
                return (0, N.jsx)(az.p, z(F({
                    id: o.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = s2;
            var s5 = "DialogClose",
                s3 = R.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ev(e, ["__scopeDialog"]),
                        o = sD(s5, n);
                    return (0, N.jsx)(az.button, z(F({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: aR(e.onClick, function() {
                            return o.onOpenChange(!1)
                        })
                    }))
                });

            function s6(e) {
                return e ? "open" : "closed"
            }
            s3.displayName = s5;
            var s8 = "DialogTitleWarning",
                s4 = G((y = {
                    contentName: sX,
                    titleName: s0,
                    docsSlug: "dialog"
                }, m = R.createContext(y), (v = function(e) {
                    var t = e.children,
                        n = ev(e, ["children"]),
                        r = R.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, N.jsx)(m.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = s8 + "Provider", [v, function(e) {
                    var t = R.useContext(m);
                    if (t) return t;
                    if (void 0 !== y) return y;
                    throw Error("`".concat(e, "` must be used within `").concat(s8, "`"))
                }]), 2),
                s7 = (s4[0], s4[1]),
                s9 = function(e) {
                    var t = e.titleId,
                        n = s7(s8),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return R.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                le = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = s7("DialogDescriptionWarning"),
                        o = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return R.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(o))
                    }, [o, t, n]), null
                },
                lt = Symbol("radix.slottable");

            function ln(e) {
                return R.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === lt
            }
            var lr = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, o, i, a, s = (n = o = "Primitive.".concat(t), (r = R.forwardRef(function(e, t) {
                            var n = e.children,
                                r = ev(e, ["children"]);
                            if (R.isValidElement(n)) {
                                var o, i, a, s, l, c = (l = (s = null == (i = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in s && s.isReactWarning) ? o.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                                    u = function(e, t) {
                                        var n = F({}, t);
                                        for (var r in t) ! function(r) {
                                            var o = e[r],
                                                i = t[r];
                                            /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = i.apply(void 0, en(t));
                                                return o.apply(void 0, en(t)), r
                                            } : o && (n[r] = o) : "style" === r ? n[r] = F({}, o, i) : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                                        }(r);
                                        return F({}, e, n)
                                    }(r, n.props);
                                return n.type !== R.Fragment && (u.ref = t ? aT(t, c) : c), R.cloneElement(n, u)
                            }
                            return R.Children.count(n) > 1 ? R.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), i = r, (a = R.forwardRef(function(e, t) {
                            var n = e.children,
                                r = ev(e, ["children"]),
                                o = R.Children.toArray(n),
                                a = o.find(ln);
                            if (a) {
                                var s = a.props.children,
                                    l = o.map(function(e) {
                                        return e !== a ? e : R.Children.count(s) > 1 ? R.Children.only(null) : R.isValidElement(s) ? s.props.children : null
                                    });
                                return (0, N.jsx)(i, z(F({}, r), {
                                    ref: t,
                                    children: R.isValidElement(s) ? R.cloneElement(s, void 0, l) : null
                                }))
                            }
                            return (0, N.jsx)(i, z(F({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(o, ".Slot"), a),
                        l = R.forwardRef(function(e, n) {
                            var r = e.asChild,
                                o = ev(e, ["asChild"]),
                                i = r ? s : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, N.jsx)(i, z(F({}, o), {
                                ref: n
                            }))
                        });
                    return l.displayName = "Primitive.".concat(t), z(F({}, e), L({}, t, l))
                }, {}),
                lo = Object.freeze({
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
                li = R.forwardRef(function(e, t) {
                    return (0, N.jsx)(lr.span, z(F({}, e), {
                        ref: t,
                        style: F({}, lo, e.style)
                    }))
                });
            li.displayName = "VisuallyHidden";
            var la = (0, R.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                ls = function() {
                    var e = (0, R.useContext)(la);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                ll = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                lc = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                lu = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                lf = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        o = e.size,
                        i = e.type,
                        a = void 0 === i ? "Default" : i,
                        s = e.isModal,
                        l = e.hasCloseAffordance,
                        c = e.closeLabel,
                        u = e.hasMarginTop,
                        f = void 0 === u || u,
                        d = e.hasMarginBottom,
                        p = void 0 === d || d,
                        h = e.hasDescription,
                        y = void 0 !== h && h,
                        m = e.experimentalDisablePointerEventsStylingOnBody,
                        v = void 0 !== m && m,
                        g = (0, R.useMemo)(function() {
                            return {
                                size: o,
                                isModal: s,
                                type: a,
                                hasCloseAffordance: l,
                                closeLabel: c,
                                hasMarginTop: f,
                                hasMarginBottom: p,
                                hasDescription: y
                            }
                        }, [o, s, a, l, c, f, p, y]);
                    return (0, R.useEffect)(function() {
                        v && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [v, t]), _().createElement(la.Provider, {
                        value: g
                    }, _().createElement(sL, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            lf.displayName = "Dialog";
            var ld = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    o = e.overlayClassName,
                    i = e.overlayStyle,
                    a = e.onOpenAutoFocus,
                    s = ev(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    l = ls(),
                    c = l.size,
                    u = l.isModal,
                    f = l.hasCloseAffordance,
                    d = l.closeLabel,
                    p = l.hasDescription,
                    h = aw("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", u && "bg-common-backdrop", o),
                    y = aw("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return _().createElement(aE.Provider, {
                    value: null
                }, _().createElement(sG, null, _().createElement(sK, {
                    className: h,
                    style: i
                }, _().createElement(sZ, F({
                    className: y,
                    "data-size": c,
                    style: r,
                    onOpenAutoFocus: a
                }, !p && {
                    "aria-describedby": void 0
                }, s), f && _().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, _().createElement(s3, {
                    asChild: !0
                }, _().createElement(aN, {
                    variant: "OverMedia",
                    size: c,
                    isCircular: !0,
                    "aria-label": d
                }))), t))))
            };
            ld.displayName = "DialogContent";
            var lp = function(e) {
                var t = e.children,
                    n = e.className,
                    r = ev(e, ["children", "className"]),
                    o = ls(),
                    i = o.size,
                    a = o.hasMarginTop,
                    s = o.hasMarginBottom,
                    l = aw(ll[i], a && lc[i], s && lu[i], n);
                return _().createElement("div", F({
                    className: l
                }, r), t)
            };
            lp.displayName = "DialogBody";
            var lh = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    o = ev(e, ["children", "className", "hidden"]),
                    i = _().createElement(s1, F({
                        className: aw("content-emphasis", n)
                    }, o), t);
                return r ? _().createElement(li, null, i) : i
            };
            lh.displayName = "DialogTitle";
            var ly = "CLOSE_PHONE_NUMBER_MODAL",
                lm = "SET_ERROR_MESSAGE",
                lv = "SET_PHONE_NUMBER",
                lg = "SET_COUNTRY",
                lb = "SET_PAGE",
                lx = "SET_PHONE_VERIFICATION_STATUS",
                lw = "SET_PREFIX_OPTIONS_LIST",
                lE = "SET_LOGGING_VALUES",
                lS = "SET_DISCOVERABILITY_CONSENT_PREFILL",
                lP = "opacity-[0.5]",
                lA = function(e) {
                    var t = e.width,
                        n = e.height;
                    return _().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, _().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                lC = Symbol.for("react.lazy"),
                lk = R[" use ".trim().toString()];

            function lO(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, $._)(e)) === "object" && "$$typeof" in e && e.$$typeof === lC && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, $._)(t)) === "object" && null !== t && "then" in t
            }
            var lN = ((o = R.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ev(e, ["children"]);
                    if (lO(n) && "function" == typeof lk && (n = lk(n._payload)), R.isValidElement(n)) {
                        var o, i, a, s, l, c = (l = (s = null == (i = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in s && s.isReactWarning) ? o.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                            u = function(e, t) {
                                var n = F({}, t);
                                for (var r in t) ! function(r) {
                                    var o = e[r],
                                        i = t[r];
                                    /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = i.apply(void 0, en(t));
                                        return o.apply(void 0, en(t)), r
                                    } : o && (n[r] = o) : "style" === r ? n[r] = F({}, o, i) : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                                }(r);
                                return F({}, e, n)
                            }(r, n.props);
                        return n.type !== R.Fragment && (u.ref = t ? aT(t, c) : c), R.cloneElement(n, u)
                    }
                    return R.Children.count(n) > 1 ? R.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), g = o, (b = R.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ev(e, ["children"]);
                    lO(n) && "function" == typeof lk && (n = lk(n._payload));
                    var o = R.Children.toArray(n),
                        i = o.find(l_);
                    if (i) {
                        var a = i.props.children,
                            s = o.map(function(e) {
                                return e !== i ? e : R.Children.count(a) > 1 ? R.Children.only(null) : R.isValidElement(a) ? a.props.children : null
                            });
                        return (0, N.jsx)(g, z(F({}, r), {
                            ref: t,
                            children: R.isValidElement(a) ? R.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, N.jsx)(g, z(F({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), b),
                lR = Symbol("radix.slottable");

            function l_(e) {
                return R.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === lR
            }
            var lT = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                lI = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                lM = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                lj = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                lB = (0, R.forwardRef)(function(e, t) {
                    var n, r, o = eb([e, t]),
                        i = o[0],
                        a = o.slice(1),
                        s = i.children,
                        l = i.className,
                        c = i.style,
                        u = i.isDisabled,
                        f = void 0 !== u && u,
                        d = i.isLoading,
                        p = void 0 !== d && d,
                        h = i.icon,
                        y = i.size,
                        m = i.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        g = i.asChild,
                        b = ev(i, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        x = G(a, 1)[0],
                        w = (0, R.useContext)(aE),
                        E = null != (n = null != (r = null == w ? void 0 : w.size) ? r : y) ? n : "Large",
                        S = aw("foundation-web-button", f ? lP : [aS, "cursor-pointer"], "relative clip flex items-center justify-center stroke-none padding-y-none select-none", lI[E], f ? lj[v] : lM[v], (null == w ? void 0 : w.fill) ? "fill basis-0" : null, l),
                        P = F({
                            textDecoration: "none"
                        }, c),
                        A = function(e) {
                            return _().createElement(_().Fragment, null, _().createElement(aP, null), p && _().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, _().createElement(lA, {
                                width: lT[E],
                                height: lT[E]
                            })), _().createElement("span", {
                                className: aw("flex items-center min-width-0", "Large" === E || "Medium" === E ? "gap-small" : "gap-xsmall", p && "invisible")
                            }, h && _().createElement(aC, {
                                name: h,
                                size: E
                            }), _().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        b.as;
                        var C = ev(b, ["as"]),
                            k = _().Children.only(s);
                        return _().createElement(lN, z(F({
                            ref: x
                        }, C), {
                            className: S,
                            style: P,
                            "aria-disabled": f || void 0
                        }), _().cloneElement(k, {}, A(k.props.children)))
                    }
                    if ("a" === b.as) {
                        b.as;
                        var O = b.href,
                            N = ev(b, ["as", "href"]);
                        return _().createElement("a", z(F({
                            ref: x
                        }, N), {
                            "aria-disabled": f,
                            href: f ? void 0 : O,
                            className: S,
                            style: P
                        }), A(s))
                    }
                    b.as;
                    var T = ev(b, ["as"]);
                    return _().createElement("button", z(F({
                        ref: x,
                        type: "button"
                    }, T), {
                        disabled: f,
                        className: S,
                        style: P
                    }), A(s))
                }),
                lD = "ADD_PHONE_NUMBER_PAGE",
                lL = "VERIFY_PHONE_NUMBER_PAGE",
                lF = "ADD_PHONE_SUCCESS_PAGE",
                lH = "DELETE_PHONE_CONFIRM_PAGE",
                lU = "PHONE_DISCOVERABILITY_CONSENT_V2_PAGE",
                lV = "verificationUpsell",
                lW = {
                    phoneNumberModalDismissed: {
                        name: "phoneNumberModalDismissed",
                        type: ig.eventTypes.modalAction,
                        context: lV,
                        params: {
                            aType: "dismissed"
                        }
                    },
                    phoneNumberModalShown: {
                        name: "phoneNumberModalShown",
                        type: ig.eventTypes.modalAction,
                        context: lV,
                        params: {
                            aType: "shown"
                        }
                    },
                    phoneNumberModalErrorShown: {
                        name: "phoneNumberModalErrorShown",
                        type: ig.eventTypes.modalAction,
                        context: lV,
                        params: {
                            aType: "shown",
                            field: "errorMessage"
                        }
                    },
                    addPhonePrefixPressed: {
                        name: "addPhonePrefixPressed",
                        type: ig.eventTypes.formInteraction,
                        context: lV,
                        params: {
                            aType: "focus",
                            field: "countryPrefix"
                        }
                    },
                    addPhonePhoneNumberPressed: {
                        name: "addPhonePhoneNumberPressed",
                        type: ig.eventTypes.formInteraction,
                        context: lV,
                        params: {
                            aType: "focus",
                            field: "phoneNumber"
                        }
                    },
                    addPhoneContinuePressed: {
                        name: "addPhoneContinuePressed",
                        type: ig.eventTypes.formInteraction,
                        context: lV,
                        params: {
                            btn: "continue"
                        }
                    },
                    verifyPhoneChangePhoneNumberPressed: {
                        name: "verifyPhoneChangePhoneNumberPressed",
                        type: ig.eventTypes.formInteraction,
                        context: lV,
                        params: {
                            btn: "changePhoneNumber"
                        }
                    },
                    verifyPhoneCodeFieldPressed: {
                        name: "verifyPhoneCodeFieldPressed",
                        type: ig.eventTypes.formInteraction,
                        context: lV,
                        params: {
                            aType: "focus",
                            field: "verificationCode"
                        }
                    },
                    verifyPhoneContinuePressed: {
                        name: "verifyPhoneContinuePressed",
                        type: ig.eventTypes.formInteraction,
                        context: lV,
                        params: {
                            btn: "continue"
                        }
                    },
                    verifyPhoneResendPressed: {
                        name: "verifyPhoneResendPressed",
                        type: ig.eventTypes.formInteraction,
                        context: lV,
                        params: {
                            btn: "resendCode"
                        }
                    },
                    phoneAddedDonePressed: {
                        name: "phoneAddedDonePressed",
                        type: ig.eventTypes.formInteraction,
                        context: lV,
                        params: {
                            btn: "done"
                        }
                    }
                },
                lG = {
                    isOpen: !0,
                    pageName: lD,
                    errorMessage: "",
                    origin: ih,
                    phone: "",
                    isPhoneVerified: !1,
                    phonePrefixPickerIndex: 0,
                    phonePrefixOptionsList: [],
                    shouldDiscoverabilityConsentDefaultYes: !1
                },
                lz = (0, R.createContext)({
                    phoneUpsellState: lG,
                    dispatch: function() {}
                }),
                lK = function(e, t) {
                    switch (t.type) {
                        case lv:
                            return z(F({}, e), {
                                phone: t.phone,
                                errorMessage: ""
                            });
                        case lg:
                            return z(F({}, e), {
                                phonePrefixPickerIndex: t.phonePrefixPickerIndex,
                                errorMessage: ""
                            });
                        case lm:
                            return z(F({}, e), {
                                errorMessage: t.errorMessage
                            });
                        case lb:
                            return z(F({}, e), {
                                errorMessage: "",
                                pageName: t.pageName
                            });
                        case lx:
                            return z(F({}, e), {
                                isPhoneVerified: t.isPhoneVerified
                            });
                        case lS:
                            var n;
                            return z(F({}, e), {
                                shouldPrefillAffirmativeDiscoverabilityConsent: null != (n = null == t ? void 0 : t.shouldPrefillAffirmativeDiscoverabilityConsent) && n
                            });
                        case lw:
                            return z(F({}, e), {
                                phonePrefixOptionsList: t.phonePrefixOptionsList
                            });
                        case lE:
                            return z(F({}, e), {
                                origin: t.origin
                            });
                        case ly:
                            return z(F({}, lG), {
                                isOpen: !1,
                                errorMessage: ""
                            });
                        default:
                            return lG
                    }
                },
                lq = function(e) {
                    var t = e.children,
                        n = G((0, R.useReducer)(lK, lG), 2),
                        r = n[0],
                        o = n[1];
                    return (0, N.jsx)(lz.Provider, {
                        value: {
                            phoneUpsellState: r,
                            dispatch: o
                        },
                        children: t
                    })
                };

            function l$() {
                return (0, R.useContext)(lz)
            }
            var lX = function() {
                    var e;
                    return e = {
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(o4, "/phone-number-api/v1/phone-prefix-list")
                    }, is.get(e).then(function(e) {
                        var t, n, r = e.find(function(e) {
                                return !0 === e.isDefault
                            }),
                            o = null != (t = null == r ? void 0 : r.code) ? t : "US";
                        return e.filter(function(e) {
                            return e.code !== o || (n = e, !1)
                        }), n && e.unshift(n), e
                    }, function() {
                        return []
                    })
                },
                lZ = function(e) {
                    var t = e.phone,
                        n = e.prefix,
                        r = e.countryCode;
                    return is.post({
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(o7, "/v1/phone")
                    }, {
                        countryCode: r,
                        prefix: n,
                        phone: t
                    })
                },
                lY = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "";
                    return is.post({
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(o7, "/v1/phone/verify")
                    }, {
                        code: e
                    })
                },
                lJ = function(e) {
                    var t = e;
                    return t || (t = {}), is.post({
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(o7, "/v1/phone/resend")
                    }, t).then(function() {
                        return !0
                    }, function(e) {
                        return !1
                    })
                },
                lQ = "Response.TooManyVerificationAttempts",
                l0 = "Response.ErrorTryAgain",
                l1 = function(e) {
                    switch (e) {
                        case 3:
                            return "Response.PhoneNumberAlreadyLinked";
                        case 6:
                            return lQ;
                        case 2:
                            return "Response.ErrorPhoneFormatInvalid";
                        case 8:
                            return "Response.InvalidPhoneNumberError";
                        case 9:
                            return "Response.PhoneHasTooManyAssociatedAccounts";
                        default:
                            return l0
                    }
                },
                l2 = function(e) {
                    switch (e) {
                        case 6:
                            return lQ;
                        case 7:
                            return "Message.InvalidSmsCode";
                        default:
                            return l0
                    }
                },
                l5 = function(e) {
                    switch (e) {
                        case lD:
                            return "addPhone";
                        case lL:
                            return "verifyPhone";
                        case lF:
                            return "phoneAdded";
                        case lU:
                            return "discoverabilityConsent";
                        default:
                            return ""
                    }
                },
                l3 = function(e) {
                    var t = e.translate,
                        n = l$().phoneUpsellState;
                    return (0, N.jsx)("div", {
                        className: "phone-upsell-error-text text-body-small content-system-alert",
                        children: n.errorMessage ? t.dynamic(n.errorMessage) : null
                    })
                },
                l6 = 0,
                l8 = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                        t = (0, R.useRef)();
                    return t.current || (l6 += 1, t.current = "".concat(e).concat(l6)), t.current
                };

            function l4() {
                return _().createElement("span", {
                    className: "foundation-web-beak"
                })
            }
            var l7 = function(e) {
                var t, n = window.getComputedStyle(e);
                return (t = Math).max.apply(t, en([n.borderTopLeftRadius, n.borderTopRightRadius, n.borderBottomRightRadius, n.borderBottomLeftRadius].map(function(e) {
                    return Number.parseFloat(e) || 0
                })))
            };

            function l9(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    o = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === o || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function ce(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function ct() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = ce(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : ce(t[e], null)
                        }
                    }
                }
            }

            function cn() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return R.useCallback(ct.apply(void 0, en(t)), t)
            }

            function cr(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return R.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return R.useMemo(function() {
                                return L({}, "__scope".concat(e), z(F({}, n), L({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var o = R.createContext(r),
                        i = n.length;
                    n = en(n).concat([r]);
                    var a = function(t) {
                        var n, r = t.scope,
                            a = t.children,
                            s = ev(t, ["scope", "children"]),
                            l = (null == r || null == (n = r[e]) ? void 0 : n[i]) || o,
                            c = R.useMemo(function() {
                                return s
                            }, Object.values(s));
                        return (0, N.jsx)(l.Provider, {
                            value: c,
                            children: a
                        })
                    };
                    return a.displayName = t + "Provider", [a, function(n, a) {
                        var s, l = (null == a || null == (s = a[e]) ? void 0 : s[i]) || o,
                            c = R.useContext(l);
                        if (c) return c;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, co.apply(void 0, [r].concat(en(t)))]
            }

            function co() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var o = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                o = n.scopeName;
                            return F({}, e, r(t)["__scope".concat(o)])
                        }, {});
                        return R.useMemo(function() {
                            return L({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return o.scopeName = r.scopeName, o
            }
            var ci = (null == (O = globalThis) ? void 0 : O.document) ? R.useLayoutEffect : function() {},
                ca = R["useId".toString()] || function() {},
                cs = 0,
                cl = ["top", "right", "bottom", "left"],
                cc = Math.min,
                cu = Math.max,
                cf = Math.round,
                cd = Math.floor,
                cp = function(e) {
                    return {
                        x: e,
                        y: e
                    }
                },
                ch = {
                    left: "right",
                    right: "left",
                    bottom: "top",
                    top: "bottom"
                },
                cy = {
                    start: "end",
                    end: "start"
                };

            function cm(e, t) {
                return "function" == typeof e ? e(t) : e
            }

            function cv(e) {
                return e.split("-")[0]
            }

            function cg(e) {
                return e.split("-")[1]
            }

            function cb(e) {
                return "x" === e ? "y" : "x"
            }

            function cx(e) {
                return "y" === e ? "height" : "width"
            }
            var cw = new Set(["top", "bottom"]);

            function cE(e) {
                return cw.has(cv(e)) ? "y" : "x"
            }

            function cS(e) {
                return e.replace(/start|end/g, function(e) {
                    return cy[e]
                })
            }
            var cP = ["left", "right"],
                cA = ["right", "left"],
                cC = ["top", "bottom"],
                ck = ["bottom", "top"];

            function cO(e) {
                return e.replace(/left|right|bottom|top/g, function(e) {
                    return ch[e]
                })
            }

            function cN(e) {
                return "number" != typeof e ? F({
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

            function cR(e) {
                var t = e.x,
                    n = e.y,
                    r = e.width,
                    o = e.height;
                return {
                    width: r,
                    height: o,
                    top: n,
                    left: t,
                    right: t + r,
                    bottom: n + o,
                    x: t,
                    y: n
                }
            }

            function c_(e, t, n) {
                var r, o = e.reference,
                    i = e.floating,
                    a = cE(t),
                    s = cb(cE(t)),
                    l = cx(s),
                    c = cv(t),
                    u = "y" === a,
                    f = o.x + o.width / 2 - i.width / 2,
                    d = o.y + o.height / 2 - i.height / 2,
                    p = o[l] / 2 - i[l] / 2;
                switch (c) {
                    case "top":
                        r = {
                            x: f,
                            y: o.y - i.height
                        };
                        break;
                    case "bottom":
                        r = {
                            x: f,
                            y: o.y + o.height
                        };
                        break;
                    case "right":
                        r = {
                            x: o.x + o.width,
                            y: d
                        };
                        break;
                    case "left":
                        r = {
                            x: o.x - i.width,
                            y: d
                        };
                        break;
                    default:
                        r = {
                            x: o.x,
                            y: o.y
                        }
                }
                switch (cg(t)) {
                    case "start":
                        r[s] -= p * (n && u ? -1 : 1);
                        break;
                    case "end":
                        r[s] += p * (n && u ? -1 : 1)
                }
                return r
            }

            function cT(e, t) {
                return ow(function() {
                    var n, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P, A, C, k, O, N, R, _, T;
                    return oE(this, function(I) {
                        switch (I.label) {
                            case 0:
                                return void 0 === t && (t = {}), r = e.x, o = e.y, i = e.platform, a = e.rects, s = e.elements, l = e.strategy, f = void 0 === (u = (c = cm(t, e)).boundary) ? "clippingAncestors" : u, p = void 0 === (d = c.rootBoundary) ? "viewport" : d, y = void 0 === (h = c.elementContext) ? "floating" : h, v = void 0 !== (m = c.altBoundary) && m, b = cN(void 0 === (g = c.padding) ? 0 : g), x = "floating" === y ? "reference" : "floating", w = s[v ? x : y], S = i.getClippingRect, P = {}, [4, null == i.isElement ? void 0 : i.isElement(w)];
                            case 1:
                                if (!(null == (n = I.sent()) || n)) return [3, 2];
                                return A = w, [3, 5];
                            case 2:
                                if (C = w.contextElement) return [3, 4];
                                return [4, null == i.getDocumentElement ? void 0 : i.getDocumentElement(s.floating)];
                            case 3:
                                C = I.sent(), I.label = 4;
                            case 4:
                                A = C, I.label = 5;
                            case 5:
                                return [4, S.apply(i, [(P.element = A, P.boundary = f, P.rootBoundary = p, P.strategy = l, P)])];
                            case 6:
                                return E = cR.apply(void 0, [I.sent()]), k = "floating" === y ? {
                                    x: r,
                                    y: o,
                                    width: a.floating.width,
                                    height: a.floating.height
                                } : a.reference, [4, null == i.getOffsetParent ? void 0 : i.getOffsetParent(s.floating)];
                            case 7:
                                return O = I.sent(), [4, null == i.isElement ? void 0 : i.isElement(O)];
                            case 8:
                                if (!I.sent()) return [3, 10];
                                return [4, null == i.getScale ? void 0 : i.getScale(O)];
                            case 9:
                                return R = I.sent() || {
                                    x: 1,
                                    y: 1
                                }, [3, 11];
                            case 10:
                                R = {
                                    x: 1,
                                    y: 1
                                }, I.label = 11;
                            case 11:
                                if (N = R, !i.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                                return [4, i.convertOffsetParentRelativeRectToViewportRelativeRect({
                                    elements: s,
                                    rect: k,
                                    offsetParent: O,
                                    strategy: l
                                })];
                            case 12:
                                return T = I.sent(), [3, 14];
                            case 13:
                                T = k, I.label = 14;
                            case 14:
                                return _ = cR.apply(void 0, [T]), [2, {
                                    top: (E.top - _.top + b.top) / N.y,
                                    bottom: (_.bottom - E.bottom + b.bottom) / N.y,
                                    left: (E.left - _.left + b.left) / N.x,
                                    right: (_.right - E.right + b.right) / N.x
                                }]
                        }
                    })
                })()
            }

            function cI(e, t) {
                return {
                    top: e.top - t.height,
                    right: e.right - t.width,
                    bottom: e.bottom - t.height,
                    left: e.left - t.width
                }
            }

            function cM(e) {
                return cl.some(function(t) {
                    return e[t] >= 0
                })
            }
            var cj = new Set(["left", "top"]);

            function cB() {
                return "u" > typeof window
            }

            function cD(e) {
                return cH(e) ? (e.nodeName || "").toLowerCase() : "#document"
            }

            function cL(e) {
                var t;
                return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
            }

            function cF(e) {
                var t;
                return null == (t = (cH(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
            }

            function cH(e) {
                return !!cB() && ((0, Z._)(e, Node) || (0, Z._)(e, cL(e).Node))
            }

            function cU(e) {
                return !!cB() && ((0, Z._)(e, Element) || (0, Z._)(e, cL(e).Element))
            }

            function cV(e) {
                return !!cB() && ((0, Z._)(e, HTMLElement) || (0, Z._)(e, cL(e).HTMLElement))
            }

            function cW(e) {
                return !(!cB() || "u" < typeof ShadowRoot) && ((0, Z._)(e, ShadowRoot) || (0, Z._)(e, cL(e).ShadowRoot))
            }
            var cG = new Set(["inline", "contents"]);

            function cz(e) {
                var t = c2(e),
                    n = t.overflow,
                    r = t.overflowX,
                    o = t.overflowY,
                    i = t.display;
                return /auto|scroll|overlay|hidden|clip/.test(n + o + r) && !cG.has(i)
            }
            var cK = new Set(["table", "td", "th"]),
                cq = [":popover-open", ":modal"];

            function c$(e) {
                return cq.some(function(t) {
                    try {
                        return e.matches(t)
                    } catch (e) {
                        return !1
                    }
                })
            }
            var cX = ["transform", "translate", "scale", "rotate", "perspective"],
                cZ = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
                cY = ["paint", "layout", "strict", "content"];

            function cJ(e) {
                var t = cQ(),
                    n = cU(e) ? c2(e) : e;
                return cX.some(function(e) {
                    return !!n[e] && "none" !== n[e]
                }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || cZ.some(function(e) {
                    return (n.willChange || "").includes(e)
                }) || cY.some(function(e) {
                    return (n.contain || "").includes(e)
                })
            }

            function cQ() {
                return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
            }
            var c0 = new Set(["html", "body", "#document"]);

            function c1(e) {
                return c0.has(cD(e))
            }

            function c2(e) {
                return cL(e).getComputedStyle(e)
            }

            function c5(e) {
                return cU(e) ? {
                    scrollLeft: e.scrollLeft,
                    scrollTop: e.scrollTop
                } : {
                    scrollLeft: e.scrollX,
                    scrollTop: e.scrollY
                }
            }

            function c3(e) {
                if ("html" === cD(e)) return e;
                var t = e.assignedSlot || e.parentNode || cW(e) && e.host || cF(e);
                return cW(t) ? t.host : t
            }

            function c6(e, t, n) {
                void 0 === t && (t = []), void 0 === n && (n = !0);
                var r, o = function e(t) {
                        var n = c3(t);
                        return c1(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : cV(n) && cz(n) ? n : e(n)
                    }(e),
                    i = o === (null == (r = e.ownerDocument) ? void 0 : r.body),
                    a = cL(o);
                if (i) {
                    var s = c8(a);
                    return t.concat(a, a.visualViewport || [], cz(o) ? o : [], s && n ? c6(s) : [])
                }
                return t.concat(o, c6(o, [], n))
            }

            function c8(e) {
                return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
            }

            function c4(e) {
                var t = c2(e),
                    n = parseFloat(t.width) || 0,
                    r = parseFloat(t.height) || 0,
                    o = cV(e),
                    i = o ? e.offsetWidth : n,
                    a = o ? e.offsetHeight : r,
                    s = cf(n) !== i || cf(r) !== a;
                return s && (n = i, r = a), {
                    width: n,
                    height: r,
                    $: s
                }
            }

            function c7(e) {
                return cU(e) ? e : e.contextElement
            }

            function c9(e) {
                var t = c7(e);
                if (!cV(t)) return cp(1);
                var n = t.getBoundingClientRect(),
                    r = c4(t),
                    o = r.width,
                    i = r.height,
                    a = r.$,
                    s = (a ? cf(n.width) : n.width) / o,
                    l = (a ? cf(n.height) : n.height) / i;
                return s && Number.isFinite(s) || (s = 1), l && Number.isFinite(l) || (l = 1), {
                    x: s,
                    y: l
                }
            }
            var ue = cp(0);

            function ut(e) {
                var t = cL(e);
                return cQ() && t.visualViewport ? {
                    x: t.visualViewport.offsetLeft,
                    y: t.visualViewport.offsetTop
                } : ue
            }

            function un(e, t, n, r) {
                void 0 === t && (t = !1), void 0 === n && (n = !1);
                var o, i = e.getBoundingClientRect(),
                    a = c7(e),
                    s = cp(1);
                t && (r ? cU(r) && (s = c9(r)) : s = c9(e));
                var l = (void 0 === (o = n) && (o = !1), r && (!o || r === cL(a)) && o) ? ut(a) : cp(0),
                    c = (i.left + l.x) / s.x,
                    u = (i.top + l.y) / s.y,
                    f = i.width / s.x,
                    d = i.height / s.y;
                if (a)
                    for (var p = cL(a), h = r && cU(r) ? cL(r) : r, y = p, m = c8(y); m && r && h !== y;) {
                        var v = c9(m),
                            g = m.getBoundingClientRect(),
                            b = c2(m),
                            x = g.left + (m.clientLeft + parseFloat(b.paddingLeft)) * v.x,
                            w = g.top + (m.clientTop + parseFloat(b.paddingTop)) * v.y;
                        c *= v.x, u *= v.y, f *= v.x, d *= v.y, c += x, u += w, m = c8(y = cL(m))
                    }
                return cR({
                    width: f,
                    height: d,
                    x: c,
                    y: u
                })
            }

            function ur(e, t) {
                var n = c5(e).scrollLeft;
                return t ? t.left + n : un(cF(e)).left + n
            }

            function uo(e, t) {
                var n = e.getBoundingClientRect();
                return {
                    x: n.left + t.scrollLeft - ur(e, n),
                    y: n.top + t.scrollTop
                }
            }
            var ui = new Set(["absolute", "fixed"]);

            function ua(e, t, n) {
                if ("viewport" === t) r = function(e, t) {
                    var n = cL(e),
                        r = cF(e),
                        o = n.visualViewport,
                        i = r.clientWidth,
                        a = r.clientHeight,
                        s = 0,
                        l = 0;
                    if (o) {
                        i = o.width, a = o.height;
                        var c = cQ();
                        (!c || c && "fixed" === t) && (s = o.offsetLeft, l = o.offsetTop)
                    }
                    var u = ur(r);
                    if (u <= 0) {
                        var f = r.ownerDocument,
                            d = f.body,
                            p = getComputedStyle(d),
                            h = "CSS1Compat" === f.compatMode && parseFloat(p.marginLeft) + parseFloat(p.marginRight) || 0,
                            y = Math.abs(r.clientWidth - d.clientWidth - h);
                        y <= 25 && (i -= y)
                    } else u <= 25 && (i += u);
                    return {
                        width: i,
                        height: a,
                        x: s,
                        y: l
                    }
                }(e, n);
                else if ("document" === t) o = cF(e), i = cF(o), a = c5(o), s = o.ownerDocument.body, l = cu(i.scrollWidth, i.clientWidth, s.scrollWidth, s.clientWidth), c = cu(i.scrollHeight, i.clientHeight, s.scrollHeight, s.clientHeight), u = -a.scrollLeft + ur(o), f = -a.scrollTop, "rtl" === c2(s).direction && (u += cu(i.clientWidth, s.clientWidth) - l), r = {
                    width: l,
                    height: c,
                    x: u,
                    y: f
                };
                else if (cU(t)) p = (d = un(t, !0, "fixed" === n)).top + t.clientTop, h = d.left + t.clientLeft, y = cV(t) ? c9(t) : cp(1), r = {
                    width: t.clientWidth * y.x,
                    height: t.clientHeight * y.y,
                    x: h * y.x,
                    y: p * y.y
                };
                else {
                    var r, o, i, a, s, l, c, u, f, d, p, h, y, m = ut(e);
                    r = {
                        x: t.x - m.x,
                        y: t.y - m.y,
                        width: t.width,
                        height: t.height
                    }
                }
                return cR(r)
            }

            function us(e, t, n) {
                var r = cV(t),
                    o = cF(t),
                    i = "fixed" === n,
                    a = un(e, !0, i, t),
                    s = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    l = cp(0);
                if (r || !r && !i)
                    if (("body" !== cD(t) || cz(o)) && (s = c5(t)), r) {
                        var c = un(t, !0, i, t);
                        l.x = c.x + t.clientLeft, l.y = c.y + t.clientTop
                    } else o && (l.x = ur(o));
                i && !r && o && (l.x = ur(o));
                var u = !o || r || i ? cp(0) : uo(o, s);
                return {
                    x: a.left + s.scrollLeft - l.x - u.x,
                    y: a.top + s.scrollTop - l.y - u.y,
                    width: a.width,
                    height: a.height
                }
            }

            function ul(e) {
                return "static" === c2(e).position
            }

            function uc(e, t) {
                if (!cV(e) || "fixed" === c2(e).position) return null;
                if (t) return t(e);
                var n = e.offsetParent;
                return cF(e) === n && (n = n.ownerDocument.body), n
            }

            function uu(e, t) {
                var n, r = cL(e);
                if (c$(e)) return r;
                if (!cV(e)) {
                    for (var o = c3(e); o && !c1(o);) {
                        if (cU(o) && !ul(o)) return o;
                        o = c3(o)
                    }
                    return r
                }
                for (var i = uc(e, t); i && (n = i, cK.has(cD(n))) && ul(i);) i = uc(i, t);
                return i && c1(i) && ul(i) && !cJ(i) ? r : i || function(e) {
                    for (var t = c3(e); cV(t) && !c1(t);) {
                        if (cJ(t)) return t;
                        if (c$(t)) break;
                        t = c3(t)
                    }
                    return null
                }(e) || r
            }
            var uf = {
                convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
                    var t = e.elements,
                        n = e.rect,
                        r = e.offsetParent,
                        o = "fixed" === e.strategy,
                        i = cF(r),
                        a = !!t && c$(t.floating);
                    if (r === i || a && o) return n;
                    var s = {
                            scrollLeft: 0,
                            scrollTop: 0
                        },
                        l = cp(1),
                        c = cp(0),
                        u = cV(r);
                    if ((u || !u && !o) && (("body" !== cD(r) || cz(i)) && (s = c5(r)), cV(r))) {
                        var f = un(r);
                        l = c9(r), c.x = f.x + r.clientLeft, c.y = f.y + r.clientTop
                    }
                    var d = !i || u || o ? cp(0) : uo(i, s);
                    return {
                        width: n.width * l.x,
                        height: n.height * l.y,
                        x: n.x * l.x - s.scrollLeft * l.x + c.x + d.x,
                        y: n.y * l.y - s.scrollTop * l.y + c.y + d.y
                    }
                },
                getDocumentElement: cF,
                getClippingRect: function(e) {
                    var t = e.element,
                        n = e.boundary,
                        r = e.rootBoundary,
                        o = e.strategy,
                        i = en("clippingAncestors" === n ? c$(t) ? [] : function(e, t) {
                            var n = t.get(e);
                            if (n) return n;
                            for (var r = c6(e, [], !1).filter(function(e) {
                                    return cU(e) && "body" !== cD(e)
                                }), o = null, i = "fixed" === c2(e).position, a = i ? c3(e) : e; cU(a) && !c1(a);) {
                                var s = c2(a),
                                    l = cJ(a);
                                l || "fixed" !== s.position || (o = null), (i ? !l && !o : !l && "static" === s.position && !!o && ui.has(o.position) || cz(a) && !l && function e(t, n) {
                                    var r = c3(t);
                                    return !(r === n || !cU(r) || c1(r)) && ("fixed" === c2(r).position || e(r, n))
                                }(e, a)) ? r = r.filter(function(e) {
                                    return e !== a
                                }) : o = s, a = c3(a)
                            }
                            return t.set(e, r), r
                        }(t, this._c) : [].concat(n)).concat([r]),
                        a = i[0],
                        s = i.reduce(function(e, n) {
                            var r = ua(t, n, o);
                            return e.top = cu(r.top, e.top), e.right = cc(r.right, e.right), e.bottom = cc(r.bottom, e.bottom), e.left = cu(r.left, e.left), e
                        }, ua(t, a, o));
                    return {
                        width: s.right - s.left,
                        height: s.bottom - s.top,
                        x: s.left,
                        y: s.top
                    }
                },
                getOffsetParent: uu,
                getElementRects: function(e) {
                    return ow(function() {
                        var t, n, r, o;
                        return oE(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return t = this.getOffsetParent || uu, [4, (0, this.getDimensions)(e.floating)];
                                case 1:
                                    return n = i.sent(), r = {}, o = [e.reference], [4, t(e.floating)];
                                case 2:
                                    return [2, (r.reference = us.apply(void 0, o.concat([i.sent(), e.strategy])), r.floating = {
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
                    var t = c4(e);
                    return {
                        width: t.width,
                        height: t.height
                    }
                },
                getScale: c9,
                isElement: cU,
                isRTL: function(e) {
                    return "rtl" === c2(e).direction
                }
            };

            function ud(e, t) {
                return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
            }

            function up(e, t, n, r) {
                void 0 === r && (r = {});
                var o, i = r.ancestorScroll,
                    a = void 0 === i || i,
                    s = r.ancestorResize,
                    l = void 0 === s || s,
                    c = r.elementResize,
                    u = void 0 === c ? "function" == typeof ResizeObserver : c,
                    f = r.layoutShift,
                    d = void 0 === f ? "function" == typeof IntersectionObserver : f,
                    p = r.animationFrame,
                    h = void 0 !== p && p,
                    y = c7(e),
                    m = a || l ? en(y ? c6(y) : []).concat(en(c6(t))) : [];
                m.forEach(function(e) {
                    a && e.addEventListener("scroll", n, {
                        passive: !0
                    }), l && e.addEventListener("resize", n)
                });
                var v = y && d ? function(e, t) {
                        var n, r = null,
                            o = cF(e);

                        function i() {
                            var e;
                            clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                        }
                        return ! function a(s, l) {
                            void 0 === s && (s = !1), void 0 === l && (l = 1), i();
                            var c = e.getBoundingClientRect(),
                                u = c.left,
                                f = c.top,
                                d = c.width,
                                p = c.height;
                            if (s || t(), d && p) {
                                var h = {
                                        rootMargin: -cd(f) + "px " + -cd(o.clientWidth - (u + d)) + "px " + -cd(o.clientHeight - (f + p)) + "px " + -cd(u) + "px",
                                        threshold: cu(0, cc(1, l)) || 1
                                    },
                                    y = !0;
                                try {
                                    r = new IntersectionObserver(m, z(F({}, h), {
                                        root: o.ownerDocument
                                    }))
                                } catch (e) {
                                    r = new IntersectionObserver(m, h)
                                }
                                r.observe(e)
                            }

                            function m(t) {
                                var r = t[0].intersectionRatio;
                                if (r !== l) {
                                    if (!y) return a();
                                    r ? a(!1, r) : n = setTimeout(function() {
                                        a(!1, 1e-7)
                                    }, 1e3)
                                }
                                1 !== r || ud(c, e.getBoundingClientRect()) || a(), y = !1
                            }
                        }(!0), i
                    }(y, n) : null,
                    g = -1,
                    b = null;
                u && (b = new ResizeObserver(function(e) {
                    var r = G(e, 1)[0];
                    r && r.target === y && b && (b.unobserve(t), cancelAnimationFrame(g), g = requestAnimationFrame(function() {
                        var e;
                        null == (e = b) || e.observe(t)
                    })), n()
                }), y && !h && b.observe(y), b.observe(t));
                var x = h ? un(e) : null;
                return h && function t() {
                        var r = un(e);
                        x && !ud(x, r) && n(), x = r, o = requestAnimationFrame(t)
                    }(), n(),
                    function() {
                        var e;
                        m.forEach(function(e) {
                            a && e.removeEventListener("scroll", n), l && e.removeEventListener("resize", n)
                        }), null == v || v(), null == (e = b) || e.disconnect(), b = null, h && cancelAnimationFrame(o)
                    }
            }
            var uh = function(e) {
                    return {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            return ow(function() {
                                var n, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P, A, C, k, O, N, R, _, T, I, M, j, B, D, H;
                                return oE(this, function(U) {
                                    switch (U.label) {
                                        case 0:
                                            if (n = t.x, r = t.y, o = t.placement, i = t.rects, a = t.platform, s = t.elements, l = t.middlewareData, u = (c = cm(e, t) || {}).element, d = void 0 === (f = c.padding) ? 0 : f, null == u) return [2, {}];
                                            return p = cN(d), h = {
                                                x: n,
                                                y: r
                                            }, m = cx(y = cb(cE(o))), [4, a.getDimensions(u)];
                                        case 1:
                                            return v = U.sent(), b = (g = "y" === y) ? "top" : "left", x = g ? "bottom" : "right", w = g ? "clientHeight" : "clientWidth", E = i.reference[m] + i.reference[y] - h[y] - i.floating[m], S = h[y] - i.reference[y], [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(u)];
                                        case 2:
                                            if (C = !(A = (P = U.sent()) ? P[w] : 0)) return [3, 4];
                                            return [4, null == a.isElement ? void 0 : a.isElement(P)];
                                        case 3:
                                            C = !U.sent(), U.label = 4;
                                        case 4:
                                            return C && (A = s.floating[w] || i.floating[m]), k = E / 2 - S / 2, O = A / 2 - v[m] / 2 - 1, N = cc(p[b], O), R = cc(p[x], O), _ = N, T = A - v[m] - R, M = cu(_, cc(I = A / 2 - v[m] / 2 + k, T)), B = (j = !l.arrow && null != cg(o) && I !== M && i.reference[m] / 2 - (I < _ ? N : R) - v[m] / 2 < 0) ? I < _ ? I - _ : I - T : 0, [2, (L(H = {}, y, h[y] + B), L(H, "data", F((L(D = {}, y, M), L(D, "centerOffset", I - M - B), D), j && {
                                                alignmentOffset: B
                                            })), L(H, "reset", j), H)]
                                    }
                                })
                            })()
                        }
                    }
                },
                uy = function(e, t, n) {
                    var r, o = new Map,
                        i = F({
                            platform: uf
                        }, n),
                        a = z(F({}, i.platform), {
                            _c: o
                        });
                    return r = z(F({}, i), {
                        platform: a
                    }), ow(function() {
                        var n, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P, A, C, k, O;
                        return oE(this, function(N) {
                            switch (N.label) {
                                case 0:
                                    return o = void 0 === (n = r.placement) ? "bottom" : n, a = void 0 === (i = r.strategy) ? "absolute" : i, l = void 0 === (s = r.middleware) ? [] : s, c = r.platform, u = l.filter(Boolean), [4, null == c.isRTL ? void 0 : c.isRTL(t)];
                                case 1:
                                    return f = N.sent(), [4, c.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 2:
                                    h = (p = c_(d = N.sent(), o, f)).x, y = p.y, m = o, v = {}, g = 0, b = 0, N.label = 3;
                                case 3:
                                    if (!(b < u.length)) return [3, 11];
                                    return w = (x = u[b]).name, [4, (0, x.fn)({
                                        x: h,
                                        y: y,
                                        initialPlacement: o,
                                        placement: m,
                                        strategy: a,
                                        middlewareData: v,
                                        rects: d,
                                        platform: c,
                                        elements: {
                                            reference: e,
                                            floating: t
                                        }
                                    })];
                                case 4:
                                    if (S = (E = N.sent()).x, P = E.y, A = E.data, C = E.reset, h = null != S ? S : h, y = null != P ? P : y, v = z(F({}, v), L({}, w, F({}, v[w], A))), !(C && g <= 50)) return [3, 10];
                                    if (g++, (void 0 === C ? "undefined" : (0, $._)(C)) !== "object") return [3, 9];
                                    if (C.placement && (m = C.placement), !C.rects) return [3, 8];
                                    if (!0 !== C.rects) return [3, 6];
                                    return [4, c.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 5:
                                    return k = N.sent(), [3, 7];
                                case 6:
                                    k = C.rects, N.label = 7;
                                case 7:
                                    d = k, N.label = 8;
                                case 8:
                                    h = (O = c_(d, m, f)).x, y = O.y, N.label = 9;
                                case 9:
                                    b = -1, N.label = 10;
                                case 10:
                                    return b++, [3, 3];
                                case 11:
                                    return [2, {
                                        x: h,
                                        y: y,
                                        placement: m,
                                        strategy: a,
                                        middlewareData: v
                                    }]
                            }
                        })
                    })()
                },
                um = "u" > typeof document ? R.useLayoutEffect : function() {};

            function uv(e, t) {
                if (e === t) return !0;
                if ((void 0 === e ? "undefined" : (0, $._)(e)) !== (void 0 === t ? "undefined" : (0, $._)(t))) return !1;
                if ("function" == typeof e && e.toString() === t.toString()) return !0;
                if (e && t && (void 0 === e ? "undefined" : (0, $._)(e)) === "object") {
                    if (Array.isArray(e)) {
                        if ((n = e.length) !== t.length) return !1;
                        for (r = n; 0 != r--;)
                            if (!uv(e[r], t[r])) return !1;
                        return !0
                    }
                    if ((n = (o = Object.keys(e)).length) !== Object.keys(t).length) return !1;
                    for (r = n; 0 != r--;)
                        if (!({}).hasOwnProperty.call(t, o[r])) return !1;
                    for (r = n; 0 != r--;) {
                        var n, r, o, i = o[r];
                        if (("_owner" !== i || !e.$$typeof) && !uv(e[i], t[i])) return !1
                    }
                    return !0
                }
                return e != e && t != t
            }

            function ug(e) {
                return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
            }

            function ub(e, t) {
                var n = ug(e);
                return Math.round(t * n) / n
            }

            function ux(e) {
                var t = R.useRef(e);
                return um(function() {
                    t.current = e
                }), t
            }
            var uw = function(e, t) {
                    var n;
                    return z(F({}, (void 0 === (n = e) && (n = 0), {
                        name: "offset",
                        options: n,
                        fn: function(e) {
                            return ow(function() {
                                var t, r, o, i, a, s, l;
                                return oE(this, function(c) {
                                    switch (c.label) {
                                        case 0:
                                            var u;
                                            return o = e.x, i = e.y, a = e.placement, s = e.middlewareData, [4, (u = n, ow(function() {
                                                var t, n, r, o, i, a, s, l, c, f, d, p, h, y;
                                                return oE(this, function(m) {
                                                    switch (m.label) {
                                                        case 0:
                                                            return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                        case 1:
                                                            return o = m.sent(), i = cv(t), a = cg(t), s = "y" === cE(t), l = cj.has(i) ? -1 : 1, c = o && s ? -1 : 1, p = (d = "number" == typeof(f = cm(u, e)) ? {
                                                                mainAxis: f,
                                                                crossAxis: 0,
                                                                alignmentAxis: null
                                                            } : {
                                                                mainAxis: f.mainAxis || 0,
                                                                crossAxis: f.crossAxis || 0,
                                                                alignmentAxis: f.alignmentAxis
                                                            }).mainAxis, h = d.crossAxis, y = d.alignmentAxis, a && "number" == typeof y && (h = "end" === a ? -1 * y : y), [2, s ? {
                                                                x: h * c,
                                                                y: p * l
                                                            } : {
                                                                x: p * l,
                                                                y: h * c
                                                            }]
                                                    }
                                                })
                                            })())];
                                        case 1:
                                            if (l = c.sent(), a === (null == (t = s.offset) ? void 0 : t.placement) && null != (r = s.arrow) && r.alignmentOffset) return [2, {}];
                                            return [2, {
                                                x: o + l.x,
                                                y: i + l.y,
                                                data: z(F({}, l), {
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
                uE = function(e, t) {
                    var n;
                    return z(F({}, (void 0 === (n = e) && (n = {}), {
                        name: "shift",
                        options: n,
                        fn: function(e) {
                            return ow(function() {
                                var t, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P, A, C, k, O, N;
                                return oE(this, function(R) {
                                    switch (R.label) {
                                        case 0:
                                            return t = e.x, r = e.y, o = e.placement, s = void 0 === (a = (i = cm(n, e)).mainAxis) || a, c = void 0 !== (l = i.crossAxis) && l, f = void 0 === (u = i.limiter) ? {
                                                fn: function(e) {
                                                    return {
                                                        x: e.x,
                                                        y: e.y
                                                    }
                                                }
                                            } : u, d = ev(i, ["mainAxis", "crossAxis", "limiter"]), p = {
                                                x: t,
                                                y: r
                                            }, [4, cT(e, d)];
                                        case 1:
                                            return h = R.sent(), v = p[m = cb(y = cE(cv(o)))], g = p[y], s && (b = "y" === m ? "top" : "left", x = "y" === m ? "bottom" : "right", w = v + h[b], E = v - h[x], v = cu(w, cc(v, E))), c && (S = "y" === y ? "top" : "left", P = "y" === y ? "bottom" : "right", A = g + h[S], C = g - h[P], g = cu(A, cc(g, C))), O = f.fn(z(F({}, e), (L(k = {}, m, v), L(k, y, g), k))), [2, z(F({}, O), {
                                                data: {
                                                    x: O.x - t,
                                                    y: O.y - r,
                                                    enabled: (L(N = {}, m, s), L(N, y, c), N)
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
                uS = function(e, t) {
                    var n;
                    return z(F({}, (void 0 === (n = e) && (n = {}), {
                        options: n,
                        fn: function(e) {
                            var t, r = e.x,
                                o = e.y,
                                i = e.placement,
                                a = e.rects,
                                s = e.middlewareData,
                                l = cm(n, e),
                                c = l.offset,
                                u = l.mainAxis,
                                f = l.crossAxis,
                                d = {
                                    x: r,
                                    y: o
                                },
                                p = cE(i),
                                h = cb(p),
                                y = d[h],
                                m = d[p],
                                v = cm(void 0 === c ? 0 : c, e),
                                g = "number" == typeof v ? {
                                    mainAxis: v,
                                    crossAxis: 0
                                } : F({
                                    mainAxis: 0,
                                    crossAxis: 0
                                }, v);
                            if (void 0 === u || u) {
                                var b = "y" === h ? "height" : "width",
                                    x = a.reference[h] - a.floating[b] + g.mainAxis,
                                    w = a.reference[h] + a.reference[b] - g.mainAxis;
                                y < x ? y = x : y > w && (y = w)
                            }
                            if (void 0 === f || f) {
                                var E, S, P = "y" === h ? "width" : "height",
                                    A = cj.has(cv(i)),
                                    C = a.reference[p] - a.floating[P] + (A && (null == (E = s.offset) ? void 0 : E[p]) || 0) + (A ? 0 : g.crossAxis),
                                    k = a.reference[p] + a.reference[P] + (A ? 0 : (null == (S = s.offset) ? void 0 : S[p]) || 0) - (A ? g.crossAxis : 0);
                                m < C ? m = C : m > k && (m = k)
                            }
                            return L(t = {}, h, y), L(t, p, m), t
                        }
                    })), {
                        options: [e, t]
                    })
                },
                uP = function(e, t) {
                    var n;
                    return z(F({}, (void 0 === (n = e) && (n = {}), {
                        name: "flip",
                        options: n,
                        fn: function(e) {
                            return ow(function() {
                                var t, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P, A, C, k, O, N, R, _, T, I, M, j, B, D, L, F, H, U;
                                return oE(this, function(V) {
                                    var W, G, z, K, q, $, X, Z, Y, J, Q, ee, et, er, eo;
                                    switch (V.label) {
                                        case 0:
                                            if (o = e.placement, i = e.middlewareData, a = e.rects, s = e.initialPlacement, l = e.platform, c = e.elements, d = void 0 === (f = (u = cm(n, e)).mainAxis) || f, h = void 0 === (p = u.crossAxis) || p, y = u.fallbackPlacements, v = void 0 === (m = u.fallbackStrategy) ? "bestFit" : m, b = void 0 === (g = u.fallbackAxisSideDirection) ? "none" : g, w = void 0 === (x = u.flipAlignment) || x, E = ev(u, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = i.arrow) && t.alignmentOffset) return [2, {}];
                                            return S = cv(o), P = cE(s), A = cv(s) === s, [4, null == l.isRTL ? void 0 : l.isRTL(c.floating)];
                                        case 1:
                                            return C = V.sent(), k = y || (A || !w ? [cO(s)] : (G = cO(W = s), [cS(W), G, cS(G)])), O = "none" !== b, !y && O && (N = k).push.apply(N, en((z = s, K = w, q = b, $ = C, X = cg(z), Z = function(e, t, n) {
                                                switch (e) {
                                                    case "top":
                                                    case "bottom":
                                                        if (n) return t ? cA : cP;
                                                        return t ? cP : cA;
                                                    case "left":
                                                    case "right":
                                                        return t ? cC : ck;
                                                    default:
                                                        return []
                                                }
                                            }(cv(z), "start" === q, $), X && (Z = Z.map(function(e) {
                                                return e + "-" + X
                                            }), K && (Z = Z.concat(Z.map(cS)))), Z))), R = [s].concat(en(k)), [4, cT(e, E)];
                                        case 2:
                                            if (_ = V.sent(), T = [], I = (null == (r = i.flip) ? void 0 : r.overflows) || [], d && T.push(_[S]), h && (Y = o, J = a, void 0 === (Q = C) && (Q = !1), ee = cg(Y), er = cx(et = cb(cE(Y))), eo = "x" === et ? ee === (Q ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", J.reference[er] > J.floating[er] && (eo = cO(eo)), M = [eo, cO(eo)], T.push(_[M[0]], _[M[1]])), I = en(I).concat([{
                                                    placement: o,
                                                    overflows: T
                                                }]), !T.every(function(e) {
                                                    return e <= 0
                                                })) {
                                                if ((L = R[D = ((null == (j = i.flip) ? void 0 : j.index) || 0) + 1]) && ("alignment" !== h || P === cE(L) || I.every(function(e) {
                                                        return cE(e.placement) !== P || e.overflows[0] > 0
                                                    }))) return [2, {
                                                    data: {
                                                        index: D,
                                                        overflows: I
                                                    },
                                                    reset: {
                                                        placement: L
                                                    }
                                                }];
                                                if (!(F = null == (B = I.filter(function(e) {
                                                        return e.overflows[0] <= 0
                                                    }).sort(function(e, t) {
                                                        return e.overflows[1] - t.overflows[1]
                                                    })[0]) ? void 0 : B.placement)) switch (v) {
                                                    case "bestFit":
                                                        (U = null == (H = I.filter(function(e) {
                                                            if (O) {
                                                                var t = cE(e.placement);
                                                                return t === P || "y" === t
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
                                                        })[0]) ? void 0 : H[0]) && (F = U);
                                                        break;
                                                    case "initialPlacement":
                                                        F = s
                                                }
                                                if (o !== F) return [2, {
                                                    reset: {
                                                        placement: F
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
                uA = function(e, t) {
                    var n;
                    return z(F({}, (void 0 === (n = e) && (n = {}), {
                        name: "size",
                        options: n,
                        fn: function(e) {
                            return ow(function() {
                                var t, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P, A, C, k, O, N, R, _;
                                return oE(this, function(T) {
                                    switch (T.label) {
                                        case 0:
                                            return o = e.placement, i = e.rects, a = e.platform, s = e.elements, u = void 0 === (c = (l = cm(n, e)).apply) ? function() {} : c, [4, cT(e, ev(l, ["apply"]))];
                                        case 1:
                                            if (f = T.sent(), d = cv(o), p = cg(o), h = "y" === cE(o), m = (y = i.floating).width, v = y.height, "top" !== d && "bottom" !== d) return [3, 3];
                                            return g = d, [4, null == a.isRTL ? void 0 : a.isRTL(s.floating)];
                                        case 2:
                                            return b = p === (T.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                        case 3:
                                            b = d, g = "end" === p ? "top" : "bottom", T.label = 4;
                                        case 4:
                                            return x = v - f.top - f.bottom, w = m - f.left - f.right, E = cc(v - f[g], x), S = cc(m - f[b], w), P = !e.middlewareData.shift, A = E, C = S, null != (t = e.middlewareData.shift) && t.enabled.x && (C = w), null != (r = e.middlewareData.shift) && r.enabled.y && (A = x), P && !p && (k = cu(f.left, 0), O = cu(f.right, 0), N = cu(f.top, 0), R = cu(f.bottom, 0), h ? C = m - 2 * (0 !== k || 0 !== O ? k + O : cu(f.left, f.right)) : A = v - 2 * (0 !== N || 0 !== R ? N + R : cu(f.top, f.bottom))), [4, u(z(F({}, e), {
                                                availableWidth: C,
                                                availableHeight: A
                                            }))];
                                        case 5:
                                            return T.sent(), [4, a.getDimensions(s.floating)];
                                        case 6:
                                            if (_ = T.sent(), m !== _.width || v !== _.height) return [2, {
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
                uC = function(e, t) {
                    var n;
                    return z(F({}, (void 0 === (n = e) && (n = {}), {
                        name: "hide",
                        options: n,
                        fn: function(e) {
                            return ow(function() {
                                var t, r, o, i, a, s, l;
                                return oE(this, function(c) {
                                    switch (c.label) {
                                        case 0:
                                            switch (t = e.rects, i = void 0 === (o = (r = cm(n, e)).strategy) ? "referenceHidden" : o, a = ev(r, ["strategy"]), i) {
                                                case "referenceHidden":
                                                    return [3, 1];
                                                case "escaped":
                                                    return [3, 3]
                                            }
                                            return [3, 5];
                                        case 1:
                                            return [4, cT(e, z(F({}, a), {
                                                elementContext: "reference"
                                            }))];
                                        case 2:
                                            return [2, {
                                                data: {
                                                    referenceHiddenOffsets: s = cI(c.sent(), t.reference),
                                                    referenceHidden: cM(s)
                                                }
                                            }];
                                        case 3:
                                            return [4, cT(e, z(F({}, a), {
                                                altBoundary: !0
                                            }))];
                                        case 4:
                                            return [2, {
                                                data: {
                                                    escapedOffsets: l = cI(c.sent(), t.floating),
                                                    escaped: cM(l)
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
                uk = function(e, t) {
                    return z(F({}, {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            var n = "function" == typeof e ? e(t) : e,
                                r = n.element,
                                o = n.padding;
                            return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? uh({
                                element: r.current,
                                padding: o
                            }).fn(t) : {} : r ? uh({
                                element: r,
                                padding: o
                            }).fn(t) : {}
                        }
                    }), {
                        options: [e, t]
                    })
                },
                uO = R.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ev(e, ["children"]),
                        o = R.Children.toArray(n),
                        i = o.find(u_);
                    if (i) {
                        var a = i.props.children,
                            s = o.map(function(e) {
                                return e !== i ? e : R.Children.count(a) > 1 ? R.Children.only(null) : R.isValidElement(a) ? a.props.children : null
                            });
                        return (0, N.jsx)(uN, z(F({}, r), {
                            ref: t,
                            children: R.isValidElement(a) ? R.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, N.jsx)(uN, z(F({}, r), {
                        ref: t,
                        children: n
                    }))
                });
            uO.displayName = "Slot";
            var uN = R.forwardRef(function(e, t) {
                var n = e.children,
                    r = ev(e, ["children"]);
                if (R.isValidElement(n)) {
                    var o, i, a, s, l, c = (l = (s = null == (i = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in s && s.isReactWarning) ? o.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? o.props.ref : o.props.ref || o.ref;
                    return R.cloneElement(n, z(F({}, function(e, t) {
                        var n = F({}, t);
                        for (var r in t) ! function(r) {
                            var o = e[r],
                                i = t[r];
                            /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                i.apply(void 0, en(t)), o.apply(void 0, en(t))
                            } : o && (n[r] = o) : "style" === r ? n[r] = F({}, o, i) : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                        }(r);
                        return F({}, e, n)
                    }(r, n.props)), {
                        ref: t ? ct(t, c) : c
                    }))
                }
                return R.Children.count(n) > 1 ? R.Children.only(null) : null
            });
            uN.displayName = "SlotClone";
            var uR = function(e) {
                var t = e.children;
                return (0, N.jsx)(N.Fragment, {
                    children: t
                })
            };

            function u_(e) {
                return R.isValidElement(e) && e.type === uR
            }
            var uT = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = R.forwardRef(function(e, n) {
                        var r = e.asChild,
                            o = ev(e, ["asChild"]),
                            i = r ? uO : t;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, N.jsx)(i, z(F({}, o), {
                            ref: n
                        }))
                    });
                    return n.displayName = "Primitive.".concat(t), z(F({}, e), L({}, t, n))
                }, {}),
                uI = R.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e.width,
                        o = e.height,
                        i = ev(e, ["children", "width", "height"]);
                    return (0, N.jsx)(uT.svg, z(F({}, i), {
                        ref: t,
                        width: void 0 === r ? 10 : r,
                        height: void 0 === o ? 5 : o,
                        viewBox: "0 0 30 10",
                        preserveAspectRatio: "none",
                        children: e.asChild ? n : (0, N.jsx)("polygon", {
                            points: "0,0 30,0 15,10"
                        })
                    }))
                });

            function uM(e) {
                var t = R.useRef(e);
                return R.useEffect(function() {
                    t.current = e
                }), R.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(en(r)))
                    }
                }, [])
            }
            uI.displayName = "Arrow";
            var uj = "Popper",
                uB = G(cr(uj), 2),
                uD = uB[0],
                uL = uB[1],
                uF = G(uD(uj), 2),
                uH = uF[0],
                uU = uF[1],
                uV = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = G(R.useState(null), 2),
                        o = r[0],
                        i = r[1];
                    return (0, N.jsx)(uH, {
                        scope: t,
                        anchor: o,
                        onAnchorChange: i,
                        children: n
                    })
                };
            uV.displayName = uj;
            var uW = "PopperAnchor",
                uG = R.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        o = ev(e, ["__scopePopper", "virtualRef"]),
                        i = uU(uW, n),
                        a = R.useRef(null),
                        s = cn(t, a);
                    return R.useEffect(function() {
                        i.onAnchorChange((null == r ? void 0 : r.current) || a.current)
                    }), r ? null : (0, N.jsx)(uT.div, z(F({}, o), {
                        ref: s
                    }))
                });
            uG.displayName = uW;
            var uz = "PopperContent",
                uK = G(uD(uz), 2),
                uq = uK[0],
                u$ = uK[1],
                uX = R.forwardRef(function(e, t) {
                    var n, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w, E, S, P, A, C, k, O, _, I, M, j, B, D, H, U, V, W, K, q, $, X, Z, Y, J, Q, ee, et, er, eo, ei, ea, es, el, ec, eu, ef = e.__scopePopper,
                        ed = e.side,
                        ep = e.sideOffset,
                        eh = e.align,
                        ey = void 0 === eh ? "center" : eh,
                        em = e.alignOffset,
                        eg = e.arrowPadding,
                        eb = e.avoidCollisions,
                        ex = void 0 === eb || eb,
                        ew = e.collisionBoundary,
                        eE = void 0 === ew ? [] : ew,
                        eS = e.collisionPadding,
                        eP = void 0 === eS ? 0 : eS,
                        eA = e.sticky,
                        eC = e.hideWhenDetached,
                        ek = e.updatePositionStrategy,
                        eO = void 0 === ek ? "optimized" : ek,
                        eN = e.onPlaced,
                        eR = ev(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        e_ = uU(uz, ef),
                        eT = G(R.useState(null), 2),
                        eI = eT[0],
                        eM = eT[1],
                        ej = cn(t, function(e) {
                            return eM(e)
                        }),
                        eB = G(R.useState(null), 2),
                        eD = eB[0],
                        eL = eB[1],
                        eF = (r = (n = G(R.useState(void 0), 2))[0], o = n[1], ci(function() {
                            if (eD) {
                                o({
                                    width: eD.offsetWidth,
                                    height: eD.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var i = r.borderBoxSize,
                                                a = Array.isArray(i) ? i[0] : i;
                                            t = a.inlineSize, n = a.blockSize
                                        } else t = eD.offsetWidth, n = eD.offsetHeight;
                                        o({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(eD, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(eD)
                                    }
                            }
                            o(void 0)
                        }, [eD]), r),
                        eH = null != (er = null == eF ? void 0 : eF.width) ? er : 0,
                        eU = null != (eo = null == eF ? void 0 : eF.height) ? eo : 0,
                        eV = "number" == typeof eP ? eP : F({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, eP),
                        eW = Array.isArray(eE) ? eE : [eE],
                        eG = eW.length > 0,
                        ez = {
                            padding: eV,
                            boundary: eW.filter(uQ),
                            altBoundary: eG
                        },
                        eK = (s = void 0 === (a = (i = {
                            strategy: "fixed",
                            placement: (void 0 === ed ? "bottom" : ed) + ("center" !== ey ? "-" + ey : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return up.apply(void 0, en(t).concat([{
                                    animationFrame: "always" === eO
                                }]))
                            },
                            elements: {
                                reference: e_.anchor
                            },
                            middleware: [uw({
                                mainAxis: (void 0 === ep ? 0 : ep) + eU,
                                alignmentAxis: void 0 === em ? 0 : em
                            }), ex && uE(F({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === eA ? "partial" : eA) ? uS() : void 0
                            }, ez)), ex && uP(F({}, ez)), uA(z(F({}, ez), {
                                apply: function(e) {
                                    var t = e.elements,
                                        n = e.rects,
                                        r = e.availableWidth,
                                        o = e.availableHeight,
                                        i = n.reference,
                                        a = i.width,
                                        s = i.height,
                                        l = t.floating.style;
                                    l.setProperty("--radix-popper-available-width", "".concat(r, "px")), l.setProperty("--radix-popper-available-height", "".concat(o, "px")), l.setProperty("--radix-popper-anchor-width", "".concat(a, "px")), l.setProperty("--radix-popper-anchor-height", "".concat(s, "px"))
                                }
                            })), eD && uk({
                                element: eD,
                                padding: void 0 === eg ? 0 : eg
                            }), u0({
                                arrowWidth: eH,
                                arrowHeight: eU
                            }), void 0 !== eC && eC && uC(F({
                                strategy: "referenceHidden"
                            }, ez))]
                        }).placement) ? "bottom" : a, c = void 0 === (l = i.strategy) ? "absolute" : l, f = void 0 === (u = i.middleware) ? [] : u, d = i.platform, y = (h = void 0 === (p = i.elements) ? {} : p).reference, m = h.floating, g = void 0 === (v = i.transform) || v, b = i.whileElementsMounted, x = i.open, E = (w = G(R.useState({
                            x: 0,
                            y: 0,
                            strategy: c,
                            placement: s,
                            middlewareData: {},
                            isPositioned: !1
                        }), 2))[0], S = w[1], A = (P = G(R.useState(f), 2))[0], C = P[1], uv(A, f) || C(f), O = (k = G(R.useState(null), 2))[0], _ = k[1], M = (I = G(R.useState(null), 2))[0], j = I[1], B = R.useCallback(function(e) {
                            e !== V.current && (V.current = e, _(e))
                        }, []), D = R.useCallback(function(e) {
                            e !== W.current && (W.current = e, j(e))
                        }, []), H = y || O, U = m || M, V = R.useRef(null), W = R.useRef(null), K = R.useRef(E), q = null != b, $ = ux(b), X = ux(d), Z = ux(x), Y = R.useCallback(function() {
                            if (V.current && W.current) {
                                var e = {
                                    placement: s,
                                    strategy: c,
                                    middleware: A
                                };
                                X.current && (e.platform = X.current), uy(V.current, W.current, e).then(function(e) {
                                    var t = z(F({}, e), {
                                        isPositioned: !1 !== Z.current
                                    });
                                    J.current && !uv(K.current, t) && (K.current = t, T.flushSync(function() {
                                        S(t)
                                    }))
                                })
                            }
                        }, [A, s, c, X, Z]), um(function() {
                            !1 === x && K.current.isPositioned && (K.current.isPositioned = !1, S(function(e) {
                                return z(F({}, e), {
                                    isPositioned: !1
                                })
                            }))
                        }, [x]), J = R.useRef(!1), um(function() {
                            return J.current = !0,
                                function() {
                                    J.current = !1
                                }
                        }, []), um(function() {
                            if (H && (V.current = H), U && (W.current = U), H && U) {
                                if ($.current) return $.current(H, U, Y);
                                Y()
                            }
                        }, [H, U, Y, $, q]), Q = R.useMemo(function() {
                            return {
                                reference: V,
                                floating: W,
                                setReference: B,
                                setFloating: D
                            }
                        }, [B, D]), ee = R.useMemo(function() {
                            return {
                                reference: H,
                                floating: U
                            }
                        }, [H, U]), et = R.useMemo(function() {
                            var e = {
                                position: c,
                                left: 0,
                                top: 0
                            };
                            if (!ee.floating) return e;
                            var t = ub(ee.floating, E.x),
                                n = ub(ee.floating, E.y);
                            return g ? F(z(F({}, e), {
                                transform: "translate(" + t + "px, " + n + "px)"
                            }), ug(ee.floating) >= 1.5 && {
                                willChange: "transform"
                            }) : {
                                position: c,
                                left: t,
                                top: n
                            }
                        }, [c, g, ee.floating, E.x, E.y]), R.useMemo(function() {
                            return z(F({}, E), {
                                update: Y,
                                refs: Q,
                                elements: ee,
                                floatingStyles: et
                            })
                        }, [E, Y, Q, ee, et])),
                        eq = eK.refs,
                        e$ = eK.floatingStyles,
                        eX = eK.placement,
                        eZ = eK.isPositioned,
                        eY = eK.middlewareData,
                        eJ = G(u1(eX), 2),
                        eQ = eJ[0],
                        e0 = eJ[1],
                        e1 = uM(eN);
                    ci(function() {
                        eZ && (null == e1 || e1())
                    }, [eZ, e1]);
                    var e2 = null == (ei = eY.arrow) ? void 0 : ei.x,
                        e5 = null == (ea = eY.arrow) ? void 0 : ea.y,
                        e3 = (null == (es = eY.arrow) ? void 0 : es.centerOffset) !== 0,
                        e6 = G(R.useState(), 2),
                        e8 = e6[0],
                        e4 = e6[1];
                    return ci(function() {
                        eI && e4(window.getComputedStyle(eI).zIndex)
                    }, [eI]), (0, N.jsx)("div", {
                        ref: eq.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: F(z(F({}, e$), L({
                            transform: eZ ? e$.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: e8
                        }, "--radix-popper-transform-origin", [null == (el = eY.transformOrigin) ? void 0 : el.x, null == (ec = eY.transformOrigin) ? void 0 : ec.y].join(" "))), (null == (eu = eY.hide) ? void 0 : eu.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, N.jsx)(uq, {
                            scope: ef,
                            placedSide: eQ,
                            onArrowChange: eL,
                            arrowX: e2,
                            arrowY: e5,
                            shouldHideArrow: e3,
                            children: (0, N.jsx)(uT.div, z(F({
                                "data-side": eQ,
                                "data-align": e0
                            }, eR), {
                                ref: ej,
                                style: z(F({}, eR.style), {
                                    animation: eZ ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            uX.displayName = uz;
            var uZ = "PopperArrow",
                uY = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                uJ = R.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        o = ev(e, ["__scopePopper"]),
                        i = u$(uZ, r),
                        a = uY[i.placedSide];
                    return (0, N.jsx)("span", {
                        ref: i.onArrowChange,
                        style: (L(n = {
                            position: "absolute",
                            left: i.arrowX,
                            top: i.arrowY
                        }, a, 0), L(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [i.placedSide]), L(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [i.placedSide]), L(n, "visibility", i.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, N.jsx)(uI, z(F({}, o), {
                            ref: t,
                            style: z(F({}, o.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function uQ(e) {
                return null !== e
            }
            uJ.displayName = uZ;
            var u0 = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, o, i, a, s = t.placement,
                            l = t.rects,
                            c = t.middlewareData,
                            u = (null == (o = c.arrow) ? void 0 : o.centerOffset) !== 0,
                            f = u ? 0 : e.arrowWidth,
                            d = u ? 0 : e.arrowHeight,
                            p = G(u1(s), 2),
                            h = p[0],
                            y = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [p[1]],
                            m = (null != (n = null == (i = c.arrow) ? void 0 : i.x) ? n : 0) + f / 2,
                            v = (null != (r = null == (a = c.arrow) ? void 0 : a.y) ? r : 0) + d / 2,
                            g = "",
                            b = "";
                        return "bottom" === h ? (g = u ? y : "".concat(m, "px"), b = "".concat(-d, "px")) : "top" === h ? (g = u ? y : "".concat(m, "px"), b = "".concat(l.floating.height + d, "px")) : "right" === h ? (g = "".concat(-d, "px"), b = u ? y : "".concat(v, "px")) : "left" === h && (g = "".concat(l.floating.width + d, "px"), b = u ? y : "".concat(v, "px")), {
                            data: {
                                x: g,
                                y: b
                            }
                        }
                    }
                }
            };

            function u1(e) {
                var t = G(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var u2 = R.forwardRef(function(e, t) {
                var n, r, o = e.container,
                    i = ev(e, ["container"]),
                    a = G(R.useState(!1), 2),
                    s = a[0],
                    l = a[1];
                ci(function() {
                    return l(!0)
                }, []);
                var c = o || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                return c ? I().createPortal((0, N.jsx)(uT.div, z(F({}, i), {
                    ref: t
                })), c) : null
            });
            u2.displayName = "Portal";
            var u5 = function(e) {
                var t, n, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g = e.present,
                    b = e.children,
                    x = (t = g, i = (o = G(R.useState(), 2))[0], a = o[1], s = R.useRef({}), l = R.useRef(t), c = R.useRef("none"), f = (u = G((n = t ? "mounted" : "unmounted", r = {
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
                    }, R.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], d = u[1], R.useEffect(function() {
                        var e = u3(s.current);
                        c.current = "mounted" === f ? e : "none"
                    }, [f]), ci(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = c.current,
                                o = u3(e);
                            t ? d("MOUNT") : "none" === o || (null == e ? void 0 : e.display) === "none" ? d("UNMOUNT") : n && r !== o ? d("ANIMATION_OUT") : d("UNMOUNT"), l.current = t
                        }
                    }, [t, d]), ci(function() {
                        if (i) {
                            var e, t, n = null != (e = i.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = u3(s.current).includes(e.animationName);
                                    if (e.target === i && r && (d("ANIMATION_END"), !l.current)) {
                                        var o = i.style.animationFillMode;
                                        i.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === i.style.animationFillMode && (i.style.animationFillMode = o)
                                        })
                                    }
                                },
                                o = function(e) {
                                    e.target === i && (c.current = u3(s.current))
                                };
                            return i.addEventListener("animationstart", o), i.addEventListener("animationcancel", r), i.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), i.removeEventListener("animationstart", o), i.removeEventListener("animationcancel", r), i.removeEventListener("animationend", r)
                                }
                        }
                        d("ANIMATION_END")
                    }, [i, d]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(f),
                        ref: R.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    w = "function" == typeof b ? b({
                        present: x.isPresent
                    }) : R.Children.only(b),
                    E = cn(x.ref, (v = (m = null == (h = Object.getOwnPropertyDescriptor((p = w).props, "ref")) ? void 0 : h.get) && "isReactWarning" in m && m.isReactWarning) ? p.ref : (v = (m = null == (y = Object.getOwnPropertyDescriptor(p, "ref")) ? void 0 : y.get) && "isReactWarning" in m && m.isReactWarning) ? p.props.ref : p.props.ref || p.ref);
                return "function" == typeof b || x.isPresent ? R.cloneElement(w, {
                    ref: E
                }) : null
            };

            function u3(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            u5.displayName = "Presence";
            var u6 = R.forwardRef(function(e, t) {
                return (0, N.jsx)(uT.span, z(F({}, e), {
                    ref: t,
                    style: F({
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
            u6.displayName = "VisuallyHidden";
            var u8 = G(cr("Tooltip", [uL]), 2),
                u4 = u8[0];
            u8[1];
            var u7 = uL(),
                u9 = "TooltipProvider",
                fe = "tooltip.open",
                ft = G(u4(u9), 2),
                fn = ft[0],
                fr = ft[1],
                fo = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.delayDuration,
                        r = e.skipDelayDuration,
                        o = void 0 === r ? 300 : r,
                        i = e.disableHoverableContent,
                        a = e.children,
                        s = G(R.useState(!0), 2),
                        l = s[0],
                        c = s[1],
                        u = R.useRef(!1),
                        f = R.useRef(0);
                    return R.useEffect(function() {
                        var e = f.current;
                        return function() {
                            return window.clearTimeout(e)
                        }
                    }, []), (0, N.jsx)(fn, {
                        scope: t,
                        isOpenDelayed: l,
                        delayDuration: void 0 === n ? 700 : n,
                        onOpen: R.useCallback(function() {
                            window.clearTimeout(f.current), c(!1)
                        }, []),
                        onClose: R.useCallback(function() {
                            window.clearTimeout(f.current), f.current = window.setTimeout(function() {
                                return c(!0)
                            }, o)
                        }, [o]),
                        isPointerInTransitRef: u,
                        onPointerInTransitChange: R.useCallback(function(e) {
                            u.current = e
                        }, []),
                        disableHoverableContent: void 0 !== i && i,
                        children: a
                    })
                };
            fo.displayName = u9;
            var fi = "Tooltip",
                fa = G(u4(fi), 2),
                fs = fa[0],
                fl = fa[1],
                fc = function(e) {
                    var t, n, r, o, i, a, s, l, c, u, f, d, p, h, y, m, v, g, b, x, w = e.__scopeTooltip,
                        E = e.children,
                        S = e.open,
                        P = e.defaultOpen,
                        A = e.onOpenChange,
                        C = e.disableHoverableContent,
                        k = e.delayDuration,
                        O = fr(fi, e.__scopeTooltip),
                        _ = u7(w),
                        T = G(R.useState(null), 2),
                        I = T[0],
                        M = T[1],
                        j = (c = (l = G(R.useState(ca()), 2))[0], u = l[1], ci(function() {
                            u(function(e) {
                                return null != e ? e : String(cs++)
                            })
                        }, [void 0]), c ? "radix-".concat(c) : ""),
                        B = R.useRef(0),
                        D = null != C ? C : O.disableHoverableContent,
                        L = null != k ? k : O.delayDuration,
                        H = R.useRef(!1),
                        U = G((d = (f = {
                            prop: S,
                            defaultProp: void 0 !== P && P,
                            onChange: function(e) {
                                e ? (O.onOpen(), document.dispatchEvent(new CustomEvent(fe))) : O.onClose(), null == A || A(e)
                            }
                        }).prop, m = (y = G((n = (t = {
                            defaultProp: f.defaultProp,
                            onChange: h = void 0 === (p = f.onChange) ? function() {} : p
                        }).defaultProp, r = t.onChange, i = G(o = R.useState(n), 1)[0], a = R.useRef(i), s = uM(r), R.useEffect(function() {
                            a.current !== i && (s(i), a.current = i)
                        }, [i, a, s]), o), 2))[0], v = y[1], b = (g = void 0 !== d) ? d : m, x = uM(h), [b, R.useCallback(function(e) {
                            if (g) {
                                var t = "function" == typeof e ? e(d) : e;
                                t !== d && x(t)
                            } else v(e)
                        }, [g, d, v, x])]), 2),
                        V = U[0],
                        W = void 0 !== V && V,
                        K = U[1],
                        q = R.useMemo(function() {
                            return W ? H.current ? "delayed-open" : "instant-open" : "closed"
                        }, [W]),
                        $ = R.useCallback(function() {
                            window.clearTimeout(B.current), B.current = 0, H.current = !1, K(!0)
                        }, [K]),
                        X = R.useCallback(function() {
                            window.clearTimeout(B.current), B.current = 0, K(!1)
                        }, [K]),
                        Z = R.useCallback(function() {
                            window.clearTimeout(B.current), B.current = window.setTimeout(function() {
                                H.current = !0, K(!0), B.current = 0
                            }, L)
                        }, [L, K]);
                    return R.useEffect(function() {
                        return function() {
                            B.current && (window.clearTimeout(B.current), B.current = 0)
                        }
                    }, []), (0, N.jsx)(uV, z(F({}, _), {
                        children: (0, N.jsx)(fs, {
                            scope: w,
                            contentId: j,
                            open: W,
                            stateAttribute: q,
                            trigger: I,
                            onTriggerChange: M,
                            onTriggerEnter: R.useCallback(function() {
                                O.isOpenDelayed ? Z() : $()
                            }, [O.isOpenDelayed, Z, $]),
                            onTriggerLeave: R.useCallback(function() {
                                D ? X() : (window.clearTimeout(B.current), B.current = 0)
                            }, [X, D]),
                            onOpen: $,
                            onClose: X,
                            disableHoverableContent: D,
                            children: E
                        })
                    }))
                };
            fc.displayName = fi;
            var fu = "TooltipTrigger",
                ff = R.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = ev(e, ["__scopeTooltip"]),
                        o = fl(fu, n),
                        i = fr(fu, n),
                        a = u7(n),
                        s = cn(t, R.useRef(null), o.onTriggerChange),
                        l = R.useRef(!1),
                        c = R.useRef(!1),
                        u = R.useCallback(function() {
                            return l.current = !1
                        }, []);
                    return R.useEffect(function() {
                        return function() {
                            return document.removeEventListener("pointerup", u)
                        }
                    }, [u]), (0, N.jsx)(uG, z(F({
                        asChild: !0
                    }, a), {
                        children: (0, N.jsx)(uT.button, z(F({
                            "aria-describedby": o.open ? o.contentId : void 0,
                            "data-state": o.stateAttribute
                        }, r), {
                            ref: s,
                            onPointerMove: l9(e.onPointerMove, function(e) {
                                "touch" !== e.pointerType && (c.current || i.isPointerInTransitRef.current || (o.onTriggerEnter(), c.current = !0))
                            }),
                            onPointerLeave: l9(e.onPointerLeave, function() {
                                o.onTriggerLeave(), c.current = !1
                            }),
                            onPointerDown: l9(e.onPointerDown, function() {
                                l.current = !0, document.addEventListener("pointerup", u, {
                                    once: !0
                                })
                            }),
                            onFocus: l9(e.onFocus, function() {
                                l.current || o.onOpen()
                            }),
                            onBlur: l9(e.onBlur, o.onClose),
                            onClick: l9(e.onClick, o.onClose)
                        }))
                    }))
                });
            ff.displayName = fu;
            var fd = "TooltipPortal",
                fp = G(u4(fd, {
                    forceMount: void 0
                }), 2),
                fh = fp[0],
                fy = fp[1],
                fm = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.forceMount,
                        r = e.children,
                        o = e.container,
                        i = fl(fd, t);
                    return (0, N.jsx)(fh, {
                        scope: t,
                        forceMount: n,
                        children: (0, N.jsx)(u5, {
                            present: n || i.open,
                            children: (0, N.jsx)(u2, {
                                asChild: !0,
                                container: o,
                                children: r
                            })
                        })
                    })
                };
            fm.displayName = fd;
            var fv = "TooltipContent",
                fg = R.forwardRef(function(e, t) {
                    var n = fy(fv, e.__scopeTooltip),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        i = e.side,
                        a = void 0 === i ? "top" : i,
                        s = ev(e, ["forceMount", "side"]),
                        l = fl(fv, e.__scopeTooltip);
                    return (0, N.jsx)(u5, {
                        present: o || l.open,
                        children: l.disableHoverableContent ? (0, N.jsx)(fS, z(F({
                            side: a
                        }, s), {
                            ref: t
                        })) : (0, N.jsx)(fb, z(F({
                            side: a
                        }, s), {
                            ref: t
                        }))
                    })
                }),
                fb = R.forwardRef(function(e, t) {
                    var n = fl(fv, e.__scopeTooltip),
                        r = fr(fv, e.__scopeTooltip),
                        o = R.useRef(null),
                        i = cn(t, o),
                        a = G(R.useState(null), 2),
                        s = a[0],
                        l = a[1],
                        c = n.trigger,
                        u = n.onClose,
                        f = o.current,
                        d = r.onPointerInTransitChange,
                        p = R.useCallback(function() {
                            l(null), d(!1)
                        }, [d]),
                        h = R.useCallback(function(e, t) {
                            var n, r, o, i, a, s, c = e.currentTarget,
                                u = {
                                    x: e.clientX,
                                    y: e.clientY
                                },
                                f = function(e, t) {
                                    var n = Math.abs(t.top - e.y),
                                        r = Math.abs(t.bottom - e.y),
                                        o = Math.abs(t.right - e.x),
                                        i = Math.abs(t.left - e.x);
                                    switch (Math.min(n, r, o, i)) {
                                        case i:
                                            return "left";
                                        case o:
                                            return "right";
                                        case n:
                                            return "top";
                                        case r:
                                            return "bottom";
                                        default:
                                            throw Error("unreachable")
                                    }
                                }(u, c.getBoundingClientRect()),
                                p = function(e, t) {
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
                                }(u, f),
                                h = (r = (n = t.getBoundingClientRect()).top, o = n.right, i = n.bottom, [{
                                    x: a = n.left,
                                    y: r
                                }, {
                                    x: o,
                                    y: r
                                }, {
                                    x: o,
                                    y: i
                                }, {
                                    x: a,
                                    y: i
                                }]);
                            l(((s = en(p).concat(en(h)).slice()).sort(function(e, t) {
                                return e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)
                            }), function(e) {
                                if (e.length <= 1) return e.slice();
                                for (var t = [], n = 0; n < e.length; n++) {
                                    for (var r = e[n]; t.length >= 2;) {
                                        var o = t[t.length - 1],
                                            i = t[t.length - 2];
                                        if ((o.x - i.x) * (r.y - i.y) >= (o.y - i.y) * (r.x - i.x)) t.pop();
                                        else break
                                    }
                                    t.push(r)
                                }
                                t.pop();
                                for (var a = [], s = e.length - 1; s >= 0; s--) {
                                    for (var l = e[s]; a.length >= 2;) {
                                        var c = a[a.length - 1],
                                            u = a[a.length - 2];
                                        if ((c.x - u.x) * (l.y - u.y) >= (c.y - u.y) * (l.x - u.x)) a.pop();
                                        else break
                                    }
                                    a.push(l)
                                }
                                return (a.pop(), 1 === t.length && 1 === a.length && t[0].x === a[0].x && t[0].y === a[0].y) ? t : t.concat(a)
                            }(s))), d(!0)
                        }, [d]);
                    return R.useEffect(function() {
                        return function() {
                            return p()
                        }
                    }, [p]), R.useEffect(function() {
                        if (c && f) {
                            var e = function(e) {
                                    return h(e, f)
                                },
                                t = function(e) {
                                    return h(e, c)
                                };
                            return c.addEventListener("pointerleave", e), f.addEventListener("pointerleave", t),
                                function() {
                                    c.removeEventListener("pointerleave", e), f.removeEventListener("pointerleave", t)
                                }
                        }
                    }, [c, f, h, p]), R.useEffect(function() {
                        if (s) {
                            var e = function(e) {
                                var t = e.target,
                                    n = {
                                        x: e.clientX,
                                        y: e.clientY
                                    },
                                    r = (null == c ? void 0 : c.contains(t)) || (null == f ? void 0 : f.contains(t)),
                                    o = ! function(e, t) {
                                        for (var n = e.x, r = e.y, o = !1, i = 0, a = t.length - 1; i < t.length; a = i++) {
                                            var s = t[i].x,
                                                l = t[i].y,
                                                c = t[a].x,
                                                u = t[a].y;
                                            l > r != u > r && n < (c - s) * (r - l) / (u - l) + s && (o = !o)
                                        }
                                        return o
                                    }(n, s);
                                r ? p() : o && (p(), u())
                            };
                            return document.addEventListener("pointermove", e),
                                function() {
                                    return document.removeEventListener("pointermove", e)
                                }
                        }
                    }, [c, f, s, u, p]), (0, N.jsx)(fS, z(F({}, e), {
                        ref: i
                    }))
                }),
                fx = G(u4(fi, {
                    isInside: !1
                }), 2),
                fw = fx[0],
                fE = fx[1],
                fS = R.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e.children,
                        o = e["aria-label"],
                        i = e.onEscapeKeyDown,
                        a = e.onPointerDownOutside,
                        s = ev(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                        l = fl(fv, n),
                        c = u7(n),
                        u = l.onClose;
                    return R.useEffect(function() {
                        return document.addEventListener(fe, u),
                            function() {
                                return document.removeEventListener(fe, u)
                            }
                    }, [u]), R.useEffect(function() {
                        if (l.trigger) {
                            var e = function(e) {
                                var t = e.target;
                                (null == t ? void 0 : t.contains(l.trigger)) && u()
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
                    }, [l.trigger, u]), (0, N.jsx)(aH.DismissableLayer, {
                        asChild: !0,
                        disableOutsidePointerEvents: !1,
                        onEscapeKeyDown: i,
                        onPointerDownOutside: a,
                        onFocusOutside: function(e) {
                            return e.preventDefault()
                        },
                        onDismiss: u,
                        children: (0, N.jsxs)(uX, z(F({
                            "data-state": l.stateAttribute
                        }, c, s), {
                            ref: t,
                            style: F({}, s.style, {
                                "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                                "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                                "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                                "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                                "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                            }),
                            children: [(0, N.jsx)(uR, {
                                children: r
                            }), (0, N.jsx)(fw, {
                                scope: n,
                                isInside: !0,
                                children: (0, N.jsx)(u6, {
                                    id: l.contentId,
                                    role: "tooltip",
                                    children: o || r
                                })
                            })]
                        }))
                    })
                });
            fg.displayName = fv;
            var fP = "TooltipArrow",
                fA = R.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = ev(e, ["__scopeTooltip"]),
                        o = u7(n);
                    return fE(fP, n).isInside ? null : (0, N.jsx)(uJ, z(F({}, o, r), {
                        ref: t
                    }))
                });

            function fC(e) {
                var t, n, r, o, i = e.position,
                    a = e.hasBeak,
                    s = void 0 === a || a,
                    l = e.title,
                    c = e.description,
                    u = e.ariaLabel,
                    f = e.delayDurationMs,
                    d = e.children,
                    p = e.open,
                    h = e.onOpenChange,
                    y = e.contentClassName,
                    m = G(i.split("-"), 2),
                    v = m[0],
                    g = m[1],
                    b = null != u ? u : "string" == typeof l && null == c ? l : void 0,
                    x = (n = (t = G(_().useState(0), 2))[0], r = t[1], o = _().useCallback(function(e) {
                        e && r(l7(e))
                    }, []), s ? {
                        ref: o,
                        arrowPadding: n
                    } : {});
                return R.createElement(fo, {
                    delayDuration: void 0 === f ? 500 : f
                }, R.createElement(fc, {
                    open: p,
                    onOpenChange: h
                }, d, R.createElement(fm, null, R.createElement(fg, F({
                    side: v,
                    align: g,
                    "aria-label": b,
                    className: aw("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", y),
                    sideOffset: 5
                }, x), s && R.createElement(fA, {
                    asChild: !0
                }, R.createElement(l4, null)), R.createElement("div", {
                    className: "flex flex-col text-truncate-split"
                }, R.createElement("div", {
                    className: "text-caption-medium content-inverse-default"
                }, l), c && R.createElement("div", {
                    className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
                }, c))))))
            }

            function fk(e) {
                var t = e.children,
                    n = e.asChild,
                    r = e.className;
                return R.createElement(ff, {
                    asChild: n,
                    className: r
                }, t)
            }
            fA.displayName = fP;
            var fO = function(e) {
                    var t = e.title,
                        n = e.description,
                        r = e.position;
                    return _().createElement(fC, {
                        position: void 0 === r ? "top-center" : r,
                        title: t,
                        description: n
                    }, _().createElement(fk, {
                        asChild: !0
                    }, _().createElement("span", {
                        role: "button",
                        tabIndex: 0,
                        "aria-label": t,
                        className: "flex items-center content-muted",
                        "data-testid": "label-tooltip-trigger"
                    }, _().createElement(aC, {
                        name: "icon-regular-circle-i",
                        size: "Small"
                    }))))
                },
                fN = {
                    Standard: "bg-none",
                    Contrast: "bg-shift-200",
                    Utility: "bg-none"
                },
                fR = {
                    Standard: "stroke-standard",
                    Contrast: "stroke-none",
                    Utility: "stroke-none"
                },
                f_ = {
                    XSmall: "padding-x-small",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-medium"
                },
                fT = {
                    XSmall: "gap-x-xsmall",
                    Small: "gap-x-small",
                    Medium: "gap-x-small",
                    Large: "gap-x-small"
                },
                fI = {
                    XSmall: "height-600",
                    Small: "height-800",
                    Medium: "height-1000",
                    Large: "height-1200"
                },
                fM = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                fj = {
                    XSmall: "text-title-small",
                    Small: "text-title-small",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                fB = {
                    XSmall: ["text-body-small", "placeholder:text-body-small"],
                    Small: ["text-body-small", "placeholder:text-body-small"],
                    Medium: ["text-body-medium", "placeholder:text-body-medium"],
                    Large: ["text-body-large", "placeholder:text-body-large"]
                },
                fD = (0, R.forwardRef)(function(e, t) {
                    var n = eb([e, t]),
                        r = n[0],
                        o = n.slice(1),
                        i = r.label,
                        a = r.labelTooltip,
                        s = r.leadingIconName,
                        l = r.trailingIconName,
                        c = r.leadingIconNode,
                        u = r.trailingIconNode,
                        f = r.hasError,
                        d = r.error,
                        p = r.helperText,
                        h = r.size,
                        y = r.variant,
                        m = void 0 === y ? "Standard" : y,
                        v = r.isRequired,
                        g = r.isDisabled,
                        b = r.className,
                        x = r.style,
                        w = r.inputContainerClassName,
                        E = r.inputContainerClassStyle,
                        S = r.id,
                        P = ev(r, ["label", "labelTooltip", "leadingIconName", "trailingIconName", "leadingIconNode", "trailingIconNode", "hasError", "error", "helperText", "size", "variant", "isRequired", "isDisabled", "className", "style", "inputContainerClassName", "inputContainerClassStyle", "id"]),
                        A = G(o, 1)[0],
                        C = l8(),
                        k = S || C,
                        O = "".concat(k, "-description"),
                        N = null != h ? h : "Large",
                        T = f || !!d,
                        I = d || p,
                        M = (0, R.useMemo)(function() {
                            return s ? _().createElement(aC, {
                                name: s,
                                size: N,
                                className: "content-emphasis",
                                "data-testid": "text-input-leading-icon"
                            }) : c
                        }, [s, c, N]),
                        j = (0, R.useMemo)(function() {
                            return l ? _().createElement(aC, {
                                name: l,
                                size: N,
                                className: "content-emphasis",
                                "data-testid": "text-input-trailing-icon"
                            }) : u
                        }, [N, l, u]),
                        B = i ? _().createElement("label", {
                            htmlFor: k,
                            className: aw(fj[N], "content-emphasis")
                        }, i, v && _().createElement(_().Fragment, null, " ", _().createElement("span", {
                            className: "content-default"
                        }, "*"))) : null;
                    return _().createElement("div", {
                        "data-testid": "text-input-wrapper",
                        className: aw("flex width-full flex-col gap-small ".concat(b), L({}, lP, g)),
                        style: x
                    }, B && (a ? _().createElement("div", {
                        className: "flex items-center gap-xsmall"
                    }, B, _().createElement(fO, a)) : B), _().createElement("div", {
                        "data-testid": "text-input-container",
                        className: aw("foundation-web-input flex items-center width-full", fR[m], fN[m], w, fI[N], fM[N], f_[N], fT[N], T ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                        style: E
                    }, M, _().createElement("input", z(F({
                        type: "text",
                        id: k,
                        ref: A,
                        className: aw("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", fB[N]),
                        style: {
                            appearance: "none"
                        },
                        "aria-invalid": T,
                        "aria-describedby": I ? O : void 0,
                        required: v
                    }, P), {
                        disabled: g
                    })), j), I && _().createElement("span", {
                        id: O,
                        className: aw("text-caption-small", {
                            "content-system-alert": T,
                            "content-default": !T
                        })
                    }, I))
                });
            fD.displayName = "TextInput";
            var fL = function(e) {
                    var t, n, r, o = e.translate,
                        i = l$(),
                        a = i.phoneUpsellState,
                        s = i.dispatch,
                        l = a.phone,
                        c = a.phonePrefixPickerIndex,
                        u = a.phonePrefixOptionsList,
                        f = a.pageName,
                        d = a.origin,
                        p = "upsell-phone-number-number",
                        h = l5(f);
                    (0, R.useEffect)(function() {
                        ow(function() {
                            return oE(this, function(e) {
                                switch (e.label) {
                                    case 0:
                                        if (0 !== u.length) return [3, 2];
                                        return [4, lX()];
                                    case 1:
                                        s({
                                            type: lw,
                                            phonePrefixOptionsList: e.sent()
                                        }), e.label = 2;
                                    case 2:
                                        return [2]
                                }
                            })
                        })()
                    }, []);
                    var y = function(e) {
                            s({
                                type: lg,
                                phonePrefixPickerIndex: Number(e.target.value)
                            })
                        },
                        m = null != (n = null == u || null == (r = u[c]) ? void 0 : r.prefix) ? n : "";
                    return (0, N.jsxs)("div", {
                        children: [(0, N.jsx)("label", {
                            htmlFor: p,
                            className: "phone-upsell-label text-body-small content-default",
                            children: o(iM)
                        }), (0, N.jsx)(fD, {
                            id: p,
                            size: "Medium",
                            type: "tel",
                            value: l,
                            placeholder: o(iM),
                            autoComplete: "tel-national",
                            onChange: function(e) {
                                return s({
                                    type: lv,
                                    phone: e.target.value
                                })
                            },
                            onFocus: function() {
                                ib(lW.addPhonePhoneNumberPressed, {
                                    origin: d,
                                    section: h
                                })
                            },
                            leadingIconNode: (0, N.jsxs)("span", {
                                id: "upsell-phonenumber",
                                className: "phone-upsell-prefix flex items-center justify-end gap-small",
                                children: [(0, N.jsx)("span", {
                                    className: "phone-upsell-prefix-text text-body-medium content-emphasis",
                                    children: (t = m, "+".concat(t))
                                }), (0, N.jsx)("select", {
                                    className: "phone-upsell-prefix-select",
                                    onChange: function(e) {
                                        return y(e)
                                    },
                                    onFocus: function() {
                                        ib(lW.addPhonePrefixPressed, {
                                            origin: d,
                                            section: h
                                        })
                                    },
                                    value: c,
                                    children: u.map(function(e, t) {
                                        var n, r;
                                        return (0, N.jsx)("option", {
                                            value: t,
                                            children: (n = e.localizedName, r = e.prefix, "".concat(n, " +(").concat(r, ")"))
                                        }, "".concat(e.code, "-").concat(e.prefix))
                                    })
                                }), (0, N.jsx)("span", {
                                    id: "upsell-phonenumber-divider",
                                    className: "phone-upsell-prefix-divider"
                                })]
                            })
                        })]
                    })
                },
                fF = (0, R.forwardRef)(function(e, t) {
                    var n = eb([e, t]),
                        r = n[0],
                        o = n.slice(1),
                        i = r.className,
                        a = r.style,
                        s = r.orientation,
                        l = void 0 === s ? "horizontal" : s,
                        c = r.variant,
                        u = void 0 === c ? "Standard" : c,
                        f = ev(r, ["className", "style", "orientation", "variant"]),
                        d = G(o, 1)[0],
                        p = "vertical" === l,
                        h = {};
                    return p || "Inset" !== u ? p || "InsetLeft" !== u ? p || "InsetRight" !== u || (h = {
                        marginRight: "var(--padding-xlarge)"
                    }) : h = {
                        marginLeft: "var(--padding-xlarge)"
                    } : h = {
                        marginLeft: "var(--padding-xlarge)",
                        marginRight: "var(--padding-xlarge)"
                    }, _().createElement("div", z(F({
                        ref: d
                    }, f), {
                        role: "separator",
                        "data-orientation": l,
                        "aria-orientation": l,
                        style: F({
                            borderRightWidth: 0,
                            borderBottomWidth: 0,
                            boxSizing: "border-box",
                            borderStyle: "solid"
                        }, p ? {
                            height: "100%",
                            width: 0,
                            borderLeftWidth: "var(--stroke-standard)",
                            borderTopWidth: 0
                        } : "Thick" === u ? {
                            height: "var(--size-250)",
                            borderTop: "var(--stroke-standard)",
                            borderLeftWidth: 0,
                            background: "var(--color-common-heavydivider, rgba(0, 0, 0, 0.50))"
                        } : {
                            height: 0,
                            borderTopWidth: "var(--stroke-standard)",
                            borderLeftWidth: 0
                        }, h, a),
                        className: aw("stroke-default self-stretch", i)
                    }))
                });
            fF.displayName = "Divider";
            var fH = function(e) {
                    var t = e.titleText,
                        n = e.onClose,
                        r = e.className,
                        o = e.closeClassName,
                        i = e.titleClassName,
                        a = ax("CommonUI.Controls");
                    return (0, N.jsxs)(_().Fragment, {
                        children: [(0, N.jsxs)("div", {
                            className: "".concat(void 0 === r ? "" : r, " grid [grid-template-columns:minmax(var(--size-600),1fr)_minmax(0,auto)_minmax(var(--size-600),1fr)] items-center gap-small padding-x-large padding-y-small"),
                            children: [(0, N.jsx)("button", {
                                type: "button",
                                className: "".concat(void 0 === o ? "" : o, " justify-self-start flex bg-none stroke-none padding-none"),
                                "aria-label": a("Action.Close"),
                                onClick: n,
                                children: (0, N.jsx)(aC, {
                                    name: "icon-regular-x",
                                    size: "Large"
                                })
                            }), (0, N.jsx)(lh, {
                                className: "".concat(void 0 === i ? "text-title-large medium:text-heading-small" : i, " text-align-x-center"),
                                children: t
                            }), (0, N.jsx)("div", {})]
                        }), (0, N.jsx)(fF, {})]
                    })
                },
                fU = {
                    linkTagBreak: " ",
                    linkTagWithSmsTos: "",
                    linkTagWithPrivacyPolicy: "",
                    linkTagEnd: ""
                },
                fV = function(e) {
                    var t = e.translate,
                        n = e.onHide,
                        r = e.existingPhoneNumber,
                        o = void 0 === r ? null : r,
                        i = e.requireLegalTextCheckbox,
                        a = void 0 !== i && i,
                        s = e.headingKey,
                        l = e.descriptionKey,
                        c = e.legalTextKey,
                        u = void 0 === c ? "Description.AddPhoneBody" : c,
                        f = e.buttonKey,
                        d = ax("Feature.AccountSettings"),
                        p = l$(),
                        h = p.phoneUpsellState,
                        y = p.dispatch,
                        m = h.phone,
                        v = h.phonePrefixPickerIndex,
                        g = h.phonePrefixOptionsList,
                        b = h.pageName,
                        x = h.origin,
                        w = G((0, R.useState)(!1), 2),
                        E = w[0],
                        S = w[1],
                        P = G((0, R.useState)(!1), 2),
                        A = P[0],
                        C = P[1],
                        k = l5(b);
                    return (0, N.jsxs)(_().Fragment, {
                        children: [(0, N.jsx)(fH, {
                            className: "phone-upsell-header",
                            closeClassName: "phone-upsell-close",
                            titleClassName: "text-heading-small",
                            titleText: o ? t("Action.Dialog.EditPhonePrimary") : t.dynamic(void 0 === s ? "Action.AddPhoneNumber" : s),
                            onClose: n
                        }), (0, N.jsxs)(lp, {
                            className: "phone-upsell-body padding-top-xlarge",
                            children: [(0, N.jsx)("div", {
                                className: "phone-upsell-text text-body-large text-align-x-center",
                                children: o ? d("Description.UpdatePhoneNumber") : t.dynamic(void 0 === l ? "Description.AddPhoneNumber" : l)
                            }), o && (0, N.jsxs)(_().Fragment, {
                                children: [(0, N.jsxs)("div", {
                                    className: "phone-upsell-text text-body-large text-align-x-center",
                                    children: [t("Label.Dialog.EditPhoneCurrentNumber"), "\xa0", o]
                                }), (0, N.jsxs)("div", {
                                    className: "border-warning two-step-warning",
                                    children: [(0, N.jsx)("span", {
                                        className: "icon-warning-orange"
                                    }), (0, N.jsx)("span", {
                                        className: "small text-warning form-warning-text",
                                        children: t("Description.Dialog.EditPhoneWarning")
                                    })]
                                })]
                            }), (0, N.jsx)(fL, {
                                translate: t
                            }), (0, N.jsx)("div", {
                                className: "phone-upsell-caption text-body-small content-default text-align-x-center",
                                children: t("Description.PhoneNumberNeverPublic")
                            }), (0, N.jsx)(l3, {
                                translate: t
                            }), a ? (0, N.jsxs)("div", {
                                className: "phone-verification-legal-container checkbox",
                                children: [(0, N.jsx)("input", {
                                    id: "phone-verification-legal-checkbox",
                                    className: "checkbox",
                                    type: "checkbox",
                                    checked: A,
                                    onChange: function() {
                                        return C(!A)
                                    }
                                }), (0, N.jsx)("label", {
                                    className: "text-description font-caption-body phone-verification-legal-text",
                                    htmlFor: "phone-verification-legal-checkbox",
                                    children: t.dynamic(u, fU)
                                })]
                            }) : (0, N.jsx)("div", {
                                className: "phone-upsell-legal text-body-small content-default text-align-x-center",
                                children: t.dynamic(u, fU)
                            }), (0, N.jsx)(lB, {
                                id: "add-phone-number-continue-button",
                                className: "phone-upsell-button width-full !text-label-large",
                                variant: "Emphasis",
                                size: "Small",
                                isDisabled: E || 0 === m.length || a && !A,
                                onClick: function() {
                                    return ow(function() {
                                        var e, t, n, r;
                                        return oE(this, function(o) {
                                            switch (o.label) {
                                                case 0:
                                                    return S(!0), n = (t = null != (e = g[v]) ? e : {}).prefix, r = t.code, ib(lW.addPhoneContinuePressed, {
                                                        origin: x,
                                                        section: k
                                                    }), [4, lZ({
                                                        phone: m,
                                                        prefix: n,
                                                        countryCode: r
                                                    }).then(function() {
                                                        y({
                                                            type: lb,
                                                            pageName: lL
                                                        })
                                                    }).catch(function(e) {
                                                        var t = ie(e);
                                                        ib(ix(lW.phoneNumberModalErrorShown, t), {
                                                            origin: x,
                                                            section: k
                                                        }), y({
                                                            type: lm,
                                                            errorMessage: l1(t)
                                                        })
                                                    }).finally(function() {
                                                        S(!1)
                                                    })];
                                                case 1:
                                                    return o.sent(), [2]
                                            }
                                        })
                                    })()
                                },
                                children: t.dynamic(void 0 === f ? "Action.Verify" : f)
                            }), o && (0, N.jsx)("div", {
                                className: "text-align-x-center",
                                children: (0, N.jsx)("span", {
                                    className: "text-report remove-phone-label",
                                    onClick: function() {
                                        return y({
                                            type: lb,
                                            pageName: lH
                                        })
                                    },
                                    onKeyDown: function() {
                                        return y({
                                            type: lb,
                                            pageName: lH
                                        })
                                    },
                                    role: "button",
                                    tabIndex: 0,
                                    children: t("Action.Dialog.EditPhoneSecondary")
                                })
                            })]
                        })]
                    })
                },
                fW = function(e) {
                    var t = e.translate,
                        n = e.onHide,
                        r = e.headingKey,
                        o = e.descriptionKey,
                        i = l$().phoneUpsellState,
                        a = i.origin,
                        s = l5(i.pageName);
                    return (0, N.jsxs)(lp, {
                        className: "phone-upsell-body padding-top-xlarge",
                        children: [(0, N.jsx)("div", {
                            className: "phone-upsell-image"
                        }), (0, N.jsx)(lh, {
                            className: "phone-upsell-title text-heading-small text-align-x-center",
                            children: t.dynamic(void 0 === r ? "Heading.PhoneIsVerified" : r)
                        }), (0, N.jsx)("div", {
                            className: "phone-upsell-text text-body-large text-align-x-center",
                            children: t.dynamic(void 0 === o ? "Description.PhoneForRecovery" : o)
                        }), (0, N.jsx)(lB, {
                            className: "phone-upsell-button width-full !text-label-large",
                            variant: "Emphasis",
                            size: "Small",
                            onClick: function() {
                                ib(lW.phoneAddedDonePressed, {
                                    origin: a,
                                    section: s
                                }), n()
                            },
                            children: t("Action.Done")
                        })]
                    })
                },
                fG = function(e) {
                    var t, n = e.featureName,
                        r = e.redirectLink,
                        o = e.ampFeatureCheckData,
                        i = void 0 === o ? [] : o,
                        a = e.isAsyncCall,
                        s = void 0 === a || a,
                        l = e.usePrologue,
                        c = void 0 !== l && l,
                        u = e.ampRecourseData,
                        f = void 0 === u ? null : u,
                        d = e.featureSpecificData,
                        p = e.namespace,
                        h = e.wizardIntent;
                    return t = function(e) {
                        return {
                            featureName: n,
                            redirectLink: null != r ? r : null,
                            ampFeatureCheckData: i,
                            isAsyncCall: s,
                            usePrologue: c,
                            ampRecourseData: f,
                            featureSpecificData: null != d ? d : null,
                            namespace: null != p ? p : null,
                            wizardIntent: null != h ? h : null,
                            closeCallback: function(t) {
                                e("Granted" === t)
                            }
                        }
                    }, new Promise(function(e) {
                        var n = new CustomEvent("StartAccessManagementUpsell", {
                            cancelable: !0,
                            detail: t(e)
                        });
                        window.dispatchEvent(n) && e(!1)
                    })
                },
                fz = function(e) {
                    var t = e.onHide,
                        n = e.origin,
                        r = (0, R.useMemo)(function() {
                            switch (n) {
                                case "settingsAccountInfo":
                                    return "phone-verification-discoverability-upsell-in-account-info";
                                case "friendDiscoverySetting":
                                    return "phone-verification-discoverability-upsell-in-friend-discovery-setting";
                                case iy:
                                    return "web-home-voice-phone-verification-upsell";
                                default:
                                    return "unknown-phone-verification-upsell"
                            }
                        }, [n]),
                        o = (0, R.useCallback)(function() {
                            return ow(function() {
                                return oE(this, function(e) {
                                    switch (e.label) {
                                        case 0:
                                            return [4, fG({
                                                featureName: "CanEnableFriendDiscovery",
                                                featureSpecificData: {
                                                    consentFormType: "notice",
                                                    surface: r,
                                                    context: n
                                                },
                                                namespace: "account_management/GDPRPolicy"
                                            }).finally(t)];
                                        case 1:
                                            return e.sent(), [2]
                                    }
                                })
                            })()
                        }, []);
                    return (0, R.useEffect)(function() {
                        o()
                    }, []), (0, N.jsx)(_().Fragment, {})
                },
                fK = new Set(["_self", "_parent", "_top"]),
                fq = {
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                f$ = {
                    Standard: "content-emphasis",
                    Emphasis: "content-emphasis",
                    Inverse: "content-inverse-default"
                },
                fX = (0, R.forwardRef)(function(e, t) {
                    var n, r, o, i = eb([e, t]),
                        a = i[0],
                        s = i.slice(1),
                        l = a.children,
                        c = a.className,
                        u = a.size,
                        f = a.color,
                        d = a.variant,
                        p = a.underline,
                        h = void 0 === p ? "hover" : p,
                        y = a.isExternal,
                        m = a.asChild,
                        v = ev(a, ["children", "className", "size", "color", "variant", "underline", "isExternal", "asChild"]),
                        g = G(s, 1)[0],
                        b = (n = null != (o = v.as) ? o : "a", r = "button" === v.as ? void 0 : v.target, void 0 !== y ? y : "button" !== n && void 0 !== r && !fK.has(r)),
                        x = aw("foundation-web-link", "button" === v.as && "bg-none stroke-none padding-none appearance-none [text-align:inherit]", ("Standalone" === (void 0 === d ? "Standalone" : d) || b) && "inline-flex items-center gap-xsmall", void 0 !== u && fq[u], f$[void 0 === f ? "Emphasis" : f], "always" === h ? "underline" : "no-underline", "hover" === h && "hover:underline", "motion-safe:transition-opacity", "hover:cursor-pointer hover:[opacity:0.8]", "radius-xsmall focus-visible:[outline-style:solid] focus-visible:[outline-width:var(--stroke-standard)] focus-visible:[outline-color:var(--color-system-emphasis)]", c),
                        w = b ? _().createElement("span", {
                            "aria-hidden": !0,
                            "data-testid": "foundation-web-icon",
                            className: aw("grow-0 shrink-0 basis-auto icon size-[1em]", "icon-regular-arrow-up-right-from-square")
                        }) : null;
                    if (m) {
                        v.as;
                        var E = ev(v, ["as"]),
                            S = _().Children.only(l);
                        return _().isValidElement(S) ? _().createElement(lN, z(F({
                            ref: g
                        }, E), {
                            className: x
                        }), _().cloneElement(S, {}, _().createElement(_().Fragment, null, S.props.children, w))) : null
                    }
                    if ("button" === v.as) {
                        v.as;
                        var P = v.type,
                            A = ev(v, ["as", "type"]);
                        return _().createElement("button", z(F({
                            ref: g,
                            type: null != P ? P : "button"
                        }, A), {
                            className: x
                        }), l, w)
                    }
                    v.as;
                    var C = ev(v, ["as"]);
                    return _().createElement("a", z(F({
                        ref: g
                    }, C), {
                        className: x
                    }), l, w)
                });
            fX.displayName = "Link";
            var fZ = function(e) {
                    return e.replace(/[^0-9]/g, "").substring(0, 6)
                },
                fY = function(e) {
                    var t, n, r, o, i = e.translate,
                        a = e.onHide,
                        s = e.onVerify,
                        l = l$(),
                        c = l.phoneUpsellState,
                        u = l.dispatch,
                        f = c.phone,
                        d = c.phonePrefixOptionsList,
                        p = c.phonePrefixPickerIndex,
                        h = c.pageName,
                        y = c.origin,
                        m = G((0, R.useState)({
                            code: "",
                            isReadyToSubmitCode: !1
                        }), 2),
                        v = m[0],
                        g = m[1],
                        b = l5(h),
                        x = G((0, R.useState)(0), 2),
                        w = x[0],
                        E = x[1],
                        S = G((0, R.useState)(!1), 2),
                        P = S[0],
                        A = S[1],
                        C = G((0, R.useState)(!1), 2),
                        k = C[0],
                        O = C[1],
                        T = "verification-code-input",
                        I = (t = null != (r = null == d || null == (o = d[p]) ? void 0 : o.prefix) ? r : "", n = f, "\n+".concat(t).concat(n));
                    return (0, R.useEffect)(function() {
                        v.isReadyToSubmitCode && ow(function() {
                            var e, t;
                            return oE(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        if (ib(lW.verifyPhoneContinuePressed, {
                                                origin: y,
                                                section: b
                                            }), 6 !== v.code.length) return [2];
                                        A(!0), u({
                                            type: lm,
                                            errorMessage: ""
                                        }), n.label = 1;
                                    case 1:
                                        return n.trys.push([1, 4, 5, 6]), [4, lY(v.code)];
                                    case 2:
                                        return n.sent(), u({
                                            type: lx,
                                            isPhoneVerified: !0
                                        }), [4, s()];
                                    case 3:
                                        return n.sent(), [3, 6];
                                    case 4:
                                        return t = l2(e = ie(n.sent())), ib(ix(lW.phoneNumberModalErrorShown, e), {
                                            origin: y,
                                            section: b
                                        }), u({
                                            type: lm,
                                            errorMessage: t
                                        }), [3, 6];
                                    case 5:
                                        return g(z(F({}, v), {
                                            isReadyToSubmitCode: !1
                                        })), A(!1), [7];
                                    case 6:
                                        return [2]
                                }
                            })
                        })()
                    }, [v]), (0, R.useEffect)(function() {
                        ow(function() {
                            return oE(this, function(e) {
                                switch (e.label) {
                                    case 0:
                                        return [4, il()];
                                    case 1:
                                        return e.sent().displayPhoneVerificationResendButton ? O(!0) : O(!1), [2]
                                }
                            })
                        })()
                    }, []), (0, N.jsxs)(_().Fragment, {
                        children: [(0, N.jsx)(fH, {
                            className: "phone-upsell-header",
                            closeClassName: "phone-upsell-close",
                            titleClassName: "text-heading-small",
                            titleText: i("Heading.VerifyYourPhone"),
                            onClose: a
                        }), (0, N.jsxs)(lp, {
                            className: "phone-upsell-body padding-top-xlarge",
                            children: [(0, N.jsx)("div", {
                                className: "phone-upsell-image"
                            }), (0, N.jsx)("div", {
                                className: "phone-upsell-text text-body-large text-align-x-center",
                                children: i("Label.EnterCode", {
                                    phoneNumber: I
                                })
                            }), (0, N.jsx)("div", {
                                className: "phone-upsell-change-number text-align-x-center",
                                children: (0, N.jsx)(fX, {
                                    as: "button",
                                    size: "Small",
                                    className: "content-link",
                                    onClick: function() {
                                        ib(lW.verifyPhoneChangePhoneNumberPressed, {
                                            origin: y,
                                            section: b
                                        }), u({
                                            type: lb,
                                            pageName: lD
                                        })
                                    },
                                    children: i("Action.ChangePhoneNumber")
                                })
                            }), (0, N.jsx)("label", {
                                htmlFor: T,
                                className: "phone-upsell-label text-body-small content-default",
                                children: i("Heading.VerificationCode")
                            }), (0, N.jsx)(fD, {
                                id: T,
                                inputContainerClassName: "phone-upsell-code-input",
                                size: "Medium",
                                type: "text",
                                inputMode: "numeric",
                                hasError: !!c.errorMessage,
                                onChange: function(e) {
                                    var t;
                                    return t = e.target.value, void(u({
                                        type: lm,
                                        errorMessage: ""
                                    }), g(z(F({}, v), {
                                        code: fZ(t)
                                    })))
                                },
                                onPaste: function(e) {
                                    var t, n, r = window.clipboardData;
                                    g({
                                        code: fZ(null != (t = null == (n = e.clipboardData || r) ? void 0 : n.getData("text")) ? t : ""),
                                        isReadyToSubmitCode: !0
                                    })
                                },
                                autoComplete: "one-time-code",
                                placeholder: "000000",
                                onKeyDown: function(e) {
                                    "Enter" === e.key && g(z(F({}, v), {
                                        isReadyToSubmitCode: !0
                                    }))
                                },
                                onFocus: function() {
                                    ib(lW.verifyPhoneCodeFieldPressed, {
                                        origin: y,
                                        section: b
                                    })
                                },
                                value: v.code
                            }), (0, N.jsx)(l3, {
                                translate: i
                            }), (0, N.jsx)(lB, {
                                className: "phone-upsell-button width-full !text-label-large",
                                variant: "Emphasis",
                                size: "Small",
                                isDisabled: P || 6 !== v.code.length,
                                onClick: function() {
                                    g(z(F({}, v), {
                                        isReadyToSubmitCode: !0
                                    }))
                                },
                                children: i("Action.Continue")
                            }), k ? 0 === w ? (0, N.jsx)(lB, {
                                className: "phone-upsell-button width-full !text-label-large",
                                variant: "Standard",
                                size: "Small",
                                isDisabled: P,
                                onClick: function() {
                                    if (ib(lW.verifyPhoneResendPressed, {
                                            origin: y,
                                            section: b
                                        }), 0 === w) {
                                        if (lJ(), 0 === w) var e = setInterval(function() {
                                            E(function(t) {
                                                return 1 === t && clearInterval(e), t - 1
                                            })
                                        }, 1e3);
                                        E(10)
                                    }
                                },
                                children: i("Action.ResendCode")
                            }) : (0, N.jsxs)(lB, {
                                className: "phone-upsell-button width-full !text-label-large",
                                variant: "Standard",
                                size: "Small",
                                isDisabled: !0,
                                children: [i("Action.CodeResent"), " (" + w + ")"]
                            }) : null]
                        })]
                    })
                },
                fJ = function(e) {
                    var t, n = e.translate,
                        r = e.onHide,
                        o = e.existingPhoneNumber,
                        i = void 0 === o ? null : o,
                        a = l$().dispatch,
                        s = G((0, R.useState)(!1), 2),
                        l = s[0],
                        c = s[1],
                        u = null == i ? void 0 : i.match(/\d+$/);
                    return (0, N.jsxs)(_().Fragment, {
                        children: [(0, N.jsx)(fH, {
                            className: "phone-upsell-header",
                            closeClassName: "phone-upsell-close",
                            titleClassName: "text-heading-small",
                            titleText: n("Heading.Dialog.RemovePhone"),
                            onClose: r
                        }), (0, N.jsxs)(lp, {
                            className: "phone-upsell-body padding-top-xlarge",
                            children: [(0, N.jsx)("div", {
                                className: "phone-upsell-text text-body-large text-align-x-center",
                                children: n("Description.Dialog.RemovePhoneWarning", {
                                    phoneLast4: null != (t = null == u ? void 0 : u[0]) ? t : ""
                                })
                            }), (0, N.jsx)(l3, {
                                translate: n
                            }), (0, N.jsxs)("div", {
                                className: "text-align-x-center",
                                children: [(0, N.jsx)("button", {
                                    type: "button",
                                    className: "delete-phone-btn btn-primary-md btn-min-width",
                                    disabled: l,
                                    onClick: function() {
                                        return ow(function() {
                                            return oE(this, function(e) {
                                                switch (e.label) {
                                                    case 0:
                                                        return c(!0), [4, is.post({
                                                            retryable: !0,
                                                            withCredentials: !0,
                                                            url: "".concat(o7, "/v1/phone/delete")
                                                        }, {}).then(function() {
                                                            r()
                                                        }).catch(function(e) {
                                                            a({
                                                                type: lm,
                                                                errorMessage: l1(ie(e))
                                                            })
                                                        }).finally(function() {
                                                            c(!1)
                                                        })];
                                                    case 1:
                                                        return e.sent(), [2]
                                                }
                                            })
                                        })()
                                    },
                                    children: n("Action.Dialog.RemovePhonePrimary")
                                }), (0, N.jsx)("button", {
                                    type: "button",
                                    className: "btn-secondary-md btn-min-width",
                                    disabled: l,
                                    onClick: r,
                                    children: n("Action.Dialog.RemovePhoneSecondary")
                                })]
                            })]
                        })]
                    })
                },
                fQ = function(e) {
                    var t = e.translate,
                        n = e.onClose,
                        r = e.origin,
                        o = void 0 === r ? iy : r,
                        i = e.existingPhoneNumber,
                        a = void 0 === i ? null : i,
                        s = e.addPhoneRequireLegalTextCheckbox,
                        l = e.addPhoneHeadingKey,
                        c = e.addPhoneDescriptionKey,
                        u = e.addPhoneLegalTextKey,
                        f = e.addPhoneButtonKey,
                        d = e.beforeSuccess,
                        p = void 0 === d ? null : d,
                        h = e.renderInWebview,
                        y = void 0 !== h && h,
                        m = l$(),
                        v = m.phoneUpsellState,
                        g = m.dispatch,
                        b = G((0, R.useState)(lF), 2),
                        x = b[0],
                        w = b[1],
                        E = G((0, R.useState)(void 0), 2),
                        S = E[0],
                        P = E[1],
                        A = G((0, R.useState)(void 0), 2),
                        C = A[0],
                        k = A[1],
                        O = l5(v.pageName),
                        T = function() {
                            ib(lW.phoneNumberModalDismissed, {
                                origin: v.origin,
                                section: O
                            }), n(v.isPhoneVerified), g({
                                type: ly
                            })
                        },
                        I = function() {
                            return ow(function() {
                                var e, t, n, r;
                                return oE(this, function(o) {
                                    switch (o.label) {
                                        case 0:
                                            if (!p) return [3, 4];
                                            o.label = 1;
                                        case 1:
                                            return o.trys.push([1, 3, , 4]), [4, p()];
                                        case 2:
                                            return t = (e = G.apply(void 0, [o.sent(), 2]))[0], n = e[1], P(t), k(n), [3, 4];
                                        case 3:
                                            return r = o.sent(), console.error("Error from before success hook in phone verification: ".concat(String(r)), r), [3, 4];
                                        case 4:
                                            return g({
                                                type: lb,
                                                pageName: x
                                            }), [2]
                                    }
                                })
                            })()
                        };
                    (0, R.useEffect)(function() {
                        v.origin !== ih && ib(lW.phoneNumberModalShown, {
                            origin: v.origin,
                            section: O
                        })
                    }, [v.pageName, v.origin]), (0, R.useEffect)(function() {
                        g({
                            type: lE,
                            origin: o
                        })
                    }, []), (0, R.useEffect)(function() {
                        "challenge" !== o && ow(function() {
                            var e, t;
                            return oE(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, ow(function() {
                                            var e, t, n;
                                            return oE(this, function(r) {
                                                switch (r.label) {
                                                    case 0:
                                                        return e = lF, t = !1, [4, is.get({
                                                            retryable: !0,
                                                            withCredentials: !0,
                                                            url: "".concat(o4, "/user-settings-api/v1/user-settings/metadata")
                                                        }).then(function(e) {
                                                            return e
                                                        }, function(e) {
                                                            return null
                                                        })];
                                                    case 1:
                                                        return (null == (n = r.sent()) ? void 0 : n.isDiscoverabilitySettingsEnabled) === !0 && (null == n ? void 0 : n.showDiscoverabilityUpsells) === !0 && (e = lU, t = (null == n ? void 0 : n.prefillDiscoverabilitySetting) === !0), [2, {
                                                            successPage: e,
                                                            shouldPrefillAffirmativeDiscoverabilityConsent: t
                                                        }]
                                                }
                                            })
                                        })()];
                                    case 1:
                                        return t = (e = n.sent()).successPage, g({
                                            type: lS,
                                            shouldPrefillAffirmativeDiscoverabilityConsent: e.shouldPrefillAffirmativeDiscoverabilityConsent
                                        }), w(t), [2]
                                }
                            })
                        })()
                    }, []);
                    var M = v.pageName === lU;
                    return (0, N.jsxs)(_().Fragment, {
                        children: [v.isOpen && M && (0, N.jsx)(fz, {
                            onHide: T,
                            origin: o
                        }), (0, N.jsx)(lf, {
                            open: v.isOpen && !M,
                            onOpenChange: function(e) {
                                e || T()
                            },
                            size: "Large",
                            isModal: !0,
                            hasMarginTop: !1,
                            hasCloseAffordance: !1,
                            experimentalDisablePointerEventsStylingOnBody: !0,
                            children: (0, N.jsx)(ld, {
                                className: "phone-upsell-dialog".concat(y ? " phone-upsell-webview" : ""),
                                overlayClassName: "phone-upsell-overlay".concat(y ? " phone-upsell-webview-overlay" : ""),
                                children: function() {
                                    switch (v.pageName) {
                                        case lD:
                                            return (0, N.jsx)(fV, {
                                                translate: t,
                                                onHide: T,
                                                existingPhoneNumber: a,
                                                requireLegalTextCheckbox: s,
                                                headingKey: l,
                                                descriptionKey: c,
                                                legalTextKey: u,
                                                buttonKey: f
                                            });
                                        case lL:
                                            return (0, N.jsx)(fY, {
                                                translate: t,
                                                onHide: T,
                                                onVerify: I
                                            });
                                        case lF:
                                            return (0, N.jsx)(fW, {
                                                translate: t,
                                                onHide: T,
                                                headingKey: S,
                                                descriptionKey: C
                                            });
                                        case lH:
                                            return (0, N.jsx)(fJ, {
                                                translate: t,
                                                existingPhoneNumber: a,
                                                onHide: T
                                            });
                                        case lU:
                                            return null;
                                        default:
                                            return (0, N.jsx)(fV, {
                                                translate: t,
                                                onHide: T
                                            })
                                    }
                                }()
                            })
                        })]
                    })
                },
                f0 = function(e) {
                    var t = e.origin,
                        n = e.onClose,
                        r = e.existingPhoneNumber,
                        o = e.addPhoneRequireLegalTextCheckbox,
                        i = e.addPhoneHeadingKey,
                        a = e.addPhoneDescriptionKey,
                        s = e.addPhoneLegalTextKey,
                        l = e.addPhoneButtonKey,
                        c = e.beforeSuccess,
                        u = e.renderInWebview,
                        f = ax("Feature.VerificationUpsell");
                    return (0, N.jsx)(lq, {
                        children: (0, N.jsx)(fQ, {
                            translate: f,
                            onClose: void 0 === n ? function() {
                                return null
                            } : n,
                            origin: t,
                            existingPhoneNumber: void 0 === r ? null : r,
                            addPhoneRequireLegalTextCheckbox: o,
                            addPhoneHeadingKey: i,
                            addPhoneDescriptionKey: a,
                            addPhoneLegalTextKey: s,
                            addPhoneButtonKey: l,
                            beforeSuccess: c,
                            renderInWebview: u
                        })
                    })
                };
            j().UpsellService = {
                renderEmailUpsell: function(e) {
                    (0, D.ready)(function() {
                        var t = document.getElementById(iA);
                        t && ((0, T.unmountComponentAtNode)(t), (0, B.renderWithErrorBoundary)((0, N.jsx)(B.TranslationProvider, {
                            config: iC,
                            children: (0, N.jsx)(iP, {})
                        }), t), id(e))
                    })
                },
                renderPhoneUpsell: function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        t = e.onClose,
                        n = e.origin,
                        r = e.existingPhoneNumber,
                        o = e.addPhoneRequireLegalTextCheckbox,
                        i = e.addPhoneHeadingKey,
                        a = e.addPhoneDescriptionKey,
                        s = e.addPhoneLegalTextKey,
                        l = e.addPhoneButtonKey,
                        c = e.beforeSuccess,
                        u = e.containerId,
                        f = e.renderInWebview;
                    (0, D.ready)(function() {
                        var e = document.getElementById(null != u ? u : "phoneVerificationUpsell-container");
                        e && ((0, T.unmountComponentAtNode)(e), (0, B.renderWithErrorBoundary)((0, N.jsx)(tm, {
                            namespaces: ik,
                            children: (0, N.jsx)(f0, {
                                onClose: t,
                                origin: n,
                                existingPhoneNumber: r,
                                addPhoneRequireLegalTextCheckbox: o,
                                addPhoneHeadingKey: i,
                                addPhoneDescriptionKey: a,
                                addPhoneLegalTextKey: s,
                                addPhoneButtonKey: l,
                                beforeSuccess: c,
                                renderInWebview: f
                            })
                        }), e))
                    })
                },
                renderContactMethodPromptModal: function(e) {
                    var t = e.origin,
                        n = e.section;
                    (0, D.ready)(function() {
                        var e = document.getElementById("contactMethodPrompt-container");
                        e && ((0, T.unmountComponentAtNode)(e), (0, B.renderWithErrorBoundary)((0, N.jsx)(B.TranslationProvider, {
                            config: iC,
                            children: (0, N.jsx)(iH, {
                                origin: t,
                                section: n
                            })
                        }), e))
                    })
                },
                renderAgeEstimationPromptModal: function() {
                    (0, D.ready)(function() {
                        var e = document.getElementById("ageEstimationPrompt-container");
                        e && ((0, T.unmountComponentAtNode)(e), (0, B.renderWithErrorBoundary)((0, N.jsx)(B.TranslationProvider, {
                            config: iC,
                            children: (0, N.jsx)(oO, {})
                        }), e))
                    })
                }
            }, j().EmailVerificationService = {
                handleUserEmailUpsellAtLogout: function(e) {
                    return ow(function() {
                        var t;
                        return oE(this, function(n) {
                            switch (n.label) {
                                case 0:
                                    return [4, ow(function() {
                                        var e;
                                        return oE(this, function(t) {
                                            return e = {
                                                retryable: !0,
                                                withCredentials: !0,
                                                url: "".concat(o8, "/v2/metadata")
                                            }, [2, (0, oS.get)(e)]
                                        })
                                    })()];
                                case 1:
                                    if (!(null == (t = n.sent().data) ? void 0 : t.IsEmailUpsellAtLogoutEnabled)) return [2, !1];
                                    return [2, iu({
                                        origin: oW,
                                        skipCallback: e
                                    })]
                            }
                        })
                    })()
                },
                handleUserEmailUpsellAtBuyRobux: function(e) {
                    return iu({
                        origin: "buyRobuxPage",
                        skipCallback: e
                    })
                },
                handleUserEmailUpsellOnHomePage: id,
                handleUserEmailVerificationRequiredByPurchaseWarning: function() {
                    return iu({
                        origin: "purchaseWarning",
                        requireVerification: !0
                    })
                },
                handleUserEmailUpsellAtPremiumSubscription: function(e) {
                    return iu({
                        origin: "premiumSubscriptionPage",
                        skipCallback: e
                    })
                },
                handleUserEmailVerificationRequiredByBan: function() {
                    return iu({
                        origin: oz,
                        requireVerification: !0
                    })
                },
                openLogoutEmailUpsellModal: function(e) {
                    return ow(function() {
                        var t;
                        return oE(this, function(n) {
                            switch (n.label) {
                                case 0:
                                    return [4, il()];
                                case 1:
                                    return t = new CustomEvent("OpenVerificationModal", {
                                        detail: {
                                            origin: oW,
                                            skipCallback: e,
                                            isEmailVerified: !1,
                                            email: void 0,
                                            requireVerification: !1,
                                            settingsUiPolicy: n.sent()
                                        }
                                    }), window.dispatchEvent(t), [2]
                            }
                        })
                    })()
                }
            }, (0, D.ready)(function() {
                document.getElementById(iA) && (0, B.renderWithErrorBoundary)((0, N.jsx)(B.TranslationProvider, {
                    config: iC,
                    children: (0, N.jsx)(iP, {})
                }), document.getElementById(iA))
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "VerificationUpsell");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/verificationUpsell-9f1b4d0991d1714d.js.map