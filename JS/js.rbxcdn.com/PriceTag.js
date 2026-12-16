! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "3d702414866676d96cf449ded9208e279b8ed64d"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "db21932c-fcf1-4b12-9126-e8b9590bd193", e._sentryDebugIdIdentifier = "sentry-dbid-db21932c-fcf1-4b12-9126-e8b9590bd193")
    } catch (e) {}
}(),
function() {
    var e = {
            844: function(e, t, r) {
                "use strict";

                function n(e) {
                    return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
                }
                r.r(t), r.d(t, {
                    _: function() {
                        return n
                    }
                })
            },
            611: function(e, t, r) {
                var n = r(844);
                !
                /*!
                	Copyright (c) 2018 Jed Watson.
                	Licensed under the MIT License (MIT), see
                	http://jedwatson.github.io/classnames
                */
                function() {
                    "use strict";
                    var t = {}.hasOwnProperty;

                    function r() {
                        for (var e = "", a = 0; a < arguments.length; a++) {
                            var o = arguments[a];
                            o && (e = i(e, function(e) {
                                if ("string" == typeof e || "number" == typeof e) return e;
                                if ((void 0 === e ? "undefined" : n._(e)) !== "object") return "";
                                if (Array.isArray(e)) return r.apply(null, e);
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
                    e.exports ? (r.default = r, e.exports = r) : "function" == typeof define && "object" === n._(define.amd) && define.amd ? define("classnames", [], function() {
                        return r
                    }) : window.classNames = r
                }()
            }
        },
        t = {};

    function r(n) {
        var i = t[n];
        if (void 0 !== i) return i.exports;
        var a = t[n] = {
            exports: {}
        };
        return e[n](a, a.exports, r), a.exports
    }
    r.m = e, r.n = function(e) {
            var t = e && e.__esModule ? function() {
                return e.default
            } : function() {
                return e
            };
            return r.d(t, {
                a: t
            }), t
        }, r.d = function(e, t) {
            for (var n in t) r.o(t, n) && !r.o(e, n) && Object.defineProperty(e, n, {
                enumerable: !0,
                get: t[n]
            })
        }, r.o = function(e, t) {
            return Object.prototype.hasOwnProperty.call(e, t)
        }, r.r = function(e) {
            "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(e, Symbol.toStringTag, {
                value: "Module"
            }), Object.defineProperty(e, "__esModule", {
                value: !0
            })
        }, r.rv = function() {
            return "1.7.12"
        }, r.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";
            var e, t, n = window.ReactJSX,
                i = window.Roblox["core-scripts"].util.ready,
                a = r.n(i),
                o = window.Roblox["core-scripts"].react;

            function u(e, t, r) {
                return t in e ? Object.defineProperty(e, t, {
                    value: r,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = r, e
            }

            function c(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var r = null != arguments[t] ? arguments[t] : {},
                        n = Object.keys(r);
                    "function" == typeof Object.getOwnPropertySymbols && (n = n.concat(Object.getOwnPropertySymbols(r).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(r, e).enumerable
                    }))), n.forEach(function(t) {
                        u(e, t, r[t])
                    })
                }
                return e
            }

            function l(e, t) {
                return t = null != t ? t : {}, Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : (function(e) {
                    var t = Object.keys(e);
                    if (Object.getOwnPropertySymbols) {
                        var r = Object.getOwnPropertySymbols(e);
                        t.push.apply(t, r)
                    }
                    return t
                })(Object(t)).forEach(function(r) {
                    Object.defineProperty(e, r, Object.getOwnPropertyDescriptor(t, r))
                }), e
            }
            var s = window.PropTypes,
                f = r.n(s),
                d = window.React,
                y = r(611),
                m = r.n(y),
                p = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                v = ["JPY"];

            function b(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }

            function w(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var r = 0, n = Array(t); r < t; r++) n[r] = e[r];
                return n
            }

            function h(e, t) {
                return function(e) {
                    if (Array.isArray(e)) return e
                }(e) || function(e, t) {
                    var r, n, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var a = [],
                            o = !0,
                            u = !1;
                        try {
                            for (i = i.call(e); !(o = (r = i.next()).done) && (a.push(r.value), !t || a.length !== t); o = !0);
                        } catch (e) {
                            u = !0, n = e
                        } finally {
                            try {
                                o || null == i.return || i.return()
                            } finally {
                                if (u) throw n
                            }
                        }
                        return a
                    }
                }(e, t) || function(e, t) {
                    if (e) {
                        if ("string" == typeof e) return w(e, t);
                        var r = Object.prototype.toString.call(e).slice(8, -1);
                        if ("Object" === r && e.constructor && (r = e.constructor.name), "Map" === r || "Set" === r) return Array.from(r);
                        if ("Arguments" === r || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(r)) return w(e, t)
                    }
                }(e, t) || function() {
                    throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function g(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }
            var x = r(844);

            function S(e, t) {
                for (var r = 0; r < t.length; r++) {
                    var n = t[r];
                    n.enumerable = n.enumerable || !1, n.configurable = !0, "value" in n && (n.writable = !0), Object.defineProperty(e, n.key, n)
                }
            }
            var P = globalThis.window,
                C = void 0 === P ? void 0 : P,
                B = function(e, t) {
                    var r;
                    null == C || null == (r = C.Sentry) || r.captureException(e, t ? {
                        tags: t
                    } : void 0)
                };

            function O(e, t, r, n, i, a, o) {
                try {
                    var u = e[a](o),
                        c = u.value
                } catch (e) {
                    r(e);
                    return
                }
                u.done ? t(c) : Promise.resolve(c).then(n, i)
            }
            window.Roblox["core-scripts"].http.http;
            var E = window.Roblox["core-scripts"].environmentUrls,
                N = r.n(E);

            function j() {
                return null != t || (t = "".concat(N().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), t
            }
            var k = function() {},
                V = function(e, t) {
                    return e << 3 | t
                },
                T = V(1, 2),
                _ = V(2, 2),
                D = V(5, 2),
                I = V(6, 2),
                A = V(8, 2),
                R = V(1, 2),
                F = V(2, 1),
                M = V(3, 0),
                G = V(5, 2);
            V(1, 2), V(2, 1), V(3, 0), V(4, 2), V(5, 2), V(6, 0), V(8, 2);
            var U = V(4, 0),
                L = V(6, 2),
                z = V(7, 2);
            V(1, 0), V(2, 2);
            var q = V(1, 2),
                $ = V(2, 2),
                J = V(1, 2);
            V(1, 2), V(2, 2), V(1, 2);
            var W = new TextEncoder,
                Y = function() {
                    var e, t;

                    function r() {
                        (function(e, t) {
                            if (!b(e, t)) throw TypeError("Cannot call a class as a function")
                        })(this, r), u(this, "buf", [])
                    }
                    return e = r, t = [{
                        key: "writeVarint",
                        value: function(e) {
                            if ("number" == typeof e && Number.isInteger(t = Math.trunc(e)) && t >= -0x8000000000000000 && t < 0xffffffffffffffff) return void this.writeNumberVarint(Math.trunc(e));
                            var t, r = (void 0 === e ? "undefined" : (0, x._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (r < BigInt(0) && (r += BigInt(1) << BigInt(64)); r > BigInt(127);) this.buf.push(128 | Number(r & BigInt(127))), r >>= BigInt(7);
                            this.buf.push(Number(r))
                        }
                    }, {
                        key: "writeNumberVarint",
                        value: function(e) {
                            for (var t = (e % 0x100000000 + 0x100000000) % 0x100000000, r = (Math.floor(e / 0x100000000) + 0x100000000) % 0x100000000; r > 0 || t > 127;) this.buf.push(127 & t | 128), t = (t >>> 7 | r << 25) >>> 0, r >>>= 7;
                            this.buf.push(t)
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = W.encode(e);
                            this.writeVarint(t.length);
                            var r = !0,
                                n = !1,
                                i = void 0;
                            try {
                                for (var a, o = t[Symbol.iterator](); !(r = (a = o.next()).done); r = !0) {
                                    var u = a.value;
                                    this.buf.push(u)
                                }
                            } catch (e) {
                                n = !0, i = e
                            } finally {
                                try {
                                    r || null == o.return || o.return()
                                } finally {
                                    if (n) throw i
                                }
                            }
                        }
                    }, {
                        key: "writeBytes",
                        value: function(e) {
                            this.writeVarint(e.length);
                            var t = !0,
                                r = !1,
                                n = void 0;
                            try {
                                for (var i, a = e[Symbol.iterator](); !(t = (i = a.next()).done); t = !0) {
                                    var o = i.value;
                                    this.buf.push(o)
                                }
                            } catch (e) {
                                r = !0, n = e
                            } finally {
                                try {
                                    t || null == a.return || a.return()
                                } finally {
                                    if (r) throw n
                                }
                            }
                        }
                    }, {
                        key: "writeDouble",
                        value: function(e) {
                            var t = new DataView(new ArrayBuffer(8));
                            t.setFloat64(0, e, !0);
                            for (var r = 0; r < 8; r += 1) this.buf.push(t.getUint8(r))
                        }
                    }, {
                        key: "toBytes",
                        value: function() {
                            return new Uint8Array(this.buf)
                        }
                    }], S(e.prototype, t), r
                }();

            function Z(e, t, r) {
                var n = new Y;
                return n.writeVarint(V(1, 2)), n.writeString(e), n.writeVarint(t), r(n), n.toBytes()
            }

            function H(e) {
                var t = new Y;
                if (t.writeVarint(R), t.writeString(e.name), t.writeVarint(F), t.writeDouble(e.value), t.writeVarint(M), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var r = function(e) {
                        var t = new Y,
                            r = !0,
                            n = !1,
                            i = void 0;
                        try {
                            for (var a, o = Object.entries(e)[Symbol.iterator](); !(r = (a = o.next()).done); r = !0) ! function() {
                                var e = h(a.value, 2),
                                    r = e[0],
                                    n = e[1];
                                if ("string" == typeof n) {
                                    var i = Z(r, V(2, 2), function(e) {
                                        e.writeString(n)
                                    });
                                    t.writeVarint(D), t.writeBytes(i)
                                } else if ("boolean" == typeof n) {
                                    var o = Z(r, V(2, 0), function(e) {
                                        e.writeVarint(+!!n)
                                    });
                                    t.writeVarint(I), t.writeBytes(o)
                                } else if ((void 0 === n ? "undefined" : (0, x._)(n)) === "bigint") {
                                    var u = Z(r, V(2, 0), function(e) {
                                        e.writeVarint(n)
                                    });
                                    t.writeVarint(_), t.writeBytes(u)
                                } else if ("number" == typeof n)
                                    if (Number.isFinite(n))
                                        if (Number.isInteger(n) && n >= -0x80000000 && n <= 0x7fffffff) {
                                            var c = Z(r, V(2, 0), function(e) {
                                                e.writeVarint(n)
                                            });
                                            t.writeVarint(T), t.writeBytes(c)
                                        } else if (Number.isInteger(n) && n >= -0x8000000000000000 && n < 0x8000000000000000) {
                                    var l = Z(r, V(2, 0), function(e) {
                                        e.writeVarint(n)
                                    });
                                    t.writeVarint(_), t.writeBytes(l)
                                } else {
                                    var s = Z(r, V(2, 1), function(e) {
                                        e.writeDouble(n)
                                    });
                                    t.writeVarint(A), t.writeBytes(s)
                                } else {
                                    var f = Z(r, V(2, 2), function(e) {
                                        e.writeString(String(n))
                                    });
                                    t.writeVarint(D), t.writeBytes(f)
                                }
                            }()
                        } catch (e) {
                            n = !0, i = e
                        } finally {
                            try {
                                r || null == o.return || o.return()
                            } finally {
                                if (n) throw i
                            }
                        }
                        return t.toBytes()
                    }(e.attributes);
                    t.writeVarint(G), t.writeBytes(r)
                }
                return t.toBytes()
            }

            function X(e, t, r) {
                var n = new Y;
                n.writeVarint(U), n.writeVarint(r);
                var i = !0,
                    a = !1,
                    o = void 0;
                try {
                    for (var u, c = e[Symbol.iterator](); !(i = (u = c.next()).done); i = !0) {
                        var l = u.value;
                        n.writeVarint(L), n.writeBytes(l)
                    }
                } catch (e) {
                    a = !0, o = e
                } finally {
                    try {
                        i || null == c.return || c.return()
                    } finally {
                        if (a) throw o
                    }
                }
                var s = !0,
                    f = !1,
                    d = void 0;
                try {
                    for (var y, m = t[Symbol.iterator](); !(s = (y = m.next()).done); s = !0) {
                        var p = y.value;
                        n.writeVarint(z), n.writeBytes(p)
                    }
                } catch (e) {
                    f = !0, d = e
                } finally {
                    try {
                        s || null == m.return || m.return()
                    } finally {
                        if (f) throw d
                    }
                }
                return n.toBytes()
            }

            function K(e) {
                var t = new Y;
                t.writeVarint(q), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint($), t.writeBytes(e);
                var r = t.toBytes(),
                    n = new Y;
                return n.writeVarint(J), n.writeBytes(r), n.toBytes()
            }
            var Q = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function ee(e) {
                return Q.test(e)
            }
            var et = [],
                er = !1,
                en = !1;

            function ei(e, t, r) {
                try {
                    ! function(e, t) {
                        var r, n, i, a = e.map(function(e) {
                                return {
                                    name: e.name,
                                    value: e.value,
                                    timestampMs: e.timestampMs,
                                    attributes: e.attributes
                                }
                            }),
                            o = Date.now();
                        if (!0 === t || en || "u" > typeof document && "hidden" === document.visibilityState) n = K(X(a.map(H), [], o)).buffer, fetch("".concat(j()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(k);
                        else {
                            (i = K(X(a.map(H), [], o)), (r = function() {
                                var e, t, r, n, a, o, u, c, l, s, f, d, y;
                                return function(e, t) {
                                    var r, n, i, a = {
                                            label: 0,
                                            sent: function() {
                                                if (1 & i[0]) throw i[1];
                                                return i[1]
                                            },
                                            trys: [],
                                            ops: []
                                        },
                                        o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                                        u = Object.defineProperty;
                                    return u(o, "next", {
                                        value: c(0)
                                    }), u(o, "throw", {
                                        value: c(1)
                                    }), u(o, "return", {
                                        value: c(2)
                                    }), "function" == typeof Symbol && u(o, Symbol.iterator, {
                                        value: function() {
                                            return this
                                        }
                                    }), o;

                                    function c(u) {
                                        return function(c) {
                                            var l = [u, c];
                                            if (r) throw TypeError("Generator is already executing.");
                                            for (; o && (o = 0, l[0] && (a = 0)), a;) try {
                                                if (r = 1, n && (i = 2 & l[0] ? n.return : l[0] ? n.throw || ((i = n.return) && i.call(n), 0) : n.next) && !(i = i.call(n, l[1])).done) return i;
                                                switch (n = 0, i && (l = [2 & l[0], i.value]), l[0]) {
                                                    case 0:
                                                    case 1:
                                                        i = l;
                                                        break;
                                                    case 4:
                                                        return a.label++, {
                                                            value: l[1],
                                                            done: !1
                                                        };
                                                    case 5:
                                                        a.label++, n = l[1], l = [0];
                                                        continue;
                                                    case 7:
                                                        l = a.ops.pop(), a.trys.pop();
                                                        continue;
                                                    default:
                                                        if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === l[0] || 2 === l[0])) {
                                                            a = 0;
                                                            continue
                                                        }
                                                        if (3 === l[0] && (!i || l[1] > i[0] && l[1] < i[3])) {
                                                            a.label = l[1];
                                                            break
                                                        }
                                                        if (6 === l[0] && a.label < i[1]) {
                                                            a.label = i[1], i = l;
                                                            break
                                                        }
                                                        if (i && a.label < i[2]) {
                                                            a.label = i[2], a.ops.push(l);
                                                            break
                                                        }
                                                        i[2] && a.ops.pop(), a.trys.pop();
                                                        continue
                                                }
                                                l = t.call(e, a)
                                            } catch (e) {
                                                l = [6, e], n = 0
                                            } finally {
                                                r = i = 0
                                            }
                                            if (5 & l[0]) throw l[1];
                                            return {
                                                value: l[0] ? l[1] : void 0,
                                                done: !0
                                            }
                                        }
                                    }
                                }(this, function(m) {
                                    switch (m.label) {
                                        case 0:
                                            if ("u" < typeof CompressionStream) return [2, {
                                                body: i.buffer,
                                                compressed: !1
                                            }];
                                            return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(i).catch(k), t.close().catch(k), r = [], [4, (n = e.readable.getReader()).read()];
                                        case 1:
                                            a = m.sent(), m.label = 2;
                                        case 2:
                                            if (a.done) return [3, 4];
                                            return r.push(a.value), [4, n.read()];
                                        case 3:
                                            return a = m.sent(), [3, 2];
                                        case 4:
                                            o = new Uint8Array(r.reduce(function(e, t) {
                                                return e + t.length
                                            }, 0)), u = 0, c = !0, l = !1, s = void 0;
                                            try {
                                                for (f = r[Symbol.iterator](); !(c = (d = f.next()).done); c = !0) y = d.value, o.set(y, u), u += y.length
                                            } catch (e) {
                                                l = !0, s = e
                                            } finally {
                                                try {
                                                    c || null == f.return || f.return()
                                                } finally {
                                                    if (l) throw s
                                                }
                                            }
                                            return [2, {
                                                body: o.buffer,
                                                compressed: !0
                                            }]
                                    }
                                })
                            }, function() {
                                var e = this,
                                    t = arguments;
                                return new Promise(function(n, i) {
                                    var a = r.apply(e, t);

                                    function o(e) {
                                        O(a, n, i, o, u, "next", e)
                                    }

                                    function u(e) {
                                        O(a, n, i, o, u, "throw", e)
                                    }
                                    o(void 0)
                                })
                            })()).then(function(e) {
                                var t = e.body,
                                    r = e.compressed,
                                    n = {
                                        "Content-Type": "application/x-protobuf"
                                    };
                                return r && (n["Content-Encoding"] = "gzip"), fetch("".concat(j()).concat("/v1/events/single"), {
                                    method: "POST",
                                    headers: n,
                                    body: t,
                                    credentials: "include",
                                    keepalive: !0
                                })
                            }).catch(k)
                        }
                    }(e, r)
                } catch (e) {
                    t(e)
                }
            }

            function ea() {
                var e = !0,
                    t = !1,
                    r = void 0;
                try {
                    for (var n, i = et[Symbol.iterator](); !(e = (n = i.next()).done); e = !0) {
                        var a = n.value,
                            o = a.items,
                            u = a.onFlushError,
                            c = o.splice(0);
                        0 !== c.length && ei(c, u, !0)
                    }
                } catch (e) {
                    t = !0, r = e
                } finally {
                    try {
                        e || null == i.return || i.return()
                    } finally {
                        if (t) throw r
                    }
                }
            }
            var eo = {
                    featureName: "PaymentsPackage",
                    team: "Economy > Payments & Fraud",
                    features: {
                        PriceTag: {
                            counters: [{
                                name: "PriceTag_ArabicLocaleTriggered"
                            }],
                            criticalErrors: [{
                                name: "PriceTag_NumberFormatLocaleException",
                                dimensions: ["currencyCode", "internalPageName"]
                            }, {
                                name: "PriceTag_DataNotValid",
                                dimensions: ["currencyCode"]
                            }]
                        },
                        RobuxBalance: {
                            counters: [{
                                name: "RobuxBalance_UpdatedOnRefetch"
                            }],
                            apiCalls: ["GetRobuxBalance"]
                        },
                        PaymentSession: {
                            apiCalls: ["CreatePaymentSession", "GetPaymentSession", "GetPaymentSessionByCheckoutSessionId"]
                        },
                        Metadata: {
                            apiCalls: ["GetMetadata"]
                        },
                        PersonalizedBonusItem: {
                            apiCalls: ["CreateOrGetBonusSessionByPaymentSessionId", "GetDisplayableBonusForProduct", "GetBonusSessionByCheckoutSessionId", "GetThumbnails", "HandleGameJoinEvent"]
                        },
                        CreditConversion: {
                            errors: [{
                                name: "Error_CreditConversion_ApiFailed",
                                dimensions: ["call", "statusCode"]
                            }]
                        },
                        CreditBalancePayment: {
                            errors: [{
                                name: "Error_CreditBalancePayment_UpdateAddressFailed",
                                dimensions: ["statusCode"]
                            }]
                        }
                    }
                },
                eu = function(e) {
                    var t, r = Math.max(1, 10),
                        n = 250;

                    function i(e, t) {
                        console.error(e, t)
                    }
                    if (!ee(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                            name: e
                        }),
                        function() {};

                    function a(t) {
                        i("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                            name: e
                        })
                    }
                    var o = [];
                    return et.push({
                            items: o,
                            onFlushError: a
                        }), er || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                            "hidden" === document.visibilityState && ea()
                        }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                            en = !0, ea()
                        }), er = !0),
                        function(u, c, l) {
                            var s = "".concat(e, "_").concat(u);
                            if (! function(e, t) {
                                    if (!ee(e)) return !1;
                                    if (t) {
                                        var r = !0,
                                            n = !1,
                                            i = void 0;
                                        try {
                                            for (var a, o = Object.keys(t)[Symbol.iterator](); !(r = (a = o.next()).done); r = !0) {
                                                var u = a.value;
                                                if (!ee(u)) return !1
                                            }
                                        } catch (e) {
                                            n = !0, i = e
                                        } finally {
                                            try {
                                                r || null == o.return || o.return()
                                            } finally {
                                                if (n) throw i
                                            }
                                        }
                                    }
                                    return !0
                                }(s, c)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                                name: u,
                                attributes: c
                            });
                            var f = null != l ? l : 1;
                            if (!Number.isFinite(f)) return void i("@rbx/web-telemetry: value must be a finite number", {
                                name: u,
                                attributes: c
                            });
                            var d = c && Object.keys(c).length > 0 ? c : void 0;
                            o.push({
                                name: s,
                                attributes: d,
                                value: f,
                                timestampMs: Date.now()
                            }), o.length >= r ? (void 0 !== t && (clearTimeout(t), t = void 0), ei(o.splice(0, r), a)) : void 0 === t && (t = setTimeout(function() {
                                for (t = void 0; o.length > 0;) ei(o.splice(0, r), a)
                            }, n))
                        }
                }(eo.featureName),
                ec = function(e) {
                    var t = e.publish,
                        r = e.captureException,
                        n = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var a = b(i, Error) ? i.name || "Error" : "UnknownError",
                                o = n ? "".concat(n, "_").concat(e) : e;
                            return g("captureException", function() {
                                null == r || r(i, {
                                    error_counter: o
                                })
                            }), l(c({}, t), {
                                errorType: a
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
                            var i = h(r, 2),
                                a = i[0],
                                o = i[1];
                            g("publish", function() {
                                t(a, o)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
                            var a = h(r, 3),
                                o = a[0],
                                u = a[1],
                                s = a[2],
                                f = i(o, l(c({}, null != u ? u : {}), {
                                    severity: "error"
                                }), s);
                            g("publish", function() {
                                t(o, f)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
                            var a = h(r, 3),
                                o = a[0],
                                u = a[1],
                                s = a[2],
                                f = i(o, l(c({}, null != u ? u : {}), {
                                    severity: "critical"
                                }), s);
                            g("publish", function() {
                                t(o, f)
                            })
                        }
                    }
                }({
                    publish: eu,
                    captureException: B
                }),
                el = ec.trackCounter,
                es = (ec.trackError, ec.trackCriticalError);

            function ef(e) {
                var t = function(e) {
                        var t, r = e.amount,
                            n = e.currencyCode,
                            i = e.tagClassName,
                            a = Math.abs(r),
                            o = "".concat(a).concat(n),
                            u = m()("price-tag", i);
                        try {
                            var c, l = (c = Intl.NumberFormat().resolvedOptions().locale).startsWith("ar-") ? (el("PriceTag_ArabicLocaleTriggered"), c.replace("ar-", "en-")) : c,
                                s = {
                                    style: "currency",
                                    currency: n,
                                    notation: "standard"
                                };
                            a >= 1e4 && !v.includes(n) && (s.minimumFractionDigits = 0, s.maximumFractionDigits = 2, s.maximumSignificantDigits = 21, s.notation = "compact"), u.split(" ").includes("navbar-compact") && (s.maximumSignificantDigits = 4), o = Intl.NumberFormat(l, s).format(a)
                        } catch (e) {
                            es("PriceTag_NumberFormatLocaleException", {
                                currencyCode: null === n ? "null" : void 0 === n ? "undefined" : "" === n ? "empty" : "string" == typeof n && /^[a-z]{3}$/i.test(n) ? n.toUpperCase() : "invalid",
                                internalPageName: null != (t = p()) ? t : "unknown"
                            })
                        }
                        return {
                            formattedAmount: o,
                            isNegative: r < 0,
                            className: u
                        }
                    }({
                        amount: e.amount,
                        currencyCode: e.currencyCode,
                        tagClassName: e.tagClassName
                    }),
                    r = t.formattedAmount,
                    i = t.isNegative,
                    a = t.className;
                return (0, n.jsxs)("div", {
                    className: "inline-flex items-center gap-xsmall",
                    children: [i && (0, n.jsx)("span", {
                        className: a,
                        children: "-"
                    }), (0, n.jsx)("span", {
                        className: a,
                        children: r
                    })]
                })
            }

            function ed(e) {
                var t, r, i, a = e.containerDataset,
                    o = e.options,
                    u = null != (t = null == o ? void 0 : o.amount) ? t : parseFloat(null != (r = null == a ? void 0 : a.amount) ? r : ""),
                    s = null != (i = null == o ? void 0 : o.currencyCode) ? i : null == a ? void 0 : a.currencyCode;
                return !s || !u && 0 !== u || Number.isNaN(u) ? (es("PriceTag_DataNotValid", {
                    currencyCode: null != s ? s : "unknown"
                }), null) : (0, n.jsx)(ef, l(c({}, o), {
                    amount: u,
                    currencyCode: s
                }))
            }(e = {
                publish: eu,
                captureException: B,
                featureName: eo.featureName
            }).publish, e.captureException, e.featureName, d.Component, ef.propTypes = {
                amount: f().number.isRequired,
                currencyCode: f().string.isRequired
            }, ed.defaultProps = {
                containerDataset: {},
                options: {}
            }, ed.propTypes = {
                containerDataset: f().shape({
                    amount: f().string,
                    currencyCode: f().string
                }),
                options: f().shape({
                    amount: f().number,
                    currencyCode: f().string,
                    tagClassName: f().string
                })
            }, a()(function() {
                window.addEventListener("price-tag:render", function(e) {
                    var t, r, i, a;
                    i = null != (r = null == (t = e.detail) ? void 0 : t.targetSelector) ? r : ".fiat-price-tag", 0 === (a = document.querySelectorAll(i)).length && (a = document.querySelectorAll("#fiat-price-tag")), a.forEach(function(e) {
                        var r = e.dataset;
                        (0, o.renderWithErrorBoundary)((0, n.jsx)(ed, {
                            containerDataset: r,
                            options: t
                        }), e)
                    })
                })
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "PriceTag");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/priceTag-722e53143fd9fa95.js.map