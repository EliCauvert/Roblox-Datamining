;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "c9620e72-2735-6f11-a725-a723d70e6720")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 139047, e => {
    "use strict";
    var t = e.i(245837),
        r = e.i(10224);
    let n = async (e, n) => {
        let l = ((e, r) => {
            let {
                apiGatewayUrl: n
            } = t.default, l = "/guac-v2/v1/bundles/<behaviour-name>".replace("<behaviour-name>", e), i = r?.toString() ?? "";
            return `${n}${l}${""===i?"":`?${i}`}`
        })(e, n);
        return (await (0, r.get)({
            url: l,
            withCredentials: !0
        })).data
    };
    e.s(["callBehaviour", 0, n])
}, 946853, e => {
    "use strict";
    let t = (0, e.i(371847).createContext)(null);
    e.s(["CurrentUserContext", 0, t])
}, 27628, e => {
    "use strict";
    var t = e.i(357355);
    e.s(["reportedDevice", 0, () => {
        let e;
        return {
            deviceMemoryGiB: "number" == typeof(e = null == t.navigator ? void 0 : Reflect.get(t.navigator, "deviceMemory")) && e > 0 ? e : null,
            reportedCores: Math.max(t.navigator?.hardwareConcurrency ?? 1, 1)
        }
    }])
}, 998159, e => {
    "use strict";
    var t, r = ((t = {}).Edge = "edge", t.IE = "ie", t.Chrome = "chrome", t.Opera = "opera", t.Safari = "safari", t.Firefox = "firefox", t.Unknown = "", t);
    e.s(["Browser", () => r, "currentBrowser", 0, () => {
        if (navigator?.userAgent !== void 0) {
            let {
                userAgent: e
            } = navigator;
            if (null !== /Edge\/([0-9._]+)/.exec(e) || null !== /EdgA?\/([0-9.]+)/.exec(e)) return "edge";
            if (null !== /(?!Chrom.*OPR)Chrom(?:e|ium)\/([0-9.]+)(:?\s|$)/.exec(e)) return "chrome";
            if (null !== /Firefox\/([0-9.]+)(?:\s|$)/.exec(e)) return "firefox";
            if (null !== /Opera\/([0-9.]+)(?:\s|$)/.exec(e) || null !== /OPR\/([0-9.]+)(:?\s|$)/.exec(e)) return "opera";
            if (null !== /Trident\/7\.0.*rv:([0-9.]+).*\).*Gecko$/.exec(e) || null !== /MSIE\s([0-9.]+);.*Trident\/[4-7].0/.exec(e) || null !== /MSIE\s(7\.0)/.exec(e)) return "ie";
            if (null !== /Version\/([0-9._]+).*Safari/.exec(e)) return "safari"
        }
        return ""
    }])
}, 667903, e => {
    "use strict";
    var t = e.i(357355),
        r = e.i(27628),
        n = e.i(341332),
        l = e.i(998159);
    let i = () => {
        let e = (0, n.getDeviceMeta)();
        return (0, l.currentBrowser)() === l.Browser.Chrome && null !== e && !e.isInApp && (e.isDesktop && ((0, n.isWindows)() || (0, n.isMac)()) || e.isAndroidDevice)
    };
    var a = e.i(883355);
    let s = {
            requiredFeatures: ["wasmSimd", "wasmExceptions", "jspi", "bulkMemory", "atomics", "webWorkers", "webgpu", "can2GBAlloc"],
            minDeviceMemoryGiB: 4,
            minEffectiveCores: 4,
            minSingleThreadScore: 0,
            minWebgpuScore: 0,
            requireWebgpuRenders: !0
        },
        o = (e, t) => null != e && e < t.minDeviceMemoryGiB,
        u = (e, t) => {
            let r, n = (r = e.features, t.requiredFeatures.filter(e => !Object.hasOwn(r, e) || !r[e]).map(e => `feature:${e}`));
            return o(e.memory.deviceMemoryGiB, t) && n.push("minDeviceMemoryGiB"), e.cpu.effectiveCores < t.minEffectiveCores && n.push("minEffectiveCores"), e.cpu.singleThreadScore < t.minSingleThreadScore && n.push("minSingleThreadScore"), e.gpu.webgpuScore < t.minWebgpuScore && n.push("minWebgpuScore"), t.requireWebgpuRenders && !e.gpu.webgpuRenders && n.push("requireWebgpuRenders"), n
        },
        c = {
            enabled: !1,
            requiredSpec: s,
            timeoutMs: 1e4
        },
        d = c,
        m = e => "number" == typeof e && Number.isFinite(e) && e >= 0,
        p = "RBX_WASM_DEVICE_PROBE",
        h = `${p}_`,
        f = e => {
            try {
                let t = JSON.parse(e ?? "null");
                if ("object" != typeof t || null === t) return null;
                let r = Reflect.get(t, "measuredAt"),
                    n = "number" == typeof r ? r : Reflect.get(t, "failedAt");
                return "number" == typeof n && Number.isFinite(n) ? n : null
            } catch {
                return null
            }
        },
        v = "RBX_WASM_DEVICE_PROBE_V1_P4",
        b = ["wasmSimd", "wasmExceptions", "jspi", "bulkMemory", "bigInt", "sharedArrayBuffer", "crossOriginIsolated", "atomics", "webWorkers", "webgpu", "webSocket", "fetch", "audioContext", "audioWorklet", "opfs", "textDecoder", "can2GBAlloc", "can4GBAlloc"],
        g = [
            ["Edge", /\bEdg(?:e|A|iOS)?\/(\d+)/],
            ["Opera", /\bOPR\/(\d+)/],
            ["SamsungBrowser", /\bSamsungBrowser\/(\d+)/],
            ["Firefox", /\b(?:Firefox|FxiOS)\/(\d+)/],
            ["Chrome", /\b(?:Chrome|CriOS)\/(\d+)/],
            ["Safari", /\bVersion\/(\d+)\b.*\bSafari\//]
        ],
        w = () => {
            let e = t.navigator?.userAgent ?? "";
            for (let [t, r] of g) {
                let n = r.exec(e)?.[1];
                if (null != n) return `${t}/${n}`
            }
            return "unknown"
        },
        S = e => "object" == typeof e && null !== e && !Array.isArray(e),
        y = e => "number" == typeof e && Number.isFinite(e),
        k = e => {
            let {
                isolated: t,
                cpu: r,
                gpu: n,
                memory: l
            } = e, i = (e => {
                if (!S(e)) return null;
                let t = {};
                for (let r of b) {
                    let n = e[r];
                    if ("boolean" != typeof n) return null;
                    t[r] = n
                }
                return t
            })(e.features);
            return "boolean" == typeof t && null != i && S(r) && y(r.effectiveCores) && y(r.singleThreadScore) && S(n) && "boolean" == typeof n.webgpuRenders && y(n.webgpuScore) && S(l) && (null === l.deviceMemoryGiB || y(l.deviceMemoryGiB)) && y(l.maxSharedAllocMiB) ? {
                isolated: t,
                features: i,
                cpu: {
                    effectiveCores: r.effectiveCores,
                    singleThreadScore: r.singleThreadScore
                },
                gpu: {
                    webgpuRenders: n.webgpuRenders,
                    webgpuScore: n.webgpuScore
                },
                memory: {
                    deviceMemoryGiB: l.deviceMemoryGiB,
                    maxSharedAllocMiB: l.maxSharedAllocMiB
                }
            } : null
        },
        C = new Set(["minDeviceMemoryGiB", "minEffectiveCores", "minSingleThreadScore", "minWebgpuScore", "requireWebgpuRenders", "softwareRenderer"]),
        E = new Set(b.map(e => `feature:${e}`)),
        P = e => C.has(e) || E.has(e),
        x = e => {
            let t = (0, a.getItem)(v);
            if (!S(t) || t.browser !== w() || !y(t.measuredAt)) return null;
            let {
                measuredAt: r
            } = t, n = Math.min(y(t.expiresAt) ? t.expiresAt : r + 1728e5, r + 6048e5);
            return e >= r && e < n ? k(t) : null
        },
        A = (e, t) => {
            let r = 0 === u(e, d.requiredSpec).length;
            (0, a.setItem)(v, {
                measuredAt: t,
                expiresAt: t + (r ? 6048e5 : 1728e5),
                browser: w(),
                ...e
            })
        },
        j = new Set(["error", "timeout", "crashed"]),
        R = () => {
            let e = (0, a.getItem)(v);
            return S(e) && e.browser === w() && y(e.failedAt) && y(e.failureCount) && !(e.failureCount < 1) && j.has(e.reason) ? {
                browser: e.browser,
                failedAt: e.failedAt,
                failureCount: e.failureCount,
                reason: e.reason,
                ...!0 === e.crashReported && {
                    crashReported: !0
                }
            } : null
        },
        _ = (e, t) => {
            let r = R();
            if (null == r) return null;
            let n = e - r.failedAt,
                l = r.failureCount >= 2 ? 6048e5 : 36e5;
            return n >= 0 && n < l && !("crashed" === r.reason && n < t) ? r : null
        },
        I = (e, t, r) => (0, a.setItem)(v, {
            browser: w(),
            failedAt: r,
            failureCount: t,
            reason: e
        }).isOk(),
        T = e => {
            null == e ? (0, a.removeItem)(v) : (0, a.setItem)(v, e)
        };
    var B = e.i(139047);
    let M = "RBX_WASM_WEB_PLAY_NOT_OFFERED",
        D = "RBX_WASM_WEB_PLAY_REGION_UNKNOWN",
        O = (e, r, n) => {
            try {
                let l = Number(t.window?.sessionStorage.getItem(e)),
                    i = n - l;
                return Number.isFinite(l) && l > 0 && i >= 0 && i < r
            } catch {
                return !1
            }
        },
        F = () => e.A(301475).then(e => e.deviceProbeTelemetry),
        q = () => !0,
        N = q,
        L = null,
        W = [],
        U = "unloaded",
        G = (e, t) => {
            let [r, n] = t;
            try {
                e[r](n)
            } catch {}
        },
        z = (e, t) => {
            try {
                let r = [e, t];
                if (null != L) return void G(L, r);
                if ("failed" === U) return;
                W.push(r), "unloaded" === U && (U = "loading", Promise.resolve().then(F).then(e => {
                    L = e;
                    let t = W;
                    for (let r of (W = [], t)) G(e, r)
                }, () => {
                    U = "failed", W = []
                }))
            } catch {}
        },
        $ = () => {
            try {
                return N()
            } catch {
                return !1
            }
        },
        V = "RBX_DEVICE_PROBE_STARTS",
        X = () => {
            let e = (0, a.getItem)(V);
            if ("object" != typeof e || null === e || Reflect.get(e, "browser") !== w()) return null;
            let t = Reflect.get(e, "startedAt");
            return {
                startedAt: Array.isArray(t) ? t : [],
                skipReported: !0 === Reflect.get(e, "skipReported")
            }
        },
        H = (e, t) => (e?.startedAt ?? []).filter(e => "number" == typeof e && t - e >= 0 && t - e < 864e5),
        Y = null,
        K = (e, t) => {
            let r = _(e, t);
            return null != r && z("probeSkipped", {
                reason: r.reason,
                browser: r.browser
            }), null != r
        },
        J = async e => {
            let r = t.navigator?.locks;
            return null == r ? e(d.timeoutMs) : await r.request("rbx-device-probe", () => e(0))
        }, Q = async () => {
            let e = await (() => {
                var e;
                let r = t.window;
                if (null == r) return Promise.resolve("unknown");
                let n = O(M, 864e5, e = Date.now()) ? "notOffered" : O(D, 9e5, e) ? "unknown" : null;
                return null != n ? Promise.resolve(n) : (r.rbxDeviceProbeRegionAnswer ??= new Promise(e => {
                    let r, n = !1,
                        l = l => {
                            n || (n = !0, clearTimeout(r), "offered" !== l && ((e, r) => {
                                try {
                                    t.window?.sessionStorage.setItem(e, String(r))
                                } catch {}
                            })("notOffered" === l ? M : D, Date.now()), e(l))
                        };
                    r = setTimeout(() => {
                        l("unknown")
                    }, 5e3), (0, B.callBehaviour)("wasm").then(e => {
                        l((e => {
                            switch (e?.wasmClientAvailable) {
                                case !0:
                                    return "offered";
                                case !1:
                                    return "notOffered";
                                default:
                                    return "unknown"
                            }
                        })(e))
                    }, () => {
                        l("unknown")
                    })
                }), r.rbxDeviceProbeRegionAnswer)
            })();
            return "offered" !== e ? ("notOffered" === e && (0, a.removeItem)(v), null) : (await new Promise(e => {
                let r = t.document;
                if (r?.visibilityState !== "hidden") return void e();
                let n = () => {
                    "hidden" !== r.visibilityState && (r.removeEventListener("visibilitychange", n), e())
                };
                r.addEventListener("visibilitychange", n)
            }), J(async e => {
                var n;
                let l, i, s = x(Date.now());
                if (null != s) return s;
                if (K(Date.now(), e) || !d.enabled || t.document?.visibilityState === "hidden") return null;
                let c = (0, r.reportedDevice)(),
                    m = (n = d.requiredSpec, l = [], o(c.deviceMemoryGiB, n) && l.push("minDeviceMemoryGiB"), c.reportedCores < n.minEffectiveCores && l.push("minEffectiveCores"), l);
                if (m.length > 0) {
                    let e = (e => {
                        let {
                            deviceMemoryGiB: t
                        } = e;
                        return {
                            isolated: !1,
                            features: Object.fromEntries(b.map(e => [e, !1])),
                            cpu: {
                                effectiveCores: 0,
                                singleThreadScore: 0
                            },
                            gpu: {
                                webgpuRenders: !1,
                                webgpuScore: 0
                            },
                            memory: {
                                deviceMemoryGiB: t,
                                maxSharedAllocMiB: 0
                            }
                        }
                    })(c);
                    return A(e, Date.now()), z("probeCompleted", {
                        durationMs: 0,
                        browser: w(),
                        isolated: null,
                        failedRules: m
                    }), e
                }
                if ((e => {
                        let {
                            reached: t,
                            firstSkip: r
                        } = (e => {
                            let t = X(),
                                r = H(t, e);
                            if (r.length < 2) return {
                                reached: !1,
                                firstSkip: !1
                            };
                            let n = t?.skipReported !== !0;
                            return n && (0, a.setItem)(V, {
                                browser: w(),
                                startedAt: r,
                                skipReported: !0
                            }), {
                                reached: !0,
                                firstSkip: n
                            }
                        })(e);
                        return r && z("probeSkipped", {
                            reason: "attemptCap",
                            browser: w()
                        }), t
                    })(Date.now())) return null;
                let p = R(),
                    h = (p?.failureCount ?? 0) + 1,
                    f = Date.now();
                if (!(0, a.setItem)(V, {
                        browser: w(),
                        startedAt: [...H(X(), f), f].slice(-2)
                    }).isOk() || !I("crashed", h, f)) return null;
                let v = w();
                z("probeStarted", {
                    browser: v
                }), p?.reason === "crashed" && !0 !== p.crashReported && f - p.failedAt >= e && (z("probeFailed", {
                    reason: "crashed",
                    durationMs: null,
                    browser: v,
                    isolated: null
                }), p = {
                    ...p,
                    crashReported: !0
                });
                let g = await (i = d.timeoutMs, new Promise(e => {
                        let r = t.window,
                            n = t.document;
                        if (null == r || null == n) return void e({
                            ok: !1,
                            reason: "error"
                        });
                        let l = n.createElement("iframe"),
                            a = [],
                            s = t => {
                                for (let e of a) e();
                                l.remove(), e(t)
                            };
                        l.src = `/device-probe?v=${encodeURIComponent("1.6.1")}`, l.title = "Device probe", l.tabIndex = -1, l.setAttribute("aria-hidden", "true"), l.style.cssText = "position:fixed;top:0;left:0;width:1px;height:1px;border:0;opacity:0;pointer-events:none";
                        let o = "u" < typeof performance ? 0 : performance.now(),
                            u = () => {
                                let e;
                                e = l.src, "u" > typeof performance && "function" == typeof performance.getEntriesByName && performance.getEntriesByName(e).some(e => e.startTime >= o && "responseStatus" in e && "number" == typeof e.responseStatus && e.responseStatus >= 400) && s({
                                    ok: !1,
                                    reason: "error"
                                })
                            },
                            c = e => {
                                let t = e.data;
                                if (e.origin === r.location.origin && null != e.source && e.source === l.contentWindow && "object" == typeof t && null !== t && "rbx-device-probe:result" === t.type) {
                                    if (4 !== t.version) return void s({
                                        ok: !1,
                                        reason: "version"
                                    });
                                    s(!0 === t.ok ? {
                                        ok: !0,
                                        scores: t.scores
                                    } : {
                                        ok: !1,
                                        reason: "error"
                                    })
                                }
                            },
                            d = () => {
                                "hidden" === n.visibilityState && s({
                                    ok: !1,
                                    reason: "hidden"
                                })
                            };
                        l.addEventListener("load", u), n.body.append(l), r.addEventListener("message", c), n.addEventListener("visibilitychange", d);
                        let m = setTimeout(() => {
                            s({
                                ok: !1,
                                reason: "timeout"
                            })
                        }, i);
                        a.push(() => {
                            clearTimeout(m), l.removeEventListener("load", u), r.removeEventListener("message", c), n.removeEventListener("visibilitychange", d)
                        })
                    })).catch(() => ({
                        ok: !1,
                        reason: "error"
                    })),
                    y = Date.now() - f,
                    C = g.ok ? (e => {
                        var t;
                        if (!S(e) || !S(e.features) || !S(e.cpu)) return null;
                        let r = null == (t = e.earlyStop) ? null : S(t) && Array.isArray(t.failedRules) && 0 !== t.failedRules.length && t.failedRules.every(P) ? t.failedRules : void 0;
                        if (void 0 === r) return null;
                        let {
                            measuredWhileVisible: n
                        } = e.cpu, l = S(e.gpu) && S(e.gpu.webgpu) ? e.gpu.webgpu : {}, i = k({
                            isolated: e.features.crossOriginIsolated,
                            features: e.features,
                            cpu: e.cpu,
                            gpu: {
                                webgpuRenders: l.renders,
                                webgpuScore: l.score
                            },
                            memory: e.memory
                        });
                        return null == i || "boolean" != typeof n || null == r && i.cpu.effectiveCores < 1 ? null : {
                            measurement: i,
                            measuredWhileVisible: n,
                            earlyStop: r
                        }
                    })(g.scores) : null;
                if (null == C) {
                    let e = g.ok ? "error" : g.reason;
                    return "hidden" === e || "version" === e ? T(p) : I(e, h, Date.now()), z("probeFailed", {
                        reason: e,
                        durationMs: y,
                        browser: v,
                        isolated: null
                    }), null
                }
                let {
                    measurement: E,
                    measuredWhileVisible: j,
                    earlyStop: _
                } = C, {
                    isolated: B
                } = E, M = () => {
                    null == _ && z("probeScores", {
                        browser: v,
                        isolated: B,
                        singleThreadScore: j ? E.cpu.singleThreadScore : null,
                        webgpuScore: E.gpu.webgpuRenders ? E.gpu.webgpuScore : null
                    })
                };
                return j ? (A(E, Date.now()), z("probeCompleted", {
                    durationMs: y,
                    browser: v,
                    isolated: B,
                    failedRules: _ ?? u(E, d.requiredSpec)
                }), M(), E) : (T(p), z("probeFailed", {
                    reason: "throttled",
                    durationMs: y,
                    browser: v,
                    isolated: B
                }), M(), null)
            }))
        }, Z = async () => {
            try {
                return await Q()
            } catch {
                return z("probeFailed", {
                    reason: "error",
                    durationMs: null,
                    browser: w(),
                    isolated: null
                }), null
            }
        }, ee = async () => {
            try {
                if (!$()) return !1;
                let e = x(Date.now());
                if (null == e && (K(Date.now(), d.timeoutMs) || !d.enabled || (Y ??= Z().finally(() => {
                        Y = null
                    }), e = await Y, !$()))) return !1;
                return null != e && 0 === u(e, d.requiredSpec).length
            } catch {
                return !1
            }
        }, et = () => {
            try {
                if (!$()) return !1;
                let e = Date.now(),
                    t = x(e);
                if (null == t) return null == _(e, d.timeoutMs) && null;
                return 0 === u(t, d.requiredSpec).length
            } catch {
                return null
            }
        };
    e.s(["cachedMeetsRequiredSpec", 0, et, "runDeviceProbeInBackground", 0, () => {
        let e, r, n = t.window;
        if (null == n || !0 === n.rbxDeviceProbeBackgroundRun || (n.rbxDeviceProbeBackgroundRun = !0, n.top !== n)) return;
        N = i ?? q;
        var l, o, u, v, b = Date.now();
        try {
            let e = t.window?.localStorage;
            null != e && (e => {
                for (let t of (e => {
                        let t = [];
                        for (let r = 0; r < e.length; r += 1) {
                            let n = e.key(r);
                            (n === p || n?.startsWith(h) === !0) && t.push(n)
                        }
                        return t
                    })(e)) {
                    let r = t === p ? null : f(e.getItem(t)),
                        n = null == r ? NaN : b - r;
                    n >= -6e4 && n < 6048e5 || e.removeItem(t)
                }
            })(e)
        } catch {}
        if (l = Date.now(), (0, a.hasItem)(V) && 0 === H(X(), l).length && (0, a.removeItem)(V), o = Date.now(), e = R(), e?.reason === "crashed" && e.failureCount >= 2 && !0 !== e.crashReported && o - e.failedAt >= d.timeoutMs && (z("probeFailed", {
                reason: "crashed",
                durationMs: null,
                browser: e.browser,
                isolated: null
            }), T({
                ...e,
                crashReported: !0
            })), null !== et()) return;
        d = {
            enabled: !0 === (u = {
                enabled: !0
            }).enabled,
            requiredSpec: null == u.requiredSpec ? s : {
                requiredFeatures: Array.isArray((v = u.requiredSpec).requiredFeatures) && v.requiredFeatures.every(e => "string" == typeof e) ? v.requiredFeatures : s.requiredFeatures,
                minDeviceMemoryGiB: m(v.minDeviceMemoryGiB) ? v.minDeviceMemoryGiB : s.minDeviceMemoryGiB,
                minEffectiveCores: m(v.minEffectiveCores) ? v.minEffectiveCores : s.minEffectiveCores,
                minSingleThreadScore: m(v.minSingleThreadScore) ? v.minSingleThreadScore : s.minSingleThreadScore,
                minWebgpuScore: m(v.minWebgpuScore) ? v.minWebgpuScore : s.minWebgpuScore,
                requireWebgpuRenders: "boolean" == typeof v.requireWebgpuRenders ? v.requireWebgpuRenders : s.requireWebgpuRenders
            },
            timeoutMs: m(r = u.timeoutMs) && r > 0 ? u.timeoutMs : c.timeoutMs
        };
        let g = () => {
            ee()
        };
        t.document?.readyState === "complete" ? g() : n.addEventListener("load", g, {
            once: !0
        })
    }], 667903)
}, 5673, 394752, e => {
    "use strict";
    let t = e.i(245837).default.domain.includes("sitetest") ? "//client.px-cloud.net/PXDU9eCzTY/main.min.js" : "//client.px-cloud.net/PXbf8PROpW/main.min.js",
        r = "captcha-v2-sensor",
        n = "px-captcha",
        l = "captcha-v2-block-script",
        i = "_px3";
    e.s(["BLOCK_SCRIPT_ID", 0, l, "CHALLENGE_ID_STORAGE_KEY", 0, "CaptchaV2ChallengeId", "DEFAULT_ACTION_TYPE", 0, "ACTION_TYPE_INVALID", "EVENT_CONSTANTS", 0, {
        eventName: "accountSecurityChallengeCaptchaV2Event",
        context: {
            challengeInitialized: "challengeInitialized",
            sensorFinished: "sensorFinished",
            challengeDisplayed: "challengeDisplayed",
            challengeCompleted: "challengeCompleted",
            challengeInvalidated: "challengeInvalidated",
            challengeAbandoned: "challengeAbandoned",
            abrLoaded: "abrLoaded",
            abrFailed: "abrFailed",
            abrSucceeded: "abrSucceeded",
            abrAccepted: "abrAccepted",
            abrRejected: "abrRejected"
        }
    }, "FEATURE_NAME", 0, "CaptchaV2", "METRICS_CONSTANTS", 0, {
        event: {
            challengeInitialized: "ChallengeInitialized",
            sensorFinished: "SensorFinished",
            challengeDisplayed: "ChallengeDisplayed",
            challengeCompleted: "ChallengeCompleted",
            challengeInvalidated: "ChallengeInvalidated",
            challengeAbandoned: "ChallengeAbandoned",
            abrLoaded: "AbrLoaded",
            abrFailed: "AbrFailed",
            abrSucceeded: "AbrSucceeded",
            abrAccepted: "AbrAccepted",
            abrRejected: "AbrRejected"
        },
        sequence: {
            challengeSolveTime: "ChallengeSolveTime",
            sensorFinishTime: "SensorFinishTime"
        }
    }, "PX_CAPTCHA_CONTAINER_ID", 0, n, "SENSOR_COOKIE_NAME", 0, i, "SENSOR_LOAD_DELAY", 0, 2e3, "SENSOR_POLL_INTERVAL", 0, 50, "SENSOR_SCRIPT_ID", 0, r, "SENSOR_SCRIPT_URL", 0, t, "TRANSLATION_NAMESPACES", 0, ["Feature.CaptchaV2Challenge"]], 394752);
    let a = {
            width: "100%",
            height: 40,
            backgroundColor: "#233679",
            fillColor: "#335FFF",
            borderColor: "#233679",
            borderWidth: 0,
            innerMargin: 0,
            textColor: "#FFFFFF",
            borderRadius: 8,
            css: ["https://cdn.foundation.roblox.com/current/human-captcha/challenge.css"],
            textFont: "Builder Sans, Helvetica Neue, Helvetica, Arial, Lucida Grande, sans-serif",
            texSize: 14,
            fontWeight: 600,
            textTransform: "none",
            animation: !1
        },
        s = e => {
            if (null !== document.getElementById(r)) return void e?.();
            let n = document.createElement("script");
            n.id = r, n.type = "text/javascript", n.src = t, n.async = !0;
            let l = document.querySelector("script[nonce]")?.nonce;
            l && (n.nonce = l), e && (n.onload = e), document.head.appendChild(n)
        },
        o = () => document.cookie.split("; ").some(e => e.startsWith(`${i}=`));
    e.s(["clearCaptchaSuccessCallback", 0, () => {
        delete window._pxOnCaptchaSuccess
    }, "preloadSensor", 0, () => {
        let e = () => s();
        "function" == typeof window.requestIdleCallback ? window.requestIdleCallback(e) : window.setTimeout(e, 0)
    }, "setCaptchaSuccessCallback", 0, e => {
        window._pxOnCaptchaSuccess = e
    }, "startCustomChallenge", 0, (e, t) => {
        let {
            buttonLabel: r,
            onCaptchaEvent: i
        } = t, s = window;
        s._pxAppId = e.appId, s._pxJsClientSrc = e.jsClientSrc, s._pxFirstPartyEnabled = e.firstPartyEnabled, s._pxVid = e.vid, s._pxUuid = e.uuid, s._pxHostUrl = e.hostUrl, void 0 !== e.blockedUrl && (s._pxBlockedUrl = e.blockedUrl);
        let o = `_${e.appId}`;
        window[o] = {
            challenge: {
                view: {
                    ...a
                },
                translation: {
                    default: {
                        btn: r
                    }
                },
                context: {
                    failed: {
                        color: "transparent",
                        fontSize: "0px"
                    }
                }
            }
        };
        let u = `${e.appId}_asyncInit`;
        window[u] = e => {
            i && e.Events.on("captcha", i)
        }, document.getElementById(l)?.remove();
        let c = document.createElement("script");
        return c.id = l, c.type = "text/javascript", c.src = e.blockScript, c.async = !0, document.head.appendChild(c), () => {
            c.remove(), document.getElementById(n)?.replaceChildren(), delete s._pxAppId, delete s._pxJsClientSrc, delete s._pxFirstPartyEnabled, delete s._pxVid, delete s._pxUuid, delete s._pxHostUrl, delete s._pxBlockedUrl, Reflect.deleteProperty(window, o), Reflect.deleteProperty(window, u)
        }
    }, "waitForSensorReady", 0, e => {
        let t = 0,
            r = 0,
            n = !1,
            l = () => {
                window.clearInterval(t), window.clearTimeout(r)
            },
            i = t => {
                n || (n = !0, l(), e(t))
            };
        return r = window.setTimeout(i, 2e3, !1), s(() => {
            if (!n) {
                if (o()) return void i(!0);
                t = window.setInterval(() => {
                    o() && i(!0)
                }, 50)
            }
        }), l
    }], 5673)
}, 905815, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        n = e.i(946853);
    e.s(["default", 0, function(e) {
        let {
            user: l,
            children: i
        } = e, a = (0, r.useMemo)(() => ({
            user: l
        }), [l]);
        return (0, t.jsx)(n.CurrentUserContext.Provider, {
            value: a,
            children: i
        })
    }])
}, 178595, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(217827);
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => (0, r.startRealtime)(), []), null
    }])
}, 206181, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(645020),
        n = e.i(347330);
    e.i(350223);
    var l = e.i(874296),
        i = e.i(245837),
        a = e.i(357355),
        s = e.i(646424),
        o = e.i(587541);
    let u = ["click", "dblclick", "focus", "hover", "keypress", "mousedown", "mouseenter", "mouseover", "scroll", "touchmove", "touchstart"],
        c = ["blur"],
        d = l.object({
            isEnabled: l.optional(l.boolean()),
            rolloutPercentage: l.optional(l.number()),
            intervalTimeMs: l.optional(l.number())
        }),
        m = async e => {
            var t;
            let r, n = await s.get((t = void 0, r = o.Url.parse(i.default.apiGatewayUrl).getOrThrow().withPath(`/guac-v2/v1/bundles/${encodeURIComponent("user-heartbeats")}`), t ? r.withSearchParams(t) : r), d, {
                credentials: "include"
            });
            if (n.isErr()) return "configFailed";
            let l = n.value;
            return !0 !== l.isEnabled || e % 100 >= (l.rolloutPercentage ?? 0) ? "gatedOff" : l.intervalTimeMs ?? 3e4
        }, p = async () => (await s.postUntyped(o.Url.parse(i.default.apiGatewayUrl).getOrThrow().withPath("/user-heartbeats-api/pulse"), {
            clientSideTimestampEpochMs: Date.now(),
            sessionInfo: {
                sessionId: /sessionid=([a-f0-9-]{36})/.exec(a.document?.cookie ?? "")?.[1] ?? "unknown"
            },
            locationInfo: {
                websiteLocationInfo: {
                    url: a.window?.location.href ?? ""
                }
            }
        }, {
            credentials: "include"
        })).isOk();
    var h = e.i(981498);
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            var e;
            let t, l, i, s, o, d, f, v, b = (0, n.getCurrentUser)()?.id,
                g = null == b ? null : (0, r.parseInt)(b);
            return null == g ? void 0 : (e = e => {
                (0, h.trackAppShellCounter)("PresenceHeartbeat", {
                    outcome: e
                })
            }, l = !1, i = !1, s = !1, o = 3e4, d = () => {
                i = !0, s = !1, p().then(t => {
                    e?.(t ? "sent" : "failed")
                }), t = setTimeout(() => {
                    s ? d() : i = !1
                }, o)
            }, f = () => {
                i ? s = !0 : d()
            }, v = () => {
                s = !1
            }, m(g).then(t => {
                if (!l) {
                    if ("string" == typeof t) return void e?.(t);
                    o = t, e?.("started"), u.forEach(e => {
                        a.window?.addEventListener(e, f, {
                            passive: !0
                        })
                    }), c.forEach(e => {
                        a.window?.addEventListener(e, v)
                    }), d()
                }
            }), () => {
                l = !0, clearTimeout(t), u.forEach(e => {
                    a.window?.removeEventListener(e, f)
                }), c.forEach(e => {
                    a.window?.removeEventListener(e, v)
                })
            })
        }, []), null
    }], 206181)
}, 383924, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(347330),
        n = e.i(981498);
    let l = !1;
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            l || (l = !0, (0, n.trackAppShellCounter)("ShellStart", {
                auth_state: null == (0, r.getCurrentUser)() ? "unauthenticated" : "authenticated"
            }))
        }, []), null
    }])
}, 724385, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        n = e.i(652447),
        l = e.i(432464),
        i = e.i(382412),
        a = e.i(645180);
    e.s(["default", 0, function() {
        return (0, r.useSyncExternalStore)(a.subscribe, a.getSnapshot, a.getServerSnapshot).map(e => {
            let {
                key: a,
                container: s,
                app: o
            } = e;
            return (0, n.createPortal)((0, t.jsx)(l.ErrorBoundary, {
                children: (0, t.jsx)(r.Suspense, {
                    fallback: null,
                    children: (0, t.jsx)(i.AwaitFullMessages, {
                        children: o
                    })
                })
            }), s, String(a))
        })
    }])
}, 834591, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(357355),
        n = e.i(5673);
    let l = () => {
        if (null == r.document || null == r.window) return;
        if ("complete" === r.document.readyState) return void(0, n.preloadSensor)();
        let e = () => {
            (0, n.preloadSensor)()
        };
        return r.window.addEventListener("load", e, {
            once: !0
        }), () => {
            r.window?.removeEventListener("load", e)
        }
    };
    e.s(["default", 0, function() {
        return (0, t.useEffect)(l, []), null
    }], 834591)
}, 910219, e => {
    "use strict";
    var t = e.i(371847),
        r = e.i(667903);
    e.s(["default", 0, function() {
        return (0, t.useEffect)(() => {
            (0, r.runDeviceProbeInBackground)()
        }, []), null
    }])
}, 925195, e => {
    "use strict";
    var t = e.i(809804),
        r = e.i(371847),
        n = e.i(652447),
        l = e.i(865581),
        i = e.i(432464),
        a = e.i(55336);
    let s = (0, l.default)(() => e.A(80066), {
        loadableGenerated: {
            modules: [391651]
        },
        ssr: !1,
        loading: () => null
    });
    e.s(["default", 0, function() {
        return (0, r.useSyncExternalStore)(a.subscribe, a.getSnapshot, a.getServerSnapshot) ? (0, n.createPortal)((0, t.jsx)(i.ErrorBoundary, {
            children: (0, t.jsx)(s, {})
        }), document.body) : null
    }])
}, 162486, e => {
    e.v(t => Promise.all(["static/chunks/16ley1heb0uf~.js"].map(t => e.l(t))).then(() => t(763277)))
}, 860834, e => {
    e.v(t => Promise.all(["static/chunks/04zqpxh28avf3.js", "static/chunks/12obr-5qu0.un.js"].map(t => e.l(t))).then(() => t(60484)))
}, 437111, e => {
    e.v(t => Promise.all(["static/chunks/0_-pdqno.mg5d.js"].map(t => e.l(t))).then(() => t(414324)))
}, 440597, e => {
    e.v(t => Promise.all(["static/chunks/0-~929ll-.372.js"].map(t => e.l(t))).then(() => t(222701)))
}, 431137, e => {
    e.v(t => Promise.all(["static/chunks/0y-hxl6ka_pnf.js"].map(t => e.l(t))).then(() => t(574698)))
}, 762739, e => {
    e.v(t => Promise.all(["static/chunks/0mlq-db7kpu3j.js"].map(t => e.l(t))).then(() => t(429726)))
}, 231962, e => {
    e.v(t => Promise.all(["static/chunks/0arp9a3mu7td5.js"].map(t => e.l(t))).then(() => t(476879)))
}, 763709, e => {
    e.v(t => Promise.all(["static/chunks/0-pp82xpbskg~.js"].map(t => e.l(t))).then(() => t(955714)))
}, 17720, e => {
    e.v(t => Promise.all(["static/chunks/063zpzn-.rrmz.js"].map(t => e.l(t))).then(() => t(546006)))
}, 123503, e => {
    e.v(t => Promise.all(["static/chunks/0wur5rttwyr-j.js"].map(t => e.l(t))).then(() => t(858522)))
}, 824356, e => {
    e.v(t => Promise.all(["static/chunks/0a9nhi6uglcc_.js"].map(t => e.l(t))).then(() => t(307443)))
}, 714620, e => {
    e.v(t => Promise.all(["static/chunks/0mvkvo~d.yy4u.js"].map(t => e.l(t))).then(() => t(756861)))
}, 135928, e => {
    e.v(t => Promise.all(["static/chunks/0p26ugyp1u_wp.js"].map(t => e.l(t))).then(() => t(658020)))
}, 15395, e => {
    e.v(t => Promise.all(["static/chunks/10i~a4.gk7vc7.js"].map(t => e.l(t))).then(() => t(488844)))
}, 359545, e => {
    e.v(t => Promise.all(["static/chunks/0k6ssx~x7jxwf.js"].map(t => e.l(t))).then(() => t(306370)))
}, 828391, e => {
    e.v(t => Promise.all(["static/chunks/01~40z3yq4yeb.js"].map(t => e.l(t))).then(() => t(973717)))
}, 969364, e => {
    e.v(t => Promise.all(["static/chunks/0i2ec230o5kta.js"].map(t => e.l(t))).then(() => t(10095)))
}, 232486, e => {
    e.v(t => Promise.all(["static/chunks/0zzb8so8p15jn.js"].map(t => e.l(t))).then(() => t(696585)))
}, 699539, e => {
    e.v(t => Promise.all(["static/chunks/0nh~5j8ukfnc5.js"].map(t => e.l(t))).then(() => t(460430)))
}, 377028, e => {
    e.v(t => Promise.all(["static/chunks/0d8r5qy4rb~oo.js"].map(t => e.l(t))).then(() => t(538941)))
}, 223928, e => {
    e.v(t => Promise.all(["static/chunks/11hon6mc_2gyd.js"].map(t => e.l(t))).then(() => t(277671)))
}, 846086, e => {
    e.v(t => Promise.all(["static/chunks/121.nkzqbqeaz.js"].map(t => e.l(t))).then(() => t(628123)))
}, 996905, e => {
    e.v(t => Promise.all(["static/chunks/0d~n5mtg7p_te.js"].map(t => e.l(t))).then(() => t(454283)))
}, 653904, e => {
    e.v(t => Promise.all(["static/chunks/1801quduyis74.js"].map(t => e.l(t))).then(() => t(326997)))
}, 804438, e => {
    e.v(t => Promise.all(["static/chunks/0vu7bwzni~j4b.js"].map(t => e.l(t))).then(() => t(352286)))
}, 29494, e => {
    e.v(t => Promise.all(["static/chunks/09va5mvq~vm4h.js"].map(t => e.l(t))).then(() => t(61988)))
}, 349148, e => {
    e.v(t => Promise.all(["static/chunks/126l64d.au43g.js"].map(t => e.l(t))).then(() => t(101854)))
}, 9378, e => {
    e.v(t => Promise.all(["static/chunks/11cgtn8l.e3-k.js"].map(t => e.l(t))).then(() => t(27186)))
}, 286542, e => {
    e.v(t => Promise.all(["static/chunks/0ox9exrhpob8r.js"].map(t => e.l(t))).then(() => t(492581)))
}, 712162, e => {
    e.v(t => Promise.all(["static/chunks/0dmgo5vttaipc.js"].map(t => e.l(t))).then(() => t(575407)))
}, 441415, e => {
    e.v(t => Promise.all(["static/chunks/0h_w9w4hu41j2.js"].map(t => e.l(t))).then(() => t(535660)))
}, 710354, e => {
    e.v(t => Promise.all(["static/chunks/0l7y8tp7q06ou.js"].map(t => e.l(t))).then(() => t(451632)))
}, 587289, e => {
    e.v(t => Promise.all(["static/chunks/0hlfmxk.-crvh.js"].map(t => e.l(t))).then(() => t(166249)))
}, 194937, e => {
    e.v(t => Promise.all(["static/chunks/05hww.m~vcnv8.js"].map(t => e.l(t))).then(() => t(558948)))
}, 719185, e => {
    e.v(t => Promise.all(["static/chunks/0amimoiz1aioh.js"].map(t => e.l(t))).then(() => t(843298)))
}, 701605, e => {
    e.v(t => Promise.all(["static/chunks/06qmcoz3_oun1.js"].map(t => e.l(t))).then(() => t(119945)))
}, 270215, e => {
    e.v(t => Promise.all(["static/chunks/0n11.~ne6wf4~.js"].map(t => e.l(t))).then(() => t(60882)))
}, 75721, e => {
    e.v(t => Promise.all(["static/chunks/0d1qf~o~6x_go.js"].map(t => e.l(t))).then(() => t(409454)))
}, 949112, e => {
    e.v(t => Promise.all(["static/chunks/0-_n03tcrkyoc.js"].map(t => e.l(t))).then(() => t(418116)))
}, 946679, e => {
    e.v(t => Promise.all(["static/chunks/10drrvetrkg41.js"].map(t => e.l(t))).then(() => t(331111)))
}, 604565, e => {
    e.v(t => Promise.all(["static/chunks/0rw79n_6vsbzh.js"].map(t => e.l(t))).then(() => t(437915)))
}, 483226, e => {
    e.v(t => Promise.all(["static/chunks/0-fm08z-flwz-.js"].map(t => e.l(t))).then(() => t(840831)))
}, 579235, e => {
    e.v(t => Promise.all(["static/chunks/0tnypvjuaokwf.js"].map(t => e.l(t))).then(() => t(47213)))
}, 600833, e => {
    e.v(t => Promise.all(["static/chunks/13tw6kbphw_az.js"].map(t => e.l(t))).then(() => t(425812)))
}, 510635, e => {
    e.v(t => Promise.all(["static/chunks/1707-km-8g~3l.js"].map(t => e.l(t))).then(() => t(971798)))
}, 366441, e => {
    e.v(t => Promise.all(["static/chunks/0k2u2s.62lnts.js"].map(t => e.l(t))).then(() => t(167591)))
}, 572697, e => {
    e.v(t => Promise.all(["static/chunks/0sxniswe7xm6l.js"].map(t => e.l(t))).then(() => t(214560)))
}, 151501, e => {
    e.v(t => Promise.all(["static/chunks/0lbk4un36paue.js"].map(t => e.l(t))).then(() => t(351697)))
}, 122106, e => {
    e.v(t => Promise.all(["static/chunks/0x7m328t8-6ty.js"].map(t => e.l(t))).then(() => t(819430)))
}, 597867, e => {
    e.v(t => Promise.all(["static/chunks/0ffdxc7pxmg4e.js"].map(t => e.l(t))).then(() => t(497233)))
}, 665911, e => {
    e.v(t => Promise.all(["static/chunks/09l4dt_aqv-00.js"].map(t => e.l(t))).then(() => t(362225)))
}, 544925, e => {
    e.v(t => Promise.all(["static/chunks/0z1bs6u4idn_u.js"].map(t => e.l(t))).then(() => t(298568)))
}, 301475, e => {
    e.v(t => Promise.all(["static/chunks/0.9bnfbot3ga7.js"].map(t => e.l(t))).then(() => t(14383)))
}, 80066, e => {
    e.v(t => Promise.all(["static/chunks/0ix3qfsei3xdn.js", "static/chunks/0r1snzmhew9jq.js", "static/chunks/0n~5552r5p_d2.js"].map(t => e.l(t))).then(() => t(391651)))
}]);

//# debugId=c9620e72-2735-6f11-a725-a723d70e6720
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/05.gr7vu~icx3.js.map