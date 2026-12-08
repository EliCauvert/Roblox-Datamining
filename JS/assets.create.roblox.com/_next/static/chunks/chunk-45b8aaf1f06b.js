;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "9718a9c7-9933-80c6-b7a8-5429aed1acd6")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 531428, 27472, 650220, a => {
        a.i(53341), a.s(["f", 0, function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                c = {};
            for (let [d, e] of Object.entries(null != a ? a : {})) {
                let a = function(a, b) {
                    var c;
                    let {
                        value: d,
                        unit: e
                    } = "object" == typeof a && null != a && !Array.isArray(a) && Object.keys(a).includes("value") ? a : {
                        value: a,
                        unit: void 0
                    }, f = function(a) {
                        let b = "string" == typeof a ? "string" : "boolean" == typeof a ? "boolean" : "number" != typeof a || Number.isNaN(a) ? null : Number.isInteger(a) ? "integer" : "double";
                        if (b) return {
                            value: a,
                            type: b
                        }
                    }(d), g = e && "string" == typeof e ? {
                        unit: e
                    } : {};
                    if (f) return {
                        ...f,
                        ...g
                    };
                    if (!b || "skip-undefined" === b && void 0 === d) return;
                    let h = "";
                    try {
                        h = null != (c = JSON.stringify(d)) ? c : ""
                    } catch (a) {}
                    return {
                        value: h,
                        type: "string",
                        ...g
                    }
                }(e, b);
                a && (c[d] = a)
            }
            return c
        }], 531428), a.s(["b", 0, 1, "r", 0, 2, "s", 0, 0, "x", 0, function(a, b) {
            a.setAttribute("http.response.status_code", b);
            let c = function(a) {
                if (a < 400 && a >= 100) return {
                    code: 1
                };
                if (a >= 400 && a < 500) switch (a) {
                    case 401:
                        return {
                            code: 2, message: "unauthenticated"
                        };
                    case 403:
                        return {
                            code: 2, message: "permission_denied"
                        };
                    case 404:
                        return {
                            code: 2, message: "not_found"
                        };
                    case 409:
                        return {
                            code: 2, message: "already_exists"
                        };
                    case 413:
                        return {
                            code: 2, message: "failed_precondition"
                        };
                    case 429:
                        return {
                            code: 2, message: "resource_exhausted"
                        };
                    case 499:
                        return {
                            code: 2, message: "cancelled"
                        };
                    default:
                        return {
                            code: 2, message: "invalid_argument"
                        }
                }
                if (a >= 500 && a < 600) switch (a) {
                    case 501:
                        return {
                            code: 2, message: "unimplemented"
                        };
                    case 503:
                        return {
                            code: 2, message: "unavailable"
                        };
                    case 504:
                        return {
                            code: 2, message: "deadline_exceeded"
                        }
                }
                return {
                    code: 2,
                    message: "internal_error"
                }
            }(b);
            "unknown_error" !== c.message && a.setStatus(c)
        }], 27472);
        var b = a.i(506929),
            c = a.i(242734);
        let d = "_sentryScope",
            e = "_sentryIsolationScope";
        a.s(["C", 0, function(a) {
            return {
                scope: a[d],
                isolationScope: function(a) {
                    if (a) {
                        if ("object" == typeof a && "deref" in a && "function" == typeof a.deref) try {
                            return a.deref()
                        } catch (a) {
                            return
                        }
                        return a
                    }
                }(a[e])
            }
        }, "q", 0, function(a, f, g) {
            a && ((0, b.O)(a, e, function(a) {
                try {
                    let b = c.f.WeakRef;
                    if ("function" == typeof b) return new b(a)
                } catch (a) {}
                return a
            }(g)), (0, b.O)(a, d, f))
        }], 650220)
    }, 505099, 106408, 242734, 813705, 33098, 53341, 981676, 973716, 506929, 167178, 900403, 182133, 669043, 825142, 812268, 445228, 329282, 46870, 778824, 709660, 754177, 750672, a => {
        let b, c, d, e = "10.53.1";
        a.s(["f", 0, e], 106408);
        let f = globalThis;

        function g() {
            return h(f), f
        }

        function h(a) {
            let b = a.__SENTRY__ = a.__SENTRY__ || {};
            return b.version = b.version || e, b[e] = b[e] || {}
        }

        function i(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : f,
                d = c.__SENTRY__ = c.__SENTRY__ || {},
                g = d[e] = d[e] || {};
            return g[a] || (g[a] = b())
        }
        a.s(["f", 0, f], 242734), a.s(["t", 0, g, "u", 0, i, "y", 0, h], 813705);
        let j = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__;
        a.s(["f", 0, j], 33098);
        let k = Object.prototype.toString;

        function l(a) {
            switch (k.call(a)) {
                case "[object Error]":
                case "[object Exception]":
                case "[object DOMException]":
                case "[object WebAssembly.Exception]":
                    return !0;
                default:
                    return u(a, Error)
            }
        }

        function m(a, b) {
            return k.call(a) === "[object ".concat(b, "]")
        }

        function n(a) {
            return m(a, "String")
        }

        function o(a) {
            return "object" == typeof a && null !== a && "__sentry_template_string__" in a && "__sentry_template_values__" in a
        }

        function p(a) {
            return m(a, "Object")
        }

        function q(a) {
            return "u" > typeof Event && u(a, Event)
        }

        function r(a) {
            return "u" > typeof Element && u(a, Element)
        }

        function s(a) {
            return m(a, "RegExp")
        }

        function t(a) {
            return !!((null == a ? void 0 : a.then) && "function" == typeof a.then)
        }

        function u(a, b) {
            try {
                return a instanceof b
            } catch (a) {
                return !1
            }
        }

        function v(a) {
            return !!("object" == typeof a && null !== a && (a.__isVue || a._isVue || a.__v_isVNode))
        }

        function w(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            if (!a) return "<unknown>";
            try {
                let c, d = a,
                    e = [],
                    g = 0,
                    h = 0,
                    i = Array.isArray(b) ? b : b.keyAttrs,
                    j = !Array.isArray(b) && b.maxStringLength || 80;
                for (; d && g++ < 5 && (c = function(a, b) {
                        let c = [];
                        if (!(null == a ? void 0 : a.tagName)) return "";
                        if (f.HTMLElement && a instanceof HTMLElement && a.dataset) {
                            if (a.dataset.sentryComponent) return a.dataset.sentryComponent;
                            if (a.dataset.sentryElement) return a.dataset.sentryElement
                        }
                        c.push(a.tagName.toLowerCase());
                        let d = (null == b ? void 0 : b.length) ? b.filter(b => a.getAttribute(b)).map(b => [b, a.getAttribute(b)]) : null;
                        if (null == d ? void 0 : d.length) d.forEach(a => {
                            c.push("[".concat(a[0], '="').concat(a[1], '"]'))
                        });
                        else {
                            a.id && c.push("#".concat(a.id));
                            let b = a.className;
                            if (b && n(b))
                                for (let a of b.split(/\s+/)) c.push(".".concat(a))
                        }
                        for (let b of ["aria-label", "type", "name", "title", "alt"]) {
                            let d = a.getAttribute(b);
                            d && c.push("[".concat(b, '="').concat(d, '"]'))
                        }
                        return c.join("")
                    }(d, i), "html" !== c && (!(g > 1) || !(h + 3 * e.length + c.length >= j)));) e.push(c), h += c.length, d = d.parentNode;
                return e.reverse().join(" > ")
            } catch (a) {
                return "<unknown>"
            }
        }
        a.s(["C", 0, s, "G", 0, function(a) {
            return "u" > typeof Request && u(a, Request)
        }, "S", 0, o, "U", 0, function(a) {
            return m(a, "DOMError")
        }, "Z", 0, n, "a", 0, function(a) {
            return m(a, "DOMException")
        }, "b", 0, l, "c", 0, v, "d", 0, p, "f", 0, function(a) {
            return p(a) && "nativeEvent" in a && "preventDefault" in a && "stopPropagation" in a
        }, "l", 0, t, "m", 0, r, "n", 0, function(a) {
            return null === a || o(a) || "object" != typeof a && "function" != typeof a
        }, "u", 0, function(a) {
            return m(a, "ErrorEvent")
        }, "v", 0, u, "z", 0, q], 53341), a.s(["I", 0, w, "s", 0, function() {
            try {
                return f.document.location.href
            } catch (a) {
                return ""
            }
        }, "w", 0, function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 5;
            if (!f.HTMLElement) return null;
            let c = a;
            for (let a = 0; a < b && c; a++) {
                if (c instanceof HTMLElement) {
                    if (c.dataset.sentryComponent) return c.dataset.sentryComponent;
                    if (c.dataset.sentryElement) return c.dataset.sentryElement
                }
                c = c.parentNode
            }
            return null
        }], 981676);
        let x = {};

        function y(a) {
            if (!("console" in f)) return a();
            let b = f.console,
                c = {},
                d = Object.keys(x);
            d.forEach(a => {
                let d = x[a];
                c[a] = b[a], b[a] = d
            });
            try {
                return a()
            } finally {
                d.forEach(a => {
                    b[a] = c[a]
                })
            }
        }

        function z() {
            return B().enabled
        }

        function A(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            j && z() && y(() => {
                f.console[a]("".concat("Sentry Logger ", "[").concat(a, "]:"), ...c)
            })
        }

        function B() {
            return j ? i("loggerSettings", () => ({
                enabled: !1
            })) : {
                enabled: !1
            }
        }
        let C = {
            enable: function() {
                B().enabled = !0
            },
            disable: function() {
                B().enabled = !1
            },
            isEnabled: z,
            log: function() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                A("log", ...b)
            },
            warn: function() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                A("warn", ...b)
            },
            error: function() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                A("error", ...b)
            }
        };

        function D(a, b, c) {
            try {
                Object.defineProperty(a, b, {
                    value: c,
                    writable: !0,
                    configurable: !0
                })
            } catch (c) {
                j && C.log('Failed to add non-enumerable property "'.concat(String(b), '" to object'), a)
            }
        }

        function E(a, b) {
            try {
                let c = b.prototype || {};
                a.prototype = b.prototype = c, D(a, "__sentry_original__", b)
            } catch (a) {}
        }

        function F(a) {
            if (l(a)) return {
                message: a.message,
                name: a.name,
                stack: a.stack,
                ...H(a)
            };
            if (!q(a)) return a;
            {
                let b = {
                    type: a.type,
                    target: G(a.target),
                    currentTarget: G(a.currentTarget),
                    ...H(a)
                };
                return "u" > typeof CustomEvent && u(a, CustomEvent) && (b.detail = a.detail), b
            }
        }

        function G(a) {
            try {
                return r(a) ? w(a) : Object.prototype.toString.call(a)
            } catch (a) {
                return "<unknown>"
            }
        }

        function H(a) {
            return "object" == typeof a && null !== a ? Object.fromEntries(Object.entries(a)) : {}
        }

        function I(a) {
            if (void 0 !== b) return b ? b(a) : a();
            let c = Symbol.for("__SENTRY_SAFE_RANDOM_ID_WRAPPER__");
            return c in f && "function" == typeof f[c] ? (b = f[c])(a) : (b = null, a())
        }

        function J() {
            return I(() => Math.random())
        }

        function K() {
            return I(() => Date.now())
        }
        a.s(["D", 0, y, "h", 0, C, "r", 0, x, "u", 0, ["debug", "info", "warn", "error", "log", "assert", "trace"]], 973716), a.s(["F", 0, F, "O", 0, D, "Q", 0, function(a, b, c) {
            if (!(b in a)) return;
            let d = a[b];
            if ("function" != typeof d) return;
            let e = c(d);
            "function" == typeof e && E(e, d);
            try {
                a[b] = e
            } catch (c) {
                j && C.log('Failed to replace method "'.concat(b, '" in object'), a)
            }
        }, "R", 0, function(a) {
            return a.__sentry_original__
        }, "u", 0, E, "v", 0, function(a) {
            let b = Object.keys(F(a));
            return b.sort(), b[0] ? b.join(", ") : "[object has no keys]"
        }], 506929), a.s(["D", 0, K, "T", 0, J, "j", 0, I], 167178);
        let L = /\(error: (.*)\)/,
            M = /captureMessage|captureException/;

        function N() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            let d = b.sort((a, b) => a[0] - b[0]).map(a => a[1]);
            return function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0,
                    c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 0,
                    e = [],
                    f = a.split("\n");
                for (let a = b; a < f.length; a++) {
                    let b = f[a];
                    b.length > 1024 && (b = b.slice(0, 1024));
                    let g = L.test(b) ? b.replace(L, "$1") : b;
                    if (!g.includes("Error: ")) {
                        for (let a of d) {
                            let b = a(g);
                            if (b) {
                                e.push(b);
                                break
                            }
                        }
                        if (e.length >= 50 + c) break
                    }
                }
                var g = e.slice(c);
                if (!g.length) return [];
                let h = Array.from(g);
                return /sentryWrapped/.test(O(h).function || "") && h.pop(), h.reverse(), M.test(O(h).function || "") && (h.pop(), M.test(O(h).function || "") && h.pop()), h.slice(0, 50).map(a => ({
                    ...a,
                    filename: a.filename || O(h).filename,
                    function: a.function || "?"
                }))
            }
        }

        function O(a) {
            return a[a.length - 1] || {}
        }
        let P = "<anonymous>";

        function Q(a) {
            return "__v_isVNode" in a && a.__v_isVNode ? "[VueVNode]" : "[VueViewModel]"
        }

        function R(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
            return "string" != typeof a || 0 === b || a.length <= b ? a : "".concat(a.slice(0, b), "...")
        }

        function S(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] && arguments[2];
            return !!n(a) && (s(b) ? b.test(a) : n(b) ? c ? a === b : a.includes(b) : "function" == typeof b && b(a))
        }

        function T() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : f.crypto || f.msCrypto;
            try {
                if (null == a ? void 0 : a.randomUUID) return I(() => a.randomUUID()).replace(/-/g, "")
            } catch (a) {}
            return c || (c = "10000000100040008000100000000000"), c.replace(/[018]/g, a => (a ^ (15 & 16 * J()) >> a / 4).toString(16))
        }

        function U(a) {
            var b, c;
            return null == (c = a.exception) || null == (b = c.values) ? void 0 : b[0]
        }

        function V() {
            return K() / 1e3
        }

        function W() {
            return (null != d ? d : d = function() {
                let {
                    performance: a
                } = f;
                if (!(null == a ? void 0 : a.now) || !a.timeOrigin) return V;
                let b = a.timeOrigin;
                return () => (b + I(() => a.now())) / 1e3
            }())()
        }
        a.s(["E", 0, function(a) {
            return Array.isArray(a) ? N(...a) : a
        }, "O", 0, N, "f", 0, Q, "n", 0, function(a) {
            try {
                if (!a || "function" != typeof a) return P;
                return a.name || P
            } catch (a) {
                return P
            }
        }, "s", 0, function(a) {
            let b = a.exception;
            if (b) {
                let a = [];
                try {
                    return b.values.forEach(b => {
                        b.stacktrace.frames && a.push(...b.stacktrace.frames)
                    }), a
                } catch (a) {}
            }
        }, "y", 0, function(a) {
            let b = (null == a ? void 0 : a.startsWith("file://")) ? a.slice(7) : a;
            return (null == b ? void 0 : b.match(/\/[A-Z]:/)) && (b = b.slice(1)), b
        }, "z", 0, "?"], 900403), a.s(["$", 0, function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                c = arguments.length > 2 && void 0 !== arguments[2] && arguments[2];
            for (let d of b)
                if (S(a, d, c)) return !0;
            return !1
        }, "c", 0, function(a, b) {
            if (!Array.isArray(a)) return "";
            let c = [];
            for (let b = 0; b < a.length; b++) {
                let d = a[b];
                try {
                    v(d) ? c.push(Q(d)) : c.push(String(d))
                } catch (a) {
                    c.push("[value cannot be serialized]")
                }
            }
            return c.join(b)
        }, "k", 0, R, "u", 0, function(a, b) {
            let c = a,
                d = c.length;
            if (d <= 150) return c;
            b > d && (b = d);
            let e = Math.max(b - 60, 0);
            e < 5 && (e = 0);
            let f = Math.min(e + 140, d);
            return f > d - 5 && (f = d), f === d && (e = Math.max(f - 140, 0)), c = c.slice(e, f), e > 0 && (c = "'{snip} ".concat(c)), f < d && (c += " {snip}"), c
        }, "w", 0, S], 182133), a.s(["N", 0, function(a) {
            let {
                message: b,
                event_id: c
            } = a;
            if (b) return b;
            let d = U(a);
            return d ? d.type && d.value ? "".concat(d.type, ": ").concat(d.value) : d.type || d.value || c || "<unknown>" : c || "<unknown>"
        }, "T", 0, function(a, b, c) {
            let d = a.exception = a.exception || {},
                e = d.values = d.values || [],
                f = e[0] = e[0] || {};
            f.value || (f.value = b || ""), f.type || (f.type = c || "Error")
        }, "c", 0, T, "n", 0, function(a) {
            if (function(a) {
                    try {
                        return a.__sentry_captured__
                    } catch (a) {}
                }(a)) return !0;
            try {
                D(a, "__sentry_captured__", !0)
            } catch (a) {}
            return !1
        }, "o", 0, function(a, b) {
            let c = U(a);
            if (!c) return;
            let d = c.mechanism;
            if (c.mechanism = {
                    type: "generic",
                    handled: !0,
                    ...d,
                    ...b
                }, b && "data" in b) {
                let a = {
                    ...null == d ? void 0 : d.data,
                    ...b.data
                };
                c.mechanism.data = a
            }
        }], 669043);
        let X = null;

        function Y(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            if (b.user && (!a.ipAddress && b.user.ip_address && (a.ipAddress = b.user.ip_address), a.did || b.did || (a.did = b.user.id || b.user.email || b.user.username)), a.timestamp = b.timestamp || W(), b.abnormal_mechanism && (a.abnormal_mechanism = b.abnormal_mechanism), b.ignoreDuration && (a.ignoreDuration = b.ignoreDuration), b.sid && (a.sid = 32 === b.sid.length ? b.sid : T()), void 0 !== b.init && (a.init = b.init), !a.did && b.did && (a.did = "".concat(b.did)), "number" == typeof b.started && (a.started = b.started), a.ignoreDuration) a.duration = void 0;
            else if ("number" == typeof b.duration) a.duration = b.duration;
            else {
                let b = a.timestamp - a.started;
                a.duration = b >= 0 ? b : 0
            }
            b.release && (a.release = b.release), b.environment && (a.environment = b.environment), !a.ipAddress && b.ipAddress && (a.ipAddress = b.ipAddress), !a.userAgent && b.userAgent && (a.userAgent = b.userAgent), "number" == typeof b.errors && (a.errors = b.errors), b.status && (a.status = b.status)
        }

        function Z(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 2;
            if (!b || "object" != typeof b || c <= 0) return b;
            if (a && 0 === Object.keys(b).length) return a;
            let d = {
                ...a
            };
            for (let a in b) Object.prototype.hasOwnProperty.call(b, a) && (d[a] = Z(d[a], b[a], c - 1));
            return d
        }

        function $() {
            return T()
        }

        function _() {
            return T().substring(16)
        }
        a.s(["D", 0, function() {
            return null === X && (X = function() {
                var a;
                let {
                    performance: b
                } = f;
                if (!(null == b ? void 0 : b.now)) return;
                let c = I(() => b.now()),
                    d = K(),
                    e = b.timeOrigin;
                if ("number" == typeof e && 3e5 > Math.abs(e + c - d)) return e;
                let g = null == (a = b.timing) ? void 0 : a.navigationStart;
                return "number" == typeof g && 3e5 > Math.abs(g + c - d) ? g : d - c
            }()), X
        }, "R", 0, W, "i", 0, V], 825142), a.s(["d", 0, Y, "n", 0, function(a, b) {
            let c = {};
            b ? c = {
                status: b
            } : "ok" === a.status && (c = {
                status: "exited"
            }), Y(a, c)
        }, "r", 0, function(a) {
            let b = W(),
                c = {
                    sid: T(),
                    init: !0,
                    timestamp: b,
                    started: b,
                    duration: 0,
                    status: "ok",
                    errors: 0,
                    ignoreDuration: !1,
                    toJSON: () => {
                        var a;
                        return a = c, {
                            sid: "".concat(a.sid),
                            init: a.init,
                            started: new Date(1e3 * a.started).toISOString(),
                            timestamp: new Date(1e3 * a.timestamp).toISOString(),
                            status: a.status,
                            errors: a.errors,
                            did: "number" == typeof a.did || "string" == typeof a.did ? "".concat(a.did) : void 0,
                            duration: a.duration,
                            abnormal_mechanism: a.abnormal_mechanism,
                            attrs: {
                                release: a.release,
                                environment: a.environment,
                                ip_address: a.ipAddress,
                                user_agent: a.userAgent
                            }
                        }
                    }
                };
            return a && Y(c, a), c
        }], 812268), a.s(["f", 0, Z], 445228), a.s(["d", 0, _, "u", 0, $], 329282);
        let aa = "_sentrySpan";

        function ab(a, b) {
            b ? D(a, aa, b) : delete a[aa]
        }

        function ac(a) {
            return a[aa]
        }
        a.s(["_", 0, ab, "c", 0, ac], 46870);
        class ad {
            clone() {
                let a = new ad;
                return a._breadcrumbs = [...this._breadcrumbs], a._tags = {
                    ...this._tags
                }, a._attributes = {
                    ...this._attributes
                }, a._extra = {
                    ...this._extra
                }, a._contexts = {
                    ...this._contexts
                }, this._contexts.flags && (a._contexts.flags = {
                    values: [...this._contexts.flags.values]
                }), a._user = this._user, a._level = this._level, a._session = this._session, a._transactionName = this._transactionName, a._fingerprint = this._fingerprint, a._eventProcessors = [...this._eventProcessors], a._attachments = [...this._attachments], a._sdkProcessingMetadata = {
                    ...this._sdkProcessingMetadata
                }, a._propagationContext = {
                    ...this._propagationContext
                }, a._client = this._client, a._lastEventId = this._lastEventId, a._conversationId = this._conversationId, ab(a, ac(this)), a
            }
            setClient(a) {
                this._client = a
            }
            setLastEventId(a) {
                this._lastEventId = a
            }
            getClient() {
                return this._client
            }
            lastEventId() {
                return this._lastEventId
            }
            addScopeListener(a) {
                this._scopeListeners.push(a)
            }
            addEventProcessor(a) {
                return this._eventProcessors.push(a), this
            }
            setUser(a) {
                return this._user = a || {
                    email: void 0,
                    id: void 0,
                    ip_address: void 0,
                    username: void 0
                }, this._session && Y(this._session, {
                    user: a
                }), this._notifyScopeListeners(), this
            }
            getUser() {
                return this._user
            }
            setConversationId(a) {
                return this._conversationId = a || void 0, this._notifyScopeListeners(), this
            }
            setTags(a) {
                return this._tags = {
                    ...this._tags,
                    ...a
                }, this._notifyScopeListeners(), this
            }
            setTag(a, b) {
                return this.setTags({
                    [a]: b
                })
            }
            setAttributes(a) {
                return this._attributes = {
                    ...this._attributes,
                    ...a
                }, this._notifyScopeListeners(), this
            }
            setAttribute(a, b) {
                return this.setAttributes({
                    [a]: b
                })
            }
            removeAttribute(a) {
                return a in this._attributes && (delete this._attributes[a], this._notifyScopeListeners()), this
            }
            setExtras(a) {
                return this._extra = {
                    ...this._extra,
                    ...a
                }, this._notifyScopeListeners(), this
            }
            setExtra(a, b) {
                return this._extra = {
                    ...this._extra,
                    [a]: b
                }, this._notifyScopeListeners(), this
            }
            setFingerprint(a) {
                return this._fingerprint = a, this._notifyScopeListeners(), this
            }
            setLevel(a) {
                return this._level = a, this._notifyScopeListeners(), this
            }
            setTransactionName(a) {
                return this._transactionName = a, this._notifyScopeListeners(), this
            }
            setContext(a, b) {
                return null === b ? delete this._contexts[a] : this._contexts[a] = b, this._notifyScopeListeners(), this
            }
            setSession(a) {
                return a ? this._session = a : delete this._session, this._notifyScopeListeners(), this
            }
            getSession() {
                return this._session
            }
            update(a) {
                if (!a) return this;
                let b = "function" == typeof a ? a(this) : a,
                    {
                        tags: c,
                        attributes: d,
                        extra: e,
                        user: f,
                        contexts: g,
                        level: h,
                        fingerprint: i = [],
                        propagationContext: j,
                        conversationId: k
                    } = (b instanceof ad ? b.getScopeData() : p(b) ? a : void 0) || {};
                return this._tags = {
                    ...this._tags,
                    ...c
                }, this._attributes = {
                    ...this._attributes,
                    ...d
                }, this._extra = {
                    ...this._extra,
                    ...e
                }, this._contexts = {
                    ...this._contexts,
                    ...g
                }, f && Object.keys(f).length && (this._user = f), h && (this._level = h), i.length && (this._fingerprint = i), j && (this._propagationContext = j), k && (this._conversationId = k), this
            }
            clear() {
                return this._breadcrumbs = [], this._tags = {}, this._attributes = {}, this._extra = {}, this._user = {}, this._contexts = {}, this._level = void 0, this._transactionName = void 0, this._fingerprint = void 0, this._session = void 0, this._conversationId = void 0, ab(this, void 0), this._attachments = [], this.setPropagationContext({
                    traceId: $(),
                    sampleRand: J()
                }), this._notifyScopeListeners(), this
            }
            addBreadcrumb(a, b) {
                let c = "number" == typeof b ? b : 100;
                if (c <= 0) return this;
                let d = {
                    timestamp: V(),
                    ...a,
                    message: a.message ? R(a.message, 2048) : a.message
                };
                if (this._breadcrumbs.push(d), this._breadcrumbs.length > c) {
                    var e;
                    this._breadcrumbs = this._breadcrumbs.slice(-c), null == (e = this._client) || e.recordDroppedEvent("buffer_overflow", "log_item")
                }
                return this._notifyScopeListeners(), this
            }
            getLastBreadcrumb() {
                return this._breadcrumbs[this._breadcrumbs.length - 1]
            }
            clearBreadcrumbs() {
                return this._breadcrumbs = [], this._notifyScopeListeners(), this
            }
            addAttachment(a) {
                return this._attachments.push(a), this
            }
            clearAttachments() {
                return this._attachments = [], this
            }
            getScopeData() {
                return {
                    breadcrumbs: this._breadcrumbs,
                    attachments: this._attachments,
                    contexts: this._contexts,
                    tags: this._tags,
                    attributes: this._attributes,
                    extra: this._extra,
                    user: this._user,
                    level: this._level,
                    fingerprint: this._fingerprint || [],
                    eventProcessors: this._eventProcessors,
                    propagationContext: this._propagationContext,
                    sdkProcessingMetadata: this._sdkProcessingMetadata,
                    transactionName: this._transactionName,
                    span: ac(this),
                    conversationId: this._conversationId
                }
            }
            setSDKProcessingMetadata(a) {
                return this._sdkProcessingMetadata = Z(this._sdkProcessingMetadata, a, 2), this
            }
            setPropagationContext(a) {
                return this._propagationContext = a, this
            }
            getPropagationContext() {
                return this._propagationContext
            }
            captureException(a, b) {
                let c = (null == b ? void 0 : b.event_id) || T();
                if (!this._client) return j && C.warn("No client configured on scope - will not capture exception!"), c;
                let d = Error("Sentry syntheticException");
                return this._client.captureException(a, {
                    originalException: a,
                    syntheticException: d,
                    ...b,
                    event_id: c
                }, this), c
            }
            captureMessage(a, b, c) {
                var d;
                let e = (null == c ? void 0 : c.event_id) || T();
                if (!this._client) return j && C.warn("No client configured on scope - will not capture message!"), e;
                let f = null != (d = null == c ? void 0 : c.syntheticException) ? d : Error(a);
                return this._client.captureMessage(a, b, {
                    originalException: a,
                    syntheticException: f,
                    ...c,
                    event_id: e
                }, this), e
            }
            captureEvent(a, b) {
                let c = a.event_id || (null == b ? void 0 : b.event_id) || T();
                return this._client ? this._client.captureEvent(a, {
                    ...b,
                    event_id: c
                }, this) : j && C.warn("No client configured on scope - will not capture event!"), c
            }
            _notifyScopeListeners() {
                this._notifyingListeners || (this._notifyingListeners = !0, this._scopeListeners.forEach(a => {
                    a(this)
                }), this._notifyingListeners = !1)
            }
            constructor() {
                this._notifyingListeners = !1, this._scopeListeners = [], this._eventProcessors = [], this._breadcrumbs = [], this._attachments = [], this._user = {}, this._tags = {}, this._attributes = {}, this._extra = {}, this._contexts = {}, this._sdkProcessingMetadata = {}, this._propagationContext = {
                    traceId: $(),
                    sampleRand: J()
                }
            }
        }
        a.s(["f", 0, ad], 778824);
        let ae = a => a instanceof Promise && !a[af],
            af = Symbol("chained PromiseLike"),
            ag = (a, b, c) => {
                let d = a.then(a => (b(a), a), a => {
                    throw c(a), a
                });
                return ae(d) && ae(a) ? d : ah(a, d)
            },
            ah = (a, b) => {
                if (!b) return a;
                let c = !1;
                for (let d in a) {
                    if (d in b) continue;
                    c = !0;
                    let e = a[d];
                    "function" == typeof e ? Object.defineProperty(b, d, {
                        value: function() {
                            for (var b = arguments.length, c = Array(b), d = 0; d < b; d++) c[d] = arguments[d];
                            return e.apply(a, c)
                        },
                        enumerable: !0,
                        configurable: !0,
                        writable: !0
                    }) : b[d] = e
                }
                return c && Object.assign(b, {
                    [af]: !0
                }), b
            };
        a.s(["f", 0, ag], 709660);
        class ai {
            withScope(a) {
                let b, c = this._pushScope();
                try {
                    b = a(c)
                } catch (a) {
                    throw this._popScope(), a
                }
                return t(b) ? ag(b, () => this._popScope(), () => this._popScope()) : (this._popScope(), b)
            }
            getClient() {
                return this.getStackTop().client
            }
            getScope() {
                return this.getStackTop().scope
            }
            getIsolationScope() {
                return this._isolationScope
            }
            getStackTop() {
                return this._stack[this._stack.length - 1]
            }
            _pushScope() {
                let a = this.getScope().clone();
                return this._stack.push({
                    client: this.getClient(),
                    scope: a
                }), a
            }
            _popScope() {
                return !(this._stack.length <= 1) && !!this._stack.pop()
            }
            constructor(a, b) {
                let c, d;
                c = a || new ad, d = b || new ad, this._stack = [{
                    scope: c
                }], this._isolationScope = d
            }
        }

        function aj() {
            let a = h(g());
            return a.stack = a.stack || new ai(i("defaultCurrentScope", () => new ad), i("defaultIsolationScope", () => new ad))
        }

        function ak(a) {
            return aj().withScope(a)
        }

        function al(a, b) {
            let c = aj();
            return c.withScope(() => (c.getStackTop().scope = a, b(a)))
        }

        function am(a) {
            return aj().withScope(() => a(aj().getIsolationScope()))
        }

        function an(a) {
            let b = h(a);
            return b.acs ? b.acs : {
                withIsolationScope: am,
                withScope: ak,
                withSetScope: al,
                withSetIsolationScope: (a, b) => am(b),
                getCurrentScope: () => aj().getScope(),
                getIsolationScope: () => aj().getIsolationScope()
            }
        }

        function ao() {
            return an(g()).getCurrentScope()
        }
        a.s(["f", 0, an], 754177), a.s(["J", 0, function() {
            return i("globalScope", () => new ad)
        }, "K", 0, function() {
            return !1
        }, "L", 0, function() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            let d = an(g());
            if (2 === b.length) {
                let [a, c] = b;
                return a ? d.withSetIsolationScope(a, c) : d.withIsolationScope(c)
            }
            return d.withIsolationScope(b[0])
        }, "V", 0, function() {
            return an(g()).getIsolationScope()
        }, "d", 0, ao, "h", 0, function() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            let d = an(g());
            if (2 === b.length) {
                let [a, c] = b;
                return a ? d.withSetScope(a, c) : d.withScope(c)
            }
            return d.withScope(b[0])
        }, "i", 0, function(a) {
            let b;
            if (b) return {
                trace_id: b.traceId,
                span_id: b.spanId
            };
            let {
                traceId: c,
                parentSpanId: d,
                propagationSpanId: e
            } = a.getPropagationContext(), f = {
                trace_id: c,
                span_id: e || _()
            };
            return d && (f.parent_span_id = d), f
        }, "l", 0, function() {
            return ao().getClient()
        }], 505099), a.s(["B", 0, "sentry.measurement_unit", "E", 0, "gen_ai.conversation.id", "F", 0, "sentry.environment", "G", 0, "http.request.method", "J", 0, "user.id", "S", 0, "sentry.link.type", "U", 0, "sentry.source", "_", 0, "sentry.exclusive_time", "e", 0, "sentry.release", "g", 0, "url.full", "i", 0, "sentry.idle_span_finish_reason", "j", 0, "sentry.custom_span_name", "k", 0, "sentry.segment.id", "o", 0, "sentry.op", "p", 0, "sentry.sdk.name", "q", 0, "sentry.profile_id", "r", 0, "sentry.segment.name", "s", 0, "sentry.sample_rate", "t", 0, "sentry.previous_trace_sample_rate", "u", 0, "sentry.origin", "v", 0, "user.email", "w", 0, "user.ip_address", "x", 0, "sentry.measurement_value", "y", 0, "user.name", "z", 0, "sentry.sdk.version"], 750672)
    }, 209754, 929559, 147540, 310586, 351591, a => {
        let b, c, d, e;
        var f = a.i(505099),
            g = a.i(33098),
            h = a.i(812268),
            i = a.i(754177),
            j = a.i(813705),
            k = a.i(750672);
        a.i(179423);
        var l = a.i(973716);
        a.i(423703);
        var m = a.i(191329),
            n = a.i(334006),
            o = a.i(603820),
            p = a.i(236716),
            q = a.i(329282),
            r = a.i(167178),
            s = a.i(46870),
            t = a.i(706854);
        a.i(445809);
        var u = a.i(439470),
            v = a.i(570326),
            w = a.i(538392),
            x = a.i(774959),
            y = a.i(882086);
        a.i(27472);
        var z = a.i(650220);

        function A(a, b) {
            let c = B();
            return c.withActiveSpan ? c.withActiveSpan(a, b) : (0, f.h)(c => ((0, s._)(c, a || void 0), b(c)))
        }

        function B() {
            let a = (0, j.t)();
            return (0, i.f)(a)
        }

        function C(a, b, c) {
            var d, e;
            let h = (0, f.l)(),
                i = (null == h ? void 0 : h.getOptions()) || {},
                {
                    name: j = ""
                } = a,
                m = {
                    spanAttributes: {
                        ...a.attributes
                    },
                    spanName: j,
                    parentSampled: c
                };
            null == h || h.emit("beforeSampling", m, {
                decision: !1
            });
            let n = null != (d = m.parentSampled) ? d : c,
                q = m.spanAttributes,
                r = b.getPropagationContext(),
                s = D(b),
                [t, u, v] = s ? [!1] : (0, w.f)(i, {
                    name: j,
                    parentSampled: n,
                    attributes: q,
                    parentSampleRate: (0, p.f)(null == (e = r.dsc) ? void 0 : e.sample_rate)
                }, r.sampleRand),
                x = new y.f({
                    ...a,
                    attributes: {
                        [k.U]: "custom",
                        [k.s]: void 0 !== u && v ? u : void 0,
                        ...q
                    },
                    sampled: t
                });
            return t || !h || s || (g.f && l.h.log("[Tracing] Discarding root span because its trace was not chosen to be sampled."), h.recordDroppedEvent("sample_rate", (0, o.f)(h) ? "span" : "transaction")), h && h.emit("spanStart", x), x
        }

        function D(a) {
            return !0 === a.getScopeData().sdkProcessingMetadata.__SENTRY_SUPPRESS_TRACING__
        }
        a.s(["A", 0, function(a) {
            let b = B();
            return b.startNewTrace ? b.startNewTrace(a) : (0, f.h)(b => (b.setPropagationContext({
                traceId: (0, q.u)(),
                sampleRand: (0, r.T)()
            }), g.f && l.h.log("Starting a new trace with id ".concat(b.getPropagationContext().traceId)), A(null, a)))
        }, "D", 0, A, "e", 0, function(a) {
            let b = B();
            if (b.startInactiveSpan) return b.startInactiveSpan(a);
            let c = function(a) {
                    let b = {
                        isStandalone: (a.experimental || {}).standalone,
                        ...a
                    };
                    if (a.startTime) {
                        let c = {
                            ...b
                        };
                        return c.startTimestamp = (0, t.k)(a.startTime), delete c.startTime, c
                    }
                    return b
                }(a),
                {
                    forceTransaction: d,
                    parentSpan: e
                } = a;
            return (a.scope ? b => (0, f.h)(a.scope, b) : void 0 !== e ? a => A(e, a) : a => a())(() => {
                let b = (0, f.d)(),
                    g = function(a, b) {
                        if (b) return b;
                        if (null === b) return;
                        let c = (0, s.c)(a);
                        if (!c) return;
                        let d = (0, f.l)();
                        return (d ? d.getOptions() : {}).parentSpanIsAlwaysRootSpan ? (0, t.e)(c) : c
                    }(b, e),
                    h = (0, f.l)();
                return a.onlyIfParent && !g ? (null == h || h.recordDroppedEvent("no_parent_span", "span"), new x.f) : function(a) {
                    var b, c, d, e;
                    let g, h, {
                        parentSpan: i,
                        spanArguments: j,
                        forceTransaction: l,
                        scope: p
                    } = a;
                    if (!(0, m.f)()) {
                        let a = new x.f;
                        if (l || !i) {
                            let b = {
                                sampled: "false",
                                sample_rate: "0",
                                transaction: j.name,
                                ...(0, u.O)(a)
                            };
                            (0, u.m)(a, b)
                        }
                        return a
                    }
                    let q = (0, f.l)();
                    if (b = q, c = j, g = null == b ? void 0 : b.getOptions().ignoreSpans, b && (0, o.f)(b) && (null == g ? void 0 : g.length) && (0, n.s)({
                            description: c.name || "",
                            op: (null == (d = c.attributes) ? void 0 : d[k.o]) || c.op,
                            attributes: c.attributes
                        }, g)) {
                        return D(p) || null == q || q.recordDroppedEvent("ignored", "span"), new x.f({
                            dropReason: "ignored",
                            traceId: null != (e = null == i ? void 0 : i.spanContext().traceId) ? e : p.getPropagationContext().traceId
                        })
                    }
                    let r = (0, f.V)();
                    if (i && !l) h = function(a, b, c) {
                        let {
                            spanId: d,
                            traceId: e
                        } = a.spanContext(), g = D(b), h = !g && (0, t.S)(a), i = h ? new y.f({
                            ...c,
                            parentSpanId: d,
                            traceId: e,
                            sampled: h
                        }) : new x.f({
                            traceId: e
                        });
                        (0, t.P)(a, i);
                        let j = (0, f.l)();
                        return j && ((0, o.f)(j) && i instanceof x.f && (a instanceof x.f && a.dropReason ? (i.dropReason = a.dropReason, j.recordDroppedEvent(a.dropReason, "span")) : g || (i.dropReason = "sample_rate", j.recordDroppedEvent("sample_rate", "span"))), j.emit("spanStart", i), c.endTimestamp && (j.emit("spanEnd", i), j.emit("afterSpanEnd", i))), i
                    }(i, p, j), (0, t.P)(i, h);
                    else if (i) {
                        let a = (0, u.O)(i),
                            {
                                traceId: b,
                                spanId: c
                            } = i.spanContext(),
                            d = (0, t.S)(i);
                        h = C({
                            traceId: b,
                            parentSpanId: c,
                            ...j
                        }, p, d), (0, u.m)(h, a)
                    } else {
                        let {
                            traceId: a,
                            dsc: b,
                            parentSpanId: c,
                            sampled: d
                        } = {
                            ...r.getPropagationContext(),
                            ...p.getPropagationContext()
                        };
                        h = C({
                            traceId: a,
                            parentSpanId: c,
                            ...j
                        }, p, d), b && (0, u.m)(h, b)
                    }
                    return (0, v.h)(h), (0, z.q)(h, p, r), h
                }({
                    parentSpan: g,
                    spanArguments: c,
                    forceTransaction: d,
                    scope: b
                })
            })
        }], 929559);
        var E = a.i(53341),
            F = a.i(669043),
            G = a.i(284207);

        function H(a) {
            return new J(b => {
                b(a)
            })
        }

        function I(a) {
            return new J((b, c) => {
                c(a)
            })
        }
        class J {
            then(a, b) {
                return new J((c, d) => {
                    this._handlers.push([!1, b => {
                        if (a) try {
                            c(a(b))
                        } catch (a) {
                            d(a)
                        } else c(b)
                    }, a => {
                        if (b) try {
                            c(b(a))
                        } catch (a) {
                            d(a)
                        } else d(a)
                    }]), this._executeHandlers()
                })
            } catch (a) {
                return this.then(a => a, a)
            } finally(a) {
                return new J((b, c) => {
                    let d, e;
                    return this.then(b => {
                        e = !1, d = b, a && a()
                    }, b => {
                        e = !0, d = b, a && a()
                    }).then(() => {
                        e ? c(d) : b(d)
                    })
                })
            }
            _executeHandlers() {
                if (0 === this._state) return;
                let a = this._handlers.slice();
                this._handlers = [], a.forEach(a => {
                    a[0] || (1 === this._state && a[1](this._value), 2 === this._state && a[2](this._value), a[0] = !0)
                })
            }
            _runExecutor(a) {
                let b = (a, b) => {
                        if (0 === this._state) {
                            if ((0, E.l)(b)) return void b.then(c, d);
                            this._state = a, this._value = b, this._executeHandlers()
                        }
                    },
                    c = a => {
                        b(1, a)
                    },
                    d = a => {
                        b(2, a)
                    };
                try {
                    a(c, d)
                } catch (a) {
                    d(a)
                }
            }
            constructor(a) {
                this._state = 0, this._handlers = [], this._runExecutor(a)
            }
        }
        a.s(["K", 0, I, "Y", 0, H], 147540);
        var K = a.i(778824);
        a.i(900403);
        var L = a.i(242734),
            M = a.i(521196),
            N = a.i(445228);

        function O(a, b) {
            var c, d, e, f, g, h, i, j;
            let k, l, m, {
                fingerprint: n,
                span: o,
                breadcrumbs: p,
                sdkProcessingMetadata: q
            } = b;
            (function(a, b) {
                let {
                    extra: c,
                    tags: d,
                    user: e,
                    contexts: f,
                    level: g,
                    transactionName: h
                } = b;
                Object.keys(c).length && (a.extra = {
                    ...c,
                    ...a.extra
                }), Object.keys(d).length && (a.tags = {
                    ...d,
                    ...a.tags
                }), Object.keys(e).length && (a.user = {
                    ...e,
                    ...a.user
                }), Object.keys(f).length && (a.contexts = {
                    ...f,
                    ...a.contexts
                }), g && (a.level = g), h && "transaction" !== a.type && (a.transaction = h)
            })(a, b), o && (c = a, d = o, c.contexts = {
                trace: (0, t.m)(d),
                ...c.contexts
            }, c.sdkProcessingMetadata = {
                dynamicSamplingContext: (0, u.O)(d),
                ...c.sdkProcessingMetadata
            }, k = (0, t.e)(d), (l = (0, t.l)(k).description) && !c.transaction && "transaction" === c.type && (c.transaction = l)), e = a, f = n, e.fingerprint = e.fingerprint ? Array.isArray(e.fingerprint) ? e.fingerprint : [e.fingerprint] : [], f && (e.fingerprint = e.fingerprint.concat(f)), e.fingerprint.length || delete e.fingerprint, g = a, h = p, m = [...g.breadcrumbs || [], ...h], g.breadcrumbs = m.length ? m : void 0, i = a, j = q, i.sdkProcessingMetadata = {
                ...i.sdkProcessingMetadata,
                ...j
            }
        }

        function P(a, b) {
            let {
                extra: c,
                tags: d,
                attributes: e,
                user: f,
                contexts: g,
                level: h,
                sdkProcessingMetadata: i,
                breadcrumbs: j,
                fingerprint: k,
                eventProcessors: l,
                attachments: m,
                propagationContext: n,
                transactionName: o,
                span: p
            } = b;
            Q(a, "extra", c), Q(a, "tags", d), Q(a, "attributes", e), Q(a, "user", f), Q(a, "contexts", g), a.sdkProcessingMetadata = (0, N.f)(a.sdkProcessingMetadata, i, 2), h && (a.level = h), o && (a.transactionName = o), p && (a.span = p), j.length && (a.breadcrumbs = [...a.breadcrumbs, ...j]), k.length && (a.fingerprint = [...a.fingerprint, ...k]), l.length && (a.eventProcessors = [...a.eventProcessors, ...l]), m.length && (a.attachments = [...a.attachments, ...m]), a.propagationContext = {
                ...a.propagationContext,
                ...n
            }
        }

        function Q(a, b, c) {
            a[b] = (0, N.f)(a[b], c, 1)
        }

        function R(a, b) {
            let c = (0, f.J)().getScopeData();
            return a && P(c, a.getScopeData()), b && P(c, b.getScopeData()), c
        }
        a.s(["Y", 0, O, "Z", 0, R], 310586);
        var S = a.i(182133),
            T = a.i(825142);

        function U(a) {
            if (a) {
                var b;
                return (b = a) instanceof K.f || "function" == typeof b || Object.keys(a).some(a => V.includes(a)) ? {
                    captureContext: a
                } : a
            }
        }
        let V = ["user", "level", "extra", "contexts", "tags", "fingerprint", "propagationContext"];

        function W() {
            let a = (0, f.V)(),
                b = (0, f.d)().getSession() || a.getSession();
            b && (0, h.n)(b), X(), a.setSession()
        }

        function X() {
            let a = (0, f.V)(),
                b = (0, f.l)(),
                c = a.getSession();
            c && b && b.captureSession(c)
        }
        a.s(["H", 0, function(a, f, h, i, j, k) {
            var m, n, o, p, q;
            let r, {
                    normalizeDepth: s = 3,
                    normalizeMaxBreadth: t = 1e3
                } = a,
                u = {
                    ...f,
                    event_id: f.event_id || h.event_id || (0, F.c)(),
                    timestamp: f.timestamp || (0, T.i)()
                },
                v = h.integrations || a.integrations.map(a => a.name);
            (function(a, b) {
                let {
                    environment: c,
                    release: d,
                    dist: e,
                    maxValueLength: f
                } = b;
                a.environment = a.environment || c || G.f, !a.release && d && (a.release = d), !a.dist && e && (a.dist = e);
                let g = a.request;
                if ((null == g ? void 0 : g.url) && f && (g.url = (0, S.k)(g.url, f)), f) {
                    var h, i;
                    null == (i = a.exception) || null == (h = i.values) || h.forEach(a => {
                        a.value && (a.value = (0, S.k)(a.value, f))
                    })
                }
            })(u, a), m = u, (n = v).length > 0 && (m.sdk = m.sdk || {}, m.sdk.integrations = [...m.sdk.integrations || [], ...n]), j && j.emit("applyFrameMetadata", f), void 0 === f.type && (o = u, r = function(a) {
                let f = L.f._sentryDebugIds,
                    g = L.f._debugIds;
                if (!f && !g) return {};
                let h = f ? Object.keys(f) : [],
                    i = g ? Object.keys(g) : [];
                if (e && h.length === c && i.length === d) return e;
                c = h.length, d = i.length, e = {}, b || (b = {});
                let j = (c, d) => {
                    for (let f of c) {
                        let c = d[f],
                            g = null == b ? void 0 : b[f];
                        if (g && e && c) e[g[0]] = c, b && (b[f] = [g[0], c]);
                        else if (c) {
                            let d = a(f);
                            for (let a = d.length - 1; a >= 0; a--) {
                                let g = d[a],
                                    h = null == g ? void 0 : g.filename;
                                if (h && e && b) {
                                    e[h] = c, b[f] = [h, c];
                                    break
                                }
                            }
                        }
                    }
                };
                return f && j(h, f), g && j(i, g), e
            }(a.stackParser), null == (q = o.exception) || null == (p = q.values) || p.forEach(a => {
                var b, c;
                null == (c = a.stacktrace) || null == (b = c.frames) || b.forEach(a => {
                    a.filename && (a.debug_id = r[a.filename])
                })
            }));
            let w = function(a, b) {
                if (!b) return a;
                let c = a ? a.clone() : new K.f;
                return c.update(b), c
            }(i, h.captureContext);
            h.mechanism && (0, F.o)(u, h.mechanism);
            let x = j ? j.getEventProcessors() : [],
                y = R(k, w),
                z = [...h.attachments || [], ...y.attachments];
            z.length && (h.attachments = z), O(u, y);
            let A = [...x, ...y.eventProcessors];
            return (h.data && !0 === h.data.__sentry__ ? H(u) : function(a, b, c) {
                let d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : 0;
                try {
                    let e = function a(b, c, d, e) {
                        let f = d[e];
                        if (!b || !f) return b;
                        let h = f({
                            ...b
                        }, c);
                        return (g.f && null === h && l.h.log('Event processor "'.concat(f.id || "?", '" dropped event')), (0, E.l)(h)) ? h.then(b => a(b, c, d, e + 1)) : a(h, c, d, e + 1)
                    }(b, c, a, d);
                    return (0, E.l)(e) ? e : H(e)
                } catch (a) {
                    return I(a)
                }
            }(A, u, h)).then(a => (a && function(a) {
                var b, c;
                let d = {};
                if (null == (c = a.exception) || null == (b = c.values) || b.forEach(a => {
                        var b, c;
                        null == (c = a.stacktrace) || null == (b = c.frames) || b.forEach(a => {
                            a.debug_id && (a.abs_path ? d[a.abs_path] = a.debug_id : a.filename && (d[a.filename] = a.debug_id), delete a.debug_id)
                        })
                    }), 0 === Object.keys(d).length) return;
                a.debug_meta = a.debug_meta || {}, a.debug_meta.images = a.debug_meta.images || [];
                let e = a.debug_meta.images;
                Object.entries(d).forEach(a => {
                    let [b, c] = a;
                    e.push({
                        type: "sourcemap",
                        code_file: b,
                        debug_id: c
                    })
                })
            }(a), "number" == typeof s && s > 0) ? function(a, b, c) {
                var d, e;
                if (!a) return null;
                let f = {
                    ...a,
                    ...a.breadcrumbs && {
                        breadcrumbs: a.breadcrumbs.map(a => ({
                            ...a,
                            ...a.data && {
                                data: (0, M.S)(a.data, b, c)
                            }
                        }))
                    },
                    ...a.user && {
                        user: (0, M.S)(a.user, b, c)
                    },
                    ...a.contexts && {
                        contexts: (0, M.S)(a.contexts, b, c)
                    },
                    ...a.extra && {
                        extra: (0, M.S)(a.extra, b, c)
                    }
                };
                return (null == (d = a.contexts) ? void 0 : d.trace) && f.contexts && (f.contexts.trace = a.contexts.trace, a.contexts.trace.data && (f.contexts.trace.data = (0, M.S)(a.contexts.trace.data, b, c))), a.spans && (f.spans = a.spans.map(a => ({
                    ...a,
                    ...a.data && {
                        data: (0, M.S)(a.data, b, c)
                    }
                }))), (null == (e = a.contexts) ? void 0 : e.flags) && f.contexts && (f.contexts.flags = (0, M.S)(a.contexts.flags, 3, c)), f
            }(a, s, t) : a)
        }, "a", 0, U], 351591), a.s(["A", 0, function(a) {
            (0, f.V)().addEventProcessor(a)
        }, "B", 0, function() {
            let a = (0, f.l)();
            return (null == a ? void 0 : a.getOptions().enabled) !== !1 && !!(null == a ? void 0 : a.getTransport())
        }, "L", 0, function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
            a ? W() : X()
        }, "M", 0, function(a) {
            let b = (0, f.V)(),
                {
                    user: c
                } = R(b, (0, f.d)()),
                {
                    userAgent: d
                } = L.f.navigator || {},
                e = (0, h.r)({
                    user: c,
                    ...d && {
                        userAgent: d
                    },
                    ...a
                }),
                g = b.getSession();
            return (null == g ? void 0 : g.status) === "ok" && (0, h.d)(g, {
                status: "exited"
            }), W(), b.setSession(e), e
        }, "T", 0, function(a, b) {
            let c = "string" == typeof b ? b : void 0,
                d = "string" != typeof b ? {
                    captureContext: b
                } : void 0;
            return (0, f.d)().captureMessage(a, c, d)
        }, "d", 0, function() {
            return (0, f.V)().lastEventId()
        }, "f", 0, function(a, b) {
            return (0, f.d)().captureEvent(a, b)
        }, "g", 0, function(a, b) {
            (0, f.V)().setContext(a, b)
        }, "y", 0, function(a, b) {
            return (0, f.d)().captureException(a, U(b))
        }, "z", 0, function(a, b) {
            (0, f.V)().setTag(a, b)
        }], 209754)
    }, 570326, a => {
        var b = a.i(33098),
            c = a.i(973716),
            d = a.i(706854);
        a.s(["h", 0, function(a) {
            if (!b.f) return;
            let {
                description: e = "< unknown name >",
                op: f = "< unknown op >",
                parent_span_id: g
            } = (0, d.l)(a), {
                spanId: h
            } = a.spanContext(), i = (0, d.S)(a), j = (0, d.e)(a), k = j === a, l = "[Tracing] Starting ".concat(i ? "sampled" : "unsampled", " ").concat(k ? "root " : "", "span"), m = ["op: ".concat(f), "name: ".concat(e), "ID: ".concat(h)];
            if (g && m.push("parent ID: ".concat(g)), !k) {
                let {
                    op: a,
                    description: b
                } = (0, d.l)(j);
                m.push("root ID: ".concat(j.spanContext().spanId)), a && m.push("root op: ".concat(a)), b && m.push("root description: ".concat(b))
            }
            c.h.log("".concat(l, "\n  ").concat(m.join("\n  ")))
        }, "j", 0, function(a) {
            if (!b.f) return;
            let {
                description: e = "< unknown name >",
                op: f = "< unknown op >"
            } = (0, d.l)(a), {
                spanId: g
            } = a.spanContext(), h = (0, d.e)(a) === a, i = '[Tracing] Finishing "'.concat(f, '" ').concat(h ? "root " : "", 'span "').concat(e, '" with ID ').concat(g);
            c.h.log(i)
        }])
    }, 624695, a => {
        var b = a.i(33098),
            c = a.i(750672),
            d = a.i(973716),
            e = a.i(706854);
        a.s(["Y", 0, function(a, f, g) {
            let h = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : (0, e.j)(),
                i = h && (0, e.e)(h);
            i && (b.f && d.h.log("[Measurement] Setting measurement on root span: ".concat(a, " = ").concat(f, " ").concat(g)), i.addEvent(a, {
                [c.x]: f,
                [c.B]: g
            }))
        }, "t", 0, function(a) {
            if (!a || 0 === a.length) return;
            let b = {};
            return a.forEach(a => {
                let d = a.attributes || {},
                    e = d[c.B],
                    f = d[c.x];
                "string" == typeof e && "number" == typeof f && (b[a.name] = {
                    value: f,
                    unit: e
                })
            }), b
        }])
    }, 538392, a => {
        var b = a.i(33098),
            c = a.i(973716),
            d = a.i(191329),
            e = a.i(236716);
        a.s(["f", 0, function(a, f, g) {
            let h, i;
            if (!(0, d.f)(a)) return [!1];
            "function" == typeof a.tracesSampler ? (h = a.tracesSampler({
                ...f,
                inheritOrSampleWith: a => "number" == typeof f.parentSampleRate ? f.parentSampleRate : "boolean" == typeof f.parentSampled ? Number(f.parentSampled) : a
            }), i = !0) : void 0 !== f.parentSampled ? h = f.parentSampled : void 0 !== a.tracesSampleRate && (h = a.tracesSampleRate, i = !0);
            let j = (0, e.f)(h);
            if (void 0 === j) return b.f && c.h.warn("[Tracing] Discarding root span because of invalid sample rate. Sample rate must be a boolean or a number between 0 and 1. Got ".concat(JSON.stringify(h), " of type ").concat(JSON.stringify(typeof h), ".")), [!1];
            if (!j) return b.f && c.h.log("[Tracing] Discarding transaction because ".concat("function" == typeof a.tracesSampler ? "tracesSampler returned 0 or false" : "a negative sampling decision was inherited or tracesSampleRate is set to 0")), [!1, j, i];
            let k = g < j;
            return !k && b.f && c.h.log("[Tracing] Discarding transaction because it's not included in the random sample (sampling rate = ".concat(Number(h), ")")), [k, j, i]
        }])
    }, 774959, 633015, 521196, 322375, 284612, a => {
        var b = a.i(329282),
            c = a.i(706854);
        a.s(["f", 0, class {
            spanContext() {
                return {
                    spanId: this._spanId,
                    traceId: this._traceId,
                    traceFlags: c.i
                }
            }
            end(a) {}
            setAttribute(a, b) {
                return this
            }
            setAttributes(a) {
                return this
            }
            setStatus(a) {
                return this
            }
            updateName(a) {
                return this
            }
            isRecording() {
                return !1
            }
            addEvent(a, b, c) {
                return this
            }
            addLink(a) {
                return this
            }
            addLinks(a) {
                return this
            }
            recordException(a, b) {}
            constructor(a = {}) {
                this._traceId = a.traceId || (0, b.u)(), this._spanId = a.spanId || (0, b.d)(), this.dropReason = a.dropReason
            }
        }], 774959);
        var d = a.i(439470),
            e = a.i(506929);

        function f(a) {
            return !!a && "function" == typeof a && "_streamed" in a && !!a._streamed
        }
        a.s(["f", 0, f], 633015);
        var g = a.i(589699),
            h = a.i(813705),
            i = a.i(53341);
        let j = Symbol.for("sentry.skipNormalization"),
            k = Symbol.for("sentry.overrideNormalizationDepth");
        var l = a.i(900403);

        function m(b) {
            let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 100,
                d = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 1 / 0;
            try {
                return function b(c, d) {
                    let f, g, h = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 1 / 0,
                        m = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : 1 / 0,
                        n = arguments.length > 4 && void 0 !== arguments[4] ? arguments[4] : (f = new WeakSet, [function(a) {
                            return !!f.has(a) || (f.add(a), !1)
                        }, function(a) {
                            f.delete(a)
                        }]),
                        [o, p] = n;
                    if (null == d || ["boolean", "string"].includes(typeof d) || "number" == typeof d && Number.isFinite(d)) return d;
                    let q = function(b, c) {
                        try {
                            var d;
                            let e;
                            if ("domain" === b && c && "object" == typeof c && c._events) return "[Domain]";
                            if ("domainEmitter" === b) return "[DomainEmitter]";
                            if (c === a.g) return "[Global]";
                            if ("u" > typeof window && c === window) return "[Window]";
                            if ("u" > typeof document && c === document) return "[Document]";
                            if ((0, i.c)(c)) return (0, l.f)(c);
                            if ((0, i.f)(c)) return "[SyntheticEvent]";
                            if ("number" == typeof c && !Number.isFinite(c)) return "[".concat(c, "]");
                            if ("function" == typeof c) return "[Function: ".concat((0, l.n)(c), "]");
                            if ("symbol" == typeof c) return "[".concat(String(c), "]");
                            if ("bigint" == typeof c) return "[BigInt: ".concat(String(c), "]");
                            let f = (d = c, e = Object.getPrototypeOf(d), (null == e ? void 0 : e.constructor) ? e.constructor.name : "null prototype");
                            if (/^HTML(\w*)Element$/.test(f)) return "[HTMLElement: ".concat(f, "]");
                            return "[object ".concat(f, "]")
                        } catch (a) {
                            return "**non-serializable** (".concat(a, ")")
                        }
                    }(c, d);
                    if (!q.startsWith("[object ")) return q;
                    if (d[j]) return d;
                    let r = (g = d[k], "number" == typeof g ? g : void 0),
                        s = void 0 !== r ? r : h;
                    if (0 === s) return q.replace("object ", "");
                    if (o(d)) return "[Circular ~]";
                    if (d && "function" == typeof d.toJSON) try {
                        let a = d.toJSON();
                        return b("", a, s - 1, m, n)
                    } catch (a) {}
                    let t = Array.isArray(d) ? [] : {},
                        u = 0,
                        v = (0, e.F)(d);
                    for (let a in v) {
                        if (!Object.prototype.hasOwnProperty.call(v, a)) continue;
                        if (u >= m) {
                            t[a] = "[MaxProperties ~]";
                            break
                        }
                        let c = v[a];
                        t[a] = b(a, c, s - 1, m, n), u++
                    }
                    return p(d), t
                }("", b, c, d)
            } catch (a) {
                return {
                    ERROR: "**non-serializable** (".concat(a, ")")
                }
            }
        }
        a.s(["B", 0, function a(b) {
            let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 3,
                d = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 102400,
                e = m(b, c);
            return ~-encodeURI(JSON.stringify(e)).split(/%..|./).length > d ? a(b, c - 1, d) : e
        }, "S", 0, m], 521196);
        var n = a.i(242734);

        function o(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [];
            return [a, b]
        }

        function p(a, b) {
            for (let c of a[1]) {
                let a = c[0].type;
                if (b(c, a)) return !0
            }
            return !1
        }

        function q(a) {
            let b = (0, h.y)(n.f);
            return b.encodePolyfill ? b.encodePolyfill(a) : new TextEncoder().encode(a)
        }

        function r(a) {
            return [{
                type: "span"
            }, a]
        }
        let s = {
            sessions: "session",
            event: "error",
            client_report: "internal",
            user_report: "default",
            profile_chunk: "profile",
            replay_event: "replay",
            replay_recording: "replay",
            check_in: "monitor",
            raw_security: "security",
            log: "log_item",
            trace_metric: "metric"
        };

        function t(a) {
            if (!(null == a ? void 0 : a.sdk)) return;
            let {
                name: b,
                version: c
            } = a.sdk;
            return {
                name: b,
                version: c
            }
        }

        function u(a, b, c, d) {
            var e;
            let f = null == (e = a.sdkProcessingMetadata) ? void 0 : e.dynamicSamplingContext;
            return {
                event_id: a.event_id,
                sent_at: new Date().toISOString(),
                ...b && {
                    sdk: b
                },
                ...!!c && d && {
                    dsn: (0, g._)(d)
                },
                ...f && {
                    trace: f
                }
            }
        }
        a.s(["E", 0, p, "H", 0, o, "Q", 0, function(a, b) {
            return p(a, (a, c) => b.includes(c))
        }, "S", 0, function(a, b) {
            let [c, d] = a;
            return [c, [...d, b]]
        }, "X", 0, t, "h", 0, function(a) {
            return a in s ? s[a] : a
        }, "i", 0, function(a) {
            let b = "string" == typeof a.data ? q(a.data) : a.data;
            return [{
                type: "attachment",
                length: b.length,
                filename: a.filename,
                content_type: a.contentType,
                attachment_type: a.attachmentType
            }, b]
        }, "k", 0, function(a) {
            let [b, c] = a, d = JSON.stringify(b);

            function e(a) {
                "string" == typeof d ? d = "string" == typeof a ? d + a : [q(d), a] : d.push("string" == typeof a ? q(a) : a)
            }
            for (let a of c) {
                let [b, c] = a;
                if (e("\n".concat(JSON.stringify(b), "\n")), "string" == typeof c || c instanceof Uint8Array) e(c);
                else {
                    let a;
                    try {
                        a = JSON.stringify(c)
                    } catch (b) {
                        a = JSON.stringify(m(c))
                    }
                    e(a)
                }
            }
            return "string" == typeof d ? d : function(a) {
                let b = new Uint8Array(a.reduce((a, b) => a + b.length, 0)),
                    c = 0;
                for (let d of a) b.set(d, c), c += d.length;
                return b
            }(d)
        }, "q", 0, r, "w", 0, u], 322375);
        var v = a.i(334006);
        a.s(["D", 0, function(a, b, c, d) {
            let e = t(c),
                f = a.type && "replay_event" !== a.type ? a.type : "event";
            ! function(a, b) {
                var c, d, e, f;
                if (!b) return;
                let g = a.sdk || {};
                a.sdk = {
                    ...g,
                    name: g.name || b.name,
                    version: g.version || b.version,
                    integrations: [...(null == (c = a.sdk) ? void 0 : c.integrations) || [], ...b.integrations || []],
                    packages: [...(null == (d = a.sdk) ? void 0 : d.packages) || [], ...b.packages || []],
                    settings: (null == (e = a.sdk) ? void 0 : e.settings) || b.settings ? {
                        ...null == (f = a.sdk) ? void 0 : f.settings,
                        ...b.settings
                    } : void 0
                }
            }(a, null == c ? void 0 : c.sdk);
            let g = u(a, e, d, b);
            return delete a.sdkProcessingMetadata, o(g, [
                [{
                    type: f
                }, a]
            ])
        }, "E", 0, function(a, b, c, d) {
            let e = t(c);
            return o({
                sent_at: new Date().toISOString(),
                ...e && {
                    sdk: e
                },
                ...!!d && b && {
                    dsn: (0, g._)(b)
                }
            }, ["aggregates" in a ? [{
                type: "sessions"
            }, a] : [{
                type: "session"
            }, a.toJSON()]])
        }, "l", 0, function(a, b) {
            let e = (0, d.O)(a[0]),
                h = null == b ? void 0 : b.getDsn(),
                i = null == b ? void 0 : b.getOptions().tunnel,
                j = {
                    sent_at: new Date().toISOString(),
                    ...!!e.trace_id && !!e.public_key && {
                        trace: e
                    },
                    ...!!i && h && {
                        dsn: (0, g._)(h)
                    }
                },
                {
                    beforeSendSpan: k,
                    ignoreSpans: l
                } = (null == b ? void 0 : b.getOptions()) || {},
                m = (null == l ? void 0 : l.length) ? a.filter(a => {
                    let b = (0, c.l)(a);
                    return !(0, v.s)({
                        description: b.description,
                        op: b.op,
                        attributes: b.data
                    }, l)
                }) : a,
                n = a.length - m.length;
            n && (null == b || b.recordDroppedEvent("before_send", "span", n));
            let p = k ? a => {
                    let b = (0, c.l)(a),
                        d = f(k) ? b : k(b);
                    return d || ((0, c.x)(), b)
                } : c.l,
                q = [];
            for (let a of m) {
                let b = p(a);
                b && q.push(r(b))
            }
            return o(j, q)
        }], 284612)
    }, 882086, a => {
        var b = a.i(505099),
            c = a.i(33098),
            d = a.i(284612),
            e = a.i(750672),
            f = a.i(973716),
            g = a.i(329282),
            h = a.i(706854),
            i = a.i(825142),
            j = a.i(439470),
            k = a.i(570326),
            l = a.i(624695),
            m = a.i(603820),
            n = a.i(650220);

        function o(a) {
            return a && "number" == typeof a || a instanceof Date || Array.isArray(a)
        }

        function p(a) {
            return !!a.start_timestamp && !!a.timestamp && !!a.span_id && !!a.trace_id
        }
        a.s(["f", 0, class a {
            addLink(a) {
                return this._links ? this._links.push(a) : this._links = [a], this
            }
            addLinks(a) {
                return this._links ? this._links.push(...a) : this._links = a, this
            }
            recordException(a, b) {}
            spanContext() {
                let {
                    _spanId: a,
                    _traceId: b,
                    _sampled: c
                } = this;
                return {
                    spanId: a,
                    traceId: b,
                    traceFlags: c ? h.n : h.i
                }
            }
            setAttribute(a, b) {
                return void 0 === b ? delete this._attributes[a] : this._attributes[a] = b, this
            }
            setAttributes(a) {
                return Object.keys(a).forEach(b => this.setAttribute(b, a[b])), this
            }
            updateStartTime(a) {
                this._startTime = (0, h.k)(a)
            }
            setStatus(a) {
                return this._status = a, this
            }
            updateName(a) {
                return this._name = a, this.setAttribute(e.U, "custom"), this
            }
            end(a) {
                this._endTime || (this._endTime = (0, h.k)(a), (0, k.j)(this), this._onSpanEnded())
            }
            getSpanJSON() {
                return {
                    data: this._attributes,
                    description: this._name,
                    op: this._attributes[e.o],
                    parent_span_id: this._parentSpanId,
                    span_id: this._spanId,
                    start_timestamp: this._startTime,
                    status: (0, h.M)(this._status),
                    timestamp: this._endTime,
                    trace_id: this._traceId,
                    origin: this._attributes[e.u],
                    profile_id: this._attributes[e.q],
                    exclusive_time: this._attributes[e._],
                    measurements: (0, l.t)(this._events),
                    is_segment: this._isStandaloneSpan && (0, h.e)(this) === this || void 0,
                    segment_id: this._isStandaloneSpan ? (0, h.e)(this).spanContext().spanId : void 0,
                    links: (0, h.Q)(this._links)
                }
            }
            getStreamedSpanJSON() {
                var a, b;
                return {
                    name: null != (a = this._name) ? a : "",
                    span_id: this._spanId,
                    trace_id: this._traceId,
                    parent_span_id: this._parentSpanId,
                    start_timestamp: this._startTime,
                    end_timestamp: null != (b = this._endTime) ? b : this._startTime,
                    is_segment: this._isStandaloneSpan || this === (0, h.e)(this),
                    status: (0, h.C)(this._status),
                    attributes: this._attributes,
                    links: (0, h.E)(this._links)
                }
            }
            isRecording() {
                return !this._endTime && !!this._sampled
            }
            addEvent(a, b, d) {
                c.f && f.h.log("[Tracing] Adding an event to span:", a);
                let e = o(b) ? b : d || (0, i.R)(),
                    g = o(b) ? {} : b || {},
                    j = {
                        name: a,
                        time: (0, h.k)(e),
                        attributes: g
                    };
                return this._events.push(j), this
            }
            isStandaloneSpan() {
                return !!this._isStandaloneSpan
            }
            _onSpanEnded() {
                let a = (0, b.l)();
                if (a && (a.emit("spanEnd", this), this._isStandaloneSpan || a.emit("afterSpanEnd", this)), !(this._isStandaloneSpan || this === (0, h.e)(this))) return;
                if (this._isStandaloneSpan) return void(this._sampled ? function(a) {
                    let c = (0, b.l)();
                    if (!c) return;
                    let d = a[1];
                    d && 0 !== d.length ? c.sendEnvelope(a) : c.recordDroppedEvent("before_send", "span")
                }((0, d.l)([this], a)) : (c.f && f.h.log("[Tracing] Discarding standalone span because its trace was not chosen to be sampled."), a && a.recordDroppedEvent("sample_rate", "span")));
                if (a && (0, m.f)(a)) return void a.emit("afterSegmentSpanEnd", this);
                let e = this._convertSpanToTransaction();
                e && ((0, n.C)(this).scope || (0, b.d)()).captureEvent(e)
            }
            _convertSpanToTransaction() {
                var b;
                if (!p((0, h.l)(this))) return;
                this._name || (c.f && f.h.warn("Transaction has no name, falling back to `<unlabeled transaction>`."), this._name = "<unlabeled transaction>");
                let {
                    scope: d,
                    isolationScope: g
                } = (0, n.C)(this), i = null == d || null == (b = d.getScopeData().sdkProcessingMetadata) ? void 0 : b.normalizedRequest;
                if (!0 !== this._sampled) return;
                let k = (0, h.D)(this).filter(b => {
                        var c;
                        return b !== this && !((c = b) instanceof a && c.isStandaloneSpan())
                    }).map(a => (0, h.l)(a)).filter(p),
                    m = this._attributes[e.U];
                delete this._attributes[e.j];
                let o = !1;
                k.forEach(a => {
                    var b;
                    delete a.data[e.j], (null == (b = a.op) ? void 0 : b.startsWith("gen_ai.")) && (o = !0)
                });
                let q = {
                        contexts: {
                            trace: (0, h.K)(this)
                        },
                        spans: k.length > 1e3 ? k.sort((a, b) => a.start_timestamp - b.start_timestamp).slice(0, 1e3) : k,
                        start_timestamp: this._startTime,
                        timestamp: this._endTime,
                        transaction: this._name,
                        type: "transaction",
                        sdkProcessingMetadata: {
                            capturedSpanScope: d,
                            capturedSpanIsolationScope: g,
                            dynamicSamplingContext: (0, j.O)(this),
                            hasGenAiSpans: o
                        },
                        request: i,
                        ...m && {
                            transaction_info: {
                                source: m
                            }
                        }
                    },
                    r = (0, l.t)(this._events);
                return r && Object.keys(r).length && (c.f && f.h.log("[Measurements] Adding measurements to transaction event", JSON.stringify(r, void 0, 2)), q.measurements = r), q
            }
            constructor(a = {}) {
                this._traceId = a.traceId || (0, g.u)(), this._spanId = a.spanId || (0, g.d)(), this._startTime = a.startTimestamp || (0, i.R)(), this._links = a.links, this._attributes = {}, this.setAttributes({
                    [e.u]: "manual",
                    [e.o]: a.op,
                    ...a.attributes
                }), this._name = a.name, a.parentSpanId && (this._parentSpanId = a.parentSpanId), "sampled" in a && (this._sampled = a.sampled), a.endTimestamp && (this._endTime = a.endTimestamp), this._events = [], this._isStandaloneSpan = a.isStandalone, this._endTime && this._onSpanEnded()
            }
        }])
    }, 603820, a => {
        a.s(["f", 0, function(a) {
            return "stream" === a.getOptions().traceLifecycle
        }])
    }, 179423, a => {
        var b = a.i(33098),
            c = a.i(973716),
            d = a.i(53341);
        let e = "sentry-";

        function f(a) {
            if (a && ((0, d.Z)(a) || Array.isArray(a))) return Array.isArray(a) ? a.reduce((a, b) => (Object.entries(g(b)).forEach(b => {
                let [c, d] = b;
                a[c] = d
            }), a), {}) : g(a)
        }

        function g(a) {
            return a.split(",").map(a => {
                let b = a.indexOf("=");
                return -1 === b ? [] : [a.slice(0, b), a.slice(b + 1)].map(a => {
                    try {
                        return decodeURIComponent(a.trim())
                    } catch (a) {
                        return
                    }
                })
            }).reduce((a, b) => {
                let [c, d] = b;
                return c && d && (a[c] = d), a
            }, {})
        }
        a.s(["N", 0, function(a) {
            if (a) {
                var d = Object.entries(a).reduce((a, b) => {
                    let [c, d] = b;
                    return d && (a["".concat(e).concat(c)] = d), a
                }, {});
                return 0 !== Object.keys(d).length ? Object.entries(d).reduce((a, d, e) => {
                    let [f, g] = d, h = "".concat(encodeURIComponent(f), "=").concat(encodeURIComponent(g)), i = 0 === e ? h : "".concat(a, ",").concat(h);
                    return i.length > 8192 ? (b.f && c.h.warn("Not adding key: ".concat(f, " with val: ").concat(g, " to baggage header due to exceeding baggage size limits.")), a) : i
                }, "") : void 0
            }
        }, "O", 0, f, "T", 0, function(a) {
            let b = f(a);
            if (!b) return;
            let c = Object.entries(b).reduce((a, b) => {
                let [c, d] = b;
                return c.startsWith(e) && (a[c.slice(e.length)] = d), a
            }, {});
            return Object.keys(c).length > 0 ? c : void 0
        }, "p", 0, e])
    }, 589699, a => {
        var b = a.i(33098),
            c = a.i(973716);
        let d = /^o(\d+)\./,
            e = /^(?:(\w+):)\/\/(?:(\w+)(?::(\w+)?)?@)((?:\[[:.%\w]+\]|[\w.-]+))(?::(\d+))?\/(.+)/;

        function f(a) {
            let b = e.exec(a);
            if (!b) return void(0, c.D)(() => {
                console.error("Invalid Sentry Dsn: ".concat(a))
            });
            let [d, f, h = "", i = "", j = "", k = ""] = b.slice(1), l = "", m = k, n = m.split("/");
            if (n.length > 1 && (l = n.slice(0, -1).join("/"), m = n.pop()), m) {
                let a = m.match(/^\d+/);
                a && (m = a[0])
            }
            return g({
                host: i,
                pass: h,
                path: l,
                projectId: m,
                port: j,
                protocol: d,
                publicKey: f
            })
        }

        function g(a) {
            return {
                protocol: a.protocol,
                publicKey: a.publicKey || "",
                pass: a.pass || "",
                host: a.host,
                port: a.port || "",
                path: a.path || "",
                projectId: a.projectId
            }
        }
        a.s(["T", 0, function(a) {
            let b, c = a.getOptions(),
                {
                    host: e
                } = a.getDsn() || {};
            if (c.orgId) b = String(c.orgId);
            else {
                let a;
                e && (b = null == (a = e.match(d)) ? void 0 : a[1])
            }
            return b
        }, "_", 0, function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                {
                    host: c,
                    path: d,
                    pass: e,
                    port: f,
                    projectId: g,
                    protocol: h,
                    publicKey: i
                } = a;
            return "".concat(h, "://").concat(i).concat(b && e ? ":".concat(e) : "") + "@".concat(c).concat(f ? ":".concat(f) : "", "/").concat(d ? "".concat(d, "/") : d).concat(g)
        }, "o", 0, f, "p", 0, function(a) {
            let d = "string" == typeof a ? f(a) : g(a);
            if (d && function(a) {
                    if (!b.f) return !0;
                    let {
                        port: d,
                        projectId: e,
                        protocol: f
                    } = a;
                    return !["protocol", "publicKey", "host", "projectId"].find(b => !a[b] && (c.h.error("Invalid Sentry Dsn: ".concat(b, " missing")), !0)) && (e.match(/^\d+$/) ? "http" !== f && "https" !== f ? (c.h.error("Invalid Sentry Dsn: Invalid protocol ".concat(f)), !1) : !(d && isNaN(parseInt(d, 10))) || (c.h.error("Invalid Sentry Dsn: Invalid port ".concat(d)), !1) : (c.h.error("Invalid Sentry Dsn: Invalid projectId ".concat(e)), !1))
                }(d)) return d
        }])
    }, 423703, a => {
        var b = a.i(709660),
            c = a.i(53341);
        a.s(["f", 0, function(a, d) {
            var e, f, g, h;
            let i, j = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : () => {},
                k = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : () => {};
            try {
                i = a()
            } catch (a) {
                throw d(a), j(), a
            }
            return e = i, f = d, g = j, h = k, (0, c.l)(e) ? (0, b.f)(e, a => {
                g(), h(a)
            }, a => {
                f(a), g()
            }) : (g(), h(e), e)
        }])
    }, 191329, 334006, a => {
        var b = a.i(505099);
        a.s(["f", 0, function(a) {
            var c;
            if ("boolean" == typeof __SENTRY_TRACING__ && !__SENTRY_TRACING__) return !1;
            let d = a || (null == (c = (0, b.l)()) ? void 0 : c.getOptions());
            return !!d && (null != d.tracesSampleRate || !!d.tracesSampler)
        }], 191329);
        var c = a.i(33098),
            d = a.i(973716),
            e = a.i(182133);

        function f(a) {
            d.h.log("Ignoring span ".concat(a.op, " - ").concat(a.description, " because it matches `ignoreSpans`."))
        }
        a.s(["s", 0, function(a, b) {
            if (!(null == b ? void 0 : b.length)) return !1;
            for (let g of b) {
                var d;
                if ("string" == typeof(d = g) || d instanceof RegExp) {
                    if (a.description && (0, e.w)(a.description, g)) return c.f && f(a), !0;
                    continue
                }
                let b = !!g.attributes && Object.keys(g.attributes).length > 0;
                if (!g.name && !g.op && !b) continue;
                let h = !g.name || a.description && (0, e.w)(a.description, g.name),
                    i = !g.op || a.op && (0, e.w)(a.op, g.op),
                    j = !g.attributes || Object.entries(g.attributes).every(b => {
                        var c;
                        let [d, f] = b;
                        return function(a, b) {
                            return "string" == typeof a && ("string" == typeof b || b instanceof RegExp) ? (0, e.w)(a, b) : Array.isArray(a) && Array.isArray(b) ? a.length === b.length && a.every((a, c) => a === b[c]) : a === b
                        }(null == (c = a.attributes) ? void 0 : c[d], f)
                    });
                if (h && i && j) return c.f && f(a), !0
            }
            return !1
        }, "v", 0, function(a, b) {
            let c = b.parent_span_id,
                d = b.span_id;
            if (c)
                for (let b of a) b.parent_span_id === d && (b.parent_span_id = c)
        }], 334006)
    }, 236716, a => {
        a.s(["f", 0, function(a) {
            if ("boolean" == typeof a) return Number(a);
            let b = "string" == typeof a ? parseFloat(a) : a;
            if (!("number" != typeof b || isNaN(b)) && !(b < 0) && !(b > 1)) return b
        }])
    }, 706854, 445809, 284207, 439470, a => {
        var b = a.i(754177),
            c = a.i(531428),
            d = a.i(813705),
            e = a.i(505099),
            f = a.i(750672),
            g = a.i(27472),
            h = a.i(650220),
            i = a.i(506929),
            j = a.i(329282),
            k = a.i(825142),
            l = a.i(973716),
            m = a.i(179423),
            n = a.i(589699),
            o = a.i(236716),
            p = a.i(167178);
        let q = RegExp("^[ \\t]*([0-9a-f]{32})?-?([0-9a-f]{16})?-?([01])?[ \\t]*$");

        function r() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : (0, j.u)(),
                b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : (0, j.d)(),
                c = arguments.length > 2 ? arguments[2] : void 0,
                d = "";
            return void 0 !== c && (d = c ? "-1" : "-0"), "".concat(a, "-").concat(b).concat(d)
        }

        function s() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : (0, j.u)(),
                b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : (0, j.d)(),
                c = arguments.length > 2 ? arguments[2] : void 0;
            return "00-".concat(a, "-").concat(b, "-").concat(c ? "01" : "00")
        }
        a.s(["C", 0, function(a, b) {
            let c = function(a) {
                    let b;
                    if (!a) return;
                    let c = a.match(q);
                    if (c) return "1" === c[3] ? b = !0 : "0" === c[3] && (b = !1), {
                        traceId: c[1],
                        parentSampled: b,
                        parentSpanId: c[2]
                    }
                }(a),
                d = (0, m.T)(b);
            if (!(null == c ? void 0 : c.traceId)) return {
                traceId: (0, j.u)(),
                sampleRand: (0, p.T)()
            };
            let e = function(a, b) {
                let c = (0, o.f)(null == b ? void 0 : b.sample_rand);
                if (void 0 !== c) return c;
                let d = (0, o.f)(null == b ? void 0 : b.sample_rate);
                return d && (null == a ? void 0 : a.parentSampled) !== void 0 ? a.parentSampled ? (0, p.T)() * d : d + (0, p.T)() * (1 - d) : (0, p.T)()
            }(c, d);
            d && (d.sample_rand = e.toString());
            let {
                traceId: f,
                parentSpanId: g,
                parentSampled: h
            } = c;
            return {
                traceId: f,
                parentSpanId: g,
                sampled: h,
                dsc: d || {},
                sampleRand: e
            }
        }, "E", 0, function(a, b) {
            let c = (0, n.T)(a);
            return b && c && b !== c ? (l.h.log("Won't continue trace because org IDs don't match (incoming baggage: ".concat(b, ", SDK options: ").concat(c, ")")), !1) : !a.getOptions().strictTraceContinuation || (!b || !!c) && (!!b || !c) || (l.h.log("Starting a new trace because strict trace continuation is enabled but one org ID is missing (incoming baggage: ".concat(b, ", Sentry client: ").concat(c, ")")), !1)
        }, "J", 0, r, "v", 0, q, "z", 0, s], 445809);
        var t = a.i(46870);
        let u = !1;

        function v(a) {
            return a && a.length > 0 ? a.map(a => {
                let {
                    context: {
                        spanId: b,
                        traceId: c,
                        traceFlags: d,
                        ...e
                    },
                    attributes: f
                } = a;
                return {
                    span_id: b,
                    trace_id: c,
                    sampled: 1 === d,
                    attributes: f,
                    ...e
                }
            }) : void 0
        }

        function w(a) {
            return (null == a ? void 0 : a.length) ? a.map(a => {
                let {
                    context: {
                        spanId: b,
                        traceId: c,
                        traceFlags: d
                    },
                    attributes: e
                } = a;
                return {
                    span_id: b,
                    trace_id: c,
                    sampled: 1 === d,
                    attributes: e
                }
            }) : void 0
        }

        function x(a) {
            return "number" == typeof a ? y(a) : Array.isArray(a) ? a[0] + a[1] / 1e9 : a instanceof Date ? y(a.getTime()) : (0, k.R)()
        }

        function y(a) {
            return a > 0x2540be3ff ? a / 1e3 : a
        }

        function z(a) {
            if (C(a)) return a.getSpanJSON();
            let {
                spanId: b,
                traceId: c
            } = a.spanContext();
            if (B(a)) {
                let {
                    attributes: d,
                    startTime: e,
                    name: g,
                    endTime: h,
                    status: i,
                    links: j
                } = a;
                return {
                    span_id: b,
                    trace_id: c,
                    data: d,
                    description: g,
                    parent_span_id: A(a),
                    start_timestamp: x(e),
                    timestamp: x(h) || void 0,
                    status: E(i),
                    op: d[f.o],
                    origin: d[f.u],
                    links: v(j)
                }
            }
            return {
                span_id: b,
                trace_id: c,
                start_timestamp: 0,
                data: {}
            }
        }

        function A(a) {
            var b;
            return "parentSpanId" in a ? a.parentSpanId : "parentSpanContext" in a ? null == (b = a.parentSpanContext) ? void 0 : b.spanId : void 0
        }

        function B(a) {
            return !!a.attributes && !!a.startTime && !!a.name && !!a.endTime && !!a.status
        }

        function C(a) {
            return "function" == typeof a.getSpanJSON
        }

        function D(a) {
            let {
                traceFlags: b
            } = a.spanContext();
            return 1 === b
        }

        function E(a) {
            if (a && a.code !== g.s) return a.code === g.b ? "ok" : a.message || "internal_error"
        }

        function F(a) {
            return a && a.code !== g.b && a.code !== g.s && "cancelled" !== a.message ? "error" : "ok"
        }
        let G = "_sentryChildSpans",
            H = "_sentryRootSpan",
            I = J;

        function J(a) {
            return a[H] || a
        }
        a.s(["C", 0, F, "D", 0, function(a) {
            let b = new Set;
            return ! function a(c) {
                if (!b.has(c) && D(c))
                    for (let d of (b.add(c), c[G] ? Array.from(c[G]) : [])) a(d)
            }(a), Array.from(b)
        }, "E", 0, w, "K", 0, function(a) {
            let {
                spanId: b,
                traceId: c
            } = a.spanContext(), {
                data: d,
                op: e,
                parent_span_id: f,
                status: g,
                origin: h,
                links: i
            } = z(a);
            return {
                parent_span_id: f,
                span_id: b,
                trace_id: c,
                data: d,
                op: e,
                status: g,
                origin: h,
                links: i
            }
        }, "M", 0, E, "N", 0, function(a) {
            let {
                traceId: b,
                spanId: c
            } = a.spanContext();
            return r(b, c, D(a))
        }, "P", 0, function(a, b) {
            let c = a[H] || a;
            (0, i.O)(b, H, c), a[G] ? a[G].add(b) : (0, i.O)(a, G, new Set([b]))
        }, "Q", 0, v, "S", 0, D, "V", 0, function(a, b) {
            a[G] && a[G].delete(b)
        }, "Z", 0, function(a) {
            if (C(a)) return a.getStreamedSpanJSON();
            let {
                spanId: b,
                traceId: c
            } = a.spanContext();
            if (B(a)) {
                let {
                    attributes: d,
                    startTime: e,
                    name: f,
                    endTime: g,
                    status: h,
                    links: i
                } = a;
                return {
                    name: f,
                    span_id: b,
                    trace_id: c,
                    parent_span_id: A(a),
                    start_timestamp: x(e),
                    end_timestamp: x(g),
                    is_segment: a === J(a),
                    status: F(h),
                    attributes: d,
                    links: w(i)
                }
            }
            return {
                span_id: b,
                trace_id: c,
                start_timestamp: 0,
                name: "",
                end_timestamp: 0,
                status: "ok",
                is_segment: a === J(a)
            }
        }, "_", 0, J, "e", 0, I, "g", 0, function(a) {
            var b;
            return {
                ...a,
                attributes: (0, c.f)(a.attributes),
                links: null == (b = a.links) ? void 0 : b.map(a => ({
                    ...a,
                    attributes: (0, c.f)(a.attributes)
                }))
            }
        }, "i", 0, 0, "j", 0, function() {
            let a = (0, d.t)(),
                c = (0, b.f)(a);
            return c.getActiveSpan ? c.getActiveSpan() : (0, t.c)((0, e.d)())
        }, "k", 0, x, "l", 0, z, "m", 0, function(a) {
            let {
                spanId: b,
                traceId: c,
                isRemote: d
            } = a.spanContext(), e = d ? b : z(a).parent_span_id, f = (0, h.C)(a).scope;
            return {
                parent_span_id: e,
                span_id: d ? (null == f ? void 0 : f.getPropagationContext().propagationSpanId) || (0, j.d)() : b,
                trace_id: c
            }
        }, "n", 0, 1, "o", 0, function(a) {
            let {
                traceId: b,
                spanId: c
            } = a.spanContext();
            return s(b, c, D(a))
        }, "x", 0, function() {
            u || ((0, l.D)(() => {
                console.warn("[Sentry] Returning null from `beforeSendSpan` is disallowed. To drop certain spans, configure the respective integrations directly or use `ignoreSpans`.")
            }), u = !0)
        }], 706854);
        let K = "production";
        a.s(["f", 0, K], 284207);
        var L = a.i(191329);
        let M = "_frozenDsc";

        function N(a, b) {
            let c = b.getOptions(),
                {
                    publicKey: d
                } = b.getDsn() || {},
                e = {
                    environment: c.environment || K,
                    release: c.release,
                    public_key: d,
                    trace_id: a,
                    org_id: (0, n.T)(b)
                };
            return b.emit("createDsc", e), e
        }
        a.s(["H", 0, function(a, b) {
            let c = b.getPropagationContext();
            return c.dsc || N(c.traceId, a)
        }, "O", 0, function(a) {
            var b, c, d, g, i;
            let j = (0, e.l)();
            if (!j) return {};
            let k = I(a),
                l = z(k),
                n = l.data,
                o = k.spanContext().traceState,
                p = null != (b = null != (c = null == o ? void 0 : o.get("sentry.sample_rate")) ? c : n[f.s]) ? b : n[f.t];

            function q(a) {
                return ("number" == typeof p || "string" == typeof p) && (a.sample_rate = "".concat(p)), a
            }
            let r = k[M];
            if (r) return q(r);
            let s = null == o ? void 0 : o.get("sentry.dsc"),
                t = s && (0, m.T)(s);
            if (t) return q(t);
            let u = N(a.spanContext().traceId, j),
                v = null != (d = n[f.U]) ? d : n["sentry.span.source"],
                w = l.description;
            return "url" !== v && w && (u.transaction = w), (0, L.f)() && (u.sampled = String(D(k)), u.sample_rand = null != (g = null == o ? void 0 : o.get("sentry.sample_rand")) ? g : null == (i = (0, h.C)(k).scope) ? void 0 : i.getPropagationContext().sampleRand.toString()), q(u), j.emit("createDsc", u, k), u
        }, "m", 0, function(a, b) {
            (0, i.O)(a, M, b)
        }], 439470)
    }]);
})()

//# debugId=9718a9c7-9933-80c6-b7a8-5429aed1acd6
//# sourceMappingURL=1x9ipock0qnxa.js.map