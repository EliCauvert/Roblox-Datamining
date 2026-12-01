;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "03a3cad1-74f3-da78-4360-03bbe0dc0d6a")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 51173, (e, t, n) => {
    var r = e.r(583421),
        i = e.r(555318),
        o = e.r(687405),
        s = e.r(147698),
        l = e.r(685795),
        u = e.r(118694),
        a = e.r(604323);
    a.alea = r, a.xor128 = i, a.xorwow = o, a.xorshift7 = s, a.xor4096 = l, a.tychei = u, t.exports = a
}, 583421, (e, t, n) => {
    ! function(e, t, n) {
        function r(e) {
            var t, n = this,
                r = (t = 0xefc8249d, function(e) {
                    e = String(e);
                    for (var n = 0; n < e.length; n++) {
                        var r = .02519603282416938 * (t += e.charCodeAt(n));
                        t = r >>> 0, r -= t, r *= t, t = r >>> 0, r -= t, t += 0x100000000 * r
                    }
                    return (t >>> 0) * 23283064365386963e-26
                });
            n.next = function() {
                var e = 2091639 * n.s0 + 23283064365386963e-26 * n.c;
                return n.s0 = n.s1, n.s1 = n.s2, n.s2 = e - (n.c = 0 | e)
            }, n.c = 1, n.s0 = r(" "), n.s1 = r(" "), n.s2 = r(" "), n.s0 -= r(e), n.s0 < 0 && (n.s0 += 1), n.s1 -= r(e), n.s1 < 0 && (n.s1 += 1), n.s2 -= r(e), n.s2 < 0 && (n.s2 += 1)
        }

        function i(e, t) {
            return t.c = e.c, t.s0 = e.s0, t.s1 = e.s1, t.s2 = e.s2, t
        }

        function o(e, t) {
            var n = new r(e),
                o = t && t.state,
                s = n.next;
            return s.int32 = function() {
                return 0x100000000 * n.next() | 0
            }, s.double = function() {
                return s() + (2097152 * s() | 0) * 11102230246251565e-32
            }, s.quick = s, o && ("object" == typeof o && i(o, n), s.state = function() {
                return i(n, {})
            }), s
        }
        t && t.exports ? t.exports = o : n && n.amd ? n(function() {
            return o
        }) : this.alea = o
    }(e.e, t, "function" == typeof define && define)
}, 118694, (e, t, n) => {
    ! function(e, t, n) {
        function r(e) {
            var t = this,
                n = "";
            t.next = function() {
                var e = t.b,
                    n = t.c,
                    r = t.d,
                    i = t.a;
                return e = e << 25 ^ e >>> 7 ^ n, n = n - r | 0, r = r << 24 ^ r >>> 8 ^ i, i = i - e | 0, t.b = e = e << 20 ^ e >>> 12 ^ n, t.c = n = n - r | 0, t.d = r << 16 ^ n >>> 16 ^ i, t.a = i - e | 0
            }, t.a = 0, t.b = 0, t.c = -0x61c88647, t.d = 0x517cc1b7, e === Math.floor(e) ? (t.a = e / 0x100000000 | 0, t.b = 0 | e) : n += e;
            for (var r = 0; r < n.length + 20; r++) t.b ^= n.charCodeAt(r), t.next()
        }

        function i(e, t) {
            return t.a = e.a, t.b = e.b, t.c = e.c, t.d = e.d, t
        }

        function o(e, t) {
            var n = new r(e),
                o = t && t.state,
                s = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return s.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, s.int32 = n.next, s.quick = s, o && ("object" == typeof o && i(o, n), s.state = function() {
                return i(n, {})
            }), s
        }
        t && t.exports ? t.exports = o : n && n.amd ? n(function() {
            return o
        }) : this.tychei = o
    }(e.e, t, "function" == typeof define && define)
}, 555318, (e, t, n) => {
    ! function(e, t, n) {
        function r(e) {
            var t = this,
                n = "";
            t.x = 0, t.y = 0, t.z = 0, t.w = 0, t.next = function() {
                var e = t.x ^ t.x << 11;
                return t.x = t.y, t.y = t.z, t.z = t.w, t.w ^= t.w >>> 19 ^ e ^ e >>> 8
            }, e === (0 | e) ? t.x = e : n += e;
            for (var r = 0; r < n.length + 64; r++) t.x ^= n.charCodeAt(r), t.next()
        }

        function i(e, t) {
            return t.x = e.x, t.y = e.y, t.z = e.z, t.w = e.w, t
        }

        function o(e, t) {
            var n = new r(e),
                o = t && t.state,
                s = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return s.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, s.int32 = n.next, s.quick = s, o && ("object" == typeof o && i(o, n), s.state = function() {
                return i(n, {})
            }), s
        }
        t && t.exports ? t.exports = o : n && n.amd ? n(function() {
            return o
        }) : this.xor128 = o
    }(e.e, t, "function" == typeof define && define)
}, 685795, (e, t, n) => {
    ! function(e, t, n) {
        function r(e) {
            var t = this;
            t.next = function() {
                var e, n, r = t.w,
                    i = t.X,
                    o = t.i;
                return t.w = r = r + 0x61c88647 | 0, n = i[o + 34 & 127], e = i[o = o + 1 & 127], n ^= n << 13, e ^= e << 17, n ^= n >>> 15, e ^= e >>> 12, n = i[o] = n ^ e, t.i = o, n + (r ^ r >>> 16) | 0
            }, ! function(e, t) {
                var n, r, i, o, s, l = [],
                    u = 128;
                for (t === (0 | t) ? (r = t, t = null) : (t += "\0", r = 0, u = Math.max(u, t.length)), i = 0, o = -32; o < u; ++o) t && (r ^= t.charCodeAt((o + 32) % t.length)), 0 === o && (s = r), r ^= r << 10, r ^= r >>> 15, r ^= r << 4, r ^= r >>> 13, o >= 0 && (s = s + 0x61c88647 | 0, i = 0 == (n = l[127 & o] ^= r + s) ? i + 1 : 0);
                for (i >= 128 && (l[127 & (t && t.length || 0)] = -1), i = 127, o = 512; o > 0; --o) r = l[i + 34 & 127], n = l[i = i + 1 & 127], r ^= r << 13, n ^= n << 17, r ^= r >>> 15, n ^= n >>> 12, l[i] = r ^ n;
                e.w = s, e.X = l, e.i = i
            }(t, e)
        }

        function i(e, t) {
            return t.i = e.i, t.w = e.w, t.X = e.X.slice(), t
        }

        function o(e, t) {
            null == e && (e = +new Date);
            var n = new r(e),
                o = t && t.state,
                s = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return s.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, s.int32 = n.next, s.quick = s, o && (o.X && i(o, n), s.state = function() {
                return i(n, {})
            }), s
        }
        t && t.exports ? t.exports = o : n && n.amd ? n(function() {
            return o
        }) : this.xor4096 = o
    }(e.e, t, "function" == typeof define && define)
}, 147698, (e, t, n) => {
    ! function(e, t, n) {
        function r(e) {
            var t = this;
            t.next = function() {
                var e, n, r = t.x,
                    i = t.i;
                return e = r[i], e ^= e >>> 7, n = e ^ e << 24 ^ ((e = r[i + 1 & 7]) ^ e >>> 10) ^ ((e = r[i + 3 & 7]) ^ e >>> 3) ^ ((e = r[i + 4 & 7]) ^ e << 7), e = r[i + 7 & 7], e ^= e << 13, n ^= e ^ e << 9, r[i] = n, t.i = i + 1 & 7, n
            };
            var n, r = e,
                i = [];
            if (r === (0 | r)) i[0] = r;
            else
                for (n = 0, r = "" + r; n < r.length; ++n) i[7 & n] = i[7 & n] << 15 ^ r.charCodeAt(n) + i[n + 1 & 7] << 13;
            for (; i.length < 8;) i.push(0);
            for (n = 0; n < 8 && 0 === i[n]; ++n);
            for (8 == n ? i[7] = -1 : i[n], t.x = i, t.i = 0, n = 256; n > 0; --n) t.next()
        }

        function i(e, t) {
            return t.x = e.x.slice(), t.i = e.i, t
        }

        function o(e, t) {
            null == e && (e = +new Date);
            var n = new r(e),
                o = t && t.state,
                s = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return s.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, s.int32 = n.next, s.quick = s, o && (o.x && i(o, n), s.state = function() {
                return i(n, {})
            }), s
        }
        t && t.exports ? t.exports = o : n && n.amd ? n(function() {
            return o
        }) : this.xorshift7 = o
    }(e.e, t, "function" == typeof define && define)
}, 687405, (e, t, n) => {
    ! function(e, t, n) {
        function r(e) {
            var t = this,
                n = "";
            t.next = function() {
                var e = t.x ^ t.x >>> 2;
                return t.x = t.y, t.y = t.z, t.z = t.w, t.w = t.v, (t.d = t.d + 362437 | 0) + (t.v = t.v ^ t.v << 4 ^ (e ^ e << 1)) | 0
            }, t.x = 0, t.y = 0, t.z = 0, t.w = 0, t.v = 0, e === (0 | e) ? t.x = e : n += e;
            for (var r = 0; r < n.length + 64; r++) t.x ^= n.charCodeAt(r), r == n.length && (t.d = t.x << 10 ^ t.x >>> 4), t.next()
        }

        function i(e, t) {
            return t.x = e.x, t.y = e.y, t.z = e.z, t.w = e.w, t.v = e.v, t.d = e.d, t
        }

        function o(e, t) {
            var n = new r(e),
                o = t && t.state,
                s = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return s.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, s.int32 = n.next, s.quick = s, o && ("object" == typeof o && i(o, n), s.state = function() {
                return i(n, {})
            }), s
        }
        t && t.exports ? t.exports = o : n && n.amd ? n(function() {
            return o
        }) : this.xorwow = o
    }(e.e, t, "function" == typeof define && define)
}, 604323, (e, t, n) => {
    ! function(n, r, i) {
        var o, s = "random",
            l = i.pow(256, 6),
            u = i.pow(2, 52),
            a = 2 * u;

        function c(e, t, c) {
            var g = [],
                w = v(function e(t, n) {
                    var r, i = [],
                        o = typeof t;
                    if (n && "object" == o)
                        for (r in t) try {
                            i.push(e(t[r], n - 1))
                        } catch (e) {}
                    return i.length ? i : "string" == o ? t : t + "\0"
                }((t = !0 == t ? {
                    entropy: !0
                } : t || {}).entropy ? [e, h(r)] : null == e ? function() {
                    try {
                        var e;
                        return o && (e = o.randomBytes) ? e = e(256) : (e = new Uint8Array(256), (n.crypto || n.msCrypto).getRandomValues(e)), h(e)
                    } catch (e) {
                        var t = n.navigator,
                            i = t && t.plugins;
                        return [+new Date, n, i, n.screen, h(r)]
                    }
                }() : e, 3), g),
                m = new d(g),
                x = function() {
                    for (var e = m.g(6), t = l, n = 0; e < u;) e = (e + n) * 256, t *= 256, n = m.g(1);
                    for (; e >= a;) e /= 2, t /= 2, n >>>= 1;
                    return (e + n) / t
                };
            return x.int32 = function() {
                return 0 | m.g(4)
            }, x.quick = function() {
                return m.g(4) / 0x100000000
            }, x.double = x, v(h(m.S), r), (t.pass || c || function(e, t, n, r) {
                return (r && (r.S && f(r, m), e.state = function() {
                    return f(m, {})
                }), n) ? (i[s] = e, t) : e
            })(x, w, "global" in t ? t.global : this == i, t.state)
        }

        function d(e) {
            var t, n = e.length,
                r = this,
                i = 0,
                o = r.i = r.j = 0,
                s = r.S = [];
            for (n || (e = [n++]); i < 256;) s[i] = i++;
            for (i = 0; i < 256; i++) s[i] = s[o = 255 & o + e[i % n] + (t = s[i])], s[o] = t;
            (r.g = function(e) {
                for (var t, n = 0, i = r.i, o = r.j, s = r.S; e--;) t = s[i = 255 & i + 1], n = 256 * n + s[255 & (s[i] = s[o = 255 & o + t]) + (s[o] = t)];
                return r.i = i, r.j = o, n
            })(256)
        }

        function f(e, t) {
            return t.i = e.i, t.j = e.j, t.S = e.S.slice(), t
        }

        function v(e, t) {
            for (var n, r = e + "", i = 0; i < r.length;) t[255 & i] = 255 & (n ^= 19 * t[255 & i]) + r.charCodeAt(i++);
            return h(t)
        }

        function h(e) {
            return String.fromCharCode.apply(0, e)
        }
        if (v(i.random(), r), t.exports) {
            t.exports = c;
            try {
                o = {}
            } catch (e) {}
        } else if ("function" == typeof define && define.amd) e.r, void 0 !== c && e.v(c);
        else i["seed" + s] = c
    }("u" > typeof self ? self : e.e, [], Math)
}, 776344, e => {
    "use strict";
    var t = e.i(785517),
        n = e.i(643766),
        r = e.i(67243),
        i = e.i(982690);
    let o = (0, r.f)()((e, t) => {
            let {
                gap: n
            } = t;
            return {
                gap: {
                    gap: n
                },
                flex: {
                    display: "flex"
                },
                justifyContentCenter: {
                    justifyContent: "center"
                },
                justifyContentFlexStart: {
                    justifyContent: "flex-start"
                },
                justifyContentFlexEnd: {
                    justifyContent: "flex-end"
                },
                justifyContentSpaceBetween: {
                    justifyContent: "space-between"
                },
                justifyContentSpaceAround: {
                    justifyContent: "space-around"
                },
                justifyContentSpaceEvenly: {
                    justifyContent: "space-evenly"
                },
                alignItemsCenter: {
                    alignItems: "center"
                },
                alignItemsFlexStart: {
                    alignItems: "flex-start"
                },
                alignItemsFlexEnd: {
                    alignItems: "flex-end"
                },
                flexDirectionRow: {
                    flexDirection: "row"
                },
                flexDirectionRowReverse: {
                    flexDirection: "row-reverse"
                },
                flexDirectionColumn: {
                    flexDirection: "column"
                },
                flexDirectionColumnReverse: {
                    flexDirection: "column-reverse"
                },
                flexWrapWrap: {
                    flexWrap: "wrap"
                },
                flexWrapWrapReverse: {
                    flexWrap: "wrap-reverse"
                },
                flexWrapNoWrap: {
                    flexWrap: "nowrap"
                }
            }
        }),
        s = (0, n.forwardRef)((e, n) => {
            let {
                id: r,
                className: s,
                classes: l,
                flexDirection: u,
                flexWrap: a,
                justifyContent: c,
                alignItems: d,
                gap: f = 0,
                children: v
            } = e, {
                classes: {
                    flex: h,
                    ...g
                },
                cx: w
            } = o({
                gap: f
            });
            return (0, t.jsx)("div", {
                ref: n,
                id: r,
                className: w(h, g.gap, s, null == l ? void 0 : l.root, g["flexDirection".concat((0, i.v)(null != u ? u : ""))], g["flexWrap".concat((0, i.v)(null != a ? a : ""))], g["alignItems".concat((0, i.v)(null != d ? d : ""))], g["justifyContent".concat((0, i.v)(null != c ? c : ""))]),
                children: v
            })
        });
    s.displayName = "Flex", e.s(["f", 0, s, "U", 0, s])
}, 462863, e => {
    "use strict";
    var t = e.i(785517),
        n = e.i(921394);
    e.s(["f", 0, e => {
        let {
            lightSrc: r,
            darkSrc: i,
            alt: o,
            ...s
        } = e, {
            themeMode: l
        } = (0, n.g)();
        return (0, t.jsx)("img", {
            src: "dark" === l && null != i ? i : r,
            alt: o,
            ...s
        })
    }])
}, 982690, e => {
    "use strict";
    var t = e.i(51173);
    e.i(252842);
    var n = void 0;
    e.s(["_", 0, (e, t) => t < 16 ? "".concat(e, "0").concat(t.toString(16)) : "".concat(e).concat(t.toString(16)), "U", 0, (e, t) => {
        let n = [];
        for (let r = 0; r < e.length; r += t) {
            let i = e.slice(r, r + t);
            n.push(i)
        }
        return n
    }, "F", 0, (e, t) => 0 === t.length ? t : t.charAt(0).toLocaleUpperCase(e || "en-US") + t.slice(1).toLocaleLowerCase(e || "en-US"), "s", 0, e => 60 * e * 144e4, "A", 0, function(e) {
        let t, r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 300;
        return [function() {
            for (var i = arguments.length, o = Array(i), s = 0; s < i; s++) o[s] = arguments[s];
            clearTimeout(t), t = setTimeout(() => {
                e.apply(n, o)
            }, r)
        }, () => {
            clearTimeout(t)
        }]
    }, "B", 0, e => Object.entries(e), "$", 0, e => "string" == typeof e && e.trim().length > 0, "Z", 0, (e, n) => {
        let r = (0, t.default)(n),
            i = [...e],
            o = e.length;
        for (; o;) {
            let e = Math.floor(r() * o),
                t = i[o -= 1];
            i[o] = i[e], i[e] = t
        }
        return i
    }, "v", 0, e => e.split("-").reduce((e, t) => {
        var n;
        return e + (null != (n = t[0]) ? n : "").toUpperCase() + t.slice(1)
    }, ""), "N", 0, function(e, t) {
        let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "leading_and_trailing",
            r = null,
            i = null,
            o = null,
            s = () => !!i && (e.call(o, ...i), i = null, o = null, !0),
            l = () => {
                r = null, ("trailing" === n || "leading_and_trailing" === n) && s() && (r = setTimeout(l, t))
            };
        return [function() {
            for (var e = arguments.length, u = Array(e), a = 0; a < e; a++) u[a] = arguments[a];
            i = u, o = this, r || (("leading" === n || "leading_and_trailing" === n) && s(), r = setTimeout(l, t))
        }, () => {
            r && (clearTimeout(r), r = null)
        }]
    }])
}, 725924, e => {
    "use strict";
    let t, n;
    var r, i, o = e.i(643766);
    let s = "u" > typeof Intl,
        l = !s || void 0 === Intl.Locale,
        u = !s || void 0 === Intl.RelativeTimeFormat,
        a = !s || void 0 === Intl.PluralRules,
        c = !s || void 0 === Intl.DisplayNames,
        d = "function" != typeof window.ResizeObserver,
        f = (r = l || u || a || c || d, i = function() {
            return Promise.all([(l ? e.A(361318).then(function(e) {
                return e.p
            }) : Promise.resolve()).then(() => Promise.all([u ? e.A(950511).then(function(e) {
                return e.p
            }).then(() => e.A(874521)) : null, a ? e.A(684498).then(function(e) {
                return e.p
            }).then(() => e.A(104943)) : null, c ? e.A(951862).then(() => e.A(890267)) : null])), d ? e.A(956827) : null])
        }, t = !1, n = r ? i().catch(() => {}).then(() => {
            t = !0
        }) : null, function() {
            let [e, r] = (0, o.useState)(!n || t);
            return (0, o.useEffect)(() => {
                n && !e && n.then(() => r(!0))
            }, [e]), e
        });
    e.s(["f", 0, f], 725924)
}, 969687, e => {
    "use strict";
    var t, n, r, i, o, s, l, u = e.i(163021),
        a = e.i(805290),
        c = e.i(252842),
        d = e.i(79187),
        f = e.i(643766),
        v = e.i(209754),
        h = e.i(533414),
        g = ((i = {}).TIMED_OUT = "TIMED_OUT", i.WEBVIEW_NOT_INITIALIZED = "WEBVIEW_NOT_INITIALIZED", i.WEBVIEW_NOT_FOUND = "WEBVIEW_NOT_FOUND", i.INVALID_MESSAGE = "INVALID_MESSAGE", i);
    class w extends Error {
        constructor(e, t, n) {
            let r = "MessageBusError, code: ".concat(e);
            t && (r += ", eventName: ".concat(t)), n && (r += ", type: ".concat(n)), super(r), (0, a._)(this, "code", void 0), (0, a._)(this, "eventName", void 0), (0, a._)(this, "eventType", void 0), this.code = e, this.eventName = t, this.eventType = n
        }
    }
    var m = ((o = m || {}).DarkFoundation = "darkFoundation", o.LightFoundation = "lightFoundation", o);
    let x = "darkFoundation";
    var p = ((s = {}).Fire = "fire", s.Response = "response", s.Request = "request", s);

    function b() {
        var e, t, n, r, i, o;
        let s = null == (t = window) || null == (e = t.navigator) ? void 0 : e.userAgent;
        return (null == (r = window) || null == (n = r.rbx) ? void 0 : n.studio.isPrewarm) !== !0 && (null == (o = window) || null == (i = o.rbx) ? void 0 : i.postMessage) !== void 0 && void 0 !== s && s.includes("RobloxStudio")
    }

    function y() {
        var e, t, n, r;
        return (null != (e = null == (r = window) || null == (n = r.rbx) || null == (t = n.studio) ? void 0 : t.osPlatform) ? e : "").toLowerCase().startsWith("win")
    }
    class E {
        enqueueMessage(e) {
            this.queue.push(e), this.debouncedFlush()
        }
        flush() {
            let e = "".concat(this.url, "?"),
                t = 0;
            for (let n of this.queue) {
                let r = e + "msg".concat(t, "=").concat(encodeURIComponent(n), "&");
                if (r.length > this.maxUrlLength) {
                    if (t > 0) {
                        this.queue = this.queue.slice(t), this.postFrameMessage(e), this.debouncedFlush();
                        return
                    }
                    console.warn("Message too large: (".concat(r.length, "), attempting to send anyway")), this.queue = this.queue.slice(1), this.postFrameMessage(r), this.queue.length > 0 && this.debouncedFlush();
                    return
                }
                e = r, t += 1
            }
            t > 0 && (this.queue = this.queue.slice(t), this.postFrameMessage(e))
        }
        postFrameMessage(e) {
            let t = document.createElement("iframe");
            t.style.display = "none", t.src = e, document.body.appendChild(t), setTimeout(() => {
                document.body.removeChild(t)
            }, this.frameRemoveDelay)
        }
        constructor(e, t = {}) {
            (0, a._)(this, "debouncedFlush", void 0), (0, a._)(this, "frameRemoveDelay", void 0), (0, a._)(this, "maxUrlLength", void 0), (0, a._)(this, "queue", []), (0, a._)(this, "url", void 0);
            let {
                flushInterval: n = 10,
                frameRemoveDelay: r = 10,
                maxUrlLength: i = 64e3
            } = t;
            this.url = e, this.frameRemoveDelay = r, this.maxUrlLength = i, [this.debouncedFlush] = (0, c.A)(() => this.flush(), n)
        }
    }
    let C = d.v.English;
    class S {
        getStudioConfiguration() {
            var e;
            if (!b() || !(null == (e = window.rbx) ? void 0 : e.messageBus)) throw new w(g.WEBVIEW_NOT_INITIALIZED);
            let t = window.rbx.studio;
            return Object.values(d.v).includes(t.locale) || (console.warn("Locale: ".concat(t.locale, " is not valid. Defaulting to ").concat(C, ".")), t.locale = C), Object.values(m).includes(t.theme) || (console.warn("Theme: ".concat(t.theme, " is not valid. Defaulting to ").concat(x, ".")), t.theme = x), t
        }
        getOrCreateEventListenersMap(e) {
            let t = e.events;
            if (t) return t;
            let n = new Map;
            return e.events = n, n
        }
        loadWebView() {
            var e, t, n, r;
            if (!b() || !(null == (e = window.rbx) ? void 0 : e.messageBus)) throw new w(g.WEBVIEW_NOT_INITIALIZED);
            if ((null == (t = window.rbx) ? void 0 : t.postMessageFrameUrl) && (null == (r = window.webkit) || null == (n = r.messageHandlers) ? void 0 : n.roblox)) {
                let e = new E(window.rbx.postMessageFrameUrl);
                window.webkit.messageHandlers.roblox.postMessage = t => {
                    e.enqueueMessage(t)
                }
            }
            let i = this.getOrCreateEventListenersMap(window.rbx.messageBus);
            window.rbx.messageBus = {
                dispatchEvent: (e, t, n) => {
                    let r = i.get(e),
                        o = null == r ? void 0 : r.uuidSpecificListeners,
                        s = null == r ? void 0 : r.generalListeners;
                    if (void 0 !== o) {
                        var l;
                        let e = o.get(null != (l = t.uuid) ? l : "");
                        e && e(n, t)
                    }
                    void 0 !== s && s.forEach(e => e(n, t))
                },
                events: i
            }
        }
        async initHandshake(e) {
            return this.call("internal:init", e, 0)
        }
        getFullEventName(e) {
            return String(e).includes("internal") ? e.toString() : "".concat(this.namespace, ":").concat(String(e))
        }
        postMessage(e, t, n) {
            var r;
            if (!b() || !(null == (r = window.rbx) ? void 0 : r.postMessage)) throw new w(g.WEBVIEW_NOT_FOUND, e, t.type);
            let i = JSON.stringify(t),
                o = JSON.stringify(n);
            if (i.includes("|")) throw new w(g.INVALID_MESSAGE, e, t.type);
            let s = "1|".concat(e, "|").concat(i, "|").concat(o);
            window.rbx.postMessage("messageBusEvent", s)
        }
        setListenerInternal(e, t, n) {
            var r;
            let i = null == (r = window.rbx) ? void 0 : r.messageBus;
            if (!b() || !i) throw new w(g.WEBVIEW_NOT_FOUND, String(e));
            let o = this.getFullEventName(e),
                s = this.getOrCreateEventListenersMap(i),
                l = new Map,
                u = s.get(o);
            u ? u.uuidSpecificListeners ? l = u.uuidSpecificListeners : u.uuidSpecificListeners = l : s.set(o, {
                uuidSpecificListeners: l,
                generalListeners: []
            }), l.set(n, t)
        }
        removeListenerInternal(e, t) {
            var n;
            let r = this.getFullEventName(e),
                i = null == (n = window.rbx) ? void 0 : n.messageBus.events;
            if (!i) return;
            let o = i.get(r),
                s = null == o ? void 0 : o.uuidSpecificListeners;
            void 0 !== s && s.has(t) && s.delete(t)
        }
        setListener(e, t) {
            var n;
            let r = null == (n = window.rbx) ? void 0 : n.messageBus;
            if (!b() || !r) throw new w(g.WEBVIEW_NOT_FOUND, String(e));
            let i = this.getFullEventName(e),
                o = (e, n) => {
                    var r;
                    let o = null != (r = t(e)) ? r : {};
                    n.type === p.Request && this.postMessage(i, {
                        type: p.Response,
                        uuid: n.uuid
                    }, o)
                },
                s = this.getOrCreateEventListenersMap(r),
                l = [],
                u = s.get(i);
            return u ? u.generalListeners ? l = u.generalListeners : u.generalListeners = l : s.set(i, {
                uuidSpecificListeners: new Map,
                generalListeners: l
            }), l.push(o), o
        }
        removeListener(e, t) {
            var n;
            let r = this.getFullEventName(e),
                i = null == (n = window.rbx) ? void 0 : n.messageBus.events;
            if (!i) return;
            let o = i.get(r),
                s = null == o ? void 0 : o.generalListeners;
            if (void 0 === s || 0 === s.length) return;
            let l = s.indexOf(t);
            l > -1 && s.splice(l, 1)
        }
        async call(e, t) {
            let n, r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 3e3;
            if (!b()) throw new w(g.WEBVIEW_NOT_FOUND, String(e), p.Request);
            let i = n => new Promise(r => {
                    let i = (t, i) => {
                        this.removeListenerInternal(e, n), r(t)
                    };
                    this.setListenerInternal(e, i, n), this.postMessage(this.getFullEventName(e), {
                        type: p.Request,
                        uuid: n
                    }, t)
                }),
                o = c.L.generateRandomUuid();
            return r <= 0 ? i(o) : Promise.race([new Promise((t, i) => {
                n = setTimeout(() => {
                    this.removeListenerInternal(e, o), i(new w(g.TIMED_OUT, String(e), p.Request))
                }, r)
            }), i(o).then(e => (n && clearTimeout(n), e))])
        }
        fire(e, t) {
            if (!b()) throw new w(g.WEBVIEW_NOT_FOUND, String(e), p.Fire);
            let n = c.L.generateRandomUuid();
            this.postMessage(this.getFullEventName(e), {
                type: p.Fire,
                uuid: n
            }, t)
        }
        constructor(e) {
            (0, a._)(this, "namespace", void 0), this.namespace = e.namespace
        }
    }
    var M = ((l = {}).changeTheme = "internal:changeTheme", l.changeVolume = "internal:changeVolume", l.hideSnackbar = "internal:hideSnackbar", l.init = "internal:init", l.showSnackbar = "internal:showSnackbar", l.deprecatedSendAnalyticsCounterEvent = "sendAnalyticsCounterEvent", l.deprecatedSendAnalyticsEvent = "sendAnalyticsEvent", l);

    function I(e, t) {
        let n = e.getElementsByTagName("video"),
            r = e.getElementsByTagName("audio");
        n.length > 0 && Array.from(n).forEach(e => {
            e.volume = t
        }), r.length > 0 && Array.from(r).forEach(e => {
            e.volume = t
        })
    }
    let _ = !1,
        L = e => {
            var t;
            return null != (t = Object.values(d.v).find(t => t === e)) ? t : null
        },
        T = () => {
            var e, t, n;
            (null == (e = window.rbx) ? void 0 : e.postMessage) && !_ && (_ = !0, null == (n = window.rbx) || null == (t = n.postMessage) || t.call(n, "loadprogress", "afterInteractive"))
        },
        F = () => {
            "loading" === document.readyState ? document.addEventListener("DOMContentLoaded", T, {
                once: !0
            }) : T()
        };
    (null == (t = window.rbx) ? void 0 : t.postMessage) && (null == (r = window.rbx) || null == (n = r.postMessage) || n.call(r, "loadprogress", "beforeInteractive"), y() || F());
    let k = [],
        W = !1;

    function N() {}
    let A = () => () => N;
    e.s(["R", 0, class extends S {
        async initHandshake(e) {
            let {
                capabilities: t
            } = e;
            return {
                capabilities: t
            }
        }
        async call() {
            return {}
        }
        getStudioConfiguration() {
            return this.studioConfiguration
        }
        constructor(e) {
            var t, n, r, i, o, s;
            super({
                namespace: e
            }), (0, a._)(this, "studioConfiguration", void 0), (0, a._)(this, "loadWebView", N), (0, a._)(this, "setListener", A), (0, a._)(this, "fire", N), this.studioConfiguration = {
                theme: m.DarkFoundation,
                locale: d.v.English,
                isPrewarm: !1
            }, window.rbx = {
                ...window.rbx,
                studio: null != (t = null == (i = window.rbx) ? void 0 : i.studio) ? t : this.studioConfiguration,
                messageBus: null != (n = null == (o = window.rbx) ? void 0 : o.messageBus) ? n : {
                    events: new Map,
                    dispatchEvent: N
                },
                postMessage: null != (r = null == (s = window.rbx) ? void 0 : s.postMessage) ? r : N
            }
        }
    }, "c", 0, m, "C", 0, function(e) {
        var t, n;
        let {
            children: r,
            useContextHook: i,
            capabilities: o = k,
            isReadyToInitialize: s
        } = e, {
            isWebView: l,
            getStudioConfiguration: u,
            setStudioThemeOverride: a,
            initHandshake: c,
            removeListener: d,
            setListener: h,
            loadWebView: g,
            studioVersion: w
        } = i(), m = (0, f.useRef)(l && null != (t = u().volume) ? t : 1), x = (0, f.useRef)(l ? (n = () => m.current, new MutationObserver(e => {
            e.forEach(e => {
                "childList" === e.type && e.addedNodes.forEach(e => {
                    e instanceof Element && (("AUDIO" === e.tagName || "VIDEO" === e.tagName) && (e.volume = n()), e.children.length > 0 && I(e, n()))
                })
            })
        })) : null), p = (0, f.useCallback)(e => {
            let {
                theme: t
            } = e;
            a(t)
        }, [a]), b = (0, f.useCallback)(e => {
            let {
                volume: t
            } = e;
            m.current = t, I(document.body, t)
        }, [m]);
        return (0, f.useEffect)(() => {
            var e;
            v.z("isWebView", l), l && (I(document.body, m.current), null == (e = x.current) || e.observe(document.body, {
                childList: !0,
                subtree: !0
            }), window.addEventListener("dragover", e => e.preventDefault(), !0), window.addEventListener("drop", e => e.preventDefault(), !0))
        }, [l]), (0, f.useEffect)(() => {
            l && w && v.z("studioVersion", w)
        }, [l, w]), (0, f.useEffect)(() => {
            if (l) {
                var e;
                void 0 === (null == (e = window.rbx) ? void 0 : e.messageBus.dispatchEvent) && g();
                let t = h(M.changeTheme, p),
                    n = h(M.changeVolume, b);
                return () => {
                    d(M.changeTheme, t), d(M.changeVolume, n)
                }
            }
            return () => {}
        }, [p, b, l, g, d, h]), (0, f.useEffect)(() => {
            !l || W || y() && !1 === s || (W = !0, F(), c({
                capabilities: o
            }))
        }, [l, c, o, s]), f.default.createElement(f.default.Fragment, null, r)
    }, "S", 0, function(e) {
        return {
            ".studio-webview &": {
                height: "100vh",
                position: "fixed",
                width: "100vw",
                backgroundColor: "light-dark(#FFFFFF, #191A1F)",
                color: null == e ? void 0 : "light-dark(".concat(e.lightColor, ", ").concat(e.darkColor, ")")
            }
        }
    }, "t", 0, b, "T", 0, e => {
        let {
            namespace: t,
            useSearchParams: n,
            MockMessageBus: r,
            defaultToMockWebView: i = !1
        } = e, o = (0, f.createContext)(null), s = new S({
            namespace: t
        }), l = (e => {
            let {
                context: t,
                bus: n,
                useSearchParams: r,
                MockMessageBus: i,
                defaultToMockWebView: o
            } = e;
            return function(e) {
                let {
                    children: s
                } = e, l = (0, f.useMemo)(() => b(), []), a = r(), [c, v] = (0, h._)("mock_web_view", null), g = (0, f.useRef)(null), w = !l && (!0 === c || o), p = l || w, y = (0, f.useMemo)(() => w ? (null != g.current || (g.current = new i), g.current) : n, [w]), E = (0, f.useCallback)((e, t, n) => y.call(e, t, n), [y]), C = (0, f.useCallback)((e, t) => {
                    y.fire(e, t)
                }, [y]), S = (0, f.useCallback)(() => y.getStudioConfiguration(), [y]), [M, I] = (0, f.useState)(null), _ = (0, f.useCallback)(async e => {
                    let t = await y.initHandshake(e);
                    return I(t), t
                }, [y]), T = (0, f.useCallback)(() => {
                    y.loadWebView()
                }, [y]), F = (0, f.useMemo)(() => {
                    var e;
                    return !!(null == (e = window.rbx) ? void 0 : e.studio.isPrewarm)
                }, []), k = (0, f.useMemo)(() => {
                    var e, t;
                    let n;
                    return void 0 === (n = null == (t = window) || null == (e = t.navigator) ? void 0 : e.deviceMemory) || n >= 8
                }, []), W = (0, f.useMemo)(() => (function() {
                    var e, t;
                    let n = null == (t = window) || null == (e = t.navigator) ? void 0 : e.userAgent;
                    if (!n) return "";
                    let r = n.match(/RobloxApp\/([\d.]+)/);
                    return r && r.length > 1 ? r[1] : ""
                })(), []), N = (0, f.useCallback)((e, t) => y.setListener(e, t), [y]), A = (0, f.useCallback)((e, t) => {
                    y.removeListener(e, t)
                }, [y]), [D, O] = (0, h._)("web_view_theme_override", null), [B, V] = (0, h._)("web_view_locale_override", null), R = a.get("locale"), j = L(R);
                (0, f.useEffect)(() => {
                    let e = a.get("mockWebview"),
                        t = "true" === u.default.env.NEXT_PUBLIC_MOCK_WEB_VIEW || "true" === e;
                    if (l || (t ? v(!0) : "false" === e && v(!1)), w) {
                        let e = a.get("theme");
                        e && O(e.includes("light") ? m.LightFoundation : m.DarkFoundation), j ? V(j) : R && console.warn("Ignoring unsupported mocked Studio locale: ".concat(R))
                    }
                }, [l, a, v, R, j, V, O, w]);
                let U = (0, f.useMemo)(() => {
                        let e = p && 1 ? S().theme : x;
                        return null != D ? D : e
                    }, [S, p, D]),
                    q = (0, f.useMemo)(() => {
                        var e;
                        let t = p && 1 ? S().locale : d.v.English;
                        return w && null != (e = null != j ? j : L(B)) ? e : t
                    }, [S, w, p, j, B]),
                    P = (0, f.useMemo)(() => ({
                        call: E,
                        currentStudioLocale: q,
                        currentStudioTheme: U,
                        fire: C,
                        getStudioConfiguration: S,
                        initHandshake: _,
                        initHandshakeResponse: M,
                        isPrewarm: F,
                        isRecommendedSpecOrAbove: k,
                        isWebView: p,
                        isWebViewAvailable: p,
                        loadWebView: T,
                        removeListener: A,
                        setListener: N,
                        setStudioThemeOverride: O,
                        studioVersion: W
                    }), [E, q, C, S, _, M, F, k, p, T, A, N, O, U, W]);
                return f.default.createElement(t.Provider, {
                    value: P
                }, s)
            }
        })({
            bus: s,
            context: o,
            defaultToMockWebView: i,
            MockMessageBus: r,
            useSearchParams: n
        });
        return {
            bus: s,
            context: o,
            provider: l,
            useContextHook: () => {
                let e = (0, f.useContext)(o);
                if (!e) throw Error("StudioWebViewMessageBusProviderContext not found");
                return e
            }
        }
    }])
}]);

//# debugId=03a3cad1-74f3-da78-4360-03bbe0dc0d6a
//# sourceMappingURL=1ppaqi19xsj2w.js.map