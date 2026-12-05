! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "4500a000e0f39f65a788745b3baf013c76b4916d"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "b7d2d3c3-25d2-4fb9-83d0-ebc5b3b0627b", e._sentryDebugIdIdentifier = "sentry-dbid-b7d2d3c3-25d2-4fb9-83d0-ebc5b3b0627b")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e = {},
        t = {};

    function n(r) {
        var o = t[r];
        if (void 0 !== o) return o.exports;
        var l = t[r] = {
            exports: {}
        };
        return e[r](l, l.exports, n), l.exports
    }
    n.d = function(e, t) {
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
    }, n.rv = function() {
        return "1.7.12"
    }, n.ruid = "bundler=rspack@1.7.12";
    var r = {};

    function o(e, t) {
        (null == t || t > e.length) && (t = e.length);
        for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
        return r
    }

    function l(e, t) {
        if (e) {
            if ("string" == typeof e) return o(e, t);
            var n = Object.prototype.toString.call(e).slice(8, -1);
            if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
            if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return o(e, t)
        }
    }
    n.r(r), n.d(r, {
        colorModes: function() {
            return m
        },
        getColorMode: function() {
            return g
        },
        getMode: function() {
            return g
        },
        modes: function() {
            return m
        },
        setColorMode: function() {
            return B
        },
        setColorModeOverride: function() {
            return P
        },
        setMode: function() {
            return B
        }
    });

    function a(e, t) {
        return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
    }

    function i(e, t) {
        return function(e) {
            if (Array.isArray(e)) return e
        }(e) || function(e, t) {
            var n, r, o = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
            if (null != o) {
                var l = [],
                    a = !0,
                    i = !1;
                try {
                    for (o = o.call(e); !(a = (n = o.next()).done) && (l.push(n.value), !t || l.length !== t); a = !0);
                } catch (e) {
                    i = !0, r = e
                } finally {
                    try {
                        a || null == o.return || o.return()
                    } finally {
                        if (i) throw r
                    }
                }
                return l
            }
        }(e, t) || l(e, t) || function() {
            throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }
    var u = function(e, t) {
            return e.includes(t)
        },
        c = function(e) {
            var t, n = "".concat(e, "="),
                r = null == (t = document.cookie.split("; ").find(function(e) {
                    return e.startsWith(n)
                })) ? void 0 : t.slice(n.length);
            return null == r ? null : {
                name: e,
                value: decodeURIComponent(r)
            }
        },
        d = function(e) {
            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                n = Number.parseInt(e, t);
            return Number.isNaN(n) ? null : n
        },
        s = function(e) {
            if (!e.trim()) return null;
            try {
                return BigInt(e)
            } catch (e) {
                return null
            }
        },
        f = function(e) {
            return e > 0 && e <= Number.MAX_SAFE_INTEGER ? e.toString() : null
        },
        m = ["light", "dark", "system"],
        v = "light",
        y = null,
        b = v,
        h = null,
        g = function() {
            return null != h ? h : b
        },
        p = window.matchMedia("(prefers-color-scheme: dark)"),
        w = function() {
            var e = document.body.classList;
            e.add("light-theme"), e.remove("dark-theme")
        },
        S = function() {
            var e = document.body.classList;
            e.add("dark-theme"), e.remove("light-theme")
        },
        k = function(e) {
            e ? S() : w()
        },
        E = function(e) {
            k(e.matches)
        },
        I = function() {
            p.addEventListener ? p.addEventListener("change", E) : p.addListener(E)
        },
        L = function() {
            p.removeEventListener ? p.removeEventListener("change", E) : p.removeListener(E)
        },
        M = function(e) {
            var t = document.body.classList;
            switch (t.remove("color-mode-system", "color-mode-light", "color-mode-dark"), e) {
                case "system":
                    t.add("color-mode-system"), k(p.matches), I();
                    break;
                case "light":
                    t.add("color-mode-light"), L(), w();
                    break;
                case "dark":
                    t.add("color-mode-dark"), L(), S()
            }
        },
        A = function() {
            try {
                var e = localStorage.getItem("theme");
                if (null == e) return null;
                var t = JSON.parse(e),
                    n = t.version,
                    r = t.data;
                return 0 === n ? r : void 0
            } catch (e) {
                return console.error("Failed to get color mode data: ".concat(a(e, Error) ? e : String(e))), null
            }
        },
        O = function(e) {
            return e.find(function(e) {
                return i(e, 1)[0] === y
            })
        },
        x = function(e) {
            var t, n;
            return null != (t = null == (n = O(e)) ? void 0 : n[2]) ? t : 0
        },
        C = function(e) {
            var t = O(e),
                n = null == t ? void 0 : t[1];
            return null == n ? null : m[n]
        },
        T = function(e) {
            h = e, M(e)
        },
        N = function(e) {
            b = e, null == h && M(e)
        },
        R = function(e) {
            var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
            if (N(e), null != y) {
                var r = A();
                if (void 0 !== r) {
                    var o = null == r ? 0 : x(r),
                        l = null != (t = null == r ? void 0 : r.filter(function(e) {
                            return i(e, 1)[0] !== y
                        })) ? t : [];
                    l.length >= 100 && l.shift();
                    var u = o | n;
                    l.push(0 === u ? [y, m.indexOf(e)] : [y, m.indexOf(e), u]);
                    try {
                        localStorage.setItem("theme", JSON.stringify({
                            version: 0,
                            data: l
                        }))
                    } catch (e) {
                        console.error("Could not set color mode. Local storage is likely full: ".concat(a(e, Error) ? e : String(e)))
                    }
                }
            }
        },
        _ = function(e) {
            var t = e.key,
                n = e.newValue;
            if ("theme" === t && null != n) {
                var r = A();
                if (null == r) return;
                var o = C(r);
                if (null == o) return;
                N(o)
            }
        },
        j = function(e) {
            switch (e) {
                case "system":
                case "light":
                case "dark":
                    N(e);
                    break;
                case "none":
                case "":
                    N("system");
                    break;
                default:
                    console.warn("Unknown color mode: ".concat(e)), N("system")
            }
        },
        D = function(e, t) {
            /^\/(?:[a-z]{2}\/)?(home|charts|my\/account)\/?$/.test(t) ? e.classList.remove("hidden") : e.classList.add("hidden")
        },
        U = function() {
            var e = document.createElement("div");
            e.setAttribute("id", "themed-background");
            var t = window.location.pathname;
            D(e, t), document.body.appendChild(e), new MutationObserver(function() {
                var n = window.location.pathname;
                t !== n && (t = n, D(e, n))
            }).observe(document.body, {
                childList: !0,
                subtree: !0
            })
        },
        B = function(e) {
            u(m, e) ? e !== b && R(e) : console.warn("Unknown color mode: ".concat(e))
        },
        P = function(e) {
            if (null != e && !u(m, e)) return void console.warn("Unknown color mode: ".concat(e));
            var t = g();
            h = e;
            var n = g();
            n !== t && M(n)
        };
    ! function(e, t) {
        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : window;
        if ("string" == typeof e) n[e] = t;
        else {
            var r = function(e) {
                    if (Array.isArray(e)) return o(e)
                }(e) || function(e) {
                    if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
                }(e) || l(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }(),
                a = r.pop(),
                i = n,
                u = !0,
                c = !1,
                d = void 0;
            try {
                for (var s, f = r[Symbol.iterator](); !(u = (s = f.next()).done); u = !0) {
                    var m, v = s.value;
                    null != (m = i)[v] || (m[v] = {}), i = i[v]
                }
            } catch (e) {
                c = !0, d = e
            } finally {
                try {
                    u || null == f.return || f.return()
                } finally {
                    if (c) throw d
                }
            }
            i[a] = t
        }
    }(["Roblox", "core-scripts", "color-mode"], r);
    try {
        var q, F, J, X, $, z = (null == (J = document.querySelector('meta[name="age-badge-control"]')) ? void 0 : J.dataset.ageBadgeControl) === "Kids" ? "dark" : void 0;
        ! function(e) {
            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            U();
            var n = document.body.classList;
            if (n.contains("color-mode-system") || n.contains("system-theme")) return T("system");
            if (n.contains("color-mode-light") || n.contains("light-theme")) return T("light");
            if (n.contains("color-mode-dark") || n.contains("dark-theme")) return T("dark");
            var r = c("RBXThemeOverride");
            if (null != r) return j(r.value);
            if (null == e) return N(v);
            y = function(e) {
                if (void 0 !== e) {
                    var t = d(e);
                    if (null == t) throw Error("UserId ".concat(e, " was not parsable as an integer."));
                    return t
                }
            }(e);
            var o = A(),
                l = null == o ? o : C(o);
            if (null != t.defaultColorMode && void 0 !== o && ((null == o ? 0 : x(o)) & 1) == 0) {
                R(t.defaultColorMode, 1), window.addEventListener("storage", _);
                return
            }
            null === l ? R(v) : void 0 === l ? N(v) : N(l), window.addEventListener("storage", _), n.contains("theme-halloween-2026") && T("dark")
        }(($ = null == (X = document.querySelector('meta[name="user-data"]')) ? void 0 : X.dataset.userid, null == $ ? null : (q = $, F = s(q), null == F ? null : f(F))), {
            defaultColorMode: z
        })
    } catch (e) {
        console.error(e)
    }
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "Theme");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/theme-cd94e0d98d0f7d9c.js.map