;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "a39b4c80-6df4-8a2c-8f26-549e2fdd25f0")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 160963, 214147, e => {
    "use strict";
    let t;
    var r = e.i(868275),
        n = e.i(245837);

    function i() {
        return t ??= `${n.default.apiGatewayUrl.replace(/\/$/,"")}/experience-signals-ingest/public`
    }
    let a = () => void 0;
    async function l(e) {
        if ("u" < typeof CompressionStream) return {
            body: e.buffer,
            compressed: !1
        };
        let t = new CompressionStream("gzip"),
            r = t.writable.getWriter();
        r.write(e).catch(a), r.close().catch(a);
        let n = [],
            i = t.readable.getReader(),
            l = await i.read();
        for (; !l.done;) n.push(l.value), l = await i.read();
        let o = new Uint8Array(n.reduce((e, t) => e + t.length, 0)),
            s = 0;
        for (let e of n) o.set(e, s), s += e.length;
        return {
            body: o.buffer,
            compressed: !0
        }
    }

    function o(e, t) {
        fetch(`${i()}${e}`, {
            method: "POST",
            headers: {
                "Content-Type": "application/x-protobuf"
            },
            body: t,
            credentials: "include",
            keepalive: !0
        }).catch(a)
    }

    function s(e, t) {
        l(t).then(t => {
            let {
                body: r,
                compressed: n
            } = t, a = {
                "Content-Type": "application/x-protobuf"
            };
            return n && (a["Content-Encoding"] = "gzip"), fetch(`${i()}${e}`, {
                method: "POST",
                headers: a,
                body: r,
                credentials: "include",
                keepalive: !0
            })
        }).catch(a)
    }
    let u = (e, t) => e << 3 | t,
        c = u(1, 2),
        f = u(2, 2),
        d = u(5, 2),
        p = u(6, 2),
        m = u(8, 2),
        y = u(1, 2),
        h = u(2, 1),
        g = u(3, 0),
        b = u(5, 2),
        w = u(1, 2),
        v = u(2, 1),
        x = u(3, 0),
        V = u(4, 2),
        S = u(5, 2),
        E = u(6, 0),
        C = u(8, 2),
        B = u(4, 0),
        N = u(6, 2),
        _ = u(7, 2),
        k = u(1, 0),
        A = u(2, 2),
        T = u(1, 2),
        O = u(2, 2),
        j = u(1, 2),
        P = u(1, 2),
        F = u(2, 2),
        I = u(1, 2),
        M = "eventstream.enginetelemetry.EngineTelemetryBatchEvent",
        R = new TextEncoder;
    class $ {
        writeVarint(e) {
            var t;
            if ("number" == typeof e && Number.isInteger(t = Math.trunc(e)) && t >= -0x8000000000000000 && t < 0xffffffffffffffff) return void this.writeNumberVarint(Math.trunc(e));
            let r = "bigint" == typeof e ? e : BigInt(Math.trunc(e));
            for (r < BigInt(0) && (r += BigInt(1) << BigInt(64)); r > BigInt(127);) this.buf.push(128 | Number(r & BigInt(127))), r >>= BigInt(7);
            this.buf.push(Number(r))
        }
        writeNumberVarint(e) {
            let t = (e % 0x100000000 + 0x100000000) % 0x100000000,
                r = (Math.floor(e / 0x100000000) + 0x100000000) % 0x100000000;
            for (; r > 0 || t > 127;) this.buf.push(127 & t | 128), t = (t >>> 7 | r << 25) >>> 0, r >>>= 7;
            this.buf.push(t)
        }
        writeString(e) {
            let t = R.encode(e);
            for (let e of (this.writeVarint(t.length), t)) this.buf.push(e)
        }
        writeBytes(e) {
            for (let t of (this.writeVarint(e.length), e)) this.buf.push(t)
        }
        writeDouble(e) {
            let t = new DataView(new ArrayBuffer(8));
            t.setFloat64(0, e, !0);
            for (let e = 0; e < 8; e += 1) this.buf.push(t.getUint8(e))
        }
        toBytes() {
            return new Uint8Array(this.buf)
        }
        constructor() {
            (0, r._)(this, "buf", [])
        }
    }
    let z = 0x80000000 - 1;

    function D(e, t, r) {
        let n = new $;
        return n.writeVarint(u(1, 2)), n.writeString(e), n.writeVarint(t), r(n), n.toBytes()
    }

    function K(e) {
        let t = new $;
        for (let [r, n] of Object.entries(e))
            if ("string" == typeof n) {
                let e = D(r, u(2, 2), e => {
                    e.writeString(n)
                });
                t.writeVarint(d), t.writeBytes(e)
            } else if ("boolean" == typeof n) {
            let e = D(r, u(2, 0), e => {
                e.writeVarint(+!!n)
            });
            t.writeVarint(p), t.writeBytes(e)
        } else if ("bigint" == typeof n) {
            let e = D(r, u(2, 0), e => {
                e.writeVarint(n)
            });
            t.writeVarint(f), t.writeBytes(e)
        } else if ("number" == typeof n)
            if (Number.isFinite(n))
                if (Number.isInteger(n) && n >= -0x80000000 && n <= z) {
                    let e = D(r, u(2, 0), e => {
                        e.writeVarint(n)
                    });
                    t.writeVarint(c), t.writeBytes(e)
                } else if (Number.isInteger(n) && n >= -0x8000000000000000 && n < 0x8000000000000000) {
            let e = D(r, u(2, 0), e => {
                e.writeVarint(n)
            });
            t.writeVarint(f), t.writeBytes(e)
        } else {
            let e = D(r, u(2, 1), e => {
                e.writeDouble(n)
            });
            t.writeVarint(m), t.writeBytes(e)
        } else {
            let e = D(r, u(2, 2), e => {
                e.writeString(String(n))
            });
            t.writeVarint(d), t.writeBytes(e)
        }
        return t.toBytes()
    }

    function W(e) {
        let t = new $;
        if (t.writeVarint(y), t.writeString(e.name), t.writeVarint(h), t.writeDouble(e.value), t.writeVarint(g), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
            let r = K(e.attributes);
            t.writeVarint(b), t.writeBytes(r)
        }
        return t.toBytes()
    }

    function L(e) {
        let t = new $;
        if (t.writeVarint(w), t.writeString(e.name), t.writeVarint(v), t.writeDouble(e.sum), t.writeVarint(x), t.writeVarint(e.count), e.countsInBuckets.length > 0) {
            let r = new $;
            for (let t of e.countsInBuckets) r.writeVarint(t);
            let n = r.toBytes();
            t.writeVarint(V), t.writeBytes(n)
        }
        if (e.bucketIndices.length > 0) {
            let r = new $;
            for (let t of e.bucketIndices) r.writeVarint(t);
            let n = r.toBytes();
            t.writeVarint(S), t.writeBytes(n)
        }
        if (t.writeVarint(E), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
            let r = K(e.attributes);
            t.writeVarint(C), t.writeBytes(r)
        }
        return t.toBytes()
    }

    function U(e, t, r) {
        let n = new $;
        for (let t of (n.writeVarint(B), n.writeVarint(r), e)) n.writeVarint(N), n.writeBytes(t);
        for (let e of t) n.writeVarint(_), n.writeBytes(e);
        return n.toBytes()
    }

    function H(e, t, r, n, i) {
        let a = new $;
        for (let t of (a.writeVarint(k), a.writeVarint(n), a.writeVarint(A), a.writeString(i), a.writeVarint(B), a.writeVarint(r), e)) a.writeVarint(N), a.writeBytes(t);
        for (let e of t) a.writeVarint(_), a.writeBytes(e);
        return a.toBytes()
    }

    function X(e) {
        let t = new $;
        t.writeVarint(T), t.writeString(M), t.writeVarint(O), t.writeBytes(e);
        let r = t.toBytes(),
            n = new $;
        return n.writeVarint(j), n.writeBytes(r), n.toBytes()
    }

    function G(e) {
        let t = new $;
        for (let r of (t.writeVarint(P), t.writeString(M), e)) t.writeVarint(F), t.writeBytes(r);
        let r = t.toBytes(),
            n = new $;
        return n.writeVarint(I), n.writeBytes(r), n.toBytes()
    }
    e.s(["sendCounterBatch", 0, function(e, t) {
        s("/v1/events/single", X(U(e.map(W), [], t)))
    }, "sendCounterBatchSync", 0, function(e, t) {
        o("/v1/events/single", X(U(e.map(W), [], t)).buffer)
    }, "sendHistogramBatch", 0, function(e, t, r, n) {
        s("/v1/events/optimized", G([H([], e.map(L), t, r, n)]))
    }, "sendHistogramBatchSync", 0, function(e, t, r, n) {
        o("/v1/events/optimized", G([H([], e.map(L), t, r, n)]).buffer)
    }], 160963);
    let Z = /^[a-zA-Z_][a-zA-Z0-9_]*$/;
    e.s(["isValidIdentifier", 0, function(e) {
        return Z.test(e)
    }], 214147)
}, 333982, e => {
    "use strict";
    var t = e.i(160963),
        r = e.i(214147);
    let n = [],
        i = !1,
        a = !1;

    function l(e, r, n) {
        try {
            let r, i;
            r = e.map(e => ({
                name: e.name,
                value: e.value,
                timestampMs: e.timestampMs,
                attributes: e.attributes
            })), i = Date.now(), !0 === n || a || "u" > typeof document && "hidden" === document.visibilityState ? (0, t.sendCounterBatchSync)(r, i) : (0, t.sendCounterBatch)(r, i)
        } catch (e) {
            r(e)
        }
    }

    function o() {
        for (let {
                items: e,
                onFlushError: t
            }
            of n) {
            let r = e.splice(0);
            0 !== r.length && l(r, t, !0)
        }
    }
    e.s(["createFireTelemetryCounter", 0, function(e, t) {
        let s, u = Math.max(1, t?.batchSize ?? 10),
            c = t?.batchIntervalMs ?? 250;

        function f(e, r) {
            if (t?.onError) try {
                t.onError(e, r)
            } catch (t) {
                console.error(e, r, t)
            } else console.error(e, r)
        }
        if (!(0, r.isValidIdentifier)(e)) return f(`@rbx/web-telemetry: invalid featureName "${e}"`, {
            name: e
        }), () => {};

        function d(t) {
            f(`@rbx/web-telemetry: failed to send counters: ${String(t)}`, {
                name: e
            })
        }
        let p = [];
        return n.push({
                items: p,
                onFlushError: d
            }), i || ("u" > typeof document && document.addEventListener("visibilitychange", () => {
                "hidden" === document.visibilityState && o()
            }), window.addEventListener("beforeunload", () => {
                a = !0, o()
            }), i = !0),
            function(t, n, i) {
                let a = `${e}_${t}`;
                if (! function(e, t) {
                        if (!(0, r.isValidIdentifier)(e)) return !1;
                        if (t) {
                            for (let e of Object.keys(t))
                                if (!(0, r.isValidIdentifier)(e)) return !1
                        }
                        return !0
                    }(a, n)) return void f("@rbx/web-telemetry: invalid event name or attribute key", {
                    name: t,
                    attributes: n
                });
                let o = i ?? 1;
                if (!Number.isFinite(o)) return void f("@rbx/web-telemetry: value must be a finite number", {
                    name: t,
                    attributes: n
                });
                let m = n && Object.keys(n).length > 0 ? n : void 0;
                p.push({
                    name: a,
                    attributes: m,
                    value: o,
                    timestampMs: Date.now()
                }), p.length >= u ? (void 0 !== s && (clearTimeout(s), s = void 0), l(p.splice(0, u), d)) : void 0 === s && (s = setTimeout(() => {
                    for (s = void 0; p.length > 0;) l(p.splice(0, u), d)
                }, c))
            }
    }])
}, 824890, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847);
    let n = "__FN_nvfToKPAOuiV__",
        i = "__FN_END_nvfToKPAOuiV__",
        a = RegExp(`${n}(\\d+)\\|`),
        l = RegExp(`${i}(\\d+)\\|`);
    e.s(["renderHtml", 0, (e, o, s) => {
        let u = {
                ...s
            },
            c = {};
        o.forEach((e, t) => {
            let r = t.toString(),
                a = `${n}${r}|`,
                l = `${i}${r}|`;
            u[e.opening] = a, u[e.closing] = l, c[r] = {
                start: a,
                end: l,
                render: e.render
            }
        });
        let f = e => {
                let t = [],
                    r = a.exec(e),
                    n = l.exec(e);
                if (n && (!r || n.index < r.index)) return null;
                if (!r) return [e];
                r.index > 0 && t.push(e.slice(0, r.index));
                let i = null == r[1] ? void 0 : c[r[1]];
                if (null == i) return null;
                let o = e.indexOf(i.end);
                if (o < r.index + r[0].length) return null;
                let s = f(e.slice(r.index + r[0].length, o));
                if (null == s) return null;
                t.push(i.render(s));
                let u = e.slice(o + i.end.length);
                if (u.length > 0) {
                    let e = f(u);
                    if (null == e) return null;
                    t.push(...e)
                }
                return t
            },
            d = f(e(u));
        return null == d ? null : d.filter(e => "" !== e).map((e, n) => (0, t.jsx)(r.Fragment, {
            children: e
        }, n))
    }])
}, 615480, e => {
    "use strict";

    function t(e, t) {
        try {
            t()
        } catch (t) {
            try {
                console.error(`@rbx/observability-framework: ${e} threw`, t)
            } catch {}
        }
    }
    e.s(["createTrackers", 0, function(e, r) {
        let {
            publish: n,
            captureException: i,
            featureName: a
        } = r;

        function l(e, r, n) {
            if (null != n) {
                let l = n instanceof Error ? n.name || "Error" : "UnknownError",
                    o = a ? `${a}_${e}` : e;
                return t("captureException", () => {
                    i?.(n, {
                        error_counter: o
                    })
                }), {
                    ...r,
                    errorType: l
                }
            }
            return r
        }
        return {
            trackCounter() {
                for (var e = arguments.length, r = Array(e), i = 0; i < e; i++) r[i] = arguments[i];
                let [a, l] = r;
                t("publish", () => {
                    n(a, l)
                })
            },
            trackError() {
                for (var e = arguments.length, r = Array(e), i = 0; i < e; i++) r[i] = arguments[i];
                let [a, o, s] = r, u = l(a, {
                    ...o ?? {},
                    severity: "error"
                }, s);
                t("publish", () => {
                    n(a, u)
                })
            },
            trackCriticalError() {
                for (var e = arguments.length, r = Array(e), i = 0; i < e; i++) r[i] = arguments[i];
                let [a, o, s] = r, u = l(a, {
                    ...o ?? {},
                    severity: "critical"
                }, s);
                t("publish", () => {
                    n(a, u)
                })
            }
        }
    }])
}, 682877, e => {
    "use strict";
    var t = e.i(824890),
        r = e.i(61907),
        n = e.i(615480),
        i = e.i(333982);
    let a = {
            featureName: "WwwCommon",
            team: "Economy > Payments & Fraud",
            features: {
                i18n: {
                    errors: [{
                        name: "TranslationKeyNotFound",
                        dimensions: ["namespace", "key", "internalPageName"]
                    }, {
                        name: "TranslationMalformed",
                        dimensions: ["namespace", "key", "internalPageName"]
                    }]
                }
            }
        },
        l = (0, i.createFireTelemetryCounter)(a.featureName),
        {
            trackCounter: o,
            trackError: s,
            trackCriticalError: u
        } = (0, n.createTrackers)(a, {
            publish: l
        });
    var c = e.i(496283);
    let f = e => "string" == typeof e && e.length > 0,
        d = (e, t, r) => {
            s(e, {
                key: r,
                namespace: t,
                internalPageName: (0, c.getInternalPageName)() ?? "unknown"
            })
        };
    e.s(["adaptFullKeyTranslator", 0, e => Object.assign(function(t, n) {
        let i = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
        if (!f(t)) return d("TranslationKeyNotFound", "unknown", String(t)), i;
        let a = (0, r.toFullKeyPath)(t);
        return a ? e.has(a.path) ? e(a.path, n) : (d("TranslationKeyNotFound", a.namespace, a.key), i) : (d("TranslationKeyNotFound", t, t), i)
    }, {
        html: (n, i, a) => {
            if (!f(n)) return d("TranslationKeyNotFound", "unknown", String(n)), null;
            let l = (0, r.toFullKeyPath)(n);
            if (!l) return d("TranslationKeyNotFound", n, n), null;
            if (!e.has(l.path)) return d("TranslationKeyNotFound", l.namespace, l.key), null;
            let o = (0, t.renderHtml)(t => e(l.path, t), i, a);
            return null == o && d("TranslationMalformed", l.namespace, l.key), o
        }
    }), "adaptTranslator", 0, (e, n) => Object.assign((t, i, a) => {
        let l = (0, r.fromPeriodToColonDelimited)(t);
        return void 0 === a || e.has(l) ? e(l, i) : (d("TranslationKeyNotFound", n, l), a)
    }, {
        rich: (t, n) => e.rich((0, r.fromPeriodToColonDelimited)(t), n),
        has: t => f(t) && e.has((0, r.fromPeriodToColonDelimited)(t)),
        dynamic: function(t, i) {
            let a = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
            if (!f(t)) return d("TranslationKeyNotFound", n, String(t)), a;
            let l = (0, r.fromPeriodToColonDelimited)(t),
                o = e.has(l);
            return o || d("TranslationKeyNotFound", n, l), o ? e(l, i) : a
        },
        html: (i, a, l) => {
            if (!f(i)) return d("TranslationKeyNotFound", n, String(i)), null;
            let o = (0, r.fromPeriodToColonDelimited)(i);
            if (!e.has(o)) return d("TranslationKeyNotFound", n, o), null;
            let s = (0, t.renderHtml)(t => e(o, t), a, l);
            return null == s && d("TranslationMalformed", n, o), s
        }
    })], 682877)
}, 7284, e => {
    "use strict";

    function t() {
        for (var e, t, r = 0, n = "", i = arguments.length; r < i; r++)(e = arguments[r]) && (t = function e(t) {
            var r, n, i = "";
            if ("string" == typeof t || "number" == typeof t) i += t;
            else if ("object" == typeof t)
                if (Array.isArray(t)) {
                    var a = t.length;
                    for (r = 0; r < a; r++) t[r] && (n = e(t[r])) && (i && (i += " "), i += n)
                } else
                    for (n in t) t[n] && (i && (i += " "), i += n);
            return i
        }(e)) && (n && (n += " "), n += t);
        return n
    }
    e.s(["clsx", 0, t, "default", 0, t])
}, 775453, e => {
    "use strict";
    e.s(["composeEventHandlers", 0, function(e, t) {
        let {
            checkForDefaultPrevented: r = !0
        } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
        return function(n) {
            if (e?.(n), !1 === r || !n.defaultPrevented) return t?.(n)
        }
    }])
}, 73772, e => {
    "use strict";
    var t = new WeakMap,
        r = new WeakMap,
        n = {},
        i = 0,
        a = function(e) {
            return e && (e.host || a(e.parentNode))
        },
        l = function(e, l, o, s) {
            var u = (Array.isArray(e) ? e : [e]).map(function(e) {
                if (l.contains(e)) return e;
                var t = a(e);
                return t && l.contains(t) ? t : (console.error("aria-hidden", e, "in not contained inside", l, ". Doing nothing"), null)
            }).filter(function(e) {
                return !!e
            });
            n[o] || (n[o] = new WeakMap);
            var c = n[o],
                f = [],
                d = new Set,
                p = new Set(u),
                m = function(e) {
                    !e || d.has(e) || (d.add(e), m(e.parentNode))
                };
            u.forEach(m);
            var y = function(e) {
                !e || p.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                    if (d.has(e)) y(e);
                    else try {
                        var n = e.getAttribute(s),
                            i = null !== n && "false" !== n,
                            a = (t.get(e) || 0) + 1,
                            l = (c.get(e) || 0) + 1;
                        t.set(e, a), c.set(e, l), f.push(e), 1 === a && i && r.set(e, !0), 1 === l && e.setAttribute(o, "true"), i || e.setAttribute(s, "true")
                    } catch (t) {
                        console.error("aria-hidden: cannot operate on ", e, t)
                    }
                })
            };
            return y(l), d.clear(), i++,
                function() {
                    f.forEach(function(e) {
                        var n = t.get(e) - 1,
                            i = c.get(e) - 1;
                        t.set(e, n), c.set(e, i), n || (r.has(e) || e.removeAttribute(s), r.delete(e)), i || e.removeAttribute(o)
                    }), --i || (t = new WeakMap, t = new WeakMap, r = new WeakMap, n = {})
                }
        };
    e.s(["hideOthers", 0, function(e, t, r) {
        void 0 === r && (r = "data-aria-hidden");
        var n = Array.from(Array.isArray(e) ? e : [e]),
            i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
        return i ? (n.push.apply(n, Array.from(i.querySelectorAll("[aria-live], script"))), l(n, i, r, "aria-hidden")) : function() {
            return null
        }
    }])
}, 824627, e => {
    "use strict";
    var t = function() {
        return (t = Object.assign || function(e) {
            for (var t, r = 1, n = arguments.length; r < n; r++)
                for (var i in t = arguments[r]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
            return e
        }).apply(this, arguments)
    };
    "function" == typeof SuppressedError && SuppressedError, e.s(["__assign", () => t, "__awaiter", 0, function(e, t, r, n) {
        return new(r || (r = Promise))(function(i, a) {
            function l(e) {
                try {
                    s(n.next(e))
                } catch (e) {
                    a(e)
                }
            }

            function o(e) {
                try {
                    s(n.throw(e))
                } catch (e) {
                    a(e)
                }
            }

            function s(e) {
                var t;
                e.done ? i(e.value) : ((t = e.value) instanceof r ? t : new r(function(e) {
                    e(t)
                })).then(l, o)
            }
            s((n = n.apply(e, t || [])).next())
        })
    }, "__generator", 0, function(e, t) {
        var r, n, i, a = {
                label: 0,
                sent: function() {
                    if (1 & i[0]) throw i[1];
                    return i[1]
                },
                trys: [],
                ops: []
            },
            l = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
        return l.next = o(0), l.throw = o(1), l.return = o(2), "function" == typeof Symbol && (l[Symbol.iterator] = function() {
            return this
        }), l;

        function o(o) {
            return function(s) {
                var u = [o, s];
                if (r) throw TypeError("Generator is already executing.");
                for (; l && (l = 0, u[0] && (a = 0)), a;) try {
                    if (r = 1, n && (i = 2 & u[0] ? n.return : u[0] ? n.throw || ((i = n.return) && i.call(n), 0) : n.next) && !(i = i.call(n, u[1])).done) return i;
                    switch (n = 0, i && (u = [2 & u[0], i.value]), u[0]) {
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
                            a.label++, n = u[1], u = [0];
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
    }, "__rest", 0, function(e, t) {
        var r = {};
        for (var n in e) Object.prototype.hasOwnProperty.call(e, n) && 0 > t.indexOf(n) && (r[n] = e[n]);
        if (null != e && "function" == typeof Object.getOwnPropertySymbols)
            for (var i = 0, n = Object.getOwnPropertySymbols(e); i < n.length; i++) 0 > t.indexOf(n[i]) && Object.prototype.propertyIsEnumerable.call(e, n[i]) && (r[n[i]] = e[n[i]]);
        return r
    }, "__spreadArray", 0, function(e, t, r) {
        if (r || 2 == arguments.length)
            for (var n, i = 0, a = t.length; i < a; i++) !n && i in t || (n || (n = Array.prototype.slice.call(t, 0, i)), n[i] = t[i]);
        return e.concat(n || Array.prototype.slice.call(t))
    }])
}, 422197, e => {
    "use strict";
    var t;
    e.s(["getNonce", 0, function() {
        return t || ("u" > typeof __webpack_nonce__ ? __webpack_nonce__ : void 0)
    }])
}, 827700, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    e.s(["StateLayer", 0, e => {
        let {
            className: n
        } = e;
        return r.default.createElement("div", {
            "aria-hidden": !0,
            "data-testid": "foundation-web-state-layer",
            className: (0, t.default)("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", n)
        })
    }, "interactable", 0, "relative clip group/interactable focus-visible:outline-focus disabled:outline-none"])
}, 564949, e => {
    "use strict";
    e.s(["disabledOpacity", 0, "opacity-[0.5]"])
}, 115620, e => {
    "use strict";
    var t = e.i(371847);
    e.s(["LoadingSpinner", 0, e => {
        let {
            width: r,
            height: n
        } = e;
        return t.default.createElement("svg", {
            className: "foundation-web-loading-spinner",
            width: r,
            height: n,
            viewBox: "0 0 20 20",
            fill: "none",
            xmlns: "http://www.w3.org/2000/svg"
        }, t.default.createElement("path", {
            fillRule: "evenodd",
            clipRule: "evenodd",
            fill: "currentColor",
            d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
        }))
    }])
}, 805502, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    let n = {
            XSmall: "size-[var(--icon-size-xsmall)]",
            Small: "size-[var(--icon-size-small)]",
            Medium: "size-[var(--icon-size-medium)]",
            Large: "size-[var(--icon-size-large)]",
            XLarge: "size-[var(--icon-size-xlarge)]",
            XXLarge: "size-[var(--icon-size-xxlarge)]"
        },
        i = r.default.forwardRef((e, i) => {
            let {
                name: a,
                size: l = "Medium",
                className: o,
                children: s,
                ...u
            } = e;
            return r.default.createElement("span", {
                ref: i,
                "aria-hidden": "true",
                "data-testid": "foundation-web-icon",
                className: (0, t.default)("grow-0 shrink-0 basis-auto icon", a, n[l], o),
                ...u
            })
        });
    i.displayName = "Icon", e.s(["Icon", 0, i])
}, 262541, e => {
    "use strict";
    var t = e.i(7284),
        r = e.i(371847);
    let n = (0, r.createContext)(null);
    (0, r.forwardRef)((e, i) => {
        let {
            size: a = "Medium",
            orientation: l = "Horizontal",
            fillBehavior: o = "Hug",
            className: s,
            children: u,
            ...c
        } = e, f = "Vertical" === l, d = !f && "Fill" === o, p = (0, r.useMemo)(() => ({
            size: a,
            fill: d
        }), [a, d]);
        return r.default.createElement("div", {
            ...c,
            ref: i,
            role: "group",
            className: (0, t.default)("foundation-web-button-group flex gap-small min-width-0 max-width-full", f || "Fill" === o ? "width-full" : null, f ? "flex-col items-stretch" : null, s)
        }, r.default.createElement(n.Provider, {
            value: p
        }, u))
    }).displayName = "ButtonGroup", e.s(["ButtonGroupContext", 0, n])
}, 539181, e => {
    "use strict";
    var t = e.i(371847);

    function r(e, t) {
        if ("function" == typeof e) return e(t);
        null != e && (e.current = t)
    }

    function n() {
        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
        return e => {
            let n = !1,
                i = t.map(t => {
                    let i = r(t, e);
                    return n || "function" != typeof i || (n = !0), i
                });
            if (n) return () => {
                for (let e = 0; e < i.length; e++) {
                    let n = i[e];
                    "function" == typeof n ? n() : r(t[e], null)
                }
            }
        }
    }
    e.s(["composeRefs", 0, n, "useComposedRefs", 0, function() {
        for (var e = arguments.length, r = Array(e), i = 0; i < e; i++) r[i] = arguments[i];
        return t.useCallback(n(...r), r)
    }])
}, 919403, e => {
    "use strict";
    let t, r, n;
    var i = e.i(371847),
        a = e.i(539181),
        l = e.i(809804),
        o = Symbol.for("react.lazy"),
        s = i[" use ".trim().toString()];

    function u(e) {
        var t;
        return null != e && "object" == typeof e && "$$typeof" in e && e.$$typeof === o && "_payload" in e && "object" == typeof(t = e._payload) && null !== t && "then" in t
    }
    var c = ((n = i.forwardRef((e, t) => {
            let {
                children: r,
                ...n
            } = e;
            if (u(r) && "function" == typeof s && (r = s(r._payload)), i.isValidElement(r)) {
                var l;
                let e, o, s = (l = r, (o = (e = Object.getOwnPropertyDescriptor(l.props, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? l.ref : (o = (e = Object.getOwnPropertyDescriptor(l, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? l.props.ref : l.props.ref || l.ref),
                    u = function(e, t) {
                        let r = {
                            ...t
                        };
                        for (let n in t) {
                            let i = e[n],
                                a = t[n];
                            /^on[A-Z]/.test(n) ? i && a ? r[n] = function() {
                                for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                                let n = a(...t);
                                return i(...t), n
                            } : i && (r[n] = i) : "style" === n ? r[n] = {
                                ...i,
                                ...a
                            } : "className" === n && (r[n] = [i, a].filter(Boolean).join(" "))
                        }
                        return {
                            ...e,
                            ...r
                        }
                    }(n, r.props);
                return r.type !== i.Fragment && (u.ref = t ? (0, a.composeRefs)(t, s) : s), i.cloneElement(r, u)
            }
            return i.Children.count(r) > 1 ? i.Children.only(null) : null
        })).displayName = "Slot.SlotClone", t = n, (r = i.forwardRef((e, r) => {
            let {
                children: n,
                ...a
            } = e;
            u(n) && "function" == typeof s && (n = s(n._payload));
            let o = i.Children.toArray(n),
                c = o.find(d);
            if (c) {
                let e = c.props.children,
                    n = o.map(t => t !== c ? t : i.Children.count(e) > 1 ? i.Children.only(null) : i.isValidElement(e) ? e.props.children : null);
                return (0, l.jsx)(t, {
                    ...a,
                    ref: r,
                    children: i.isValidElement(e) ? i.cloneElement(e, void 0, n) : null
                })
            }
            return (0, l.jsx)(t, {
                ...a,
                ref: r,
                children: n
            })
        })).displayName = "Slot.Slot", r),
        f = Symbol("radix.slottable");

    function d(e) {
        return i.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === f
    }
    e.s(["Slot", 0, c])
}, 353296, e => {
    "use strict";
    var t = e.i(827700),
        r = e.i(564949),
        n = e.i(115620),
        i = e.i(805502),
        a = e.i(262541),
        l = e.i(7284),
        o = e.i(371847),
        s = e.i(919403);
    let u = {
            Large: 24,
            Medium: 20,
            Small: 16,
            XSmall: 12
        },
        c = {
            Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
            Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
            Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
            XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
        },
        f = {
            Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-alert", "content-action-alert"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        d = {
            Emphasis: ["bg-action-standard", "content-action-standard"],
            Standard: ["bg-action-standard", "content-action-standard"],
            SoftEmphasis: ["bg-action-standard", "content-action-standard"],
            Utility: ["bg-action-subtle", "content-action-standard"],
            Link: ["bg-action-link", "content-system-emphasis"],
            Alert: ["bg-action-standard", "content-action-standard"],
            ActionUtility: ["bg-action-subtle", "content-action-standard"]
        },
        p = (0, o.forwardRef)((e, p) => {
            let {
                children: m,
                className: y,
                style: h,
                isDisabled: g = !1,
                isLoading: b = !1,
                icon: w,
                size: v,
                variant: x = "Emphasis",
                asChild: V,
                ...S
            } = e, E = (0, o.useContext)(a.ButtonGroupContext), C = E?.size ?? v ?? "Large", B = (0, l.default)("foundation-web-button", g ? r.disabledOpacity : [t.interactable, "cursor-pointer"], "relative clip flex items-center justify-center stroke-none padding-y-none select-none", c[C], g ? d[x] : f[x], E?.fill ? "fill basis-0" : null, y), N = {
                textDecoration: "none",
                ...h
            }, _ = e => o.default.createElement(o.default.Fragment, null, o.default.createElement(t.StateLayer, null), b && o.default.createElement("div", {
                "aria-hidden": "true",
                className: "absolute flex"
            }, o.default.createElement(n.LoadingSpinner, {
                width: u[C],
                height: u[C]
            })), o.default.createElement("span", {
                className: (0, l.default)("flex items-center min-width-0", "Large" === C || "Medium" === C ? "gap-small" : "gap-xsmall", b && "invisible")
            }, w && o.default.createElement(i.Icon, {
                name: w,
                size: C
            }), o.default.createElement("span", {
                className: "padding-y-xsmall text-truncate-end text-no-wrap"
            }, e)));
            if (V) {
                let {
                    as: e,
                    ...t
                } = S, r = o.default.Children.only(m);
                return o.default.createElement(s.Slot, {
                    ref: p,
                    ...t,
                    className: B,
                    style: N,
                    "aria-disabled": g || void 0
                }, o.default.cloneElement(r, {}, _(r.props.children)))
            }
            if ("a" === S.as) {
                let {
                    as: e,
                    href: t,
                    ...r
                } = S;
                return o.default.createElement("a", {
                    ref: p,
                    ...r,
                    "aria-disabled": g,
                    href: g ? void 0 : t,
                    className: B,
                    style: N
                }, _(m))
            }
            let {
                as: k,
                ...A
            } = S;
            return o.default.createElement("button", {
                ref: p,
                type: "button",
                ...A,
                disabled: g,
                className: B,
                style: N
            }, _(m))
        });
    e.s(["Button", 0, p, "buttonVariants", 0, ["Emphasis", "Standard", "SoftEmphasis", "Utility", "Link", "Alert", "ActionUtility"]])
}, 743682, 56144, e => {
    "use strict";
    var t = e.i(371847);
    e.i(652447);
    var r = e.i(539181),
        n = e.i(809804);

    function i(e) {
        var i;
        let a, o = (i = e, (a = t.forwardRef((e, n) => {
                let {
                    children: i,
                    ...a
                } = e;
                if (t.isValidElement(i)) {
                    var l;
                    let e, o, s = (l = i, (o = (e = Object.getOwnPropertyDescriptor(l.props, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? l.ref : (o = (e = Object.getOwnPropertyDescriptor(l, "ref")?.get) && "isReactWarning" in e && e.isReactWarning) ? l.props.ref : l.props.ref || l.ref),
                        u = function(e, t) {
                            let r = {
                                ...t
                            };
                            for (let n in t) {
                                let i = e[n],
                                    a = t[n];
                                /^on[A-Z]/.test(n) ? i && a ? r[n] = function() {
                                    for (var e = arguments.length, t = Array(e), r = 0; r < e; r++) t[r] = arguments[r];
                                    let n = a(...t);
                                    return i(...t), n
                                } : i && (r[n] = i) : "style" === n ? r[n] = {
                                    ...i,
                                    ...a
                                } : "className" === n && (r[n] = [i, a].filter(Boolean).join(" "))
                            }
                            return {
                                ...e,
                                ...r
                            }
                        }(a, i.props);
                    return i.type !== t.Fragment && (u.ref = n ? (0, r.composeRefs)(n, s) : s), t.cloneElement(i, u)
                }
                return t.Children.count(i) > 1 ? t.Children.only(null) : null
            })).displayName = `${i}.SlotClone`, a),
            s = t.forwardRef((e, r) => {
                let {
                    children: i,
                    ...a
                } = e, s = t.Children.toArray(i), u = s.find(l);
                if (u) {
                    let e = u.props.children,
                        i = s.map(r => r !== u ? r : t.Children.count(e) > 1 ? t.Children.only(null) : t.isValidElement(e) ? e.props.children : null);
                    return (0, n.jsx)(o, {
                        ...a,
                        ref: r,
                        children: t.isValidElement(e) ? t.cloneElement(e, void 0, i) : null
                    })
                }
                return (0, n.jsx)(o, {
                    ...a,
                    ref: r,
                    children: i
                })
            });
        return s.displayName = `${e}.Slot`, s
    }
    var a = Symbol("radix.slottable");

    function l(e) {
        return t.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === a
    }
    e.s(["createSlot", 0, i], 56144);
    var o = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce((e, r) => {
        let a = i(`Primitive.${r}`),
            l = t.forwardRef((e, t) => {
                let {
                    asChild: i,
                    ...l
                } = e;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, n.jsx)(i ? a : r, {
                    ...l,
                    ref: t
                })
            });
        return l.displayName = `Primitive.${r}`, {
            ...e,
            [r]: l
        }
    }, {});
    e.s(["Primitive", 0, o], 743682)
}, 806887, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(743682),
        n = e.i(809804),
        i = Object.freeze({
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
        a = t.forwardRef((e, t) => (0, n.jsx)(r.Primitive.span, {
            ...e,
            ref: t,
            style: {
                ...i,
                ...e.style
            }
        }));
    a.displayName = "VisuallyHidden", e.s(["VisuallyHidden", 0, a])
}]);

//# debugId=a39b4c80-6df4-8a2c-8f26-549e2fdd25f0
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0.-uk6r1mcmg6.js.map