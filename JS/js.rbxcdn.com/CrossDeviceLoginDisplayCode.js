! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "b28d6e8ecdd2e99198dd78133eb8c6180590a1c0"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "71e83241-0ec8-4982-9353-3d6140a8db6e", e._sentryDebugIdIdentifier = "sentry-dbid-71e83241-0ec8-4982-9353-3d6140a8db6e")
    } catch (e) {}
}(),
function() {
    "use strict";
    var e = {},
        t = {};

    function r(n) {
        var o = t[n];
        if (void 0 !== o) return o.exports;
        var i = t[n] = {
            exports: {}
        };
        return e[n](i, i.exports, r), i.exports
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
    }, r.ruid = "bundler=rspack@1.7.12";
    var n = window.ReactJSX,
        o = window.Roblox["core-scripts"].util.ready,
        i = r.n(o),
        a = window.Roblox["core-scripts"].react,
        c = window.Roblox,
        l = r.n(c),
        s = window.React,
        u = window.PropTypes,
        d = r.n(u),
        f = window.ReactUtilities,
        v = window.Roblox["core-scripts"].environmentUrls,
        p = window.CoreRobloxUtilities,
        h = window.ReactStyleGuide,
        y = window.Roblox["core-scripts"].http.http,
        b = v.EnvironmentUrls.apiGatewayUrl,
        m = ["alt_title", "alt_instruction", "alt_device_specific_instruction"],
        g = function(e) {
            return (null == e ? void 0 : e.status) === "Created" && !!e.code && !!e.privateKey
        };

    function w(e, t, r, n, o, i, a) {
        try {
            var c = e[i](a),
                l = c.value
        } catch (e) {
            r(e);
            return
        }
        c.done ? t(l) : Promise.resolve(l).then(n, o)
    }
    var x = function() {
            return y.post({
                retryable: !0,
                withCredentials: !0,
                url: "".concat(b, "/auth-token-service/v1/login/create")
            }).catch(function(e) {
                console.debug(e)
            })
        },
        j = "OpenCrossDeviceLoginDisplayCodeModal",
        S = function() {
            var e = {
                parameters: m.join(",")
            };
            return y.get({
                retryable: !0,
                withCredentials: !0,
                url: "".concat(b, "/product-experimentation-platform/v1/projects/1/layers/Website.Login.CrossDeviceLogin.DisplayCode/values")
            }, e).then(function(e) {
                return (null == e ? void 0 : e.data) ? e.data : Promise.reject()
            })
        };

    function I(e) {
        var t, r = e.code,
            o = e.qrUrl,
            i = e.translate,
            a = e.altTitle,
            c = e.altInstruction,
            l = e.altDeviceSpecificInstruction,
            s = c || i("Label.LoginInstructionsV2");
        return t = l ? (0, n.jsx)("div", {
            className: "cross-device-login-device-specific-instruction-text font-caption-header",
            dangerouslySetInnerHTML: {
                __html: "".concat(s, "<br>").concat(l)
            }
        }) : (0, n.jsx)("div", {
            className: "cross-device-login-instruction-text font-caption-header",
            dangerouslySetInnerHTML: {
                __html: "".concat(s, "<br>").concat(i("Label.LoginLocationV2"))
            }
        }), o ? (0, n.jsxs)("div", {
            children: [(0, n.jsx)("div", {
                children: (0, n.jsx)("b", {
                    children: i("Label.QrHeader")
                })
            }), (0, n.jsx)("img", {
                src: o,
                alt: "",
                className: "cross-device-login-display-qr-code-image",
                "data-testid": "cross-device-login-qr"
            }), (0, n.jsxs)("div", {
                className: "cross-device-login-instruction-text font-caption-header",
                "data-testid": "cross-device-login-instructions",
                children: [i("Label.QrInstructions"), (0, n.jsx)("br", {}), (0, n.jsx)("a", {
                    href: "https://en.help.roblox.com/hc/en-us/articles/360056582012",
                    target: "_blank",
                    rel: "noreferrer",
                    className: "text-link cross-device-login-instruction-text",
                    "data-testid": "cross-device-login-help",
                    children: (0, n.jsx)("u", {
                        children: i("Label.QrTroubleshooting")
                    })
                })]
            }), (0, n.jsx)("div", {
                className: "cross-device-login-qr-header-text",
                children: (0, n.jsx)("b", {
                    children: i("Label.CodeHeader")
                })
            }), (0, n.jsx)("div", {
                className: "font-title",
                "data-testid": "cross-device-login-code",
                children: r
            }), (0, n.jsx)("div", {
                className: "cross-device-login-instruction-text font-caption-header",
                children: t
            })]
        }) : (0, n.jsxs)("div", {
            children: [(0, n.jsx)("div", {
                className: "cross-device-login-display-code-modal-image"
            }), (0, n.jsx)("div", {
                className: "font-title",
                "data-testid": "cross-device-login-code",
                children: r
            }), (0, n.jsx)("div", {
                className: "cross-device-login-device-prompt-text font-header-2",
                children: a || i("Label.DevicePrompt")
            }), (0, n.jsx)("div", {
                className: "cross-device-login-instruction-text font-caption-header",
                children: t
            })]
        })
    }

    function P(e) {
        var t = e.accountName,
            r = e.accountPictureUrl,
            o = e.translate;
        return (0, n.jsx)("div", {
            children: (0, n.jsxs)("div", {
                children: [r ? (0, n.jsx)("img", {
                    className: "cross-device-login-avatar-thumbnail",
                    src: r,
                    alt: "ph-avatar-headshot"
                }) : (0, n.jsx)("div", {
                    className: "cross-device-login-display-code-modal-image cross-device-login-ph-avatar-image"
                }), (0, n.jsx)("div", {
                    className: "cross-device-login-device-prompt-text font-header-2",
                    children: o("Label.ConfirmOnDevice")
                }), (0, n.jsxs)("div", {
                    className: "cross-device-login-instruction-text font-caption-header",
                    children: [o("Label.WebLogginInAs"), " ", (0, n.jsxs)("span", {
                        children: [" ", t, " "]
                    })]
                })]
            })
        })
    }

    function C(e, t) {
        (null == t || t > e.length) && (t = e.length);
        for (var r = 0, n = Array(t); r < t; r++) n[r] = e[r];
        return n
    }

    function R(e, t, r, n, o, i, a) {
        try {
            var c = e[i](a),
                l = c.value
        } catch (e) {
            r(e);
            return
        }
        c.done ? t(l) : Promise.resolve(l).then(n, o)
    }

    function L(e, t) {
        return function(e) {
            if (Array.isArray(e)) return e
        }(e) || function(e, t) {
            var r, n, o = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
            if (null != o) {
                var i = [],
                    a = !0,
                    c = !1;
                try {
                    for (o = o.call(e); !(a = (r = o.next()).done) && (i.push(r.value), !t || i.length !== t); a = !0);
                } catch (e) {
                    c = !0, n = e
                } finally {
                    try {
                        a || null == o.return || o.return()
                    } finally {
                        if (c) throw n
                    }
                }
                return i
            }
        }(e, t) || function(e, t) {
            if (e) {
                if ("string" == typeof e) return C(e, t);
                var r = Object.prototype.toString.call(e).slice(8, -1);
                if ("Object" === r && e.constructor && (r = e.constructor.name), "Map" === r || "Set" === r) return Array.from(r);
                if ("Arguments" === r || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(r)) return C(e, t)
            }
        }(e, t) || function() {
            throw TypeError("Invalid attempt to destructure non-iterable instance.\\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }

    function D(e) {
        var t = e.show,
            r = e.onHide,
            o = e.code,
            i = e.qrUrl,
            a = e.accountName,
            c = e.accountPictureUrl,
            l = e.translate,
            u = L((0, s.useState)(""), 2),
            d = u[0],
            f = u[1],
            v = L((0, s.useState)(""), 2),
            p = v[0],
            m = v[1],
            g = L((0, s.useState)(""), 2),
            w = g[0],
            x = g[1];
        return (0, s.useEffect)(function() {
            var e;
            return (e = function() {
                var e, t, r;
                return function(e, t) {
                    var r, n, o, i = {
                            label: 0,
                            sent: function() {
                                if (1 & o[0]) throw o[1];
                                return o[1]
                            },
                            trys: [],
                            ops: []
                        },
                        a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                        c = Object.defineProperty;
                    return c(a, "next", {
                        value: l(0)
                    }), c(a, "throw", {
                        value: l(1)
                    }), c(a, "return", {
                        value: l(2)
                    }), "function" == typeof Symbol && c(a, Symbol.iterator, {
                        value: function() {
                            return this
                        }
                    }), a;

                    function l(c) {
                        return function(l) {
                            var s = [c, l];
                            if (r) throw TypeError("Generator is already executing.");
                            for (; a && (a = 0, s[0] && (i = 0)), i;) try {
                                if (r = 1, n && (o = 2 & s[0] ? n.return : s[0] ? n.throw || ((o = n.return) && o.call(n), 0) : n.next) && !(o = o.call(n, s[1])).done) return o;
                                switch (n = 0, o && (s = [2 & s[0], o.value]), s[0]) {
                                    case 0:
                                    case 1:
                                        o = s;
                                        break;
                                    case 4:
                                        return i.label++, {
                                            value: s[1],
                                            done: !1
                                        };
                                    case 5:
                                        i.label++, n = s[1], s = [0];
                                        continue;
                                    case 7:
                                        s = i.ops.pop(), i.trys.pop();
                                        continue;
                                    default:
                                        if (!(o = (o = i.trys).length > 0 && o[o.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                            i = 0;
                                            continue
                                        }
                                        if (3 === s[0] && (!o || s[1] > o[0] && s[1] < o[3])) {
                                            i.label = s[1];
                                            break
                                        }
                                        if (6 === s[0] && i.label < o[1]) {
                                            i.label = o[1], o = s;
                                            break
                                        }
                                        if (o && i.label < o[2]) {
                                            i.label = o[2], i.ops.push(s);
                                            break
                                        }
                                        o[2] && i.ops.pop(), i.trys.pop();
                                        continue
                                }
                                s = t.call(e, i)
                            } catch (e) {
                                s = [6, e], n = 0
                            } finally {
                                r = o = 0
                            }
                            if (5 & s[0]) throw s[1];
                            return {
                                value: s[0] ? s[1] : void 0,
                                done: !0
                            }
                        }
                    }
                }(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, y.get({
                                retryable: !0,
                                withCredentials: !0,
                                url: "".concat(b, "/auth-token-service/v1/login/metadata")
                            })];
                        case 1:
                            if (!((null == (t = n.sent()) || null == (e = t.data) ? void 0 : e.ShouldEnableCrossDeviceLoginInitiatorExperiments) && /^en\b/.test(navigator.language))) return [3, 3];
                            return [4, S()];
                        case 2:
                            f(null == (r = n.sent()) ? void 0 : r.alt_title), m(null == r ? void 0 : r.alt_instruction), x(null == r ? void 0 : r.alt_device_specific_instruction), n.label = 3;
                        case 3:
                            return [2]
                    }
                })
            }, function() {
                var t = this,
                    r = arguments;
                return new Promise(function(n, o) {
                    var i = e.apply(t, r);

                    function a(e) {
                        R(i, n, o, a, c, "next", e)
                    }

                    function c(e) {
                        R(i, n, o, a, c, "throw", e)
                    }
                    a(void 0)
                })
            })()
        }, []), (0, n.jsxs)(h.Modal, {
            show: t,
            onHide: r,
            className: "cross-device-login-display-code-modal",
            size: "lg",
            "aria-labelledby": "contained-modal-title-vcenter",
            scrollable: "true",
            centered: "true",
            children: [(0, n.jsx)(h.Modal.Header, {
                useBaseBootstrapComponent: !0,
                children: (0, n.jsxs)("div", {
                    className: "cross-device-login-display-code-modal-title-container",
                    children: [(0, n.jsx)("button", {
                        type: "button",
                        className: "cross-device-login-display-code-modal-title-button",
                        onClick: r,
                        "data-testid": "cross-device-login-close",
                        children: (0, n.jsx)("span", {
                            className: "close icon-close"
                        })
                    }), (0, n.jsx)(h.Modal.Title, {
                        id: "contained-modal-title-vcenter",
                        "data-testid": "cross-device-login-title",
                        children: l("Heading.LoginCode")
                    })]
                })
            }), (0, n.jsx)(h.Modal.Body, {
                children: a ? (0, n.jsx)(P, {
                    accountName: a,
                    accountPictureUrl: c,
                    translate: l
                }) : (0, n.jsx)(I, {
                    code: o,
                    qrUrl: i,
                    translate: l,
                    altTitle: d,
                    altInstruction: p,
                    altDeviceSpecificInstruction: w
                })
            })]
        })
    }
    I.defaultProps = {
        altTitle: "",
        altInstruction: "",
        altDeviceSpecificInstruction: ""
    }, I.propTypes = {
        translate: d().func.isRequired,
        code: d().string.isRequired,
        qrUrl: d().string.isRequired,
        altTitle: d().string,
        altInstruction: d().string,
        altDeviceSpecificInstruction: d().string
    }, P.propTypes = {
        translate: d().func.isRequired,
        accountName: d().func.isRequired,
        accountPictureUrl: d().func.isRequired
    }, D.propTypes = {
        translate: d().func.isRequired,
        onHide: d().func.isRequired,
        show: d().bool.isRequired,
        code: d().string.isRequired,
        qrUrl: d().string.isRequired,
        accountName: d().string.isRequired,
        accountPictureUrl: d().string.isRequired
    };
    var E = p.eventStreamService.eventTypes,
        T = {
            showModal: {
                name: "showModal",
                type: E.pageLoad,
                context: "crossDeviceKey"
            },
            showProfile: {
                name: "showProfile",
                type: E.pageLoad,
                context: "confirmPrompt"
            }
        };

    function N(e, t) {
        (null == t || t > e.length) && (t = e.length);
        for (var r = 0, n = Array(t); r < t; r++) n[r] = e[r];
        return n
    }

    function k(e, t, r, n, o, i, a) {
        try {
            var c = e[i](a),
                l = c.value
        } catch (e) {
            r(e);
            return
        }
        c.done ? t(l) : Promise.resolve(l).then(n, o)
    }

    function q(e) {
        return function() {
            var t = this,
                r = arguments;
            return new Promise(function(n, o) {
                var i = e.apply(t, r);

                function a(e) {
                    k(i, n, o, a, c, "next", e)
                }

                function c(e) {
                    k(i, n, o, a, c, "throw", e)
                }
                a(void 0)
            })
        }
    }

    function _(e, t) {
        return function(e) {
            if (Array.isArray(e)) return e
        }(e) || function(e, t) {
            var r, n, o = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
            if (null != o) {
                var i = [],
                    a = !0,
                    c = !1;
                try {
                    for (o = o.call(e); !(a = (r = o.next()).done) && (i.push(r.value), !t || i.length !== t); a = !0);
                } catch (e) {
                    c = !0, n = e
                } finally {
                    try {
                        a || null == o.return || o.return()
                    } finally {
                        if (c) throw n
                    }
                }
                return i
            }
        }(e, t) || function(e, t) {
            if (e) {
                if ("string" == typeof e) return N(e, t);
                var r = Object.prototype.toString.call(e).slice(8, -1);
                if ("Object" === r && e.constructor && (r = e.constructor.name), "Map" === r || "Set" === r) return Array.from(r);
                if ("Arguments" === r || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(r)) return N(e, t)
            }
        }(e, t) || function() {
            throw TypeError("Invalid attempt to destructure non-iterable instance.\\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
        }()
    }

    function U(e, t) {
        var r, n, o, i = {
                label: 0,
                sent: function() {
                    if (1 & o[0]) throw o[1];
                    return o[1]
                },
                trys: [],
                ops: []
            },
            a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
            c = Object.defineProperty;
        return c(a, "next", {
            value: l(0)
        }), c(a, "throw", {
            value: l(1)
        }), c(a, "return", {
            value: l(2)
        }), "function" == typeof Symbol && c(a, Symbol.iterator, {
            value: function() {
                return this
            }
        }), a;

        function l(c) {
            return function(l) {
                var s = [c, l];
                if (r) throw TypeError("Generator is already executing.");
                for (; a && (a = 0, s[0] && (i = 0)), i;) try {
                    if (r = 1, n && (o = 2 & s[0] ? n.return : s[0] ? n.throw || ((o = n.return) && o.call(n), 0) : n.next) && !(o = o.call(n, s[1])).done) return o;
                    switch (n = 0, o && (s = [2 & s[0], o.value]), s[0]) {
                        case 0:
                        case 1:
                            o = s;
                            break;
                        case 4:
                            return i.label++, {
                                value: s[1],
                                done: !1
                            };
                        case 5:
                            i.label++, n = s[1], s = [0];
                            continue;
                        case 7:
                            s = i.ops.pop(), i.trys.pop();
                            continue;
                        default:
                            if (!(o = (o = i.trys).length > 0 && o[o.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                i = 0;
                                continue
                            }
                            if (3 === s[0] && (!o || s[1] > o[0] && s[1] < o[3])) {
                                i.label = s[1];
                                break
                            }
                            if (6 === s[0] && i.label < o[1]) {
                                i.label = o[1], o = s;
                                break
                            }
                            if (o && i.label < o[2]) {
                                i.label = o[2], i.ops.push(s);
                                break
                            }
                            o[2] && i.ops.pop(), i.trys.pop();
                            continue
                    }
                    s = t.call(e, i)
                } catch (e) {
                    s = [6, e], n = 0
                } finally {
                    r = o = 0
                }
                if (5 & s[0]) throw s[1];
                return {
                    value: s[0] ? s[1] : void 0,
                    done: !0
                }
            }
        }
    }
    var O = v.EnvironmentUrls.apiGatewayUrl;

    function M(e) {
        var t = e.translate,
            r = _((0, s.useState)(!1), 2),
            o = r[0],
            i = r[1],
            a = _((0, s.useState)(""), 2),
            c = a[0],
            l = a[1],
            u = _((0, s.useState)(""), 2),
            d = u[0],
            f = u[1],
            v = _((0, s.useState)(""), 2),
            h = v[0],
            m = v[1],
            w = _((0, s.useState)(""), 2),
            S = w[0],
            I = w[1],
            P = _((0, s.useState)(""), 2),
            C = P[0],
            R = P[1],
            L = (0, s.useRef)(""),
            E = function(e) {
                e && f("".concat(O, "/auth-token-service").concat(e))
            };
        (0, s.useEffect)(function() {
            var e = function(e) {
                L.current = e.detail.code, l(e.detail.code), m(e.detail.privateKey), E(e.detail.imagePath), p.eventStreamService.sendEventWithTarget(T.showModal.type, T.showModal.context, {}), i(!0)
            };
            return window.addEventListener(j, e),
                function() {
                    return window.removeEventListener(j, e)
                }
        }, []);
        var N = function(e) {
                var t;
                return L.current = "", l(""), f(""), m(""), I(""), R(""), i(!1), e ? (t = {
                    code: e
                }, y.post({
                    retryable: !0,
                    url: "".concat(b, "/auth-token-service/v1/login/cancel")
                }, t).catch(function(e) {
                    console.debug(e)
                })) : null
            },
            k = function(e) {
                L.current = e.code, l(e.code), m(e.privateKey), E(e.imagePath), I(""), R("")
            };
        return (0, s.useEffect)(function() {
            var e = null,
                t = !1,
                r = function() {
                    return !t && L.current === c
                },
                n = function() {
                    return q(function() {
                        var e, t;
                        return U(this, function(n) {
                            switch (n.label) {
                                case 0:
                                    return [4, x()];
                                case 1:
                                    return t = null == (e = n.sent()) ? void 0 : e.data, r() && g(t) && k(t), [2]
                            }
                        })
                    })()
                };
            return c && h && (e = setInterval(function() {
                    return q(function() {
                        var t, o, i;
                        return U(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    if (!r()) return [2];
                                    t = {
                                        code: c,
                                        privateKey: h
                                    }, a.label = 1;
                                case 1:
                                    var l;
                                    return a.trys.push([1, 5, , 8]), [4, (l = t, y.post({
                                        retryable: !0,
                                        url: "".concat(b, "/auth-token-service/v1/login/status")
                                    }, l).catch(function(e) {
                                        console.debug(e)
                                    }))];
                                case 2:
                                    if (o = a.sent().data, !r()) return [2];
                                    if ((null == o ? void 0 : o.status) !== "Cancelled") return [3, 4];
                                    return [4, n()];
                                case 3:
                                    a.sent(), a.label = 4;
                                case 4:
                                    return (null == o ? void 0 : o.status) === "UserLinked" && ("" === S && p.eventStreamService.sendEventWithTarget(T.showProfile.type, T.showProfile.context, {}), I(o.accountName || "unknown"), R(o.accountPictureUrl)), (null == o ? void 0 : o.status) === "Validated" && (i = new CustomEvent("OnCrossDeviceCodeValidated", {
                                        detail: {
                                            ctype: "AuthToken",
                                            code: c,
                                            privateKey: h
                                        }
                                    }), window.dispatchEvent(i), N(), clearInterval(e)), [3, 8];
                                case 5:
                                    if (a.sent(), !r()) return [3, 7];
                                    return [4, n()];
                                case 6:
                                    a.sent(), a.label = 7;
                                case 7:
                                    return [3, 8];
                                case 8:
                                    return [2]
                            }
                        })
                    })()
                }, 5e3)),
                function() {
                    t = !0, clearInterval(e)
                }
        }, [S, c, h]), (0, n.jsx)(D, {
            show: o,
            code: c,
            qrUrl: d,
            accountName: S,
            accountPictureUrl: C,
            onHide: function() {
                N(c), window.dispatchEvent(new Event("CloseCrossDeviceLoginDisplayCodeModal"))
            },
            translate: t
        })
    }

    function A(e) {
        var t = e.translate;
        return (0, n.jsx)(M, {
            translate: t
        })
    }
    M.propTypes = {
        translate: d().func.isRequired
    }, A.propTypes = {
        translate: d().func.isRequired
    };
    var H = (0, f.withTranslations)(A, {
        common: [],
        feature: "Authentication.CrossDevice"
    });
    l().CrossDeviceLoginDisplayCodeService = {
        openModal: function() {
            var e;
            return (e = function() {
                var e, t;
                return function(e, t) {
                    var r, n, o, i = {
                            label: 0,
                            sent: function() {
                                if (1 & o[0]) throw o[1];
                                return o[1]
                            },
                            trys: [],
                            ops: []
                        },
                        a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                        c = Object.defineProperty;
                    return c(a, "next", {
                        value: l(0)
                    }), c(a, "throw", {
                        value: l(1)
                    }), c(a, "return", {
                        value: l(2)
                    }), "function" == typeof Symbol && c(a, Symbol.iterator, {
                        value: function() {
                            return this
                        }
                    }), a;

                    function l(c) {
                        return function(l) {
                            var s = [c, l];
                            if (r) throw TypeError("Generator is already executing.");
                            for (; a && (a = 0, s[0] && (i = 0)), i;) try {
                                if (r = 1, n && (o = 2 & s[0] ? n.return : s[0] ? n.throw || ((o = n.return) && o.call(n), 0) : n.next) && !(o = o.call(n, s[1])).done) return o;
                                switch (n = 0, o && (s = [2 & s[0], o.value]), s[0]) {
                                    case 0:
                                    case 1:
                                        o = s;
                                        break;
                                    case 4:
                                        return i.label++, {
                                            value: s[1],
                                            done: !1
                                        };
                                    case 5:
                                        i.label++, n = s[1], s = [0];
                                        continue;
                                    case 7:
                                        s = i.ops.pop(), i.trys.pop();
                                        continue;
                                    default:
                                        if (!(o = (o = i.trys).length > 0 && o[o.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                            i = 0;
                                            continue
                                        }
                                        if (3 === s[0] && (!o || s[1] > o[0] && s[1] < o[3])) {
                                            i.label = s[1];
                                            break
                                        }
                                        if (6 === s[0] && i.label < o[1]) {
                                            i.label = o[1], o = s;
                                            break
                                        }
                                        if (o && i.label < o[2]) {
                                            i.label = o[2], i.ops.push(s);
                                            break
                                        }
                                        o[2] && i.ops.pop(), i.trys.pop();
                                        continue
                                }
                                s = t.call(e, i)
                            } catch (e) {
                                s = [6, e], n = 0
                            } finally {
                                r = o = 0
                            }
                            if (5 & s[0]) throw s[1];
                            return {
                                value: s[0] ? s[1] : void 0,
                                done: !0
                            }
                        }
                    }
                }(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, x()];
                        case 1:
                            if (!g(t = null == (e = r.sent()) ? void 0 : e.data)) return [2, !1];
                            return window.dispatchEvent(new CustomEvent(j, {
                                detail: {
                                    code: t.code,
                                    privateKey: t.privateKey,
                                    imagePath: t.imagePath
                                }
                            })), [2, !0]
                    }
                })
            }, function() {
                var t = this,
                    r = arguments;
                return new Promise(function(n, o) {
                    var i = e.apply(t, r);

                    function a(e) {
                        w(i, n, o, a, c, "next", e)
                    }

                    function c(e) {
                        w(i, n, o, a, c, "throw", e)
                    }
                    a(void 0)
                })
            })()
        }
    }, i()(function() {
        ! function e() {
            var t = document.getElementById("crossDeviceLoginDisplayCodeModal-container");
            t ? (0, a.renderWithErrorBoundary)((0, n.jsx)(H, {}), t) : window.requestAnimationFrame(e)
        }()
    })
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected("CrossDeviceLoginDisplayCode");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/crossDeviceLoginDisplayCode-aca6b2b7325eab2e.js.map