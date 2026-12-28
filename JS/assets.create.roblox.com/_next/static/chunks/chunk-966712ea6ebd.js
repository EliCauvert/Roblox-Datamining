;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "5149c5f0-5fbc-755c-44c7-6517ab4f46d2")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 51173, (e, t, n) => {
    var r = e.r(583421),
        o = e.r(555318),
        i = e.r(687405),
        u = e.r(147698),
        a = e.r(685795),
        l = e.r(118694),
        c = e.r(604323);
    c.alea = r, c.xor128 = o, c.xorwow = i, c.xorshift7 = u, c.xor4096 = a, c.tychei = l, t.exports = c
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

        function o(e, t) {
            return t.c = e.c, t.s0 = e.s0, t.s1 = e.s1, t.s2 = e.s2, t
        }

        function i(e, t) {
            var n = new r(e),
                i = t && t.state,
                u = n.next;
            return u.int32 = function() {
                return 0x100000000 * n.next() | 0
            }, u.double = function() {
                return u() + (2097152 * u() | 0) * 11102230246251565e-32
            }, u.quick = u, i && ("object" == typeof i && o(i, n), u.state = function() {
                return o(n, {})
            }), u
        }
        t && t.exports ? t.exports = i : n && n.amd ? n(function() {
            return i
        }) : this.alea = i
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
                    o = t.a;
                return e = e << 25 ^ e >>> 7 ^ n, n = n - r | 0, r = r << 24 ^ r >>> 8 ^ o, o = o - e | 0, t.b = e = e << 20 ^ e >>> 12 ^ n, t.c = n = n - r | 0, t.d = r << 16 ^ n >>> 16 ^ o, t.a = o - e | 0
            }, t.a = 0, t.b = 0, t.c = -0x61c88647, t.d = 0x517cc1b7, e === Math.floor(e) ? (t.a = e / 0x100000000 | 0, t.b = 0 | e) : n += e;
            for (var r = 0; r < n.length + 20; r++) t.b ^= n.charCodeAt(r), t.next()
        }

        function o(e, t) {
            return t.a = e.a, t.b = e.b, t.c = e.c, t.d = e.d, t
        }

        function i(e, t) {
            var n = new r(e),
                i = t && t.state,
                u = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return u.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, u.int32 = n.next, u.quick = u, i && ("object" == typeof i && o(i, n), u.state = function() {
                return o(n, {})
            }), u
        }
        t && t.exports ? t.exports = i : n && n.amd ? n(function() {
            return i
        }) : this.tychei = i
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

        function o(e, t) {
            return t.x = e.x, t.y = e.y, t.z = e.z, t.w = e.w, t
        }

        function i(e, t) {
            var n = new r(e),
                i = t && t.state,
                u = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return u.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, u.int32 = n.next, u.quick = u, i && ("object" == typeof i && o(i, n), u.state = function() {
                return o(n, {})
            }), u
        }
        t && t.exports ? t.exports = i : n && n.amd ? n(function() {
            return i
        }) : this.xor128 = i
    }(e.e, t, "function" == typeof define && define)
}, 685795, (e, t, n) => {
    ! function(e, t, n) {
        function r(e) {
            var t = this;
            t.next = function() {
                var e, n, r = t.w,
                    o = t.X,
                    i = t.i;
                return t.w = r = r + 0x61c88647 | 0, n = o[i + 34 & 127], e = o[i = i + 1 & 127], n ^= n << 13, e ^= e << 17, n ^= n >>> 15, e ^= e >>> 12, n = o[i] = n ^ e, t.i = i, n + (r ^ r >>> 16) | 0
            }, ! function(e, t) {
                var n, r, o, i, u, a = [],
                    l = 128;
                for (t === (0 | t) ? (r = t, t = null) : (t += "\0", r = 0, l = Math.max(l, t.length)), o = 0, i = -32; i < l; ++i) t && (r ^= t.charCodeAt((i + 32) % t.length)), 0 === i && (u = r), r ^= r << 10, r ^= r >>> 15, r ^= r << 4, r ^= r >>> 13, i >= 0 && (u = u + 0x61c88647 | 0, o = 0 == (n = a[127 & i] ^= r + u) ? o + 1 : 0);
                for (o >= 128 && (a[127 & (t && t.length || 0)] = -1), o = 127, i = 512; i > 0; --i) r = a[o + 34 & 127], n = a[o = o + 1 & 127], r ^= r << 13, n ^= n << 17, r ^= r >>> 15, n ^= n >>> 12, a[o] = r ^ n;
                e.w = u, e.X = a, e.i = o
            }(t, e)
        }

        function o(e, t) {
            return t.i = e.i, t.w = e.w, t.X = e.X.slice(), t
        }

        function i(e, t) {
            null == e && (e = +new Date);
            var n = new r(e),
                i = t && t.state,
                u = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return u.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, u.int32 = n.next, u.quick = u, i && (i.X && o(i, n), u.state = function() {
                return o(n, {})
            }), u
        }
        t && t.exports ? t.exports = i : n && n.amd ? n(function() {
            return i
        }) : this.xor4096 = i
    }(e.e, t, "function" == typeof define && define)
}, 147698, (e, t, n) => {
    ! function(e, t, n) {
        function r(e) {
            var t = this;
            t.next = function() {
                var e, n, r = t.x,
                    o = t.i;
                return e = r[o], e ^= e >>> 7, n = e ^ e << 24 ^ ((e = r[o + 1 & 7]) ^ e >>> 10) ^ ((e = r[o + 3 & 7]) ^ e >>> 3) ^ ((e = r[o + 4 & 7]) ^ e << 7), e = r[o + 7 & 7], e ^= e << 13, n ^= e ^ e << 9, r[o] = n, t.i = o + 1 & 7, n
            };
            var n, r = e,
                o = [];
            if (r === (0 | r)) o[0] = r;
            else
                for (n = 0, r = "" + r; n < r.length; ++n) o[7 & n] = o[7 & n] << 15 ^ r.charCodeAt(n) + o[n + 1 & 7] << 13;
            for (; o.length < 8;) o.push(0);
            for (n = 0; n < 8 && 0 === o[n]; ++n);
            for (8 == n ? o[7] = -1 : o[n], t.x = o, t.i = 0, n = 256; n > 0; --n) t.next()
        }

        function o(e, t) {
            return t.x = e.x.slice(), t.i = e.i, t
        }

        function i(e, t) {
            null == e && (e = +new Date);
            var n = new r(e),
                i = t && t.state,
                u = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return u.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, u.int32 = n.next, u.quick = u, i && (i.x && o(i, n), u.state = function() {
                return o(n, {})
            }), u
        }
        t && t.exports ? t.exports = i : n && n.amd ? n(function() {
            return i
        }) : this.xorshift7 = i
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

        function o(e, t) {
            return t.x = e.x, t.y = e.y, t.z = e.z, t.w = e.w, t.v = e.v, t.d = e.d, t
        }

        function i(e, t) {
            var n = new r(e),
                i = t && t.state,
                u = function() {
                    return (n.next() >>> 0) / 0x100000000
                };
            return u.double = function() {
                do var e = ((n.next() >>> 11) + (n.next() >>> 0) / 0x100000000) / 2097152; while (0 === e) return e
            }, u.int32 = n.next, u.quick = u, i && ("object" == typeof i && o(i, n), u.state = function() {
                return o(n, {})
            }), u
        }
        t && t.exports ? t.exports = i : n && n.amd ? n(function() {
            return i
        }) : this.xorwow = i
    }(e.e, t, "function" == typeof define && define)
}, 604323, (e, t, n) => {
    ! function(n, r, o) {
        var i, u = "random",
            a = o.pow(256, 6),
            l = o.pow(2, 52),
            c = 2 * l;

        function s(e, t, s) {
            var v = [],
                y = p(function e(t, n) {
                    var r, o = [],
                        i = typeof t;
                    if (n && "object" == i)
                        for (r in t) try {
                            o.push(e(t[r], n - 1))
                        } catch (e) {}
                    return o.length ? o : "string" == i ? t : t + "\0"
                }((t = !0 == t ? {
                    entropy: !0
                } : t || {}).entropy ? [e, g(r)] : null == e ? function() {
                    try {
                        var e;
                        return i && (e = i.randomBytes) ? e = e(256) : (e = new Uint8Array(256), (n.crypto || n.msCrypto).getRandomValues(e)), g(e)
                    } catch (e) {
                        var t = n.navigator,
                            o = t && t.plugins;
                        return [+new Date, n, o, n.screen, g(r)]
                    }
                }() : e, 3), v),
                x = new f(v),
                h = function() {
                    for (var e = x.g(6), t = a, n = 0; e < l;) e = (e + n) * 256, t *= 256, n = x.g(1);
                    for (; e >= c;) e /= 2, t /= 2, n >>>= 1;
                    return (e + n) / t
                };
            return h.int32 = function() {
                return 0 | x.g(4)
            }, h.quick = function() {
                return x.g(4) / 0x100000000
            }, h.double = h, p(g(x.S), r), (t.pass || s || function(e, t, n, r) {
                return (r && (r.S && d(r, x), e.state = function() {
                    return d(x, {})
                }), n) ? (o[u] = e, t) : e
            })(h, y, "global" in t ? t.global : this == o, t.state)
        }

        function f(e) {
            var t, n = e.length,
                r = this,
                o = 0,
                i = r.i = r.j = 0,
                u = r.S = [];
            for (n || (e = [n++]); o < 256;) u[o] = o++;
            for (o = 0; o < 256; o++) u[o] = u[i = 255 & i + e[o % n] + (t = u[o])], u[i] = t;
            (r.g = function(e) {
                for (var t, n = 0, o = r.i, i = r.j, u = r.S; e--;) t = u[o = 255 & o + 1], n = 256 * n + u[255 & (u[o] = u[i = 255 & i + t]) + (u[i] = t)];
                return r.i = o, r.j = i, n
            })(256)
        }

        function d(e, t) {
            return t.i = e.i, t.j = e.j, t.S = e.S.slice(), t
        }

        function p(e, t) {
            for (var n, r = e + "", o = 0; o < r.length;) t[255 & o] = 255 & (n ^= 19 * t[255 & o]) + r.charCodeAt(o++);
            return g(t)
        }

        function g(e) {
            return String.fromCharCode.apply(0, e)
        }
        if (p(o.random(), r), t.exports) {
            t.exports = s;
            try {
                i = {}
            } catch (e) {}
        } else if ("function" == typeof define && define.amd) e.r, void 0 !== s && e.v(s);
        else o["seed" + u] = s
    }("u" > typeof self ? self : e.e, [], Math)
}, 776344, e => {
    "use strict";
    var t = e.i(785517),
        n = e.i(643766),
        r = e.i(67243),
        o = e.i(982690);
    let i = (0, r.f)()((e, t) => {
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
        u = (0, n.forwardRef)((e, n) => {
            let {
                id: r,
                className: u,
                classes: a,
                flexDirection: l,
                flexWrap: c,
                justifyContent: s,
                alignItems: f,
                gap: d = 0,
                children: p
            } = e, {
                classes: {
                    flex: g,
                    ...v
                },
                cx: y
            } = i({
                gap: d
            });
            return (0, t.jsx)("div", {
                ref: n,
                id: r,
                className: y(g, v.gap, u, null == a ? void 0 : a.root, v["flexDirection".concat((0, o.v)(null != l ? l : ""))], v["flexWrap".concat((0, o.v)(null != c ? c : ""))], v["alignItems".concat((0, o.v)(null != f ? f : ""))], v["justifyContent".concat((0, o.v)(null != s ? s : ""))]),
                children: p
            })
        });
    u.displayName = "Flex", e.s(["f", 0, u, "U", 0, u])
}, 462863, e => {
    "use strict";
    var t = e.i(785517),
        n = e.i(921394);
    e.s(["f", 0, e => {
        let {
            lightSrc: r,
            darkSrc: o,
            alt: i,
            ...u
        } = e, {
            themeMode: a
        } = (0, n.g)();
        return (0, t.jsx)("img", {
            src: "dark" === a && null != o ? o : r,
            alt: i,
            ...u
        })
    }])
}, 191685, 875075, e => {
    "use strict";
    var t = e.i(260022);
    let n = async e => Array.from(new Uint8Array(await crypto.subtle.digest("SHA-256", new TextEncoder().encode(e))), e => e.toString(16).padStart(2, "0")).join(""), r = {
        create: async e => {
            let {
                userId: t
            } = e;
            return (await n("wasm-hash-v1:".concat(t))).slice(0, 16)
        },
        verify: async (e, t) => e === await r.create(t)
    }, o = new Map([
        ["3f", r]
    ]), i = "wasmJoinId", u = async e => {
        let t = o.get("3f");
        if (!t) throw Error("No scheme registered for CURRENT_SCHEME_ID 3f");
        return "3f".concat(await t.create(e))
    };
    e.s(["A", 0, i, "$", 0, u], 875075);
    var a = e.i(17829);
    let l = "https://www.".concat("roblox.com"),
        c = "https://advertise.".concat("roblox.com"),
        s = e => "".concat(l, "/groups/").concat(e),
        f = e => "".concat(l, "/users/").concat(e, "/profile");
    e.s(["AdsManagerUrl", 0, c, "BUY_ROBUX_CTX_CREATOR_HUB", 0, "creatorhub", "getAccountSecurityMethodUrl", 0, e => "".concat(l, "/my/account#!/security?display=").concat(e), "getAccountSecurityUrl", 0, () => "".concat(l, "/my/account#!/security"), "getAccountSettingsUrl", 0, () => "".concat(l, "/my/account#!/info"), "getAdsCampaignDetailsUrl", 0, (e, t) => {
        let n = new URLSearchParams({
            campaignId: e
        });
        return void 0 !== t && t > 0 && n.set("universeId", String(t)), "".concat(c, "/manage?").concat(n.toString())
    }, "getAppealsPortalUrl", 0, () => "".concat(l, "/report-appeals#"), "getBadgeUrl", 0, e => "".concat(l, "/badges/").concat(e), "getBundleUrl", 0, e => "".concat(l, "/bundles/").concat(e), "getBuyRobuxUrl", 0, e => "".concat(l, "/upgrades/robux?ctx=").concat(encodeURIComponent(e)), "getCatalogUrl", 0, e => "".concat(l, "/catalog/").concat(e), "getCommunitiesUrl", 0, e => "".concat(l, "/communities/").concat(e), "getConfigureGroupRevenueSalesUrl", 0, e => "".concat(l, "/groups/configure?id=").concat(e, "#!/revenue/sales"), "getConfigureGroupRolesUrl", 0, e => "".concat(l, "/groups/configure?id=").concat(e, "#!/roles"), "getCreatorUrl", 0, (e, t) => e === a.f.Group ? s(t) : f(t), "getDeveloperProductUrl", 0, (e, t) => "".concat(l, "/developer-product/").concat(e, "/product/").concat(t), "getEventUrl", 0, e => "".concat(l, "/events/").concat(e), "getGameDetailsUrl", 0, e => "".concat(l, "/games/").concat(e), "getGamePassUrl", 0, e => "".concat(l, "/game-pass/").concat(e), "getGroupUrl", 0, s, "getHomeUrl", 0, () => "".concat(l, "/home"), "getLegacyGroupTransactionsUrl", 0, e => "".concat(l, "/groups/configure?id=").concat(e, "#!/revenue/sales"), "getLegacyTransactionsUrl", 0, () => "".concat(l, "/transactions"), "getLookUrl", 0, e => "".concat(l, "/looks/").concat(e), "getPaymentMethodsUrl", 0, e => "".concat(l, "/upgrades/paymentmethods?ap=").concat(encodeURIComponent(e)), "getPlayOnWebUrl", 0, (e, n) => "".concat((0, t.h)("playRobloxUrl", "production", "global"), "/games/start?placeId=").concat(e, "&").concat(i, "=").concat(n), "getSponsorAvatarItemsUrl", 0, () => "".concat(l, "/sponsorships/list#!/avatar-items"), "getSponsorExperienceCreateUrl", 0, e => "".concat(c, "/create?universeId=").concat(e), "getSponsorExperienceUrl", 0, e => "".concat(c, "?universeId=").concat(e), "getSupportFormUrl", 0, () => "".concat(l, "/support"), "getTermsUrl", 0, () => "".concat(l, "/info/terms"), "getTransactionsUrl", 0, () => "".concat(l, "/transactions"), "getUrl", 0, () => l, "getUserUrl", 0, f], 191685)
}, 982690, e => {
    "use strict";
    var t = e.i(51173);
    e.i(252842);
    var n = void 0;
    e.s(["_", 0, (e, t) => t < 16 ? "".concat(e, "0").concat(t.toString(16)) : "".concat(e).concat(t.toString(16)), "U", 0, (e, t) => {
        let n = [];
        for (let r = 0; r < e.length; r += t) {
            let o = e.slice(r, r + t);
            n.push(o)
        }
        return n
    }, "F", 0, (e, t) => 0 === t.length ? t : t.charAt(0).toLocaleUpperCase(e || "en-US") + t.slice(1).toLocaleLowerCase(e || "en-US"), "s", 0, e => 60 * e * 144e4, "A", 0, function(e) {
        let t, r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 300;
        return [function() {
            for (var o = arguments.length, i = Array(o), u = 0; u < o; u++) i[u] = arguments[u];
            clearTimeout(t), t = setTimeout(() => {
                e.apply(n, i)
            }, r)
        }, () => {
            clearTimeout(t)
        }]
    }, "B", 0, e => Object.entries(e), "$", 0, e => "string" == typeof e && e.trim().length > 0, "Z", 0, (e, n) => {
        let r = (0, t.default)(n),
            o = [...e],
            i = e.length;
        for (; i;) {
            let e = Math.floor(r() * i),
                t = o[i -= 1];
            o[i] = o[e], o[e] = t
        }
        return o
    }, "v", 0, e => e.split("-").reduce((e, t) => {
        var n;
        return e + (null != (n = t[0]) ? n : "").toUpperCase() + t.slice(1)
    }, ""), "N", 0, function(e, t) {
        let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "leading_and_trailing",
            r = null,
            o = null,
            i = null,
            u = () => !!o && (e.call(i, ...o), o = null, i = null, !0),
            a = () => {
                r = null, ("trailing" === n || "leading_and_trailing" === n) && u() && (r = setTimeout(a, t))
            };
        return [function() {
            for (var e = arguments.length, l = Array(e), c = 0; c < e; c++) l[c] = arguments[c];
            o = l, i = this, r || (("leading" === n || "leading_and_trailing" === n) && u(), r = setTimeout(a, t))
        }, () => {
            r && (clearTimeout(r), r = null)
        }]
    }])
}, 745873, 67262, e => {
    "use strict";
    var t = e.i(785517),
        n = e.i(643766),
        r = e.i(458451),
        o = e.i(533414),
        i = e.i(910272),
        u = e.i(947024),
        a = e.i(602635),
        l = e.i(814975);
    let c = (0, e.i(272593).f)("creator-home-api", "bedev2"),
        s = new u._(c),
        f = new u.k(c),
        d = {
            groupsApi: f,
            userScreenApi: s,
            creatorHomeContentApi: new u.D(c),
            signalsApi: new u.f(c)
        };
    e.s(["f", 0, d], 67262);
    let p = function() {
        let {
            user: e
        } = (0, l.f)();
        return (0, i.f)({
            queryKey: a.E,
            enabled: !!e,
            queryFn: () => {
                let e;
                return e = {
                    surface: u.j.CreatorHub
                }, d.groupsApi.groupsListGroups(e)
            }
        })
    };
    var g = e.i(809576);
    let v = (0, n.createContext)(null);
    e.s(["e", 0, e => {
        let {
            children: i
        } = e, {
            user: u
        } = (0, r.s)(), a = (0, g.h)(), {
            data: l,
            isLoading: c,
            isSuccess: s,
            refetch: f
        } = p(), [d, y] = (0, o.j)("creatorHubGroups.".concat(null == u ? void 0 : u.id), null), [x, h] = (0, o.j)("creatorHubGroup.".concat(null == u ? void 0 : u.id), null), [m, w] = (0, o.j)("creatorHubGroupData.".concat(null == u ? void 0 : u.id), {}), b = (0, n.useCallback)(e => {
            h(e);
            let t = null != e ? e : "user";
            w(e => {
                let n = {
                    lastSelected: Date.now(),
                    priority: 1
                };
                if (e[t]) {
                    let {
                        priority: r,
                        lastSelected: o
                    } = e[t];
                    "number" != typeof r || Number.isNaN(r) || "number" != typeof o || Number.isNaN(o) || (n.priority = r * (1 + Math.log10(1 + 10 / Math.max(Date.now() - o, 864e5))))
                }
                return {
                    ...e,
                    [t]: n
                }
            })
        }, [h, w]), C = (0, n.useMemo)(() => {
            if (null == l ? void 0 : l.groups) return null == l ? void 0 : l.groups;
            if (null === d) return [];
            try {
                let e = "string" == typeof d ? JSON.parse(d) : d;
                return Array.isArray(e) && e.every(e => "object" == typeof e && null !== e && "id" in e && "number" == typeof e.id && "name" in e && "string" == typeof e.name && "roleSetName" in e && "string" == typeof e.roleSetName) ? e : []
            } catch (e) {
                return []
            }
        }, [d, null == l ? void 0 : l.groups]), U = (0, n.useMemo)(() => {
            var e;
            return x && null != (e = C.find(e => {
                let {
                    id: t
                } = e;
                return t === x
            })) ? e : null
        }, [x, C]), S = null == U ? void 0 : U.id, A = null == u ? void 0 : u.id, I = s && Array.isArray(null == l ? void 0 : l.groups) && !!A, {
            data: T,
            error: j,
            isPending: E,
            refetch: R
        } = (0, g.$)(S, A), {
            data: P,
            isPending: q,
            refetch: G
        } = (0, g.V)(S, A), F = (0, n.useCallback)(() => null == S || null == A ? Promise.resolve() : Promise.all([R(), G()]), [G, R, S, A]);
        (0, n.useEffect)(() => {
            (null == u ? void 0 : u.id) && (null == l ? void 0 : l.groups) && !c && y(null == l ? void 0 : l.groups)
        }, [null == l ? void 0 : l.groups, C, c, y, null == u ? void 0 : u.id]);
        let L = (0, n.useMemo)(() => {
            var e;
            return {
                groups: C,
                currentGroup: U,
                groupData: m,
                isFetched: !c && !!A,
                isGroupListAuthoritative: I,
                refreshGroups: f,
                setCurrentGroup: b,
                ...a,
                permissions: T,
                isOwner: null != A && (null == P || null == (e = P.owner) ? void 0 : e.userId) === A,
                isPermissionsLoading: null != U && (E || q),
                permissionsError: j,
                refreshPermissions: F
            }
        }, [U, m, C, I, c, q, E, P, a, T, j, f, F, b, A]);
        return (0, t.jsx)(v.Provider, {
            value: L,
            children: i
        })
    }, "W", 0, () => {
        let e = (0, n.useContext)(v);
        if (null === e) throw Error("useCurrentGroup must be used within a GroupsProvider");
        return e.currentGroup
    }, "_", 0, () => {
        let e = (0, n.useContext)(v);
        if (null === e) throw Error("useGroups must be used within a GroupsProvider");
        return e
    }], 745873)
}, 809576, e => {
    "use strict";
    var t = e.i(643766),
        n = e.i(463146),
        r = e.i(910272),
        o = e.i(228096),
        i = e.i(458451),
        u = e.i(93714),
        a = e.i(272593);
    let l = new u.A((0, a.f)("groups", "bedev1"));
    async function c(e, t, n) {
        var r;
        return null != (r = (await l.v2GroupsGroupIdEntityTypeEntityIdPermissionsResolvedGet({
            groupId: e,
            entityType: t,
            entityId: n
        })).permissions) ? r : {}
    }
    async function s(e) {
        return c(e, "groups", String(e))
    }
    async function f(e) {
        let t, n = [];
        do {
            var r, o;
            let i = await l.v2GroupsGroupIdEntityTypePermissionsResolvedGet({
                groupId: e,
                entityType: "roles",
                cursor: t
            });
            n.push(...null != (r = i.data) ? r : []), t = null != (o = i.nextPageCursor) ? o : void 0
        } while (t) return n
    }
    var d = e.i(156071);
    let p = new u.A((0, a.f)("groups", "bedev1"));
    async function g(e) {
        var t;
        return null != (t = (await p.v2EntityTypeEntityIdPermissionsResolvedGet({
            entityType: "universes",
            entityId: String(e)
        })).permissions) ? t : {}
    }
    var v = e.i(759283);
    let y = (e, t) => ["groups", e, t, "resolved-permissions"],
        x = (e, t) => ["groups", e, t, "roles", "resolved-permissions"],
        h = (e, t) => ["universe-resolved-permissions", t, void 0 === e ? e : String(e)];
    e.s(["V", 0, function(e, t) {
        return (0, r.f)({
            queryKey: ["groups", e, t, "owner"],
            queryFn: e && t ? () => d.U.getGroupInfo(e) : n.V
        })
    }, "h", 0, function() {
        let {
            user: e
        } = (0, i.s)(), n = (0, o.d)(), r = null == e ? void 0 : e.id, u = (0, t.useCallback)(e => n.fetchQuery({
            queryKey: h(e, r),
            queryFn: () => g(e),
            staleTime: 6e4
        }), [n, r]), a = (0, t.useCallback)(e => n.fetchQuery({
            queryKey: y(e, r),
            queryFn: () => s(e),
            staleTime: 6e4
        }), [n, r]), l = (0, t.useCallback)(e => n.fetchQuery({
            queryKey: x(e, r),
            queryFn: () => f(e),
            staleTime: 6e4
        }), [n, r]);
        return (0, t.useMemo)(() => ({
            fetchGroupPermissions: a,
            fetchRolePermissions: l,
            fetchUniversePermissions: u
        }), [a, l, u])
    }, "$", 0, function(e, t) {
        return (0, r.f)({
            queryKey: y(e, t),
            queryFn: e && t ? () => s(e) : n.V,
            staleTime: 6e4
        })
    }, "K", 0, function(e) {
        let {
            user: t
        } = (0, i.s)(), o = null == t ? void 0 : t.id;
        return (0, r.f)({
            queryKey: x(e, o),
            queryFn: e && o ? () => f(e) : n.V,
            staleTime: 6e4
        })
    }, "u", 0, function(e) {
        return (0, r.f)({
            queryKey: ["groups", "users", e, "owns-any-group"],
            queryFn: e ? async () => {
                try {
                    let {
                        data: t
                    } = await d.U.getUsersGroupRoles(e, {
                        includeLocked: !0
                    });
                    return (null != t ? t : []).some(t => {
                        var n;
                        let {
                            group: r
                        } = t;
                        return (null == r || null == (n = r.owner) ? void 0 : n.userId) === e
                    })
                } catch (e) {
                    return null
                }
            } : n.V,
            staleTime: 6e4
        })
    }, "v", 0, function(e) {
        let {
            user: t
        } = (0, i.s)(), o = null == t ? void 0 : t.id;
        return (0, r.f)({
            queryKey: h(e, o),
            queryFn: void 0 !== e && e !== v.h ? () => g(e) : n.V,
            staleTime: 6e4
        })
    }], 809576)
}, 250715, e => {
    "use strict";
    var t = e.i(643766),
        n = e.i(145724);
    let r = () => n.I,
        o = Symbol("unresolved-flag-context");
    e.s(["u", 0, function() {
        for (var e = arguments.length, i = Array(e), u = 0; u < e; u++) i[u] = arguments[u];
        let [a, l] = (0, t.useState)(!1), [c, s] = (0, t.useState)(null), [f, d] = (0, t.useState)(o), p = (0, t.useSyncExternalStore)(n.s, n.g, r), [g, v = {}] = i, y = Object.values(v).pop();
        return ((0, t.useEffect)(() => {
            let e = new AbortController;
            return async function() {
                try {
                    let t;
                    if (2 === i.length) {
                        let [e, n] = i;
                        t = await e(n)
                    } else {
                        let [e] = i;
                        t = await e()
                    }
                    if (e.signal.aborted) return;
                    s(t), d(y), l(!0)
                } catch (e) {}
            }(), () => {
                e.abort()
            }
        }, [g, y, p]), a && Object.is(f, y)) ? {
            ready: a,
            value: c
        } : {
            ready: !1,
            value: null
        }
    }])
}, 500758, e => {
    "use strict";
    var t = e.i(250715);
    e.s(["f", () => t.u])
}, 725924, e => {
    "use strict";
    let t, n;
    var r, o, i = e.i(643766);
    let u = "u" > typeof Intl,
        a = !u || void 0 === Intl.Locale,
        l = !u || void 0 === Intl.RelativeTimeFormat,
        c = !u || void 0 === Intl.PluralRules,
        s = !u || void 0 === Intl.DisplayNames,
        f = "function" != typeof window.ResizeObserver,
        d = (r = a || l || c || s || f, o = function() {
            return Promise.all([(a ? e.A(361318).then(function(e) {
                return e.p
            }) : Promise.resolve()).then(() => Promise.all([l ? e.A(950511).then(function(e) {
                return e.p
            }).then(() => e.A(874521)) : null, c ? e.A(684498).then(function(e) {
                return e.p
            }).then(() => e.A(104943)) : null, s ? e.A(951862).then(() => e.A(890267)) : null])), f ? e.A(956827) : null])
        }, t = !1, n = r ? o().catch(() => {}).then(() => {
            t = !0
        }) : null, function() {
            let [e, r] = (0, i.useState)(!n || t);
            return (0, i.useEffect)(() => {
                n && !e && n.then(() => r(!0))
            }, [e]), e
        });
    e.s(["f", 0, d], 725924)
}, 823062, e => {
    "use strict";
    var t = e.i(643766),
        n = e.i(544761);
    let r = (0, t.createContext)(null),
        o = [],
        i = ["pageload", "click", "impression", "hover", "webvitals", "apivitals", "formvitals", "error", "session"],
        u = new Set(["TTFB", "FCP", "LCP", "FID", "CLS", "INP"]);

    function a() {
        let e = (0, t.useContext)(r);
        if (null === e) throw Error("useUnifiedLoggerProvider must be used within a UnifiedLoggerProvider");
        return e
    }
    let l = () => null;
    e.s(["d", 0, e => {
        var a;
        let {
            children: l,
            unifiedLogger: c,
            pageLoggerConfig: s,
            path: f,
            url: d,
            isReady: p = !0,
            getPageLoadPath: g
        } = e, v = null != (a = null == s ? void 0 : s.tags) ? a : o, y = null == s ? void 0 : s.rosId, x = (0, t.useMemo)(() => ({
            tags: v,
            rosId: y,
            path: f,
            url: d,
            isReady: p
        }), [v, y, f, d, p]), h = (0, t.useRef)(x), m = (0, t.useRef)(x), w = (0, t.useRef)(g);
        (0, t.useLayoutEffect)(() => {
            w.current = g
        }, [g]), (0, t.useLayoutEffect)(() => {
            m.current = x, void 0 === h.current.path && void 0 !== x.path && (h.current = {
                ...h.current,
                path: x.path
            })
        }, [x]), (0, t.useLayoutEffect)(() => {
            let e = e => {
                var t;
                let r;
                if (e instanceof n.W && void 0 !== e.pageContext) return;
                let o = (r = null == (t = e.parameters) ? void 0 : t.metricName, "webvitals" === e.eventType && void 0 !== r && u.has(r)) ? h.current : m.current,
                    i = "pageload" === e.eventType && w.current ? w.current() : o.path;
                void 0 !== i && (e.parameters = {
                    ...e.parameters,
                    path: i
                }), o.tags.forEach(t => e.addTag(t)), void 0 !== o.rosId && e.addTag("owner: ".concat(o.rosId))
            };
            return i.forEach(t => {
                c.events.on(t, e)
            }), () => {
                i.forEach(t => {
                    c.events.off(t, e)
                })
            }
        }, [c]);
        let b = (0, t.useMemo)(() => ({
            unifiedLogger: c,
            pageContext: x
        }), [c, x]);
        return t.default.createElement(r.Provider, {
            value: b
        }, l)
    }, "W", 0, function() {
        return (0, t.useContext)(r)
    }, "G", 0, e => {
        let {
            unifiedLogger: n,
            pageContext: r
        } = a(), {
            path: o,
            url: i,
            isReady: u
        } = r, c = n.pageSettledTracker, s = (0, t.useSyncExternalStore)(c.subscribe, c.getSnapshot, l);
        (0, t.useEffect)(() => {
            if (!s || s.isNavigating || !u || !o || !i || !e || s.url.split(/[?#]/)[0] !== i.split(/[?#]/)[0]) return;
            let t = new URL(o, window.location.origin).pathname,
                r = requestAnimationFrame(() => {
                    r = requestAnimationFrame(() => {
                        n.logPageSettledEvent({
                            navigationId: s.id,
                            page: t,
                            outcome: e
                        })
                    })
                });
            return () => cancelAnimationFrame(r)
        }, [s, u, i, o, e, n])
    }, "X", 0, a])
}]);

//# debugId=5149c5f0-5fbc-755c-44c7-6517ab4f46d2
//# sourceMappingURL=2d_gjnbvg4ean.js.map