! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "3d702414866676d96cf449ded9208e279b8ed64d"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "cdd3f87a-8ae4-4167-99a0-a2153de99aec", e._sentryDebugIdIdentifier = "sentry-dbid-cdd3f87a-8ae4-4167-99a0-a2153de99aec")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e, t, r = {},
        n = {};

    function i(e) {
        var t = n[e];
        if (void 0 !== t) return t.exports;
        var o = n[e] = {
            exports: {}
        };
        return r[e](o, o.exports, i), o.exports
    }
    i.n = function(e) {
        var t = e && e.__esModule ? function() {
            return e.default
        } : function() {
            return e
        };
        return i.d(t, {
            a: t
        }), t
    }, i.d = function(e, t) {
        for (var r in t) i.o(t, r) && !i.o(e, r) && Object.defineProperty(e, r, {
            enumerable: !0,
            get: t[r]
        })
    }, i.o = function(e, t) {
        return Object.prototype.hasOwnProperty.call(e, t)
    }, i.rv = function() {
        return "1.7.12"
    }, i.ruid = "bundler=rspack@1.7.12";
    var o = window.Roblox,
        a = i.n(o);

    function l(e, t, r, n, i, o, a) {
        try {
            var l = e[o](a),
                c = l.value
        } catch (e) {
            r(e);
            return
        }
        l.done ? t(c) : Promise.resolve(c).then(n, i)
    }

    function c(e) {
        return function() {
            var t = this,
                r = arguments;
            return new Promise(function(n, i) {
                var o = e.apply(t, r);

                function a(e) {
                    l(o, n, i, a, c, "next", e)
                }

                function c(e) {
                    l(o, n, i, a, c, "throw", e)
                }
                a(void 0)
            })
        }
    }

    function u(e, t, r) {
        return t in e ? Object.defineProperty(e, t, {
            value: r,
            enumerable: !0,
            configurable: !0,
            writable: !0
        }) : e[t] = r, e
    }

    function s(e) {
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

    function f(e, t) {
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

    function d(e, t) {
        var r, n, i, o = {
                label: 0,
                sent: function() {
                    if (1 & i[0]) throw i[1];
                    return i[1]
                },
                trys: [],
                ops: []
            },
            a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
            l = Object.defineProperty;
        return l(a, "next", {
            value: c(0)
        }), l(a, "throw", {
            value: c(1)
        }), l(a, "return", {
            value: c(2)
        }), "function" == typeof Symbol && l(a, Symbol.iterator, {
            value: function() {
                return this
            }
        }), a;

        function c(l) {
            return function(c) {
                var u = [l, c];
                if (r) throw TypeError("Generator is already executing.");
                for (; a && (a = 0, u[0] && (o = 0)), o;) try {
                    if (r = 1, n && (i = 2 & u[0] ? n.return : u[0] ? n.throw || ((i = n.return) && i.call(n), 0) : n.next) && !(i = i.call(n, u[1])).done) return i;
                    switch (n = 0, i && (u = [2 & u[0], i.value]), u[0]) {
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
                            o.label++, n = u[1], u = [0];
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
                    u = [6, e], n = 0
                } finally {
                    r = i = 0
                }
                if (5 & u[0]) throw u[1];
                return {
                    value: u[0] ? u[1] : void 0,
                    done: !0
                }
            }
        }
    }
    var v = window.Roblox["core-scripts"].http.http,
        y = window.Roblox["core-scripts"].environmentUrls,
        p = i.n(y),
        m = {
            assetRootUrlTemplate: "catalog",
            bundleRootUrlTemplate: "bundles",
            getRecommendations: {
                url: "".concat(y.EnvironmentUrls.catalogApi, "/v2/recommendations/complement-assets"),
                retryable: !0,
                withCredentials: !0
            },
            postItemDetails: {
                url: "".concat(y.EnvironmentUrls.catalogApi, "/v1/catalog/items/details"),
                retryable: !0,
                withCredentials: !0
            },
            postCollectibleItemDetails: {
                url: "".concat(y.EnvironmentUrls.apiGatewayUrl, "/marketplace-items/v1/items/details"),
                retryable: !0,
                withCredentials: !0
            },
            getItemOwnershipUrl: function(e, t, r) {
                return "".concat(y.EnvironmentUrls.inventoryApi, "/v1/users/").concat(e, "/items/").concat(t, "/").concat(r, "/is-owned")
            }
        },
        b = ((e = {})[e.DETAILS_NOT_HYDRATED = 0] = "DETAILS_NOT_HYDRATED", e[e.DETAILS_LOADING = 1] = "DETAILS_LOADING", e[e.DETAILS_HYDRATED = 2] = "DETAILS_HYDRATED", e);

    function h(e, t) {
        return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
    }

    function w(e, t) {
        (null == t || t > e.length) && (t = e.length);
        for (var r = 0, n = Array(t); r < t; r++) n[r] = e[r];
        return n
    }

    function g(e, t) {
        if (e) {
            if ("string" == typeof e) return w(e, t);
            var r = Object.prototype.toString.call(e).slice(8, -1);
            if ("Object" === r && e.constructor && (r = e.constructor.name), "Map" === r || "Set" === r) return Array.from(r);
            if ("Arguments" === r || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(r)) return w(e, t)
        }
    }

    function I(e, t) {
        return function(e) {
            if (Array.isArray(e)) return e
        }(e) || function(e, t) {
            var r, n, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
            if (null != i) {
                var o = [],
                    a = !0,
                    l = !1;
                try {
                    for (i = i.call(e); !(a = (r = i.next()).done) && (o.push(r.value), !t || o.length !== t); a = !0);
                } catch (e) {
                    l = !0, n = e
                } finally {
                    try {
                        a || null == i.return || i.return()
                    } finally {
                        if (l) throw n
                    }
                }
                return o
            }
        }(e, t) || g(e, t) || function() {
            throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }

    function S(e, t) {
        try {
            t()
        } catch (t) {
            try {
                console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
            } catch (e) {}
        }
    }

    function D(e) {
        return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
    }

    function E() {
        return null != t || (t = "".concat(p().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), t
    }
    var T = function() {},
        x = function(e, t) {
            return e << 3 | t
        },
        A = x(1, 2),
        O = x(2, 2),
        R = x(5, 2),
        L = x(6, 2),
        P = x(8, 2),
        _ = x(1, 2),
        C = x(2, 1),
        B = x(3, 0),
        V = x(5, 2);
    x(1, 2), x(2, 1), x(3, 0), x(4, 2), x(5, 2), x(6, 0), x(8, 2);
    var k = x(4, 0),
        j = x(6, 2),
        U = x(7, 2);
    x(1, 0), x(2, 2);
    var N = x(1, 2),
        M = x(2, 2),
        H = x(1, 2);
    x(1, 2), x(2, 2), x(1, 2);
    var F = new TextEncoder,
        Y = function() {
            var e;

            function t() {
                if (!h(this, t)) throw TypeError("Cannot call a class as a function");
                u(this, "buf", [])
            }
            return e = [{
                    key: "writeVarint",
                    value: function(e) {
                        if ("number" == typeof e && Number.isInteger(t = Math.trunc(e)) && t >= -0x8000000000000000 && t < 0xffffffffffffffff) return void this.writeNumberVarint(Math.trunc(e));
                        var t, r = (void 0 === e ? "undefined" : D(e)) === "bigint" ? e : BigInt(Math.trunc(e));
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
                        var t = F.encode(e);
                        this.writeVarint(t.length);
                        var r = !0,
                            n = !1,
                            i = void 0;
                        try {
                            for (var o, a = t[Symbol.iterator](); !(r = (o = a.next()).done); r = !0) {
                                var l = o.value;
                                this.buf.push(l)
                            }
                        } catch (e) {
                            n = !0, i = e
                        } finally {
                            try {
                                r || null == a.return || a.return()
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
                            for (var i, o = e[Symbol.iterator](); !(t = (i = o.next()).done); t = !0) {
                                var a = i.value;
                                this.buf.push(a)
                            }
                        } catch (e) {
                            r = !0, n = e
                        } finally {
                            try {
                                t || null == o.return || o.return()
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
                }],
                function(e, t) {
                    for (var r = 0; r < t.length; r++) {
                        var n = t[r];
                        n.enumerable = n.enumerable || !1, n.configurable = !0, "value" in n && (n.writable = !0), Object.defineProperty(e, n.key, n)
                    }
                }(t.prototype, e), t
        }();

    function G(e, t, r) {
        var n = new Y;
        return n.writeVarint(x(1, 2)), n.writeString(e), n.writeVarint(t), r(n), n.toBytes()
    }

    function q(e) {
        var t = new Y;
        if (t.writeVarint(_), t.writeString(e.name), t.writeVarint(C), t.writeDouble(e.value), t.writeVarint(B), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
            var r = function(e) {
                var t = new Y,
                    r = !0,
                    n = !1,
                    i = void 0;
                try {
                    for (var o, a = Object.entries(e)[Symbol.iterator](); !(r = (o = a.next()).done); r = !0) ! function() {
                        var e = I(o.value, 2),
                            r = e[0],
                            n = e[1];
                        if ("string" == typeof n) {
                            var i = G(r, x(2, 2), function(e) {
                                e.writeString(n)
                            });
                            t.writeVarint(R), t.writeBytes(i)
                        } else if ("boolean" == typeof n) {
                            var a = G(r, x(2, 0), function(e) {
                                e.writeVarint(+!!n)
                            });
                            t.writeVarint(L), t.writeBytes(a)
                        } else if ((void 0 === n ? "undefined" : D(n)) === "bigint") {
                            var l = G(r, x(2, 0), function(e) {
                                e.writeVarint(n)
                            });
                            t.writeVarint(O), t.writeBytes(l)
                        } else if ("number" == typeof n)
                            if (Number.isFinite(n))
                                if (Number.isInteger(n) && n >= -0x80000000 && n <= 0x7fffffff) {
                                    var c = G(r, x(2, 0), function(e) {
                                        e.writeVarint(n)
                                    });
                                    t.writeVarint(A), t.writeBytes(c)
                                } else if (Number.isInteger(n) && n >= -0x8000000000000000 && n < 0x8000000000000000) {
                            var u = G(r, x(2, 0), function(e) {
                                e.writeVarint(n)
                            });
                            t.writeVarint(O), t.writeBytes(u)
                        } else {
                            var s = G(r, x(2, 1), function(e) {
                                e.writeDouble(n)
                            });
                            t.writeVarint(P), t.writeBytes(s)
                        } else {
                            var f = G(r, x(2, 2), function(e) {
                                e.writeString(String(n))
                            });
                            t.writeVarint(R), t.writeBytes(f)
                        }
                    }()
                } catch (e) {
                    n = !0, i = e
                } finally {
                    try {
                        r || null == a.return || a.return()
                    } finally {
                        if (n) throw i
                    }
                }
                return t.toBytes()
            }(e.attributes);
            t.writeVarint(V), t.writeBytes(r)
        }
        return t.toBytes()
    }

    function z(e, t, r) {
        var n = new Y;
        n.writeVarint(k), n.writeVarint(r);
        var i = !0,
            o = !1,
            a = void 0;
        try {
            for (var l, c = e[Symbol.iterator](); !(i = (l = c.next()).done); i = !0) {
                var u = l.value;
                n.writeVarint(j), n.writeBytes(u)
            }
        } catch (e) {
            o = !0, a = e
        } finally {
            try {
                i || null == c.return || c.return()
            } finally {
                if (o) throw a
            }
        }
        var s = !0,
            f = !1,
            d = void 0;
        try {
            for (var v, y = t[Symbol.iterator](); !(s = (v = y.next()).done); s = !0) {
                var p = v.value;
                n.writeVarint(U), n.writeBytes(p)
            }
        } catch (e) {
            f = !0, d = e
        } finally {
            try {
                s || null == y.return || y.return()
            } finally {
                if (f) throw d
            }
        }
        return n.toBytes()
    }

    function $(e) {
        var t = new Y;
        t.writeVarint(N), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(M), t.writeBytes(e);
        var r = t.toBytes(),
            n = new Y;
        return n.writeVarint(H), n.writeBytes(r), n.toBytes()
    }
    var Z = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

    function K(e) {
        return Z.test(e)
    }
    var W = [],
        J = !1,
        Q = !1;

    function X(e, t, r) {
        try {
            ! function(e, t) {
                var r, n, i = e.map(function(e) {
                        return {
                            name: e.name,
                            value: e.value,
                            timestampMs: e.timestampMs,
                            attributes: e.attributes
                        }
                    }),
                    o = Date.now();
                !0 === t || Q || "u" > typeof document && "hidden" === document.visibilityState ? (r = $(z(i.map(q), [], o)).buffer, fetch("".concat(E()).concat("/v1/events/single"), {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-protobuf"
                    },
                    body: r,
                    credentials: "include",
                    keepalive: !0
                }).catch(T)) : (n = $(z(i.map(q), [], o)), c(function() {
                    var e, t, r, i, o, a, l, c, u, s, f, v, y;
                    return d(this, function(d) {
                        switch (d.label) {
                            case 0:
                                if ("u" < typeof CompressionStream) return [2, {
                                    body: n.buffer,
                                    compressed: !1
                                }];
                                return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(n).catch(T), t.close().catch(T), r = [], [4, (i = e.readable.getReader()).read()];
                            case 1:
                                o = d.sent(), d.label = 2;
                            case 2:
                                if (o.done) return [3, 4];
                                return r.push(o.value), [4, i.read()];
                            case 3:
                                return o = d.sent(), [3, 2];
                            case 4:
                                a = new Uint8Array(r.reduce(function(e, t) {
                                    return e + t.length
                                }, 0)), l = 0, c = !0, u = !1, s = void 0;
                                try {
                                    for (f = r[Symbol.iterator](); !(c = (v = f.next()).done); c = !0) y = v.value, a.set(y, l), l += y.length
                                } catch (e) {
                                    u = !0, s = e
                                } finally {
                                    try {
                                        c || null == f.return || f.return()
                                    } finally {
                                        if (u) throw s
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
                        r = e.compressed,
                        n = {
                            "Content-Type": "application/x-protobuf"
                        };
                    return r && (n["Content-Encoding"] = "gzip"), fetch("".concat(E()).concat("/v1/events/single"), {
                        method: "POST",
                        headers: n,
                        body: t,
                        credentials: "include",
                        keepalive: !0
                    })
                }).catch(T)
            }(e, r)
        } catch (e) {
            t(e)
        }
    }

    function ee() {
        var e = !0,
            t = !1,
            r = void 0;
        try {
            for (var n, i = W[Symbol.iterator](); !(e = (n = i.next()).done); e = !0) {
                var o = n.value,
                    a = o.items,
                    l = o.onFlushError,
                    c = a.splice(0);
                0 !== c.length && X(c, l, !0)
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
    var et = function(e) {
        var t = e.publish,
            r = e.captureException,
            n = e.featureName;

        function i(e, t, i) {
            if (null != i) {
                var o = h(i, Error) ? i.name || "Error" : "UnknownError",
                    a = n ? "".concat(n, "_").concat(e) : e;
                return S("captureException", function() {
                    null == r || r(i, {
                        error_counter: a
                    })
                }), f(s({}, t), {
                    errorType: o
                })
            }
            return t
        }
        return {
            trackCounter: function() {
                for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
                var i = I(r, 2),
                    o = i[0],
                    a = i[1];
                S("publish", function() {
                    t(o, a)
                })
            },
            trackError: function() {
                for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
                var o = I(r, 3),
                    a = o[0],
                    l = o[1],
                    c = o[2],
                    u = i(a, f(s({}, null != l ? l : {}), {
                        severity: "error"
                    }), c);
                S("publish", function() {
                    t(a, u)
                })
            },
            trackCriticalError: function() {
                for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
                var o = I(r, 3),
                    a = o[0],
                    l = o[1],
                    c = o[2],
                    u = i(a, f(s({}, null != l ? l : {}), {
                        severity: "critical"
                    }), c);
                S("publish", function() {
                    t(a, u)
                })
            }
        }
    }({
        publish: function(e) {
            var t, r = Math.max(1, 10),
                n = 250;

            function i(e, t) {
                console.error(e, t)
            }
            if (!K(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                    name: e
                }),
                function() {};

            function o(t) {
                i("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                    name: e
                })
            }
            var a = [];
            return W.push({
                    items: a,
                    onFlushError: o
                }), J || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                    "hidden" === document.visibilityState && ee()
                }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                    Q = !0, ee()
                }), J = !0),
                function(l, c, u) {
                    var s = "".concat(e, "_").concat(l);
                    if (! function(e, t) {
                            if (!K(e)) return !1;
                            if (t) {
                                var r = !0,
                                    n = !1,
                                    i = void 0;
                                try {
                                    for (var o, a = Object.keys(t)[Symbol.iterator](); !(r = (o = a.next()).done); r = !0) {
                                        var l = o.value;
                                        if (!K(l)) return !1
                                    }
                                } catch (e) {
                                    n = !0, i = e
                                } finally {
                                    try {
                                        r || null == a.return || a.return()
                                    } finally {
                                        if (n) throw i
                                    }
                                }
                            }
                            return !0
                        }(s, c)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                        name: l,
                        attributes: c
                    });
                    var f = null != u ? u : 1;
                    if (!Number.isFinite(f)) return void i("@rbx/web-telemetry: value must be a finite number", {
                        name: l,
                        attributes: c
                    });
                    var d = c && Object.keys(c).length > 0 ? c : void 0;
                    a.push({
                        name: s,
                        attributes: d,
                        value: f,
                        timestampMs: Date.now()
                    }), a.length >= r ? (void 0 !== t && (clearTimeout(t), t = void 0), X(a.splice(0, r), o)) : void 0 === t && (t = setTimeout(function() {
                        for (t = void 0; a.length > 0;) X(a.splice(0, r), o)
                    }, n))
                }
        }("Catalog"),
        captureException: function(e, t) {
            var r;
            console.error(e, t), null == (r = "u" < typeof window ? void 0 : window.Sentry) || r.captureException(e, t ? {
                extra: t
            } : void 0)
        }
    });
    et.trackCounter;
    var er = et.trackError;
    et.trackCriticalError;
    var en = window.CoreRobloxUtilities,
        ei = function(e, t) {
            return "ITEM_DETAILS_HYDRATION_".concat(t.toUpperCase(), "_").concat(e)
        },
        eo = function(e) {
            return "ITEM_DETAILS_HYDRATION_".concat(e.toUpperCase(), "_TRACKING")
        },
        ea = function(e) {
            var t = [];
            return en.localStorageService.setLocalStorage(eo(e), t), t
        },
        el = function(e) {
            try {
                return en.localStorageService.getLocalStorage(eo(e))
            } catch (e) {
                return
            }
        },
        ec = function(e, t) {
            var r = el(e);
            null == r && (r = ea(e)), r.push(t), en.localStorageService.setLocalStorage(eo(e), r)
        },
        eu = function(e, t) {
            try {
                return en.localStorageService.getLocalStorage(ei(e, t))
            } catch (e) {
                return
            }
        },
        es = function(e, t, r) {
            if (!r) {
                var n = {};
                n.status = b.DETAILS_LOADING, n.lastModifiedTimestamp = Date.now(), en.localStorageService.setLocalStorage(ei(e, t), n), ec(t, e)
            }
        },
        ef = function(e, t, r, n) {
            if (!n) {
                var i = {};
                i.status = b.DETAILS_HYDRATED, i.details = r, i.lastModifiedTimestamp = Date.now(), en.localStorageService.setLocalStorage(ei(e, t), i), ec(t, e)
            }
        },
        ed = function(e) {
            var t = el(e),
                r = [];
            null != t && t.forEach(function(t) {
                var n = eu(t, e);
                (null == n ? void 0 : n.lastModifiedTimestamp) === void 0 || Date.now() - (null == n ? void 0 : n.lastModifiedTimestamp) > 1e4 ? en.localStorageService.removeLocalStorage(ei(t, e)) : r.push(t)
            }), en.localStorageService.setLocalStorage(eo(e), r)
        },
        ev = function() {
            ed("asset"), ed("bundle")
        },
        ey = function(e) {
            return new Promise(function(t) {
                return setTimeout(function() {
                    return t(void 0)
                }, e)
            })
        },
        ep = function(e, t) {
            if (!(e.itemRestrictions.includes("Limited") || e.itemRestrictions.includes("LimitedUnique"))) {
                if (e.collectibleItemId && t) {
                    if (e.itemRestrictions.includes("Collectible")) {
                        if (0 === t.unitsAvailableForConsumption || 0 === t.quantityLimitPerUser) return
                    } else if (0 !== t.quantityLimitPerUser) return t.quantityLimitPerUser
                }
                return 1
            }
        },
        em = function(e, t) {
            if (void 0 !== e) return t ? e - t.totalDiscountAmount : e
        },
        eb = function(e, t) {
            if (!e.isOffSale && !(e.itemRestrictions.includes("Limited") || e.itemRestrictions.includes("LimitedUnique"))) {
                if (e.collectibleItemId && t) {
                    if (e.itemRestrictions.includes("Collectible")) {
                        if (void 0 !== e.collectibleItemId && e.itemRestrictions.includes("Collectible") && (0 === t.unitsAvailableForConsumption || t.lowestResalePrice && 0 !== t.lowestResalePrice && t.lowestResalePrice < t.price || "ExperiencesDevApiOnly" === t.saleLocationType)) {
                            if (0 === t.lowestResalePrice) return;
                            return t.lowestResalePrice
                        }
                        return t.price
                    }
                    if ("ExperiencesDevApiOnly" === t.saleLocationType) return;
                    return t.price
                }
                return em(e.price, e.discountInformation)
            }
        },
        eh = function(e, t) {
            var r, n;
            return {
                purchasable: (r = e, n = t, !(r.isOffSale || (r.itemRestrictions.includes("Limited") || r.itemRestrictions.includes("LimitedUnique")) && !0 !== r.hasResellers || r.collectibleItemId && n && (void 0 === n || 0 === n.unitsAvailableForConsumption && !1 === n.hasResellers && r.itemRestrictions.includes("Collectible") || !(void 0 !== r.collectibleItemId && r.itemRestrictions.includes("Collectible") && !0 === n.hasResellers && (0 === n.unitsAvailableForConsumption || n.lowestResalePrice && 0 !== n.lowestResalePrice && n.lowestResalePrice < n.price || "ExperiencesDevApiOnly" === n.saleLocationType)) && "ExperiencesDevApiOnly" === n.saleLocationType)) && !r.isOffSale),
                ownershipLimit: ep(e, t),
                purchasePrice: eb(e, t),
                purchaseFromReseller: !!(e.itemRestrictions.includes("Limited") || e.itemRestrictions.includes("LimitedUnique")) || !!e.collectibleItemId && !!t && void 0 !== e.collectibleItemId && e.itemRestrictions.includes("Collectible") && !0 === t.hasResellers && (0 === t.unitsAvailableForConsumption || 0 !== t.lowestResalePrice && t.lowestResalePrice && t.lowestResalePrice < t.price || "ExperiencesDevApiOnly" === t.saleLocationType)
            }
        },
        ew = function(e, t) {
            return c(function() {
                var r;
                return d(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (n.trys.push([0, 2, , 3]), t <= 0 || e.length <= 0) return t <= 0 && e.length > 0 && er("ItemDetailsHydrationExhausted"), [2, void 0];
                            return r = [], [4, Promise.resolve((0, v.post)(m.postItemDetails, {
                                items: e
                            }))];
                        case 1:
                            if (n.sent().data.data.forEach(function(e) {
                                    r.push(f(s({}, e), {
                                        purchaseInfo: void 0 === e.collectibleItemId ? eh(e, void 0) : void 0,
                                        timedOptions: void 0
                                    }))
                                }), r.length === e.length) return [2, r];
                            return [3, 3];
                        case 2:
                            return n.sent(), [2, ew(e, t - 1)];
                        case 3:
                            return [2, ew(e, t - 1)]
                    }
                })
            })()
        },
        eg = function(e, t) {
            return c(function() {
                var r, n, i;
                return d(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (r = [], n = [], e.forEach(function(e) {
                                    var t = eu(e.id, e.itemType);
                                    void 0 !== t && t.status === b.DETAILS_HYDRATED ? r.push(t.details) : n.push(e)
                                }), !(n.length > 0 && t > 0)) return [3, 3];
                            return [4, ey(500)];
                        case 1:
                            return o.sent(), [4, eg(n, t - 1)];
                        case 2:
                            return (i = o.sent()).hydratedItemDetails = r.concat(i.hydratedItemDetails), [2, i];
                        case 3:
                            return [2, {
                                hydratedItemDetails: r,
                                nonHydratedItemDetails: n
                            }]
                    }
                })
            })()
        },
        eI = function(e, t, r) {
            return c(function() {
                var n, i, o;
                return d(this, function(a) {
                    switch (a.label) {
                        case 0:
                            for (o = 0, n = function(r) {
                                    var n = t[r],
                                        o = e.find(function(e) {
                                            return e.collectibleItemId === n
                                        });
                                    if (o) {
                                        var a = eu(o.id, o.itemType);
                                        a && void 0 === a.details.collectibleItemDetails && i.push(n)
                                    }
                                }, i = []; o < t.length; o++) n(o);
                            if (!(i.length > 0 && r > 0)) return [3, 3];
                            return [4, ey(500)];
                        case 1:
                            return a.sent(), [4, eI(e, i, r - 1)];
                        case 2:
                            a.sent(), a.label = 3;
                        case 3:
                            return [2]
                    }
                })
            })()
        };
    a().ItemDetailsHydrationService = {
        getItemDetails: function(e, t, r) {
            return c(function() {
                var n, i, o, a, l, c, u, y, p, h, w, g, I, S, D;
                return d(this, function(d) {
                    switch (d.label) {
                        case 0:
                            if (n = null != t && t, ev(), i = [], o = [], a = [], e.forEach(function(e) {
                                    var t = eu(e.id, e.itemType);
                                    null == t ? (o.push(e), es(e.id, e.itemType, n)) : t.status === b.DETAILS_LOADING || t.status === b.DETAILS_NOT_HYDRATED ? Date.now() - t.lastModifiedTimestamp > 1e3 ? (o.push(e), es(e.id, e.itemType, n)) : a.push(e) : Date.now() - t.lastModifiedTimestamp > 1e4 ? (o.push(e), es(e.id, e.itemType, n)) : i.push(t.details)
                                }), !(o.length > 0)) return [3, 2];
                            return [4, Promise.resolve(ew(o, 3))];
                        case 1:
                            void 0 !== (l = d.sent()) && l.forEach(function(e) {
                                ef(e.id, e.itemType, e, n), i.push(e)
                            }), d.label = 2;
                        case 2:
                            return [4, eg(a, 3)];
                        case 3:
                            if ((c = d.sent()).hydratedItemDetails.forEach(function(e) {
                                    i.push(e)
                                }), !(c.nonHydratedItemDetails.length > 0)) return [3, 5];
                            return [4, Promise.resolve(ew(a, 3))];
                        case 4:
                            void 0 !== (u = d.sent()) && u.forEach(function(e) {
                                ef(e.id, e.itemType, e, n), i.push(e)
                            }), d.label = 5;
                        case 5:
                            if (y = [], p = [], i.forEach(function(e) {
                                    var t = eu(e.id, e.itemType),
                                        r = null == t ? void 0 : t.details;
                                    if ((null == r ? void 0 : r.collectibleItemId) && void 0 === r.collectibleItemDetails)
                                        if (r.collectibleItemDetailsLoading) p.push(r.collectibleItemId);
                                        else {
                                            var i = f(s({}, r), {
                                                collectibleItemDetailsLoading: !0
                                            });
                                            ef(i.id, i.itemType, i, n), y.push(r.collectibleItemId)
                                        }
                                }), !(y.length > 0 && r)) return [3, 7];
                            return h = function(e) {
                                var t = w.data[e],
                                    r = i.find(function(e) {
                                        return e.collectibleItemId === t.collectibleItemId
                                    });
                                void 0 !== r && (t.purchaseInfo = eh(r, t), r.collectibleItemDetails = t, ef(r.id, r.itemType, r, n))
                            }, [4, Promise.resolve((0, v.post)(m.postCollectibleItemDetails, {
                                itemIds: y
                            }))];
                        case 6:
                            for (g = 0, w = d.sent(); g < w.data.length; g++) h(g);
                            d.label = 7;
                        case 7:
                            return [4, eI(i, p, 5)];
                        case 8:
                            for (d.sent(), I = 0; I < i.length; I++)(D = eu((S = i[I]).id, S.itemType)) && (S.collectibleItemDetails = D.details.collectibleItemDetails);
                            return [2, i]
                    }
                })
            })()
        }
    }
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "ItemDetailsHydrationService");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/itemDetailsHydrationService-34e7475d4104d353.js.map