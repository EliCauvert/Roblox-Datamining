! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "4415cd90ac8826d87b7b3781280b3c75cd37791a"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "c06ccf57-00a1-40e3-ad6d-7bbb69ba46b1", e._sentryDebugIdIdentifier = "sentry-dbid-c06ccf57-00a1-40e3-ad6d-7bbb69ba46b1")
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
    var v = window.CoreUtilities,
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

    function S(e) {
        return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
    }

    function D() {
        return null != t || (t = "".concat(p().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), t
    }
    var T = function() {},
        E = function(e, t) {
            return e << 3 | t
        },
        A = E(1, 2),
        O = E(2, 2),
        R = E(5, 2),
        L = E(6, 2),
        x = E(8, 2),
        P = E(1, 2),
        B = E(2, 1),
        _ = E(3, 0),
        C = E(5, 2);
    E(1, 2), E(2, 1), E(3, 0), E(4, 2), E(5, 2), E(6, 0), E(8, 2);
    var V = E(4, 0),
        k = E(6, 2),
        j = E(7, 2);
    E(1, 0), E(2, 2);
    var U = E(1, 2),
        N = E(2, 2),
        M = E(1, 2);
    E(1, 2), E(2, 2), E(1, 2);
    var H = new TextEncoder,
        Y = function() {
            var e;

            function t() {
                if (!h(this, t)) throw TypeError("Cannot call a class as a function");
                u(this, "buf", [])
            }
            return e = [{
                    key: "writeVarint",
                    value: function(e) {
                        var t = (void 0 === e ? "undefined" : S(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                        for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                        this.buf.push(Number(t))
                    }
                }, {
                    key: "writeString",
                    value: function(e) {
                        var t = H.encode(e);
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

    function F(e, t, r) {
        var n = new Y;
        return n.writeVarint(E(1, 2)), n.writeString(e), n.writeVarint(t), r(n), n.toBytes()
    }

    function G(e) {
        var t = new Y;
        if (t.writeVarint(P), t.writeString(e.name), t.writeVarint(B), t.writeDouble(e.value), t.writeVarint(_), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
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
                            var i = F(r, E(2, 2), function(e) {
                                e.writeString(n)
                            });
                            t.writeVarint(R), t.writeBytes(i)
                        } else if ("boolean" == typeof n) {
                            var a = F(r, E(2, 0), function(e) {
                                e.writeVarint(+!!n)
                            });
                            t.writeVarint(L), t.writeBytes(a)
                        } else if ((void 0 === n ? "undefined" : S(n)) === "bigint") {
                            var l = F(r, E(2, 0), function(e) {
                                e.writeVarint(n)
                            });
                            t.writeVarint(O), t.writeBytes(l)
                        } else if ("number" == typeof n)
                            if (Number.isFinite(n))
                                if (Number.isInteger(n) && n >= -0x80000000 && n <= 0x7fffffff) {
                                    var c = F(r, E(2, 0), function(e) {
                                        e.writeVarint(n)
                                    });
                                    t.writeVarint(A), t.writeBytes(c)
                                } else if (Number.isInteger(n)) {
                            var u = F(r, E(2, 0), function(e) {
                                e.writeVarint(BigInt(n))
                            });
                            t.writeVarint(O), t.writeBytes(u)
                        } else {
                            var s = F(r, E(2, 1), function(e) {
                                e.writeDouble(n)
                            });
                            t.writeVarint(x), t.writeBytes(s)
                        } else {
                            var f = F(r, E(2, 2), function(e) {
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
            t.writeVarint(C), t.writeBytes(r)
        }
        return t.toBytes()
    }

    function q(e, t, r) {
        var n = new Y;
        n.writeVarint(V), n.writeVarint(r);
        var i = !0,
            o = !1,
            a = void 0;
        try {
            for (var l, c = e[Symbol.iterator](); !(i = (l = c.next()).done); i = !0) {
                var u = l.value;
                n.writeVarint(k), n.writeBytes(u)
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
                n.writeVarint(j), n.writeBytes(p)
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

    function z(e) {
        var t = new Y;
        t.writeVarint(U), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(N), t.writeBytes(e);
        var r = t.toBytes(),
            n = new Y;
        return n.writeVarint(M), n.writeBytes(r), n.toBytes()
    }
    var $ = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

    function Z(e) {
        return $.test(e)
    }
    var K = [],
        W = !1,
        J = !1;

    function Q(e, t) {
        var r, n, i = e.map(function(e) {
                return {
                    name: e.name,
                    value: e.value,
                    timestampMs: e.timestampMs,
                    attributes: e.attributes
                }
            }),
            o = BigInt(Date.now());
        !0 === t || J || "u" > typeof document && "hidden" === document.visibilityState ? (r = z(q(i.map(G), [], o)).buffer, fetch("".concat(D()).concat("/v1/events/single"), {
            method: "POST",
            headers: {
                "Content-Type": "application/x-protobuf"
            },
            body: r,
            credentials: "include",
            keepalive: !0
        }).catch(T)) : (n = z(q(i.map(G), [], o)), c(function() {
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
            return r && (n["Content-Encoding"] = "gzip"), fetch("".concat(D()).concat("/v1/events/single"), {
                method: "POST",
                headers: n,
                body: t,
                credentials: "include",
                keepalive: !0
            })
        }).catch(T)
    }

    function X() {
        var e = !0,
            t = !1,
            r = void 0;
        try {
            for (var n, i = K[Symbol.iterator](); !(e = (n = i.next()).done); e = !0) {
                var o = n.value.splice(0);
                0 !== o.length && Q(o, !0)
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
    var ee = function(e) {
        var t = e.publish,
            r = e.captureException,
            n = e.featureName;

        function i(e, t, i) {
            if (null != i) {
                var o = h(i, Error) ? i.name || "Error" : "UnknownError",
                    a = n ? "".concat(n, "_").concat(e) : e;
                return null == r || r(i, {
                    error_counter: a
                }), f(s({}, t), {
                    errorType: o
                })
            }
            return t
        }
        return {
            trackCounter: function() {
                for (var e = arguments.length, r = Array(e), n = 0; n < e; n++) r[n] = arguments[n];
                var i = I(r, 2);
                t(i[0], i[1])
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
                t(a, u)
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
                t(a, u)
            }
        }
    }({
        publish: function(e) {
            var t, r = Math.max(1, 10),
                n = 250;

            function i(e, t) {
                console.error(e, t)
            }
            if (!Z(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                    name: e
                }),
                function() {};
            var o = [];
            return K.push(o), W || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                    "hidden" === document.visibilityState && X()
                }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                    J = !0, X()
                }), W = !0),
                function(a, l, c) {
                    var u = "".concat(e, "_").concat(a);
                    if (! function(e, t) {
                            if (!Z(e)) return !1;
                            if (t) {
                                var r = !0,
                                    n = !1,
                                    i = void 0;
                                try {
                                    for (var o, a = Object.keys(t)[Symbol.iterator](); !(r = (o = a.next()).done); r = !0) {
                                        var l = o.value;
                                        if (!Z(l)) return !1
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
                        }(u, l)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                        name: a,
                        attributes: l
                    });
                    var s = null != c ? c : 1;
                    if (!Number.isFinite(s)) return void i("@rbx/web-telemetry: value must be a finite number", {
                        name: a,
                        attributes: l
                    });
                    var f = l && Object.keys(l).length > 0 ? l : void 0;
                    o.push({
                        name: u,
                        attributes: f,
                        value: s,
                        timestampMs: BigInt(Date.now())
                    }), o.length >= r ? (void 0 !== t && (clearTimeout(t), t = void 0), Q(o.splice(0, r))) : void 0 === t && (t = setTimeout(function() {
                        for (t = void 0; o.length > 0;) Q(o.splice(0, r))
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
    ee.trackCounter;
    var et = ee.trackError;
    ee.trackCriticalError;
    var er = window.CoreRobloxUtilities,
        en = function(e, t) {
            return "ITEM_DETAILS_HYDRATION_".concat(t.toUpperCase(), "_").concat(e)
        },
        ei = function(e) {
            return "ITEM_DETAILS_HYDRATION_".concat(e.toUpperCase(), "_TRACKING")
        },
        eo = function(e) {
            var t = [];
            return er.localStorageService.setLocalStorage(ei(e), t), t
        },
        ea = function(e) {
            try {
                return er.localStorageService.getLocalStorage(ei(e))
            } catch (e) {
                return
            }
        },
        el = function(e, t) {
            var r = ea(e);
            null == r && (r = eo(e)), r.push(t), er.localStorageService.setLocalStorage(ei(e), r)
        },
        ec = function(e, t) {
            try {
                return er.localStorageService.getLocalStorage(en(e, t))
            } catch (e) {
                return
            }
        },
        eu = function(e, t, r) {
            if (!r) {
                var n = {};
                n.status = b.DETAILS_LOADING, n.lastModifiedTimestamp = Date.now(), er.localStorageService.setLocalStorage(en(e, t), n), el(t, e)
            }
        },
        es = function(e, t, r, n) {
            if (!n) {
                var i = {};
                i.status = b.DETAILS_HYDRATED, i.details = r, i.lastModifiedTimestamp = Date.now(), er.localStorageService.setLocalStorage(en(e, t), i), el(t, e)
            }
        },
        ef = function(e) {
            var t = ea(e),
                r = [];
            null != t && t.forEach(function(t) {
                var n = ec(t, e);
                (null == n ? void 0 : n.lastModifiedTimestamp) === void 0 || Date.now() - (null == n ? void 0 : n.lastModifiedTimestamp) > 1e4 ? er.localStorageService.removeLocalStorage(en(t, e)) : r.push(t)
            }), er.localStorageService.setLocalStorage(ei(e), r)
        },
        ed = function() {
            ef("asset"), ef("bundle")
        },
        ev = function(e) {
            return new Promise(function(t) {
                return setTimeout(function() {
                    return t(void 0)
                }, e)
            })
        },
        ey = function(e, t) {
            if (!(e.itemRestrictions.includes("Limited") || e.itemRestrictions.includes("LimitedUnique"))) {
                if (e.collectibleItemId && t) {
                    if (e.itemRestrictions.includes("Collectible")) {
                        if (0 === t.unitsAvailableForConsumption || 0 === t.quantityLimitPerUser) return
                    } else if (0 !== t.quantityLimitPerUser) return t.quantityLimitPerUser
                }
                return 1
            }
        },
        ep = function(e, t) {
            if (void 0 !== e) return t ? e - t.totalDiscountAmount : e
        },
        em = function(e, t) {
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
                return ep(e.price, e.discountInformation)
            }
        },
        eb = function(e, t) {
            var r, n;
            return {
                purchasable: (r = e, n = t, !(r.isOffSale || (r.itemRestrictions.includes("Limited") || r.itemRestrictions.includes("LimitedUnique")) && !0 !== r.hasResellers || r.collectibleItemId && n && (void 0 === n || 0 === n.unitsAvailableForConsumption && !1 === n.hasResellers && r.itemRestrictions.includes("Collectible") || !(void 0 !== r.collectibleItemId && r.itemRestrictions.includes("Collectible") && !0 === n.hasResellers && (0 === n.unitsAvailableForConsumption || n.lowestResalePrice && 0 !== n.lowestResalePrice && n.lowestResalePrice < n.price || "ExperiencesDevApiOnly" === n.saleLocationType)) && "ExperiencesDevApiOnly" === n.saleLocationType)) && !r.isOffSale),
                ownershipLimit: ey(e, t),
                purchasePrice: em(e, t),
                purchaseFromReseller: !!(e.itemRestrictions.includes("Limited") || e.itemRestrictions.includes("LimitedUnique")) || !!e.collectibleItemId && !!t && void 0 !== e.collectibleItemId && e.itemRestrictions.includes("Collectible") && !0 === t.hasResellers && (0 === t.unitsAvailableForConsumption || 0 !== t.lowestResalePrice && t.lowestResalePrice && t.lowestResalePrice < t.price || "ExperiencesDevApiOnly" === t.saleLocationType)
            }
        },
        eh = function(e, t) {
            return c(function() {
                var r;
                return d(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (n.trys.push([0, 2, , 3]), t <= 0 || e.length <= 0) return t <= 0 && e.length > 0 && et("ItemDetailsHydrationExhausted"), [2, void 0];
                            return r = [], [4, Promise.resolve(v.httpService.post(m.postItemDetails, {
                                items: e
                            }))];
                        case 1:
                            if (n.sent().data.data.forEach(function(e) {
                                    r.push(f(s({}, e), {
                                        purchaseInfo: void 0 === e.collectibleItemId ? eb(e, void 0) : void 0,
                                        timedOptions: void 0
                                    }))
                                }), r.length === e.length) return [2, r];
                            return [3, 3];
                        case 2:
                            return n.sent(), [2, eh(e, t - 1)];
                        case 3:
                            return [2, eh(e, t - 1)]
                    }
                })
            })()
        },
        ew = function(e, t) {
            return c(function() {
                var r, n, i;
                return d(this, function(o) {
                    switch (o.label) {
                        case 0:
                            if (r = [], n = [], e.forEach(function(e) {
                                    var t = ec(e.id, e.itemType);
                                    void 0 !== t && t.status === b.DETAILS_HYDRATED ? r.push(t.details) : n.push(e)
                                }), !(n.length > 0 && t > 0)) return [3, 3];
                            return [4, ev(500)];
                        case 1:
                            return o.sent(), [4, ew(n, t - 1)];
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
        eg = function(e, t, r) {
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
                                        var a = ec(o.id, o.itemType);
                                        a && void 0 === a.details.collectibleItemDetails && i.push(n)
                                    }
                                }, i = []; o < t.length; o++) n(o);
                            if (!(i.length > 0 && r > 0)) return [3, 3];
                            return [4, ev(500)];
                        case 1:
                            return a.sent(), [4, eg(e, i, r - 1)];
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
                            if (n = null != t && t, ed(), i = [], o = [], a = [], e.forEach(function(e) {
                                    var t = ec(e.id, e.itemType);
                                    null == t ? (o.push(e), eu(e.id, e.itemType, n)) : t.status === b.DETAILS_LOADING || t.status === b.DETAILS_NOT_HYDRATED ? Date.now() - t.lastModifiedTimestamp > 1e3 ? (o.push(e), eu(e.id, e.itemType, n)) : a.push(e) : Date.now() - t.lastModifiedTimestamp > 1e4 ? (o.push(e), eu(e.id, e.itemType, n)) : i.push(t.details)
                                }), !(o.length > 0)) return [3, 2];
                            return [4, Promise.resolve(eh(o, 3))];
                        case 1:
                            void 0 !== (l = d.sent()) && l.forEach(function(e) {
                                es(e.id, e.itemType, e, n), i.push(e)
                            }), d.label = 2;
                        case 2:
                            return [4, ew(a, 3)];
                        case 3:
                            if ((c = d.sent()).hydratedItemDetails.forEach(function(e) {
                                    i.push(e)
                                }), !(c.nonHydratedItemDetails.length > 0)) return [3, 5];
                            return [4, Promise.resolve(eh(a, 3))];
                        case 4:
                            void 0 !== (u = d.sent()) && u.forEach(function(e) {
                                es(e.id, e.itemType, e, n), i.push(e)
                            }), d.label = 5;
                        case 5:
                            if (y = [], p = [], i.forEach(function(e) {
                                    var t = ec(e.id, e.itemType),
                                        r = null == t ? void 0 : t.details;
                                    if ((null == r ? void 0 : r.collectibleItemId) && void 0 === r.collectibleItemDetails)
                                        if (r.collectibleItemDetailsLoading) p.push(r.collectibleItemId);
                                        else {
                                            var i = f(s({}, r), {
                                                collectibleItemDetailsLoading: !0
                                            });
                                            es(i.id, i.itemType, i, n), y.push(r.collectibleItemId)
                                        }
                                }), !(y.length > 0 && r)) return [3, 7];
                            return h = function(e) {
                                var t = w.data[e],
                                    r = i.find(function(e) {
                                        return e.collectibleItemId === t.collectibleItemId
                                    });
                                void 0 !== r && (t.purchaseInfo = eb(r, t), r.collectibleItemDetails = t, es(r.id, r.itemType, r, n))
                            }, [4, Promise.resolve(v.httpService.post(m.postCollectibleItemDetails, {
                                itemIds: y
                            }))];
                        case 6:
                            for (g = 0, w = d.sent(); g < w.data.length; g++) h(g);
                            d.label = 7;
                        case 7:
                            return [4, eg(i, p, 5)];
                        case 8:
                            for (d.sent(), I = 0; I < i.length; I++)(D = ec((S = i[I]).id, S.itemType)) && (S.collectibleItemDetails = D.details.collectibleItemDetails);
                            return [2, i]
                    }
                })
            })()
        }
    }
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "ItemDetailsHydrationService");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/itemDetailsHydrationService-d9ff9e22af796307.js.map