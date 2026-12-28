;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "56efed1d-e718-67e0-f5a0-ffa7755c9756")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 351853, (t, e, n) => {
    var i = 0 / 0,
        a = /^\s+|\s+$/g,
        r = /^[-+]0x[0-9a-f]+$/i,
        o = /^0b[01]+$/i,
        s = /^0o[0-7]+$/i,
        l = parseInt,
        c = t.g && t.g.Object === Object && t.g,
        d = "object" == typeof self && self && self.Object === Object && self,
        u = c || d || Function("return this")(),
        f = Object.prototype.toString,
        h = Math.max,
        g = Math.min,
        v = function() {
            return u.Date.now()
        };

    function p(t) {
        var e = typeof t;
        return !!t && ("object" == e || "function" == e)
    }

    function m(t) {
        if ("number" == typeof t) return t;
        if ("symbol" == typeof(e = t) || e && "object" == typeof e && "[object Symbol]" == f.call(e)) return i;
        if (p(t)) {
            var e, n = "function" == typeof t.valueOf ? t.valueOf() : t;
            t = p(n) ? n + "" : n
        }
        if ("string" != typeof t) return 0 === t ? t : +t;
        t = t.replace(a, "");
        var c = o.test(t);
        return c || s.test(t) ? l(t.slice(2), c ? 2 : 8) : r.test(t) ? i : +t
    }
    e.exports = function(t, e, n) {
        var i, a, r, o, s, l, c = 0,
            d = !1,
            u = !1,
            f = !0;
        if ("function" != typeof t) throw TypeError("Expected a function");

        function T(e) {
            var n = i,
                r = a;
            return i = a = void 0, c = e, o = t.apply(r, n)
        }

        function y(t) {
            var n = t - l,
                i = t - c;
            return void 0 === l || n >= e || n < 0 || u && i >= r
        }

        function I() {
            var t, n, i, a = v();
            if (y(a)) return w(a);
            s = setTimeout(I, (t = a - l, n = a - c, i = e - t, u ? g(i, r - n) : i))
        }

        function w(t) {
            return (s = void 0, f && i) ? T(t) : (i = a = void 0, o)
        }

        function b() {
            var t, n = v(),
                r = y(n);
            if (i = arguments, a = this, l = n, r) {
                if (void 0 === s) return c = t = l, s = setTimeout(I, e), d ? T(t) : o;
                if (u) return s = setTimeout(I, e), T(l)
            }
            return void 0 === s && (s = setTimeout(I, e)), o
        }
        return e = m(e) || 0, p(n) && (d = !!n.leading, r = (u = "maxWait" in n) ? h(m(n.maxWait) || 0, e) : r, f = "trailing" in n ? !!n.trailing : f), b.cancel = function() {
            void 0 !== s && clearTimeout(s), c = 0, i = l = a = s = void 0
        }, b.flush = function() {
            return void 0 === s ? o : w(v())
        }, b
    }
}, 250646, t => {
    "use strict";
    var e = t.i(371847);
    t.i(351853);
    var n = "u" > typeof window ? e.useLayoutEffect : e.useEffect,
        i = "u" < typeof window;
    t.s(["useMediaQuery", 0, function(t) {
        let {
            defaultValue: a = !1,
            initializeWithValue: r = !0
        } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, o = t => i ? a : window.matchMedia(t).matches, [s, l] = (0, e.useState)(() => r ? o(t) : a);

        function c() {
            l(o(t))
        }
        return n(() => {
            let e = window.matchMedia(t);
            return c(), e.addListener ? e.addListener(c) : e.addEventListener("change", c), () => {
                e.removeListener ? e.removeListener(c) : e.removeEventListener("change", c)
            }
        }, [t]), s
    }])
}, 548835, t => {
    "use strict";
    t.i(350223);
    var e = t.i(874296),
        n = t.i(245837),
        i = t.i(646424),
        a = t.i(723941),
        r = t.i(587541);
    let o = (t, e) => r.Url.parse(`${t.replace(/\/+$/,"")}${e}`).getOrThrow(),
        s = e.object({
            status: e.string()
        }),
        l = ["Unknown", "BootstrapperInstalling", "AppStarted", "AcquiringGame", "JoiningGame", "InGame", "LeftGame"],
        c = async () => {
            let {
                status: t
            } = (await i.get(o(n.default.matchmakingApi, "/v1/client-status"), s, {
                credentials: "include"
            })).getOrThrow();
            return l.find(e => e === t) ?? "Unknown"
        }, d = async () => {
            (await i.fetch(o(n.default.matchmakingApi, "/v1/client-status"), {
                method: "POST",
                credentials: "include",
                headers: {
                    "content-type": "application/json"
                },
                body: (0, a.serialize)({
                    status: "Unknown"
                }).value
            })).getOrThrow()
        }, u = async () => {
            let t = await i.getUntyped(o(n.default.authApi, "/v1/client-assertion/"), {
                    credentials: "include"
                }),
                e = await i.fetch(o(n.default.authApi, "/v1/authentication-ticket/"), {
                    method: "POST",
                    credentials: "include",
                    headers: {
                        "content-type": "application/json"
                    },
                    body: (0, a.serialize)((t.isOk() ? t.value : null) ?? {}).getOrThrow()
                });
            if (e.isErr()) return;
            let r = e.value.headers.get("rbx-authentication-ticket");
            if (r) return r
        };
    t.s(["getAuthTicket", 0, u, "getClientStatus", 0, c, "resetClientStatus", 0, d])
}, 165188, 364457, 80247, t => {
    "use strict";
    let e = "EdpDownloadRobloxInstaller",
        n = "tokenAction",
        i = "create-token-attempt",
        a = {
            Installer: "installer",
            WebGameJoin: "web_game_join"
        },
        r = "deeplink";
    t.s(["deferredDeeplinkCreateTokenAction", 0, i, "deferredDeeplinkCreateTokenEventName", 0, n, "deferredDeeplinkDownloadInstallerContext", 0, e, "deferredDeeplinkGroupName", 0, r, "downloadSourceType", 0, a], 364457);
    var o = t.i(646424),
        s = t.i(587541),
        l = t.i(245837),
        c = t.i(778579);
    let d = function(t, a, o) {
            try {
                (0, c.sendEventWithTarget)(n, e, {
                    link_url: a,
                    group: r,
                    action: i,
                    status_code: o,
                    token: t ?? ""
                }, c.targetTypes.WWW)
            } catch {}
        },
        u = async function(t) {
            let e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                {
                    authTicket: n,
                    btId: i,
                    downloadSource: a
                } = e,
                c = {
                    linkId: t,
                    group: r
                };
            n && (c.authTicket = n), i && (c.btId = i), a && (c.downloadSource = a);
            try {
                let e = await o.fetch(s.Url.parse(l.default.apiGatewayUrl).getOrThrow().withPath("/deferred-deep-link/token-api/create-token"), {
                        method: "POST",
                        credentials: "include",
                        headers: {
                            "content-type": "application/json"
                        },
                        body: JSON.stringify(c)
                    }).getOrThrow(),
                    n = await e.json(),
                    i = "object" == typeof n && null !== n && "token" in n && ("string" == typeof n.token || null === n.token) ? n.token : null;
                return d(i, t, e.status), i
            } catch {
                return null
            }
        };
    var f = t.i(309937),
        h = t.i(270784),
        g = t.i(548835);
    let v = async () => ({
        authTicket: null != (0, f.authenticatedUser)() ? await (0, g.getAuthTicket)() : void 0,
        btId: (0, h.getBrowserTrackerId)() || void 0
    }), p = async t => {
        let {
            linkId: e,
            downloadSource: n
        } = t;
        if (null == e) return {};
        let {
            authTicket: i,
            btId: a
        } = await v(), r = await u(e, {
            authTicket: i,
            btId: a,
            downloadSource: n
        });
        return r ? {
            token: r
        } : {}
    };
    t.s(["getDownloadLinkParams", 0, p], 80247);
    let m = ["/games/{placeId}/{placeName}", "/share-links?code={linkId}&type=ExperienceInvite"].map(t => new RegExp(t.replace(/\{.*?\}/g, "([^/]+)"))),
        T = async t => {
            let e = (t => {
                let e = (t => {
                    try {
                        let e = new URL(t).searchParams.get("referralUrl");
                        if (!e) return null;
                        let n = new URL(decodeURIComponent(e));
                        return "/share-links" === n.pathname && "ExperienceAffiliate" === n.searchParams.get("type") ? n.href : null
                    } catch {
                        return null
                    }
                })(t);
                if (e) return e;
                let n = new URL(t);
                return n.search = "", n.hash = "", m.some(t => t.test(n.pathname)) ? n.toString() : null
            })(t);
            if (!e) return "";
            let {
                token: n
            } = await p({
                linkId: e,
                downloadSource: a.Installer
            });
            return n ? `?token=${n}` : ""
        };
    t.s(["getInstallerDeeplinkQueryParams", 0, T], 165188)
}, 735697, t => {
    "use strict";
    var e = t.i(245837),
        n = t.i(10224);
    async function i(t) {
        let {
            rankingStrategy: i = "tc_info_boost",
            count: a = 8
        } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, r = Array.isArray(t) ? t : [t];
        if (0 === r.length) return {
            userInsights: []
        };
        let o = {
                url: `${e.default.apiGatewayUrl}/profile-insights-api/v1/multiProfileInsights`,
                retryable: !0,
                withCredentials: !0
            },
            {
                data: s
            } = await n.post(o, {
                userIds: r,
                rankingStrategy: i,
                count: a
            });
        return s
    }
    t.s(["fetchMultiProfileInsights", 0, i])
}, 777734, t => {
    "use strict";
    let e;
    var n = t.i(868275);
    let i = -1,
        a = t => {
            addEventListener("pageshow", e => {
                e.persisted && (i = e.timeStamp, t(e))
            }, !0)
        },
        r = (t, e, n, i) => {
            let a, r;
            return o => {
                let s;
                e.value >= 0 && (o || i) && ((r = e.value - (a ?? 0)) || void 0 === a) && (a = e.value, e.delta = r, s = e.value, e.rating = s > n[1] ? "poor" : s > n[0] ? "needs-improvement" : "good", t(e))
            }
        },
        o = t => {
            requestAnimationFrame(() => requestAnimationFrame(t))
        },
        s = () => {
            let t = performance.getEntriesByType("navigation")[0];
            if (t && t.responseStart > 0 && t.responseStart < performance.now()) return t
        },
        l = () => s()?.activationStart ?? 0,
        c = -1,
        d = new Set,
        u = () => "hidden" !== document.visibilityState || document.prerendering ? 1 / 0 : 0,
        f = t => {
            if ("hidden" === document.visibilityState) {
                if ("visibilitychange" === t.type)
                    for (let t of d) t();
                isFinite(c) || (c = "visibilitychange" === t.type ? t.timeStamp : 0, removeEventListener("prerenderingchange", f, !0))
            }
        },
        h = function() {
            let t = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
            if (t && (c = 1 / 0), c < 0) {
                let t = l();
                c = (document.prerendering ? void 0 : globalThis.performance.getEntriesByType("visibility-state").find(e => "hidden" === e.name && e.startTime >= t)?.startTime) ?? u(), addEventListener("visibilitychange", f, !0), addEventListener("prerenderingchange", f, !0), a(() => {
                    setTimeout(() => {
                        c = u()
                    })
                })
            }
            return {
                get firstHiddenTime() {
                    return c
                },
                onHidden(t) {
                    d.add(t)
                }
            }
        },
        g = function(t) {
            let e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : -1,
                n = arguments.length > 2 ? arguments[2] : void 0,
                a = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : 0,
                r = arguments.length > 4 ? arguments[4] : void 0,
                o = arguments.length > 5 ? arguments[5] : void 0,
                c = arguments.length > 6 ? arguments[6] : void 0,
                d = s(),
                u = d?.navigationId || 0,
                f = "navigate";
            return n ? f = n : i >= 0 ? f = "back-forward-cache" : d && (document.prerendering || l() > 0 ? f = "prerender" : document.wasDiscarded ? f = "restore" : d.type && (f = d.type.replace(/_/g, "-"))), {
                name: t,
                value: e,
                rating: "good",
                delta: 0,
                entries: [],
                id: `v6-${Date.now()}-${Math.floor(0x82f79cd8fff*Math.random())+1e12}`,
                navigationType: f,
                navigationId: a || u,
                navigationInteractionId: r,
                navigationURL: o || d?.name,
                navigationStartTime: c || 0
            }
        },
        v = new WeakMap;

    function p(t, e) {
        let n = v.get(e);
        return n || (n = new WeakMap, v.set(e, n)), n.get(t) || n.set(t, new e), n.get(t)
    }
    class m {
        h(t) {
            if (t.hadRecentInput) return;
            let e = this.o[0],
                n = this.o.at(-1);
            this.i && e && n && t.startTime - n.startTime < 1e3 && t.startTime - e.startTime < 5e3 ? (this.i += t.value, this.o.push(t)) : (this.i = t.value, this.o = [t]), this.t?.(t)
        }
        constructor() {
            (0, n._)(this, "t", void 0), (0, n._)(this, "i", 0), (0, n._)(this, "o", [])
        }
    }
    let T = function(t, e) {
            let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            try {
                let i = t.filter(t => PerformanceObserver.supportedEntryTypes.includes(t));
                if (i.length > 0) {
                    let t = new PerformanceObserver(t => {
                        queueMicrotask(() => {
                            let n = t.getEntries();
                            i.length > 1 && n.sort((t, e) => t.startTime + t.duration - (e.startTime + e.duration)), e(n)
                        })
                    });
                    for (let e of i) t.observe({
                        type: e,
                        buffered: !0,
                        ...n
                    });
                    return t
                }
            } catch {}
        },
        y = t => globalThis.PerformanceObserver?.supportedEntryTypes.includes("soft-navigation") && "function" == typeof globalThis.PerformanceSoftNavigation?.prototype?.getLargestInteractionContentfulPaint && t && t.reportSoftNavs,
        I = (t, e) => {
            if (t.set(e.navigationId, e), t.size > 2) {
                let e = t.keys().next().value;
                void 0 !== e && t.delete(e)
            }
        },
        w = t => {
            let e = !1;
            return () => {
                e || (t(), e = !0)
            }
        };
    class b {
        constructor() {
            (0, n._)(this, "l", void 0)
        }
    }
    let k = t => {
            document.prerendering ? addEventListener("prerenderingchange", t, !0) : t()
        },
        C = [1800, 3e3],
        L = function(t) {
            let e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                n = y(e);
            k(() => {
                let s = p(e, b),
                    c = h(),
                    d, u = g("FCP"),
                    f = T(["paint"], t => {
                        for (let e of t) "first-contentful-paint" === e.name && (f.disconnect(), e.startTime < c.firstHiddenTime && (u.value = Math.max(e.startTime - l(), 0), u.entries.push(e), u.navigationId = e.navigationId || u.navigationId, d(!0)))
                    });
                f && (d = r(t, u, C, e.reportAllChanges), a(n => {
                    d = r(t, u = g("FCP", -1, "back-forward-cache", u.navigationId, u.navigationInteractionId, u.navigationURL, i), C, e.reportAllChanges), o(() => {
                        u.value = performance.now() - n.timeStamp, d(!0)
                    })
                })), n && T(["soft-navigation"], n => {
                    n.forEach(n => {
                        s.l && n.navigationId && I(s.l, n), (d = r(t, u = g("FCP", Math.max((n.presentationTime || n.paintTime || 0) - n.startTime, 0), "soft-navigation", n.navigationId, n.interactionId, n.name, n.startTime), C, e.reportAllChanges))(!0)
                    })
                }, e)
            })
        },
        P = [.1, .25],
        S = 0,
        E = 1 / 0,
        A = 0,
        _ = t => {
            for (let e of t) e.interactionId && (E = Math.min(E, e.interactionId), S = (A = Math.max(A, e.interactionId)) ? (A - E) / 7 + 1 : 0)
        },
        M = () => e ? S : performance.interactionCount ?? 0,
        O = 0;
    class U {
        T() {
            O = M(), this.u.length = 0, this.v.clear()
        }
        M(t) {
            let e = M() - O,
                n = Math.min(this.u.length - 1, Math.floor(e / 50));
            return e && -1 === n && ("soft-navigation" === t || "back-forward-cache" === t) ? {
                _: 8,
                id: -1,
                entries: []
            } : this.u[n]
        }
        h(t) {
            if (this.m?.(t), !t.interactionId && "first-input" !== t.entryType) return;
            let e = this.u.at(-1),
                n = this.v.get(t.interactionId);
            if (n || this.u.length < 10 || t.duration > e._) {
                if (n ? t.duration > n._ ? (n.entries = [t], n._ = t.duration) : t.duration === n._ && t.startTime === n.entries[0].startTime && n.entries.push(t) : (n = {
                        id: t.interactionId,
                        entries: [t],
                        _: t.duration
                    }, this.v.set(n.id, n), this.u.push(n)), this.u.sort((t, e) => e._ - t._), this.u.length > 10)
                    for (let t of this.u.splice(10)) this.v.delete(t.id);
                this.p?.(n)
            }
        }
        constructor() {
            (0, n._)(this, "u", []), (0, n._)(this, "v", new Map), (0, n._)(this, "m", void 0), (0, n._)(this, "p", void 0)
        }
    }
    let x = t => {
            let e = 1e3 * ("requestIdleCallback" in globalThis),
                n = globalThis.requestIdleCallback || setTimeout,
                i = globalThis.cancelIdleCallback || clearTimeout;
            if ("hidden" === document.visibilityState) t();
            else {
                let a = w(t),
                    r = -1,
                    o = () => {
                        i(r), a()
                    };
                addEventListener("visibilitychange", o, {
                    once: !0,
                    capture: !0
                }), r = n(() => {
                    removeEventListener("visibilitychange", o, {
                        capture: !0
                    }), a()
                }, {
                    timeout: e
                })
            }
        },
        j = [200, 500];
    class R {
        h(t) {
            this.m?.(t)
        }
        constructor() {
            (0, n._)(this, "m", void 0), (0, n._)(this, "l", void 0)
        }
    }
    let F = [2500, 4e3],
        D = [800, 1800],
        $ = t => {
            document.prerendering ? k(() => $(t)) : "complete" !== document.readyState ? addEventListener("load", () => $(t), !0) : setTimeout(t)
        };
    t.s(["onCLS", 0, function(t) {
        let e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = h();
        L(w(() => {
            let s, l = g("CLS", 0),
                c = p(e, m),
                d = (n, i, a, o, d) => {
                    l = g("CLS", 0, n, i, a, o, d), c.i = 0, s = r(t, l, P, e.reportAllChanges)
                },
                u = function() {
                    let t = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                    c.i > l.value && (l.value = c.i, l.entries = c.o), s(t)
                },
                f = t => {
                    u(!0), d("soft-navigation", t.navigationId, t.interactionId, t.name, t.startTime)
                },
                h = t => {
                    for (let e of t) "soft-navigation" !== e.entryType ? c.h(e) : f(e);
                    u()
                },
                v = ["layout-shift"];
            y(e) && v.push("soft-navigation");
            let I = T(v, h);
            I && (s = r(t, l, P, e.reportAllChanges), n.onHidden(() => {
                h(I.takeRecords()), s(!0)
            }), a(() => {
                d("back-forward-cache", l.navigationId, l.navigationInteractionId, l.navigationURL, i), o(s)
            }), setTimeout(s))
        }))
    }, "onFCP", 0, L, "onINP", 0, function(t) {
        let n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
        if (!globalThis.PerformanceEventTiming || !("interactionId" in PerformanceEventTiming.prototype)) return;
        let o = h();
        k(() => {
            "interactionCount" in performance || e || (e = T(["event"], _, {
                durationThreshold: 0
            }));
            let s, l = g("INP"),
                c = p(n, U),
                d = (e, i, a, o, d) => {
                    c.T(), s = r(t, l = g("INP", -1, e, i, a, o, d), j, n.reportAllChanges)
                },
                u = () => {
                    let t = c.M(l.navigationType);
                    t && t._ !== l.value && (l.value = t._, l.entries = t.entries, s())
                },
                f = t => {
                    u(), s(!0), d("soft-navigation", t.navigationId, t.interactionId, t.name, t.startTime)
                },
                h = function(t) {
                    let e = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                    x(() => {
                        for (let e of t) "soft-navigation" !== e.entryType ? c.h(e) : f(e);
                        u(), e && s(!0)
                    })
                },
                v = ["event", "first-input"];
            y(n) && v.push("soft-navigation");
            let m = T(v, h, {
                ...n,
                durationThreshold: n.durationThreshold ?? 40
            });
            s = r(t, l, j, n.reportAllChanges), m && (o.onHidden(() => {
                h(m.takeRecords(), !0)
            }), a(() => {
                d("back-forward-cache", l.navigationId, l.navigationInteractionId, l.navigationURL, i)
            }))
        })
    }, "onLCP", 0, function(t) {
        let e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = !1,
            s = y(e);
        k(() => {
            let c, d = h(),
                u = g("LCP"),
                f = p(e, R),
                v = (i, a, o, s, l) => {
                    c = r(t, u = g("LCP", -1, i, a, o, s, l), F, e.reportAllChanges), n = !1, "soft-navigation" === i && (d = h(!0))
                },
                m = t => {
                    f.l && t.navigationId && I(f.l, t), n || c(!0), v("soft-navigation", t.navigationId, t.interactionId, t.name, t.startTime);
                    let e = t.getLargestInteractionContentfulPaint?.();
                    e && y([e])
                },
                y = t => {
                    for (let n of (e.reportAllChanges || s || (t = t.slice(-1)), t)) {
                        if (!n) continue;
                        if ("soft-navigation" === n.entryType) {
                            m(n);
                            continue
                        }
                        let t = 0,
                            e = [],
                            i = n.startTime;
                        if ("largest-contentful-paint" === n.entryType) t = Math.max(n.startTime - l(), 0), f.h(n), e = [n];
                        else if ("interaction-contentful-paint" === n.entryType) {
                            if (!u.navigationId || "interactionId" in n && n.interactionId != u.navigationInteractionId) continue;
                            t = Math.max((i = n.largestContentfulPaint?.renderTime || 0) - n.startTime, 0), n.largestContentfulPaint && (f.h(n.largestContentfulPaint), e = [n.largestContentfulPaint])
                        }
                        i < d.firstHiddenTime && (u.value = t, u.entries = e, c())
                    }
                },
                w = ["largest-contentful-paint"];
            s && w.push("interaction-contentful-paint", "soft-navigation");
            let b = T(w, y);
            if (b) {
                c = r(t, u, F, e.reportAllChanges);
                let l = ["keydown", "click", "visibilitychange"],
                    d = t => {
                        if (t.isTrusted && !n) {
                            let t = u.id;
                            x(() => {
                                if (!n) {
                                    if (!s)
                                        for (let t of (b.disconnect(), l)) removeEventListener(t, d, {
                                            capture: !0
                                        });
                                    t === u.id && (n = !0, c(!0))
                                }
                            })
                        }
                    };
                for (let t of l) addEventListener(t, d, {
                    capture: !0
                });
                a(a => {
                    v("back-forward-cache", u.navigationId, u.navigationInteractionId, u.navigationURL, i), c = r(t, u, F, e.reportAllChanges), o(() => {
                        u.value = performance.now() - a.timeStamp, n = !0, c(!0)
                    })
                })
            }
        })
    }, "onTTFB", 0, function(t) {
        let e = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
            n = y(e),
            o = g("TTFB"),
            c = r(t, o, D, e.reportAllChanges);
        $(() => {
            let d = s();
            if (d) {
                let s = d.responseStart;
                o.value = Math.max(s - l(), 0), o.entries = [d], c(!0), a(() => {
                    (c = r(t, o = g("TTFB", 0, "back-forward-cache", o.navigationId, o.navigationInteractionId, o.navigationURL, i), D, e.reportAllChanges))(!0)
                }), n && T(["soft-navigation"], n => {
                    n.forEach(n => {
                        n.navigationId && ((o = g("TTFB", 0, "soft-navigation", n.navigationId, n.interactionId, n.name, n.startTime)).entries = [n], (c = r(t, o, D, e.reportAllChanges))(!0))
                    })
                }, e)
            }
        })
    }])
}]);

//# debugId=56efed1d-e718-67e0-f5a0-ffa7755c9756
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/08do_.uoa23ev.js.map